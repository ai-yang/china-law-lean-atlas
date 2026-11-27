import Std

/-!
中华人民共和国企业所得税法，2018年第二次修正。输入金额以人民币分计。
乘以整数百分率时保留百分之一分，舍入留给适用的申报规定处理。
本模块假定所得来源、扣除资格、税收协定以及适用优惠已经查明。
-/
namespace ChinaTax.Corporate

/-- 第5条。本年实际弥补额应已核准且不超过可用于弥补的正余额。
保留负数，用于区分本年亏损和零所得。外部汇总不重复计算扣除项目。 -/
def taxableBalance (gross nonTaxable exempt deductible previousLossUsed : Nat) : Int :=
  (gross : Int) - nonTaxable - exempt - deductible - previousLossUsed

structure AnnualBase where
  gross : Nat
  nonTaxable : Nat
  exempt : Nat
  deductible : Nat
  previousLossUsed : Nat
deriving Repr, DecidableEq

inductive BalanceError
  | excludedAmountsExceedGross
  | priorLossExceedsAvailableIncome
deriving Repr, DecidableEq

/-- 核对不征税与免税两栏的合计数，以及本年实际动用的以前年度亏损。 -/
def validatedBalance (b : AnnualBase) : Except BalanceError Int :=
  let beforeLoss := taxableBalance b.gross b.nonTaxable b.exempt b.deductible 0
  if b.nonTaxable + b.exempt > b.gross then .error .excludedAmountsExceedGross
  else if b.previousLossUsed > beforeLoss.toNat then .error .priorLossExceedsAvailableIncome
  else .ok (beforeLoss - b.previousLossUsed)

/-- 第4和28条的法律正文税率。第3条第3款所得及小型微利企业等存在配套减免。 -/
inductive StatutoryRate
  | ordinary
  | nonresidentArt3_3
  | smallProfit
  | highTech
deriving Repr, DecidableEq

def percent : StatutoryRate → Nat
  | .ordinary => 25
  | .nonresidentArt3_3 | .smallProfit => 20
  | .highTech => 15

/-- 金额为百分之一分。优惠改变计税基数时，应先依法调整计税基数。 -/
def ordinaryTax (taxableFen : Nat) : Nat := taxableFen * percent .ordinary

/-- 第22条。参数为非负的已确定计税基数、率和整分减免额、整分抵免额。
只计算当期非负税额。超限抵免的结转取决于其法律依据。 -/
def payableTax (taxableFen : Nat) (rate : StatutoryRate) (reliefFen creditFen : Nat) : Nat :=
  taxableFen * percent rate - 100 * (reliefFen + creditFen)

inductive AnnualResult
  | excludedAmountsExceedGross
  | priorLossExceedsAvailableIncome
  | taxTreatmentUnresolved
  | adjustmentsExceedGrossTax
  | determined (balanceFen : Int) (payableHundredthFen : Nat)
deriving Repr, DecidableEq

/-- 普通年度申报算例。rate 应为已确认适用的正文税率；如另有计税基数优惠、
协定税率、应纳税所得分项处理等尚待核定，可传 none。
同一收入不能同时列作不征税和免税。减免额及抵免额均为本期实际使用数。 -/
def assessAnnual (b : AnnualBase) (rate : Option StatutoryRate)
    (reliefFen creditFen : Nat) : AnnualResult :=
  match validatedBalance b with
  | .error .excludedAmountsExceedGross => .excludedAmountsExceedGross
  | .error .priorLossExceedsAvailableIncome => .priorLossExceedsAvailableIncome
  | .ok balance =>
    match rate with
    | none => .taxTreatmentUnresolved
    | some r =>
      if 100 * (reliefFen + creditFen) > balance.toNat * percent r then
        .adjustmentsExceedGrossTax
      else .determined balance (payableTax balance.toNat r reliefFen creditFen)

/-- 第9条的年度限额。输入经过确认符合公益性捐赠扣除资格的金额及年度利润总额。
限额基数为会计上的年度利润总额；此函数只分配尚未被其他批次占用的完整年度限额，
输出单位均为百分之一分。 -/
def charitySplit (profitFen : Int) (qualifiedFen : Nat) : Nat × Nat :=
  let donated := 100 * qualifiedFen
  let current := min donated (12 * profitFen.toNat)
  (current, donated - current)

/-- 第23条的直接抵免限额。参数为同一适用口径的合格境外实缴额与按本法核定的限额，
返回本年可抵免额、超限额数额（均为分）。以前年度结转额需使用当年抵免后的余额。 -/
def foreignCreditSplit (eligiblePaidFen limitFen : Nat) : Nat × Nat :=
  (min eligiblePaidFen limitFen, eligiblePaidFen - limitFen)

