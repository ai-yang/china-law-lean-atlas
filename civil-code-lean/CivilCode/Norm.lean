import Std

namespace CivilCode.Norm

/-- Literal evidence refers to the parties, transaction and time of one case. -/
structure Facts where
  asserted : List String := []
  denied : List String := []
  quantities : List (String × Nat) := []
  deriving Inhabited

def Facts.consistent (f : Facts) : Bool :=
  !(f.asserted.any f.denied.contains) && (f.quantities.map Prod.fst).eraseDups.length == f.quantities.length

inductive Truth where
  | yes | no | unknown
  deriving Repr, DecidableEq, Inhabited

def Truth.neg : Truth → Truth
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

def Truth.conj : Truth → Truth → Truth
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def Truth.disj : Truth → Truth → Truth
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

inductive Comparison where
  | lt | le | eq | ge | gt
  deriving Repr, DecidableEq

def Comparison.test (op : Comparison) (n k : Nat) : Bool :=
  match op with
  | .lt => n < k
  | .le => n ≤ k
  | .eq => n == k
  | .ge => n ≥ k
  | .gt => n > k

inductive Condition where
  | always
  | fact (name : String)
  | compare (name : String) (op : Comparison) (value : Nat)
  | neg (e : Condition)
  | both (a b : Condition)
  | either (a b : Condition)
  deriving Repr, Inhabited

def Condition.eval (f : Facts) : Condition → Truth
  | .always => .yes
  | .fact name =>
      if f.asserted.contains name then .yes
      else if f.denied.contains name then .no else .unknown
  | .compare name op k =>
      match f.quantities.lookup name with
      | none => .unknown
      | some v => if op.test v k then .yes else .no
  | .neg e => (e.eval f).neg
  | .both a b => (a.eval f).conj (b.eval f)
  | .either a b => (a.eval f).disj (b.eval f)

inductive Kind where
  | duty | right | forbid | valid | invalid | power | liability | definition
  | principle | procedure | status | priority | exception
  deriving Repr, DecidableEq, Inhabited

structure Rule where
  paragraph : Nat
  «when» : Condition
  kind : Kind
  effect : String
  deriving Repr, Inhabited

def Rule.applies (r : Rule) (f : Facts) := r.when.eval f

/-- Unknown exceptions must never be treated as evidence of their absence. -/
theorem unknownException (f : Facts) (ordinary ex : Condition) (h : ordinary.eval f = .yes)
    (u : ex.eval f = .unknown) : (Condition.both ordinary (.neg ex)).eval f = .unknown := by
  simp [Condition.eval, h, u, Truth.neg, Truth.conj]

theorem knownException (f : Facts) (ordinary ex : Condition) (h : ex.eval f = .yes) :
    (Condition.both ordinary (.neg ex)).eval f = .no := by
  cases he : ordinary.eval f <;> simp [Condition.eval, he, h, Truth.neg, Truth.conj]

theorem eitherSource (f : Facts) (a b : Condition) (h : a.eval f = .yes) :
    (Condition.either a b).eval f = .yes := by simp [Condition.eval, h, Truth.disj]

def Condition.display : Condition → String
  | .always => "恒定"
  | .fact k => k
  | .compare k op v =>
    let sign := match op with
      | .lt => "<" | .le => "≤" | .eq => "=" | .ge => "≥" | .gt => ">"
    s!"{k}{sign}{v}"
  | .neg x => "非（" ++ x.display ++ "）"
  | .both x y => "（" ++ x.display ++ " 且 " ++ y.display ++ "）"
  | .either x y => "（" ++ x.display ++ " 或 " ++ y.display ++ "）"

def Kind.label : Kind → String
  | .duty => "义务" | .right => "权利" | .forbid => "禁止" | .valid => "生效或有效"
  | .invalid => "无效" | .power => "权限" | .liability => "责任" | .definition => "定义"
  | .principle => "原则" | .procedure => "程序" | .status => "状态" | .priority => "顺位"
  | .exception => "例外"

def Truth.label : Truth → String
  | .yes => "满足" | .no => "不满足" | .unknown => "待认定"

end CivilCode.Norm
