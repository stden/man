import Book.Online.Catalog
import Book.Calculators

namespace Book

def Chapter.markdown (c : Chapter) (number : Nat) : String :=
  String.intercalate "\n\n" [
    s!"# {number}. {c.title}", c.scene,
    String.intercalate "\n" (c.topics.map (fun t => "- " ++ t)),
    (rule c.topic).markdown,
    "**Практика.** " ++ c.exercise
  ]

def onlineIntro : String := String.intercalate "\n\n" [
    "# Где знакомиться онлайн",
    "Справочник для совершеннолетних. Сначала выбери один сервис под свою цель. Если важно начать с общего интереса, посмотри на вопросы в Hinge или сообщества Boo. Если хочется самому выбирать из анкет поблизости, попробуй Баду. Если удобнее общаться прямо в Telegram, посмотри, как устроен Дайвинчик.",
    "Подборка на 30 декабря 2026 года. Для украинского раздела использованы [чарты Sensor Tower](https://app.sensortower.com/top-charts?category=dating&country=UA&date=2026-09-19&device=android&os=android) и [Similarweb](https://www.similarweb.com/top-apps/google/ukraine/dating/top-free/). Разделы могут пересекаться. Популярность меняется от города к городу. Здесь сервисы сгруппированы по темам и аудитории.",
    "Ссылки ведут на страницы сервисов, их справку, карточки приложений или бота. Доступность, функции и цены зависят от страны. До оплаты проверь наличие сервиса в своём регионе и условия продления подписки. [Bumble сообщала о прекращении работы в России](https://ir.bumble.com/news/news-details/2022/Bumble-Inc.-Announces-Fourth-Quarter-and-Full-Year-2021-Results/default.aspx). В официальном [списке стран Hinge](https://help.hinge.co/hc/en-us/articles/36312445849107-Availability) на дату обзора Украины нет.",
    "Примеры сообщений вымышлены. Не прикладывай к разбору реальные анкеты, фотографии или скриншоты чатов. Уважай цель знакомства, возрастные ограничения и границы каждой площадки.",

    "## Перед первым сообщением", opening.markdown]

def Topic.slug : Topic → String
  | .intent => "intent"
  | .help => "help"
  | .appearance => "appearance"
  | .plans => "plans"
  | .skill => "skill"
  | .quote => "quote"
  | .raisePay => "raise-pay"
  | .budget => "budget"
  | .venue => "venue"
  | .talk => "talk"
  | .profile => "profile"
  | .invite => "invite"
  | .listen => "listen"
  | .flirt => "flirt"
  | .bill => "bill"
  | .kiss => "kiss"
  | .followUp => "follow-up"
  | .rejection => "rejection"
  | .matchGoals => "match-goals"
  | .repair => "repair"

structure Page where
  path : String
  title : String
  body : String

def renderPrologue (b : Outline) : String :=
  let blocks := ["## Как читать книгу",
    "> Все ситуации и диалоги вымышлены. У героев нет имён, а суммы приведены для примера. Для упражнений используй придуманные обстоятельства. Оставь за пределами записей чужие сообщения, имена, контакты, адреса, рабочие документы и личные тайны.",
    b.prologue,
    "> В этой книге правила помогают выбрать следующий шаг. Ответы на вопросы даёшь ты. Если чужое желание неясно, не считай его согласием. Lean проверяет выводы из заданных условий. Он не предсказывает чувства, размер дохода или успех свидания."]
  "# Пролог. Ну что, получилось?\n\n" ++ String.intercalate "\n\n" blocks

def workshop : String := String.intercalate "\n\n" [
  "# Практикум. Три места для знакомства",
  "Представь три встречи взрослых людей. У тебя одна задача — начать разговор и оставить другому человеку возможность самому решить, хочется ли продолжать.",
  "## В приложении",
  "На снимке в анкете она лепит чашку на гончарном круге. «Что оказалось сложнее — придать чашке форму или уговорить её не развалиться?» В ответ она рассказывает целую историю и спрашивает о твоих увлечениях. Расскажи об одной своей попытке научиться чему-то новому. Если беседа завязалась, предложи вместе сходить на выставку керамики.",
  "## В городе",
  "После открытой лекции несколько человек остались обсуждать последний слайд. «Я так и не понял, почему автор поменял концовку. А как вам показалось?» Если собеседница отвечает на ходу и уходит, поблагодари за ответ. Не преграждай ей дорогу.",
  "## На вечеринке",
  "На вечеринке ты разговорился с девушкой из другой компании. Из-за громкой музыки вы плохо слышите друг друга. Ты предлагаешь перейти туда, где тише. Она предпочитает остаться с друзьями. Улыбнись и вернись к своим. Ни поздний час, ни танец не обязывают никого уходить вместе.",
  "## Что записать после",
  "Раздели лист на три строки. Чего я опасался? Что заметил в ответе? Что попробую иначе? В конце недели выбери одну вещь для тренировки. Если хочешь попросить друга об обратной связи, перескажи только свою реплику без чужой переписки и личных подробностей."
]

