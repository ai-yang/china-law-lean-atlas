import Std

namespace LawRelations

inductive Cmp where
  | lt | le | eq | ge | gt
  deriving DecidableEq, Repr

def Cmp.test (op : Cmp) (x k : Nat) : Bool :=
  match op with
  | .lt => decide (x < k)
  | .le => decide (x ≤ k)
  | .eq => decide (x = k)
  | .ge => decide (k ≤ x)
  | .gt => decide (k < x)

inductive Expr where
  | always
  | atom (key : String)
  | cmp (key : String) (op : Cmp) (threshold : Nat)
  | neg (a : Expr)
  | conj (a b : Expr)
  | disj (a b : Expr)
  deriving Repr, DecidableEq

/-- A partial assignment. Boolean and natural-valued facts have distinct types. -/
structure Facts where
  bools : List (String × Bool) := []
  numbers : List (String × Nat) := []
  deriving Repr

def and3 : Option Bool → Option Bool → Option Bool
  | some false, _ | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def or3 : Option Bool → Option Bool → Option Bool
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def Expr.eval (f : Facts) : Expr → Option Bool
  | .always => some true
  | .atom key => f.bools.lookup key
  | .cmp key op k => (f.numbers.lookup key).map (op.test · k)
  | .neg a => (a.eval f).map (!·)
  | .conj a b => and3 (a.eval f) (b.eval f)
  | .disj a b => or3 (a.eval f) (b.eval f)

/-- Largest observed cut at or below x, or zero. -/
def representative (x : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => max (if a ≤ x then a else 0) (representative x as)

theorem representative_le (x : Nat) (cuts : List Nat) : representative x cuts ≤ x := by
  induction cuts with
  | nil => simp [representative]
  | cons a as ih => simp only [representative, Nat.max_le]; split <;> omega

theorem representative_is_candidate (x : Nat) (cuts : List Nat) :
    representative x cuts = 0 ∨ representative x cuts ∈ cuts := by
  induction cuts with
  | nil => simp [representative]
  | cons a as ih =>
    simp only [representative, List.mem_cons]
    split <;> rename_i ha
    · rcases Nat.le_total a (representative x as) with h | h
      · rw [Nat.max_eq_right h]; exact ih.imp id Or.inr
      · rw [Nat.max_eq_left h]; simp
    · rw [Nat.zero_max]; exact ih.imp id Or.inr

theorem cut_le_representative (x k : Nat) (cuts : List Nat) (hk : k ∈ cuts) (h : k ≤ x) :
    k ≤ representative x cuts := by
  induction cuts with
  | nil => simp at hk
  | cons a as ih =>
    rcases List.mem_cons.mp hk with he | hm
    · subst a; simpa only [representative, if_pos h] using Nat.le_max_left k (representative x as)
    · exact Nat.le_trans (ih hm) (Nat.le_max_right _ _)

/-- Considering 0 and each k and k+1 preserves all five comparisons over the entire
    natural domain, including numbers arbitrarily far above the largest threshold. -/
theorem representative_comparison (op : Cmp) (x k : Nat) (cuts : List Nat)
    (hk : k ∈ cuts) (hs : k + 1 ∈ cuts) :
    op.test (representative x cuts) k = op.test x k := by
  have u := representative_le x cuts
  have a := cut_le_representative x k cuts hk
  have b := cut_le_representative x (k+1) cuts hs
  cases op <;> simp only [Cmp.test] <;> apply decide_eq_decide.mpr <;> omega

def Expr.bools : Expr → List String
  | .atom k => [k]
  | .neg a => a.bools
  | .conj a b | .disj a b => a.bools ++ b.bools
  | _ => []

def Expr.thresholds : Expr → List (String × Nat)
  | .cmp k _ t => [(k,t)]
  | .neg a => a.thresholds
  | .conj a b | .disj a b => a.thresholds ++ b.thresholds
  | _ => []

inductive Var where
  | bool (name : String)
  | num (name : String) (points : List Nat)

def cutsFor (ts : List (String × Nat)) (k : String) : List Nat :=
  (ts.filter (fun t => t.1 == k)).flatMap (fun t => [t.2, t.2+1])

def uniqueCuts : List Nat → List Nat
  | [] => []
  | n :: ns => if n ∈ ns then uniqueCuts ns else n :: uniqueCuts ns

@[simp] theorem mem_uniqueCuts (n : Nat) (ns : List Nat) : n ∈ uniqueCuts ns ↔ n ∈ ns := by
  induction ns with
  | nil => simp [uniqueCuts]
  | cons a as ih =>
    simp only [uniqueCuts]
    split <;> rename_i h
    · rw [ih]; simp only [List.mem_cons]; constructor
      · exact Or.inr
      · rintro (rfl | hm) <;> assumption
    · simp [ih]

def candidates (ts : List (String × Nat)) (k : String) : List Nat :=
  (uniqueCuts (0 :: cutsFor ts k)).mergeSort

def Expr.variables (e : Expr) : List Var :=
  let ts := e.thresholds
  e.bools.eraseDups.map Var.bool ++ (ts.map Prod.fst).eraseDups.map fun k =>
    Var.num k (candidates ts k)

def Var.branches (v : Var) (f : Facts) : List Facts :=
  match v with
  | .bool k => [false, true].map fun b => {f with bools := (k,b) :: f.bools}
  | .num k ns => ns.map fun n => {f with numbers := (k,n) :: f.numbers}

inductive Result where
  | sat (witness : Facts)
  | unsat
  | unknown
  deriving Repr

/-- DFS on a stack, visiting at most fuel partial assignments. Decisive false branches
    are pruned; decisive true branches supply their own replayable partial witness. -/
def search (e : Expr) : Nat → List (List Var × Facts) → Result
  | _, [] => .unsat
  | 0, _ :: _ => .unknown
  | fuel+1, (vars, facts) :: rest =>
    match e.eval facts with
    | some true => .sat facts
    | some false => search e fuel rest
    | none =>
      match vars with
      | [] => .unknown  -- only possible with a malformed externally supplied search stack
      | v :: vs => search e fuel ((v.branches facts).map (fun f => (vs, f)) ++ rest)

theorem sat_replays (e : Expr) (fuel : Nat) (stack : List (List Var × Facts))
    (witness : Facts) (h : search e fuel stack = .sat witness) : e.eval witness = some true := by
  induction fuel generalizing stack with
  | zero => cases stack <;> simp [search] at h
  | succ n ih =>
    cases stack with
    | nil => simp [search] at h
    | cons head rest =>
      rcases head with ⟨vars, facts⟩
      cases hv : e.eval facts with
      | some b =>
        cases b with
        | false => exact ih _ (by simpa [search, hv] using h)
        | true => simp [search, hv] at h; simpa [←h] using hv
      | none =>
        cases vars with
        | nil => simp [search, hv] at h
        | cons v vs => exact ih _ (by simpa [search, hv] using h)

def solve (e : Expr) (fuel : Nat := 20000) : Result := search e fuel [(e.variables, {})]

end LawRelations
