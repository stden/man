import Book.Proofs

namespace Book

def guide : String := String.intercalate "\n\n" [
  "# Калькуляторы",
  "Команды запускаются в каталоге книги с Lean 4.30.0 после команды `lake build`. Командная строка может сохранять историю. Используй вымышленные суммы. Вводи их целыми числами в одной валюте, часы — целыми положительными числами. Заработок за час выводится с отсечением дробной части. При проверке цены округления нет.",
  "**Цена заказа.** Введи предложенную цену, расходы, часы и минимальную ставку. Чтобы получить минимальную цену, умножь число часов на ставку и прибавь расходы.",
  "`lake env lean --run Book.lean quote 6000 1200 8 600`",
  "**Фактический заработок.** Введи полученную сумму, расходы и затраченное время. Из поступлений вычитаются расходы, затем результат делится на часы.",
  "`lake env lean --run Book.lean earned 6000 1200 12`",
  "**Бюджет встречи.** Введи полученные деньги, расходы по работе, обязательные платежи, сбережения, лимит и свою долю расходов на встречу. Остаток равен полученной сумме за вычетом рабочих расходов, обязательных платежей и сбережений. Лимит и стоимость встречи нужны только для сравнения. Обещанные поступления не учитывай.",
  "`lake env lean --run Book.lean budget 30000 2000 18000 5000 1000 800`",
  "**Разбор ситуации.** Укажи номер главы и ответы на три вопроса по порядку. Единица означает «да», ноль — «нет» или «не знаю». Например, в главе 16 последний ноль означает, что ясного согласия на поцелуй нет.",
  "`lake env lean --run Book.lean check 16 1 1 0`"
]

/-- Денежные расчёты используют целые числа. Убыток сохраняет знак. -/
def net (amount costs : Nat) : Int := (amount : Int) - costs

def minPrice (costs hours rate : Nat) := costs + hours * rate

def hourly (amount costs hours : Nat) : Option Int :=
  if hours = 0 then none else some ((net amount costs).tdiv (hours : Int))

def balance (s : Situation) := net s.received s.reserved

theorem quote_threshold (s : Situation) (ht : s.terms = true)
    (hh : s.hours > 0) (hr : s.rate > 0) :
    evaluate .quote s = .proceed ↔ s.price ≥ minPrice s.costs s.hours s.rate := by
  simp [quote_iff, minPrice, ht, hh, hr, ge_iff_le]

theorem hourly_defined (amount costs hours : Nat) :
    hourly amount costs hours = none ↔ hours = 0 := by
  simp [hourly]

theorem spending_safe (s : Situation) (ok : evaluate .budget s = .proceed) :
    (s.share : Int) ≤ balance s := by
  rw [budget_iff] at ok
  unfold balance net
  omega

theorem cash_only (s : Situation) (n : Nat) :
    balance { s with promised := n } = balance s := rfl

def checkAnswers (chapter : Nat) (a b c : Bool) : Option String := do
  guard (chapter > 0)
  let ch ← book.chapters[chapter - 1]?
  let r := rule ch.topic
  return ch.title ++ "\n" ++ r.advice (choose a b c)

def answer : Nat → Option Bool
  | 0 => some false
  | 1 => some true
  | _ => none

def calculate (command : String) (values : List Nat) : Option String := do
  match command, values with
  | "quote", [price, costs, hours, rate] =>
    guard (hours > 0 && rate > 0)
    let target := minPrice costs hours rate
    let gap := target - price
    let msg := if gap > 0 then s!"До минимума не хватает {gap}."
               else "Цена покрывает расходы и минимальную ставку."
    return s!"Минимальная цена — {target}. {msg}"
  | "earned", [amount, costs, hours] =>
    let perHour ← hourly amount costs hours
    return s!"После расходов — {net amount costs}. За час — {perHour}."
  | "budget", [received, costs, bills, savings, limit, share] =>
    let s : Situation := { received, costs, bills, savings, limit, share }
    return s!"Остаток до встречи — {balance s}. " ++ recommend .budget s
  | "check", [chapter, a, b, c] =>
    checkAnswers chapter (← answer a) (← answer b) (← answer c)
  | _, _ => none

end Book
