import Book.Contents

open Book
namespace Tests

-- Глава 13
def listenCase : Situation :=
  { contact := true, engaged := true, detailHeard := true }
#guard evaluate .listen listenCase == .proceed
#guard evaluate .listen { listenCase with contact := false } == .first
#guard evaluate .listen { listenCase with engaged := false } == .second
#guard evaluate .listen { listenCase with detailHeard := false } == .third

-- Глава 14
def flirtCase : Situation :=
  { contact := true, engaged := true, atEase := true, reciprocal := true }
#guard evaluate .flirt flirtCase == .proceed
#guard evaluate .flirt { flirtCase with contact := false } == .first
#guard evaluate .flirt { flirtCase with atEase := false } == .second
#guard evaluate .flirt { flirtCase with reciprocal := false } == .third

-- Глава 15
def billCase : Situation :=
  { contact := true, ownInterest := true, reply := .accepted, splitAgreed := true, received := 500, limit := 500, share := 400 }
#guard evaluate .bill billCase == .proceed
#guard evaluate .bill { billCase with reply := .noneYet } == .first
#guard evaluate .bill { billCase with splitAgreed := false } == .second
#guard evaluate .bill { billCase with share := 501 } == .third

-- Глава 16
def kissCase : Situation :=
  { contact := true, mine := .yes, hers := .yes }
#guard evaluate .kiss kissCase == .proceed
#guard evaluate .kiss { kissCase with contact := false } == .first
#guard evaluate .kiss { kissCase with mine := .unsure } == .second
#guard evaluate .kiss { kissCase with hers := .withdrawn } == .third

end Tests
