import ChinaTax.Corporate

/-!
《企业所得税法》第九条、实施条例第五十三条、财税〔2018〕15号第二至四项。
考察适用一般 12% 限额的一笔合格公益性捐赠。无其他批次占用限额，
捐赠年度起各年的会计利润均已核定。正数表示盈利，负数表示亏损。
利润、捐赠的输入单位为分，扣除额输出保留至百分之一分。
列表从捐赠当年开始，依次列出各纳税年度，包含中间的零利润年度。
-/
namespace Review.Corporate
open ChinaTax.Corporate

private def annualCapacity (profitFen : Int) : Nat := 12 * profitFen.toNat

/-- 每年将仍待扣除的余额用该年的可用限额抵扣，下年继续处理其余部分。 -/
private def remainingAfter (unclaimed : Nat) : List Int → Nat
  | [] => unclaimed
  | profit :: rest => remainingAfter (unclaimed - annualCapacity profit) rest

theorem remainingAfter_eq_totalCapacity (unclaimed : Nat) (profits : List Int) :
    remainingAfter unclaimed profits =
      unclaimed - (profits.map annualCapacity).sum := by
  induction profits generalizing unclaimed with
  | nil => simp [remainingAfter]
  | cons head tail ih => simp [remainingAfter, ih, Nat.sub_sub]

/-- horizon 只计捐赠年度以后的年数，发生当年另计。 -/
def deductible (horizon donatedFen : Nat) (profits : List Int) : Nat :=
  let donated := 100 * donatedFen
  donated - remainingAfter donated (profits.take (horizon + 1))

theorem firstYearAgrees (donatedFen : Nat) (profitFen : Int) :
    deductible 3 donatedFen [profitFen] = (charitySplit profitFen donatedFen).1 := by
  simp [deductible, remainingAfter, annualCapacity, charitySplit]
  omega

theorem threeYearWindowAgrees (origin offset : Nat) :
    (offset = 0 ∨ inCarryWindow .donation origin (origin + offset) = true) ↔
      offset < 4 := by
  simp [inCarryWindow]
  omega

-- 两组分别代表 2021—2025 年。2021 年均捐赠 12,000 元，
-- 五年会计利润总额均为 100,000 元，盈利年度分别为 2024 年和 2025 年。
private def profitIn2024 : List Int := [0, 0, 0, 10000000, 0]
private def profitIn2025 : List Int := [0, 0, 0, 0, 10000000]
private def donatedFen : Nat := 1200000

theorem sameProfitsDifferentDeduction :
    profitIn2024.sum = profitIn2025.sum ∧
    deductible 3 donatedFen profitIn2024 = 120000000 ∧
    deductible 3 donatedFen profitIn2025 = 0 := by decide

-- 两个方案均适用 12% 年度限额，此处仅将结转期限延长一年。
theorem fourYearProposal :
    deductible 4 donatedFen profitIn2024 = 120000000 ∧
    deductible 4 donatedFen profitIn2025 = 120000000 := by decide

end Review.Corporate
