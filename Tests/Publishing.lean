import Book.Publish

open Book
namespace Tests

-- Справочник, конфиденциальность и первое сообщение
def onlineCase : Situation :=
  { adults := true, privateDetailsAbsent := true, mutualLike := true, contact := true }
#guard opening.run onlineCase == .proceed
#guard opening.run { onlineCase with adults := false } == .first
#guard opening.run { onlineCase with privateDetailsAbsent := false } == .second
#guard opening.run { onlineCase with mutualLike := false } == .third
#guard opening.run { onlineCase with contact := false } == .third
#guard opening.run { onlineCase with reply := .declined } == .third
#guard evaluate .kiss onlineCase != .proceed
#guard evaluate .bill onlineCase != .proceed
#guard (services.take 3).map Service.url ==
  ["https://tinder.com/", "https://badoo.com/", "https://t.me/leomatchbot"]
#guard services.all (fun s => book.markdown.contains ("[" ++ s.name ++ "](" ++ s.url ++ ")"))
#guard book.markdown.contains "Все ситуации и диалоги вымышлены"
#guard !book.markdown.contains "mailto:" && !book.markdown.contains "tel:"

#guard !noPdfReferences "[файл](example.pdf)"
#guard !noPdfReferences "[файл](docs/example.PdF?download=1#page=2)"
#guard !noPdfReferences "docs/example%2EPDF"
#guard !noPdfReferences "data:application/pdf;base64,"
#guard noPdfReferences "[глава](chapter.md)"

end Tests
