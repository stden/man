import Book.Contents

namespace Book

attribute [local simp] intentRule helpRule appearanceRule plansRule skillRule quoteRule raisePayRule budgetRule venueRule talkRule profileRule inviteRule listenRule flirtRule billRule kissRule followUpRule rejectionRule matchGoalsRule repairRule

/-- Цена покрывает затраты и оплату времени даже без округления ставки. -/
theorem quote_iff (s : Situation) :
    evaluate .quote s = .proceed ↔
      s.terms = true ∧ 0 < s.hours ∧ 0 < s.rate ∧ s.costs + s.hours * s.rate ≤ s.price := by
  simp [evaluate, proceed_iff, rule, ge_iff_le, and_assoc]

/-- Нулевой остаток при усечённом вычитании Nat не скрывает дефицит. -/
theorem budget_iff (s : Situation) :
    evaluate .budget s = .proceed ↔
      s.share ≤ s.limit ∧ s.limit + s.reserved ≤ s.received := by
  simp [evaluate, proceed_iff, rule]
  omega

theorem booking_requires_budget (s : Situation) (h : evaluate .bill s = .proceed) :
    evaluate .budget s = .proceed ∧ s.reply = .accepted ∧ s.splitAgreed = true := by
  simp [evaluate, proceed_iff, rule] at h ⊢
  exact ⟨h.2.2, h.1.2.2, h.2.1⟩

theorem promises_are_not_cash (s : Situation) (n : Nat) :
    evaluate .budget { s with promised := n } = evaluate .budget s ∧
    evaluate .bill { s with promised := n } = evaluate .bill s := ⟨rfl, rfl⟩

theorem kiss_iff (s : Situation) :
    evaluate .kiss s = .proceed ↔
      s.contact = true ∧ s.reply ≠ .declined ∧ s.mine = .yes ∧ s.hers = .yes := by
  simp [evaluate, proceed_iff, rule, and_assoc]

theorem withdrawal_stops (s : Situation) :
    evaluate .kiss { s with mine := .withdrawn } ≠ .proceed ∧
    evaluate .kiss { s with hers := .withdrawn } ≠ .proceed := by
  simp [kiss_iff]

theorem money_cannot_buy_consent (s : Situation) (income payment : Nat) :
    evaluate .kiss { s with received := income, share := payment } = evaluate .kiss s := rfl

theorem no_repeat (s : Situation) (h : s.reply ≠ .noneYet) :
    evaluate .invite s ≠ .proceed ∧ evaluate .followUp s ≠ .proceed := by
  simp [evaluate, proceed_iff, rule, h]

/-- Отказ относится к текущему знакомству. Подготовка анкеты и личные дела
    не являются продолжением контакта. -/
def contactTopics : List Topic :=
  [.talk, .invite, .listen, .flirt, .bill, .kiss, .followUp, .rejection, .matchGoals, .repair]

theorem refusal_stops (s : Situation) (t : Topic) (ht : t ∈ contactTopics)
    (h : s.reply = .declined ∨ s.contact = false) : evaluate t s = .first := by
  cases t <;> simp [contactTopics] at ht <;>
    rcases h with h | h <;> simp [evaluate, rule, Rule.run, choose, h]

theorem compatible_requires_discussion (s : Situation)
    (h : evaluate .matchGoals s = .proceed) :
    s.ownInterest = true ∧ s.bothWant = true ∧ s.discussed = true ∧ s.compatible = true := by
  simp [evaluate, proceed_iff, rule] at h
  exact ⟨h.1.2.2.1, h.1.2.2.2, h.2⟩

end Book
