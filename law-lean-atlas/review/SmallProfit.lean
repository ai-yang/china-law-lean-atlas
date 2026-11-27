import ChinaTax.Corporate

/-!
2026 年企业年度汇算对照。企业为居民企业，行业、人数和资产条件均符合
2023 年第 12 号公告。排除其他优惠、税额调整、抵免及预缴。输入为整元应纳税
所得额，先于小型微利企业基数优惠。为避免舍入，复用原项目以百分之一分为单位的税额。
下列退出区间是用来比较政策效果的假设。
-/
namespace LawReview.SmallProfit
open ChinaTax.Corporate

def annualTax (incomeYuan : Nat) : Nat :=
  if incomeYuan ≤ 3000000 then
    payableTax (incomeYuan * 25) .smallProfit 0 0
  else
    payableTax (incomeYuan * 100) .ordinary 0 0

theorem oneYuanCrossing :
    annualTax 3000000 = 150000 * 10000 ∧
    annualTax 3000001 = 750000 * 10000 + 2500 ∧
    annualTax 3000001 - annualTax 3000000 = 600000 * 10000 + 2500 := by decide

/-- 假设 300 万元至 500 万元之间匀速退出优惠。返回单位为分。 -/
def taperedTaxFen (incomeYuan : Nat) : Nat :=
  5 * min incomeYuan 3000000 +
  55 * min (incomeYuan - 3000000) 2000000 +
  25 * (incomeYuan - 5000000)

/-- 区间之外与现有年度模型的税额一致。 -/
theorem sameOutsideBand (n : Nat) (h : n ≤ 3000000 ∨ 5000000 ≤ n) :
    100 * taperedTaxFen n = annualTax n := by
  rcases h with h | h
  · simp [annualTax, h, taperedTaxFen, Nat.min_eq_left h, Nat.sub_eq_zero_of_le h,
      Nat.sub_eq_zero_of_le (show n ≤ 5000000 by omega), payableTax, percent]
    omega
  · have above : ¬ n ≤ 3000000 := by omega
    simp [annualTax, above, taperedTaxFen, Nat.min_eq_right (show 3000000 ≤ n by omega),
      Nat.min_eq_right (show 2000000 ≤ n - 3000000 by omega), payableTax, percent]
    omega

/-- 整元尺度上，多一元应纳税所得额对应的新增税额上界为 55 分。 -/
theorem boundedIncrement (n : Nat) :
    taperedTaxFen n ≤ taperedTaxFen (n+1) ∧
    taperedTaxFen (n+1) ≤ taperedTaxFen n + 55 := by
  unfold taperedTaxFen
  omega

example : taperedTaxFen 3000001 - taperedTaxFen 3000000 = 55 := by decide
end LawReview.SmallProfit
