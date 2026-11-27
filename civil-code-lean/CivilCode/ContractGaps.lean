import Std

namespace CivilCode.ContractGaps

/-!
第510、511条及其在第602、626条中的适用。输入为已生效买卖合同中某一待确定的条款。
相关条款或交易习惯须经解释后输入其确定结果；二者有争议而事实未明时，应先查明。
本模块对价款数额和支付方式分别求值，单位及标的须保持一致。
-/

inductive Evidence (α : Type) where
  | established (value : α)
  | absent
  | unknown
  deriving DecidableEq, Repr

structure Sources (α : Type) where
  agreement : Evidence α
  supplement : Evidence α
  interpretation : Evidence α
  deriving Repr

inductive Basis where
  | agreed | supplemented | interpreted | statutory
  deriving DecidableEq, Repr

inductive Answer (α : Type) where
  | resolved (basis : Basis) (value : α)
  | outstanding
  deriving DecidableEq, Repr

def fill (s : Sources α) (defaultTerm : Evidence α) : Answer α :=
  match s.agreement with
  | .established x => .resolved .agreed x
  | .unknown => .outstanding
  | .absent => match s.supplement with
    | .established x => .resolved .supplemented x
    | .unknown => .outstanding
    | .absent => match s.interpretation with
      | .established x => .resolved .interpreted x
      | .unknown => .outstanding
      | .absent => match defaultTerm with
        | .established x => .resolved .statutory x
        | _ => .outstanding

/-- 政府定价或指导价适用性由外部查明，输入依法确定的适用金额。
此分支建模第511条第2项的补缺规则；合同价格是否违反强制性定价须另审。 -/
def salePrice (s : Sources Nat) (regulated : Evidence Bool)
    (regulatedFen marketFenAtFormationAndPlace : Evidence Nat) : Answer Nat :=
  fill s (match regulated with
          | .established true => regulatedFen
          | .established false => marketFenAtFormationAndPlace
          | _ => .unknown)

/-- 第626条的支付方式可与价款分别确定。输入的候选方式须已经认定有利于实现合同目的。 -/
def paymentMethod (s : Sources String) (methodServingPurpose : Evidence String) : Answer String :=
  fill s methodServingPurpose

inductive Delivery where
  | specified (term : String)
  | anytimeWithNecessaryPreparation
  deriving DecidableEq, Repr

def deliveryDeadline (s : Sources Delivery) : Answer Delivery :=
  fill s (.established .anytimeWithNecessaryPreparation)

def gaps (α : Type) : Sources α := ⟨.absent, .absent, .absent⟩

theorem agreedFirst (a : α) (supplement interpretation fallback : Evidence α) :
    fill ⟨.established a, supplement, interpretation⟩ fallback = .resolved .agreed a := rfl

theorem cannotSkipUnknownSupplement (i fallback : Evidence α) :
    fill ⟨.absent, .unknown, i⟩ fallback = .outstanding := rfl

theorem regulatedAtLastStep (p : Nat) (market : Evidence Nat) :
    salePrice (gaps Nat) (.established true) (.established p) market = .resolved .statutory p := rfl

example : salePrice (gaps Nat) (.established false) .absent (.established 8500) =
    .resolved .statutory 8500 := by decide
example : salePrice ⟨.absent, .established 7000, .unknown⟩ (.established false)
    .absent (.established 8500) = .resolved .supplemented 7000 := by decide
example : salePrice (gaps Nat) .unknown .absent (.established 8500) = .outstanding := rfl
example : paymentMethod (gaps String) (.established "分批转账") =
    .resolved .statutory "分批转账" := rfl
example : deliveryDeadline (gaps Delivery) = .resolved .statutory .anytimeWithNecessaryPreparation := rfl

end CivilCode.ContractGaps
