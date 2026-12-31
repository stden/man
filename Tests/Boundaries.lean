import Book.Proofs
import Tests.Earning
import Tests.Meeting
import Tests.Dating
import Tests.AfterDate

open Book
namespace Tests

-- Приоритет отказа, молчание и изменение решения
#guard contactTopics.all (fun t => evaluate t { kissCase with reply := .declined } == .first)
#guard evaluate .kiss { kissCase with hers := .silent } == .third
#guard evaluate .kiss { kissCase with hers := .unsure } == .third
#guard evaluate .kiss { kissCase with hers := .no, share := 99999 } == .third
#guard evaluate .kiss { kissCase with mine := .withdrawn } == .second
#guard evaluate .kiss { billCase with mine := .yes } != .proceed
#guard evaluate .kiss { flirtCase with mine := .yes } != .proceed
#guard evaluate .invite { inviteCase with reply := .declined } == .first
#guard evaluate .followUp { followUpCase with reply := .accepted } == .first
#guard evaluate .matchGoals { matchGoalsCase with bothWant := false } == .first
#guard evaluate .repair { repairCase with reply := .declined } == .first

-- Деньги и предельные значения
#guard evaluate .quote { quoteCase with rate := 0 } == .second
#guard evaluate .quote { quoteCase with hours := 12 } == .third
#guard evaluate .budget { received := 0, promised := 50000, bills := 1 } == .first
#guard evaluate .budget { received := 100, costs := 20, bills := 30, savings := 50 } == .proceed
#guard evaluate .budget { received := 100, costs := 20, bills := 30, savings := 51 } == .first
#guard evaluate .bill { billCase with savings := 1 } == .third
#guard evaluate .bill { billCase with limit := 400 } == .proceed

end Tests
