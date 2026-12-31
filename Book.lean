import Book.Publish

def main (args : List String) : IO Unit := do
  match args with
  | [] => IO.print Book.book.index
  | ["Book.md"] => Book.writePages
  | ["help"] => IO.println Book.guide
  | cmd :: rest =>
    match (rest.mapM String.toNat?).bind (Book.calculate cmd) with
    | some result => IO.println result
    | none => throw (IO.userError ("Проверь команду, количество аргументов и их значения.\n" ++ Book.guide))