/-- 单一来源年度的结转有效期。donation 使用第9条的三年，loss 使用第18条通常五年，
foreignCredit 使用第23条五年。起始年度本身不属于“以后”年度。 -/
inductive Carry where | donation | loss | foreignCredit deriving Repr, DecidableEq

def inCarryWindow (kind : Carry) (originYear useYear : Nat) : Bool :=
  let horizon := match kind with | .donation => 3 | .loss | .foreignCredit => 5
  decide (originYear < useYear ∧ useYear ≤ originYear + horizon)

theorem taxableBalance_without_deductions (gross : Nat) :
    taxableBalance gross 0 0 0 0 = (gross : Int) := by simp [taxableBalance]

theorem ordinaryTax_eq_quarter_scaled (taxableFen : Nat) :
    4 * ordinaryTax taxableFen = 100 * taxableFen := by
  simp [ordinaryTax, percent]
  omega

theorem charity_conserves_amount (profitFen : Int) (qualifiedFen : Nat) :
    (charitySplit profitFen qualifiedFen).1 + (charitySplit profitFen qualifiedFen).2 =
    100 * qualifiedFen := by
  simp only [charitySplit]
  omega

theorem charity_within_cap (profitFen : Int) (qualifiedFen : Nat) :
    (charitySplit profitFen qualifiedFen).1 ≤ 12 * profitFen.toNat :=
  Nat.min_le_right _ _

theorem foreignCredit_limited (paid limit : Nat) : (foreignCreditSplit paid limit).1 ≤ limit :=
  Nat.min_le_right _ _

theorem foreignCredit_conserves_amount (paid limit : Nat) :
    (foreignCreditSplit paid limit).1 + (foreignCreditSplit paid limit).2 = paid := by
  simp only [foreignCreditSplit]
  omega

private def standardExample : AnnualBase := ⟨100000, 10000, 5000, 60000, 5000⟩

-- 收入1000元－不征税100元－免税50元－扣除600元－实际弥补亏损50元，余额200元。
example : assessAnnual standardExample (some .ordinary) 100 200 =
    .determined 20000 470000 := by decide
example : assessAnnual standardExample none 0 0 = .taxTreatmentUnresolved := by decide
example : assessAnnual standardExample (some .ordinary) 6000 0 =
    .adjustmentsExceedGrossTax := by decide
example : assessAnnual ⟨100, 70, 31, 0, 0⟩ (some .ordinary) 0 0 =
    .excludedAmountsExceedGross := by decide
example : assessAnnual ⟨100, 0, 0, 110, 0⟩ (some .ordinary) 0 0 =
    .determined (-10) 0 := by decide
example : assessAnnual ⟨100, 0, 0, 110, 1⟩ (some .ordinary) 0 0 =
    .priorLossExceedsAvailableIncome := by decide
example : payableTax 1 .ordinary 0 0 = 25 := by decide
example : payableTax 10000 .nonresidentArt3_3 0 0 = 200000 := by decide
example : payableTax 10000 .smallProfit 0 0 = 200000 := by decide
example : payableTax 10000 .highTech 0 0 = 150000 := by decide

/-- 税务总局2023年8月28日发布的A企业算例。已认定小型微利企业资格，
2023年第一季度所得额190万元，外部优惠政策减按25%计入，再按第28条20%税率。
只重放该例的计税环节；金额除以四在这个输入上没有余数。
https://www.chinatax.gov.cn/chinatax/n810356/n3010387/c5211219/content.html -/
theorem taxAuthoritySmallProfitExample :
    payableTax (190000000 / 4) .smallProfit 0 0 = 95000 * 10000 := by decide

example : charitySplit 10000 1200 = (120000, 0) := by decide
example : charitySplit 10000 1201 = (120000, 100) := by decide
example : charitySplit (-100) 1201 = (0, 120100) := by decide
example : charitySplit 1 1 = (12, 88) := by decide
example : foreignCreditSplit 100 80 = (80, 20) := by decide
example : foreignCreditSplit 80 80 = (80, 0) := by decide
example : foreignCreditSplit 50 80 = (50, 0) := by decide
example : inCarryWindow .donation 2022 2025 = true := by decide
example : inCarryWindow .donation 2022 2026 = false := by decide
example : inCarryWindow .loss 2020 2025 = true := by decide
example : inCarryWindow .loss 2020 2026 = false := by decide
example : inCarryWindow .foreignCredit 2020 2020 = false := by decide
example : inCarryWindow .foreignCredit 2020 2025 = true := by decide

end ChinaTax.Corporate
