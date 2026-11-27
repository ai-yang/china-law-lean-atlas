import Std

/-!
第五百八十六、五百八十七条（定金）。输入为以定金担保债权的约定下，
主合同标的额和实际交付的金额。假定合同有效、定金性质已明确、当事人主张定金条款。
为覆盖标的额不能被五整除的情况，
输入单位为分，输出单位为五分之一分；模型不自行引入结算舍入规则。
-/
namespace CivilCode.Deposit

/-- 实际交付的款项中产生定金效力的金额（五分之一分）。 -/
def effectiveFifths (priceFen paidFen : Nat) : Nat :=
  min (5 * paidFen) priceFen

/-- 超过法定上限的部分不产生定金效力；其返还等问题另行判断。 -/
def excessFifths (priceFen paidFen : Nat) : Nat :=
  5 * paidFen - effectiveFifths priceFen paidFen

theorem cap (price paid : Nat) : effectiveFifths price paid ≤ price :=
  Nat.min_le_right ..

theorem withinCap (price paid : Nat) (h : 5 * paid ≤ price) :
    effectiveFifths price paid = 5 * paid :=
  Nat.min_eq_left h

theorem noFurtherIncrease (price paid₁ paid₂ : Nat)
    (h₁ : price ≤ 5 * paid₁) (h₂ : price ≤ 5 * paid₂) :
    effectiveFifths price paid₁ = effectiveFifths price paid₂ := by
  simp [effectiveFifths, Nat.min_eq_right h₁, Nat.min_eq_right h₂]

theorem accountsForAllPaid (price paid : Nat) :
    effectiveFifths price paid + excessFifths price paid = 5 * paid := by
  have h : effectiveFifths price paid ≤ 5 * paid := Nat.min_le_left ..
  unfold excessFifths
  omega

/-- 违约归责、合同目的落空及因果关系是输入事实，须在模型外认定。双方均有根本违约、已接受部分履行及免责情形归入 otherOrUnresolved。 -/
inductive Performance where
  | performed
  | payerBreachDefeatsPurpose
  | recipientBreachDefeatsPurpose
  | otherOrUnresolved
  deriving DecidableEq, Repr

/-- 仅列定金条款的效果，金额均以五分之一分计。 -/
inductive Effect where
  | noDepositDelivered
  | creditOrRecover (amount : Nat)
  | cannotRecoverDeposit (amount : Nat)
  | returnDouble (amount : Nat)
  | needsAssessment
  deriving DecidableEq, Repr

def outcome (price paid : Nat) (facts : Performance) : Effect :=
  if paid = 0 then .noDepositDelivered
  else
    let amount := effectiveFifths price paid
    match facts with
    | .performed => .creditOrRecover amount
    | .payerBreachDefeatsPurpose => .cannotRecoverDeposit amount
    | .recipientBreachDefeatsPurpose => .returnDouble (2 * amount)
    | .otherOrUnresolved => .needsAssessment

theorem doubleReturnAtCap (price paid : Nat) (delivered : paid ≠ 0)
    (reachesCap : price ≤ 5 * paid) :
    outcome price paid .recipientBreachDefeatsPurpose = .returnDouble (2 * price) := by
  simp [outcome, delivered, effectiveFifths, Nat.min_eq_right reachesCap]

-- 主合同100元，实付30元，其中20元有定金效力；双倍返还项为40元。
example : outcome 10000 3000 .recipientBreachDefeatsPurpose = .returnDouble 20000 := by decide
example : excessFifths 10000 3000 = 5000 := by decide
example : outcome 10000 0 .performed = .noDepositDelivered := by decide
example : outcome 10000 3000 .otherOrUnresolved = .needsAssessment := by decide
example : outcome 10000 1500 .performed = .creditOrRecover 7500 := by decide
-- 一分标的额的20%仍可精确表示。
example : effectiveFifths 1 1 = 1 := by decide

/-- 从零起逐分枚举，在固定标的额下，找出首个不能将全额作为定金的实付额。 -/
def firstExcess (price maxPaid : Nat) : Option Nat :=
  (List.range (maxPaid + 1)).find? (fun paid => effectiveFifths price paid < 5 * paid)

-- 标的额100分。实付20分恰好达上限，21分是首个反例。
example : firstExcess 100 50 = some 21 := by decide

/-- 广饶法院门窗安装案（2025-05-19）。法院认定合同价58,000元、实付30,000元，
收方失联且未安装。验证定金有效部分、双倍返还及超额的金额。
法院另认定超额部分作为预付款返还，此个案认定没有写入通用定金模型。
https://www.sdcourt.gov.cn/dygrfy/369571/759377/39664836/index.html -/
theorem guangraoWindowCase :
    effectiveFifths 5800000 3000000 = 11600 * 500 ∧
    outcome 5800000 3000000 .recipientBreachDefeatsPurpose = .returnDouble (23200 * 500) ∧
    excessFifths 5800000 3000000 = 18400 * 500 := by decide

end CivilCode.Deposit