def features : String := String.intercalate "\n\n" <|
  ["# Tinder, Баду и Дайвинчик"] ++ featured.2.flatMap fun s =>
    [s!"## [{s.name}]({s.url})", s.description]

def catalog : String := String.intercalate "\n\n" <|
  ["# Справочник сервисов знакомств"] ++ directory.tail.map fun (heading, entries) =>
    let lines := entries.map fun s => s!"| [{s.name}]({s.url}) | {s.description} |"
    "## " ++ heading ++ "\n\n| Сервис | Как устроены знакомства |\n| --- | --- |\n" ++
      String.intercalate "\n" lines

def Outline.pages (b : Outline) : List Page := Id.run do
  let mut pages : List Page := [⟨"chapters/00-prologue.md", "Пролог. Ну что, получилось?", renderPrologue b⟩]
  for (c,i) in b.chapters.zipIdx do
    let num := i + 1
    let pad := if num < 10 then "0" else ""
    pages := pages ++ [⟨s!"chapters/{pad}{num}-{c.topic.slug}.md", s!"{num}. {c.title}", c.markdown num⟩]
  let notes := b.appendices.map fun (title, body) => s!"## {title}\n\n{body}"
  return pages ++ [
    ⟨"chapters/21-epilogue.md", "Эпилог. Последний трамвай", "# Эпилог. Последний трамвай\n\n" ++ b.epilogue⟩,
    ⟨"appendices/workshop.md", "Практикум. Три места для знакомства", workshop⟩,
    ⟨"appendices/exercises.md", "Упражнения и план на четыре недели",
      "# Упражнения и план на четыре недели\n\n" ++ String.intercalate "\n\n" notes⟩,
    ⟨"appendices/online.md", "Где знакомиться онлайн", onlineIntro⟩,
    ⟨"appendices/featured.md", "Tinder, Баду и Дайвинчик", features⟩,
    ⟨"appendices/catalog.md", "Справочник сервисов знакомств", catalog⟩,
    ⟨"appendices/calculators.md", "Калькуляторы", guide⟩]

def Page.link (p : Page) := s!"[{p.title}]({p.path})"

def Outline.index (b : Outline) : String := Id.run do
  let pages := b.pages
  let mut blocks := [s!"# {b.title}", b.subtitle, (pages.take 1).map Page.link |>.headD ""]
  let mut offset := 1
  for (part,i) in b.parts.zipIdx do
    let group := (pages.drop offset).take part.chapters.length
    blocks := blocks ++ [s!"## Часть {i+1}. {part.title}",
      String.intercalate "\n" (group.map fun p => "- " ++ p.link)]
    offset := offset + group.length
  blocks := blocks ++ [((pages.drop offset).map Page.link).headD "", "## Приложения",
    String.intercalate "\n" ((pages.drop (offset+1)).map fun p => "- " ++ p.link)]
  return String.intercalate "\n\n" blocks ++ "\n"

def Outline.files (b : Outline) : List (String × String) :=
  let pages := b.pages
  let nav := fun (p : Page) => s!"[{p.title}](../{p.path})"
  ("Book.md", b.index) :: pages.zipIdx.map fun (p,i) =>
    let prev := if i == 0 then "" else (pages[i-1]?.map fun q => "← " ++ nav q ++ " · ").getD ""
    let next := (pages[i+1]?.map fun q => " · " ++ nav q ++ " →").getD ""
    (p.path, p.body ++ "\n\n---\n\n" ++ prev ++ "[Оглавление](../Book.md)" ++ next ++ "\n")

def Outline.markdown (b : Outline) := String.intercalate "\n" (b.files.map Prod.snd)

def writePages : IO Unit := do
  for (name, body) in book.files do
    if let some parent := (System.FilePath.mk name).parent then
      IO.FS.createDirAll parent
    IO.FS.writeFile name body


-- Проверяем весь текст до вывода и записи книги.
def noPdfReferences (content : String) : Bool :=
  let normalized := content.toLower.replace "%2e" "."
  !normalized.contains ".pdf" && !normalized.contains "application/pdf"

#guard noPdfReferences book.markdown

end Book
