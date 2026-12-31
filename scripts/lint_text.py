"""Проверка русской орфографии и типографики без отправки текста в сеть."""

import re
from functools import cache
from pathlib import Path

from pymorphy3 import MorphAnalyzer

ROOT = Path(__file__).resolve().parents[1]
DICTIONARY = MorphAnalyzer(lang="ru")
EXTRA = set(Path(__file__).with_name("words-ru.txt").read_text(encoding="utf-8").split())
WORD = re.compile(r"[а-яёa-z]+", re.I)
CYRILLIC = re.compile(r"[а-яё]", re.I)
LATIN = re.compile(r"[a-z]", re.I)
RULES = (
    (re.compile(r"(?<!\S)([а-яё]+)\s+\1\b", re.I), "повтор слова"),
    (re.compile(r"[а-яё»]\s+[,.:!?]", re.I), "пробел перед знаком препинания"),
    (re.compile(r"[,!?][а-яё]", re.I), "пропущен пробел после знака препинания"),
    (re.compile(r"[а-яё»] - [а-яё«]", re.I), "дефис вместо тире"),
    (re.compile(r"\.\.\."), "замени три точки знаком многоточия"),
    (re.compile(r"«\s|\s»"), "лишний пробел внутри кавычек"),
    (re.compile(r"[а-яё»] {2,}\S", re.I), "лишний пробел между словами"),
)


@cache
def known(word):
    return word in EXTRA or DICTIONARY.word_is_known(word)


def issues(source):
    fence = None
    for number, line in enumerate(source.splitlines(), 1):
        if marker := re.match(r"^\s*(`{3,}|~{3,})", line):
            if fence is None:
                fence = marker[1]
            elif marker[1].startswith(fence):
                fence = None
            continue
        if fence:
            continue
        # Сохраняем видимые подписи ссылок, пропускаем адреса и примеры команд.
        line = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", line)
        line = re.sub(r"`[^`]*`|https?://\S+", "#", line).replace("**", "")
        for match in WORD.finditer(line):
            word = match[0]
            if not CYRILLIC.search(word):
                continue
            if LATIN.search(word):
                yield number, f"смешаны кириллица и латиница — {word}"
            elif not known(word.lower()):
                yield number, f"проверь написание — {word}"
        for pattern, reason in RULES:
            if match := pattern.search(line):
                yield number, f"{reason} — {match[0]!r}"
        if re.search(r"^[^«]*»|«[^»]*«|»[^«]*»|«[^»]*$", line):
            yield number, "проверь парность кавычек"


def main():
    files = [ROOT / "README.md", ROOT / "Book.md"]
    for folder in ("chapters", "appendices"):
        files.extend(sorted((ROOT / folder).rglob("*.md")))
    count = 0
    for path in files:
        for line, message in issues(path.read_text(encoding="utf-8")):
            print(f"{path.relative_to(ROOT).as_posix()}:{line}: {message}")
            count += 1
    print(f"Проверено файлов — {len(files)}. Замечаний — {count}.")
    return int(count > 0)


if __name__ == "__main__":
    raise SystemExit(main())
