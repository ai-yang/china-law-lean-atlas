import ChinaTax.Personal
import ChinaTax.Vat

/-!
从 china-tax-lean 目录运行：
./scripts/lake.sh env lean ../law-lean-atlas/review/TaxThresholds.lean

以下金额输入为人民币分；名含 Tax100、Net100 的结果单位为百分之一分。
所有反例都针对已列出的规则与假设，包括优惠有效期和适用资格。

对应的税务总局法规库底本：
* 个人所得税法 https://fgk.chinatax.gov.cn/zcfgk/c100009/c5193028/content.html
* 全年一次性奖金公告及税率表 https://fgk.chinatax.gov.cn/zcfgk/c102416/c5211524/content.html
* 增值税法 https://fgk.chinatax.gov.cn/zcfgk/c100009/c5237365/content.html
* 增值税优惠衔接公告 https://fgk.chinatax.gov.cn/zcfgk/c102416/c5247434/content.html
-/
namespace LawReview.TaxThresholds

open ChinaTax

/-- 2023年第30号公告第一条及其附件。比较年度奖金与月档上界的12倍，
避免先除以12并舍入。返回税率百分数与速算扣除数（元）。 -/
def bonusBracket (bonusFen : Nat) : Nat × Nat :=
  if bonusFen ≤ 12 * 3000 * 100 then (3, 0)
  else if bonusFen ≤ 12 * 12000 * 100 then (10, 210)
  else if bonusFen ≤ 12 * 25000 * 100 then (20, 1410)
  else if bonusFen ≤ 12 * 35000 * 100 then (25, 2660)
  else if bonusFen ≤ 12 * 55000 * 100 then (30, 4410)
  else if bonusFen ≤ 12 * 80000 * 100 then (35, 7160)
  else (45, 15160)

def bonusTax100 (bonusFen : Nat) : Nat :=
  let (rate, quickDeductionYuan) := bonusBracket bonusFen
  bonusFen * rate - quickDeductionYuan * 10000

def bonusNet100 (bonusFen : Nat) : Nat := bonusFen * 100 - bonusTax100 bonusFen

/-- 六个档位上界各增加1元，逐一验证单独计税后的奖金下降。 -/
theorem allSixBonusBoundaries :
    [36000, 144000, 300000, 420000, 660000, 960000].all
      (fun capYuan => decide
        (bonusNet100 ((capYuan + 1) * 100) < bonusNet100 (capYuan * 100))) = true := by
  decide

/-- 公告第二条另准并入。其余综合所得的应纳税所得额固定为20万元，
其余抵免、减免为零。比较两种合法算法扣除原有全年综合所得税后的增量。 -/
def addedTax100 (baseFen bonusFen : Nat) : Nat :=
  min (bonusTax100 bonusFen)
    (Personal.annualTax100 (baseFen + bonusFen) - Personal.annualTax100 baseFen)

theorem combinedOptionCounterexample :
    addedTax100 20000000 3600000 = 10800000 ∧
    addedTax100 20000000 3600100 = 33901000 ∧
    (3600000 * 100 - addedTax100 20000000 3600000) -
      (3600100 * 100 - addedTax100 20000000 3600100) = 23091000 := by decide

/-- 若草案把奖金单列后按年度边际税档累进计算，该边界新增税额为0.10元。 -/
theorem marginalBonusDraftAtFirstBoundary :
    Personal.annualTax100 3600000 = 10800000 ∧
    Personal.annualTax100 3600100 = 10801000 := by decide

/-- 第6条第一款第四项。即使按含本数理解两个区间，4000元的固定扣除与
比例扣除恰好相等。对于其他可另行扣除的项目，本式只比较法定费用扣除。 -/
theorem rentalBoundaryAgrees :
    (400000 - 80000) * 100 = 400000 * 80 ∧
    Personal.rentalBase100 400000 = 32000000 := by decide

/-- 增值税法第23条，2026年第10号公告第一条及第三条（三）6。
场景限定简易计税、2026–2027年适用1%减征且只有普通应税货物销售，
未适用其他免减且未放弃优惠，不含附加税费。按该1%征收率，结果以百分之一分计。 -/
def smallGoodsTax100 (salesFen thresholdFen : Nat) : Nat :=
  match Vat.smallThreshold salesFen thresholdFen with
  | .exemptBelow => 0
  | .fullSalesBase base => base * 1

def threeMonthlyTax100 (first second third : Nat) : Nat :=
  smallGoodsTax100 first 10000000 + smallGoodsTax100 second 10000000 +
    smallGoodsTax100 third 10000000

def quarterlyTax100 (first second third : Nat) : Nat :=
  smallGoodsTax100 (first + second + third) 30000000

/-- 两组假设交易的实际所属月份已固定，季度销售总额均为27万元。
逐月销售额分别为9/9/9万元与6/9/12万元。按月总税额分别0元、1200元，按季均为0。 -/
theorem seasonalityCounterexample :
    9000000 + 9000000 + 9000000 = 6000000 + 9000000 + 12000000 ∧
    threeMonthlyTax100 9000000 9000000 9000000 = 0 ∧
    threeMonthlyTax100 6000000 9000000 12000000 = 12000000 ∧
    quarterlyTax100 9000000 9000000 9000000 = 0 ∧
    quarterlyTax100 6000000 9000000 12000000 = 0 := by decide

/-- 另取11/11/9万元，按月2200元，按季3100元。统一观察期会同时影响
不同方向的样本，不能从单个反例推断财政影响。 -/
theorem quarterlyCanAlsoBeHigher :
    threeMonthlyTax100 11000000 11000000 9000000 = 22000000 ∧
    quarterlyTax100 11000000 11000000 9000000 = 31000000 := by decide

end LawReview.TaxThresholds
