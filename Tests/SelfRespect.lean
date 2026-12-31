import Book.Contents

open Book
namespace Tests

-- Глава 1
def intentCase : Situation :=
  { ownInterest := true, clearGoal := true, honestGoal := true }
#guard evaluate .intent intentCase == .proceed
#guard evaluate .intent { intentCase with ownInterest := false } == .first
#guard evaluate .intent { intentCase with clearGoal := false } == .second
#guard evaluate .intent { intentCase with honestGoal := false } == .third

-- Глава 2
def helpCase : Situation :=
  { canHelp := true, noDebt := true, clearLimits := true }
#guard evaluate .help helpCase == .proceed
#guard evaluate .help { helpCase with canHelp := false } == .first
#guard evaluate .help { helpCase with noDebt := false } == .second
#guard evaluate .help { helpCase with clearLimits := false } == .third

-- Глава 3
def appearanceCase : Situation :=
  { tidy := true, comfortable := true, fitsPlace := true }
#guard evaluate .appearance appearanceCase == .proceed
#guard evaluate .appearance { appearanceCase with tidy := false } == .first
#guard evaluate .appearance { appearanceCase with comfortable := false } == .second
#guard evaluate .appearance { appearanceCase with fitsPlace := false } == .third

-- Глава 4
def plansCase : Situation :=
  { keptWord := true, freeTime := true, ownInterest := true }
#guard evaluate .plans plansCase == .proceed
#guard evaluate .plans { plansCase with keptWord := false } == .first
#guard evaluate .plans { plansCase with freeTime := false } == .second
#guard evaluate .plans { plansCase with ownInterest := false } == .third

end Tests
