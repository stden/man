import Book.Calculators

open Book
namespace Tests

-- Калькуляторы и обработка некорректного ввода
#guard minPrice 1200 8 600 == 6000
#guard hourly 6000 1200 8 == some 600
#guard hourly 6000 1200 12 == some 400
#guard hourly 100 200 3 == some (-33)
#guard hourly 6000 1200 0 == none
#guard balance { received := 100, bills := 120, promised := 9999 } == -20
#guard calculate "earned" [6000, 1200, 12] == some "После расходов — 4800. За час — 400."
#guard calculate "earned" [100, 0, 0] == none
#guard calculate "quote" [5999, 1200, 8, 600] == some "Минимальная цена — 6000. До минимума не хватает 1."
#guard calculate "quote" [6000, 1200, 0, 600] == none
#guard calculate "quote" [6000, 1200, 8, 0] == none
#guard calculate "budget" [30000, 2000, 18000, 5000, 1000, 800] ==
  some ("Остаток до встречи — 5000. " ++ (rule .budget).action)
#guard calculate "check" [16, 1, 1, 0] ==
  some ("Можно тебя поцеловать?\n" ++ (rule .kiss).third.advice)
#guard calculate "check" [16, 1, 1, 2] == none
#guard calculate "check" [0, 1, 1, 1] == none
#guard calculate "check" [21, 1, 1, 1] == none
#guard calculate "check" [20, 1, 1, 1] != none
#guard calculate "budget" [500] == none
#guard choose false false false == .first
#guard choose true false false == .second

end Tests
