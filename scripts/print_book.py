"""Read the linked Markdown edition in order and typeset an offline copy."""
import re
from html import escape
from pathlib import Path
from urllib.parse import unquote
from xml.sax.saxutils import quoteattr

from pypdf import PdfReader
from reportlab.lib.colors import HexColor
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas
from reportlab.platypus import Paragraph

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "output/pdf/kak-byt-muzhikom.pdf"
LINK = re.compile(r"\[([^\]]+)\]\(([^)]+)\)")
W, H, M = 460, 680, 42
WIDTH = W - 2 * M
INK, RUST, TEAL = "#172E35", "#A44025", "#146361"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read_book():
    index = ROOT / "Book.md"
    lines = index.read_text(encoding="utf-8").splitlines()
    section = ""
    entries = []
    for line in lines:
        if line.startswith("## "):
            section = line[3:]
        if match := LINK.search(line):
            title, path = match.groups()
            entries.append((section, title, path))
    paths = [entry[2] for entry in entries]
    known = {p.relative_to(ROOT).as_posix() for folder in ("chapters", "appendices")
             for p in (ROOT / folder).rglob("*.md")}
    require(len(paths) == len(set(paths)) and set(paths) == known, "Incomplete contents")
    require(len(paths) == 28, "Expected 20 chapters, prologue, epilogue and 6 supplements")
    for f in [index] + [ROOT / path for path in paths]:
        text = f.read_text(encoding="utf-8")
        require(".pdf" not in unquote(text).lower(), f"Forbidden reference in {f}")
        for _, link in LINK.findall(text):
            if not link.startswith("https://"):
                target = (f.parent / link).resolve()
                require(target.is_relative_to(ROOT) and target.is_file(), f"{f}: {link}")
    pages = []
    for i, (section, title, path) in enumerate(entries):
        text = (ROOT / path).read_text(encoding="utf-8")
        body, nav = text.split("\n---\n")
        expected = paths[max(0, i-1):i] + ["Book.md"] + paths[i+1:i+2]
        require([url for _, url in LINK.findall(nav)] == ["../" + p for p in expected],
                f"Broken navigation in {path}")
        head, rest = body.strip().split("\n\n", 1)
        require(head == "# " + title, f"Heading mismatch in {path}")
        # Give each catalog section its own page, preserving the original links.
        chunks = re.split(r"(?m)(?=^## )", rest) if path.endswith("catalog.md") else [rest]
        for j, chunk in enumerate(filter(str.strip, chunks)):
            pages.append((section, title, path, chunk.strip(), j))
    return lines[0][2:], lines[2].strip("*"), pages


def fonts():
    candidates = [
        (Path("C:/Windows/Fonts"), ["times", "timesbd", "arial", "arialbd"]),
        *[(p, ["LiberationSerif-Regular", "LiberationSerif-Bold",
               "LiberationSans-Regular", "LiberationSans-Bold"])
          for p in Path("/usr/share/fonts/truetype").glob("liberation*")],
    ]
    for folder, files in candidates:
        if all((folder / (f + ".ttf")).is_file() for f in files):
            for key, name in zip(("Text", "Strong", "Sans", "Bold"), files, strict=True):
                pdfmetrics.registerFont(TTFont(key, str(folder / (name + ".ttf"))))
            pdfmetrics.registerFontFamily("Text", normal="Text", bold="Strong")
            pdfmetrics.registerFontFamily("Sans", normal="Sans", bold="Bold")
            return
    raise RuntimeError("Install Liberation Serif and Liberation Sans or Windows core fonts")


def markup(text):
    def link(m):
        label, url = m.groups()
        if not url.startswith("https://"):
            url = "#" + url.removeprefix("../")
        return f'<a color="{TEAL}" href={quoteattr(url)}>{escape(label)}</a>'

    parts, pos = [], 0
    for m in LINK.finditer(text):
        parts.extend((escape(text[pos:m.start()]), link(m)))
        pos = m.end()
    parts.append(escape(text[pos:]))
    return re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", "".join(parts))


def layout(title, body, scale):
    stack = []

    def add(text, face="Text", size=13, color=INK, gap=9, indent=0):
        style = ParagraphStyle("book", fontName=face, fontSize=size*scale,
                               leading=size*scale*1.28, textColor=HexColor(color))
        p = Paragraph(markup(text), style)
        _, height = p.wrap(WIDTH-indent, H)
        stack.append((p, height, gap*scale, indent))

    add(re.sub(r"^\d+\. ", "", title), "Strong", 25, INK, 18)
    for line in body.splitlines():
        if not line or line.startswith(("| ---", "| Сервис |")):
            continue
        if line.startswith("## "):
            add(line[3:], "Bold", 13, RUST, 7)
        elif line.startswith("| "):
            name, details = line.strip("|").split(" | ", 1)
            add(f"**{name.strip()}**  {details.strip()}", gap=10)
        elif line.startswith("- "):
            add("•  " + line[2:], gap=5, indent=7)
        elif line.startswith("> "):
            add(line[2:], "Sans", 11.5, TEAL, 12)
        elif line.startswith(chr(96)):
            add(line.strip(chr(96)), "Sans", 10, TEAL, 15)
        elif line.startswith("**При первом"):
            add(line.strip("*"), "Bold", 11, RUST, 7)
        elif line.startswith("**Практика"):
            add(line, "Text", 13, TEAL, 8)
        elif re.match(r"\d+\. ", line):
            add(line, size=12.5, gap=6)
        else:
            add(line)
    return stack


