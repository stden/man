import Book.Contents

open Book
namespace Tests

-- Глава 5
def skillCase : Situation :=
  { buyer := true, demand := true, sample := true }
#guard evaluate .skill skillCase == .proceed
#guard evaluate .skill { skillCase with buyer := false } == .first
#guard evaluate .skill { skillCase with demand := false } == .second
#guard evaluate .skill { skillCase with sample := false } == .third

-- Глава 6
def quoteCase : Situation :=
  { terms := true, hours := 8, rate := 600, price := 6000, costs := 1200 }
#guard evaluate .quote quoteCase == .proceed
#guard evaluate .quote { quoteCase with terms := false } == .first
#guard evaluate .quote { quoteCase with hours := 0 } == .second
#guard evaluate .quote { quoteCase with price := 5999 } == .third

-- Глава 7
def raisePayCase : Situation :=
  { evidence := true, benchmark := true, specificAsk := true }
#guard evaluate .raisePay raisePayCase == .proceed
#guard evaluate .raisePay { raisePayCase with evidence := false } == .first
#guard evaluate .raisePay { raisePayCase with benchmark := false } == .second
#guard evaluate .raisePay { raisePayCase with specificAsk := false } == .third

-- Глава 8
def budgetCase : Situation :=
  { received := 3000, bills := 2000, limit := 800, share := 700 }
#guard evaluate .budget budgetCase == .proceed
#guard evaluate .budget { budgetCase with received := 1999 } == .first
#guard evaluate .budget { budgetCase with limit := 1001 } == .second
#guard evaluate .budget { budgetCase with share := 801 } == .third

end Tests
