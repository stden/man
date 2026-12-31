import Book.Contents

open Book
namespace Tests

-- Глава 17
def followUpCase : Situation :=
  { contact := true, ownInterest := true, specificPlan := true }
#guard evaluate .followUp followUpCase == .proceed
#guard evaluate .followUp { followUpCase with reply := .pending } == .first
#guard evaluate .followUp { followUpCase with ownInterest := false } == .second
#guard evaluate .followUp { followUpCase with specificPlan := false } == .third

-- Глава 18
def rejectionCase : Situation :=
  { contact := true, ownInterest := true, reply := .accepted }
#guard evaluate .rejection rejectionCase == .proceed
#guard evaluate .rejection { rejectionCase with contact := false } == .first
#guard evaluate .rejection { rejectionCase with ownInterest := false } == .second
#guard evaluate .rejection { rejectionCase with reply := .pending } == .third

-- Глава 19
def matchGoalsCase : Situation :=
  { contact := true, ownInterest := true, bothWant := true, discussed := true, compatible := true }
#guard evaluate .matchGoals matchGoalsCase == .proceed
#guard evaluate .matchGoals { matchGoalsCase with bothWant := false } == .first
#guard evaluate .matchGoals { matchGoalsCase with discussed := false } == .second
#guard evaluate .matchGoals { matchGoalsCase with compatible := false } == .third

-- Глава 20
def repairCase : Situation :=
  { contact := true, ownInterest := true, bothWant := true, owned := true, change := true }
#guard evaluate .repair repairCase == .proceed
#guard evaluate .repair { repairCase with bothWant := false } == .first
#guard evaluate .repair { repairCase with owned := false } == .second
#guard evaluate .repair { repairCase with change := false } == .third

end Tests
