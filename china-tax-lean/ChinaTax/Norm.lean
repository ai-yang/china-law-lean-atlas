import Std

namespace ChinaTax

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

def Truth.label : Truth → String
  | .yes => "满足"
  | .no => "不满足"
  | .unknown => "待查"

/-- 所有输入针对同一主体、同一交易或所得、同一纳税期间。 -/
structure Facts where
  asserted : List String := []
  denied : List String := []
  deriving Inhabited

inductive Condition where
  | always
  | fact (name : String)
  | neg (e : Condition)
  | both (a b : Condition)
  | either (a b : Condition)
  deriving Repr, Inhabited

def Condition.eval (f : Facts) : Condition → Truth
  | .always => .yes
  | .fact k =>
    if f.asserted.contains k then .yes else if f.denied.contains k then .no else .unknown
  | .neg e => (e.eval f).neg
  | .both a b => (a.eval f).conj (b.eval f)
  | .either a b => (a.eval f).disj (b.eval f)

def Condition.keys : Condition → List String
  | .always => []
  | .fact k => [k]
  | .neg e => e.keys
  | .both a b | .either a b => a.keys ++ b.keys

def Condition.missing (f : Facts) : Condition → List String
  | .always => []
  | .fact k => if (Condition.fact k).eval f == .unknown then [k] else []
  | .neg e => e.missing f
  | .both a b =>
    if (Condition.both a b).eval f == .unknown then a.missing f ++ b.missing f else []
  | .either a b =>
    if (Condition.either a b).eval f == .unknown then a.missing f ++ b.missing f else []

def Condition.display : Condition → String
  | .always => "一般说明"
  | .fact k => k
  | .neg e => "非（" ++ e.display ++ "）"
  | .both a b => "（" ++ a.display ++ " 且 " ++ b.display ++ "）"
  | .either a b => "（" ++ a.display ++ " 或 " ++ b.display ++ "）"

structure Rule where
  condition : Condition
  kind : String
  effect : String
  deriving Inhabited

structure Article where
  number : Nat
  text : String
  rules : Array Rule
  deriving Inhabited

theorem exceptionPending (f : Facts) (ordinary ex : Condition)
    (h : ordinary.eval f = .yes) (u : ex.eval f = .unknown) :
    (Condition.both ordinary (.neg ex)).eval f = .unknown := by
  simp [Condition.eval, h, u, Truth.neg, Truth.conj]

end ChinaTax