def cover(c, title, subtitle):
    c.setFillColor(HexColor(INK))
    c.rect(0, 0, W, H, fill=1, stroke=0)
    c.setFillColor(HexColor("#FFEBCC"))
    c.setFont("Strong", 74)
    for i, line in enumerate(title.replace(" мужиком", "\nмужиком").splitlines()):
        c.drawString(M, H-132-i*74, line)
    c.setFont("Sans", 16)
    for i, line in enumerate(subtitle.replace(" с женщинами", "\nс женщинами").splitlines()):
        c.drawString(M+3, H-254-i*22, line)
    c.setFillColor(HexColor("#EB7951"))
    c.circle(344, 172, 115, fill=1, stroke=0)
    c.setLineWidth(1.7)
    c.setStrokeColor(HexColor("#FFE2B6"))
    for i in range(13):
        c.bezier(-10, 56+i*8, 205, 18+i*5, 245, 302+i*6, W+10, 244+i*10)
    c.showPage()


def contents(c, pages):
    c.bookmarkPage("toc")
    c.addOutlineEntry("Оглавление", "toc")
    c.setFillColor(HexColor(INK))
    c.setFont("Strong", 27)
    c.drawString(M, H-56, "Оглавление")
    y, previous = H-86, ""
    for n, (section, name, key, _, part) in enumerate(pages, 3):
        if part:
            continue
        if section != previous:
            c.setFillColor(HexColor(RUST))
            c.setFont("Bold", 10.4)
            c.drawString(M, y-3, section)
            previous = section
            y -= 19
        c.setFillColor(HexColor(INK))
        size = min(11.5, (WIDTH-25)/pdfmetrics.stringWidth(name, "Text", 1))
        c.setFont("Text", size)
        c.drawString(M, y, name)
        c.drawRightString(W-M, y, str(n))
        c.linkRect("", key, (M, y-3, W-M, y+10), thickness=0)
        y -= 14.5
    require(y > 28, "Contents overflow")
    c.showPage()


def print_page(c, page, n):
    section, title, key, body, part = page
    if not part:
        c.bookmarkPage(key)
        c.addOutlineEntry(title, key)
    c.setFillColor(HexColor(RUST))
    c.setFont("Bold", 10)
    label = "ПРИЛОЖЕНИЯ" if key.startswith("appendices/") else "КАК БЫТЬ МУЖИКОМ?"
    if match := re.match(r"^(\d+)\. ", title):
        label = f"{section.split('.')[0].upper()}    /    ГЛАВА {match[1]}"
    c.drawString(M, H-42, label)
    c.setStrokeColor(HexColor("#D7C6B9"))
    c.line(M, H-53, W-M, H-53)
    y = H-70
    for step in range(30):
        stack = layout(title, body, 1.05-step*0.015)
        if sum(h+gap for _, h, gap, _ in stack) <= y-47:
            break
    else:
        raise ValueError(f"Too much text on {key}")
    require(step <= 20, f"Body type too small in {key}, split the page")
    for p, height, gap, indent in stack:
        y -= height
        p.drawOn(c, M+indent, y)
        y -= gap
    c.setFillColor(HexColor(TEAL))
    c.setFont("Sans", 9.5)
    c.drawString(M, 28, "Оглавление")
    c.linkRect("", "toc", (M, 23, M+65, 40), thickness=0)
    c.setFont("Bold", 10)
    c.drawRightString(W-M, 28, str(n))
    c.showPage()


def main():
    title, subtitle, pages = read_book()
    fonts()
    OUT.parent.mkdir(exist_ok=True, parents=True)
    canvas = Canvas(str(OUT), pagesize=(W, H), invariant=1, lang="ru")
    canvas.setTitle(title)
    canvas.setAuthor("")
    canvas.setSubject(subtitle)
    cover(canvas, title, subtitle)
    contents(canvas, pages)
    for n, page in enumerate(pages, 3):
        print_page(canvas, page, n)
    canvas.save()
    result = PdfReader(OUT)
    require(len(result.pages) == len(pages)+2 and len(result.outline) == 29, "Bad pagination")
    for page in result.pages:
        text = page.extract_text()
        require(text.strip() and "\ufffd" not in text and "\x00" not in text, "Bad text")
    print(f"Checked navigation, {len(result.pages)} pages and {len(result.outline)} bookmarks")


if __name__ == "__main__":
    main()
