
namespace Book

inductive Reply where
  | noneYet | pending | declined | accepted
  deriving DecidableEq, Repr

inductive Consent where
  | silent | unsure | no | yes | withdrawn
  deriving DecidableEq, Repr

/-- Примеры вымышлены. Все денежные величины выражены в одной единице. Часы целые.
    received — поступления за период до вычета costs. promised в них не входит.
    mine и hers — добровольное согласие на конкретный поцелуй в данный момент. -/
structure Situation where
  price : Nat := 0
  costs : Nat := 0
  hours : Nat := 0
  rate : Nat := 0
  received : Nat := 0
  promised : Nat := 0
  bills : Nat := 0
  savings : Nat := 0
  limit : Nat := 0
  share : Nat := 0
  reply : Reply := .noneYet
  mine : Consent := .silent
  hers : Consent := .silent
  adults : Bool := false
  privateDetailsAbsent : Bool := false
  mutualLike : Bool := false
  contact : Bool := false
  atEase : Bool := false
  bothWant : Bool := false
  ownInterest : Bool := false
  clearGoal : Bool := false
  honestGoal : Bool := false
  canHelp : Bool := false
  noDebt : Bool := false
  clearLimits : Bool := false
  tidy : Bool := false
  comfortable : Bool := false
  fitsPlace : Bool := false
  keptWord : Bool := false
  freeTime : Bool := false
  buyer : Bool := false
  demand : Bool := false
  sample : Bool := false
  terms : Bool := false
  evidence : Bool := false
  benchmark : Bool := false
  specificAsk : Bool := false
  ownHobby : Bool := false
  social : Bool := false
  canLeave : Bool := false
  engaged : Bool := false
  recent : Bool := false
  detail : Bool := false
  specificPlan : Bool := false
  detailHeard : Bool := false
  reciprocal : Bool := false
  splitAgreed : Bool := false
  discussed : Bool := false
  compatible : Bool := false
  owned : Bool := false
  change : Bool := false

def Situation.reserved (s : Situation) := s.costs + s.bills + s.savings

inductive Topic where
  | intent
  | help
  | appearance
  | plans
  | skill
  | quote
  | raisePay
  | budget
  | venue
  | talk
  | profile
  | invite
  | listen
  | flirt
  | bill
  | kiss
  | followUp
  | rejection
  | matchGoals
  | repair
  deriving DecidableEq, Repr

structure Check where
  question : String
  holds : Situation → Bool
  advice : String

structure Rule where
  first : Check
  second : Check
  third : Check
  action : String

inductive Decision where
  | first | second | third | proceed
  deriving DecidableEq, Repr

/-- Первое невыполненное условие определяет рекомендацию. -/
def choose (a b c : Bool) : Decision :=
  if !a then .first
  else if !b then .second
  else if !c then .third
  else .proceed

theorem first_unmet (a b c : Bool) :
    (choose a b c = .first ↔ a = false) ∧
    (choose a b c = .second ↔ a = true ∧ b = false) ∧
    (choose a b c = .third ↔ a = true ∧ b = true ∧ c = false) ∧
    (choose a b c = .proceed ↔ a = true ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide

def Rule.run (r : Rule) (s : Situation) : Decision :=
  choose (r.first.holds s) (r.second.holds s) (r.third.holds s)

def Rule.advice (r : Rule) : Decision → String
  | .first => r.first.advice
  | .second => r.second.advice
  | .third => r.third.advice
  | .proceed => r.action

theorem proceed_iff (r : Rule) (s : Situation) :
    r.run s = .proceed ↔
      r.first.holds s = true ∧ r.second.holds s = true ∧ r.third.holds s = true := by
  cases h₁ : r.first.holds s <;> cases h₂ : r.second.holds s <;>
    cases h₃ : r.third.holds s <;> simp [Rule.run, choose, h₁, h₂, h₃]

def Rule.markdown (r : Rule) : String :=
  let questions := [r.first, r.second, r.third].zipIdx.map fun (c, i) =>
    s!"{i+1}. {c.question} → {c.advice}"
  "**При первом «нет» следуй совету после стрелки.**\n\n" ++ String.intercalate "\n" questions ++
    "\n\n**Три ответа «да»** → " ++ r.action

structure Chapter where
  topic : Topic
  title : String
  scene : String
  topics : List String
  exercise : String

structure Part where
  title : String
  chapters : List Chapter

structure Outline where
  title : String
  subtitle : String
  prologue : String
  parts : List Part
  epilogue : String
  appendices : List (String × String)

end Book
