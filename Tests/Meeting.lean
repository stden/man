import Book.Contents

open Book
namespace Tests

-- Глава 9
def venueCase : Situation :=
  { ownHobby := true, social := true, canLeave := true }
#guard evaluate .venue venueCase == .proceed
#guard evaluate .venue { venueCase with ownHobby := false } == .first
#guard evaluate .venue { venueCase with social := false } == .second
#guard evaluate .venue { venueCase with canLeave := false } == .third

-- Глава 10
def talkCase : Situation :=
  { contact := true, canLeave := true, engaged := true }
#guard evaluate .talk talkCase == .proceed
#guard evaluate .talk { talkCase with contact := false } == .first
#guard evaluate .talk { talkCase with canLeave := false } == .second
#guard evaluate .talk { talkCase with engaged := false } == .third

-- Глава 11
def profileCase : Situation :=
  { recent := true, detail := true, honestGoal := true }
#guard evaluate .profile profileCase == .proceed
#guard evaluate .profile { profileCase with recent := false } == .first
#guard evaluate .profile { profileCase with detail := false } == .second
#guard evaluate .profile { profileCase with honestGoal := false } == .third

-- Глава 12
def inviteCase : Situation :=
  { contact := true, ownInterest := true, canLeave := true, engaged := true, specificPlan := true }
#guard evaluate .invite inviteCase == .proceed
#guard evaluate .invite { inviteCase with reply := .pending } == .first
#guard evaluate .invite { inviteCase with engaged := false } == .second
#guard evaluate .invite { inviteCase with specificPlan := false } == .third

end Tests
