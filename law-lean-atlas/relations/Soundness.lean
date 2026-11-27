import Relations

namespace LawRelations

structure World where
  boolean : String → Bool
  number : String → Nat

def Expr.holds (w : World) : Expr → Bool
  | .always => true
  | .atom k => w.boolean k
  | .cmp k op t => op.test (w.number k) t
  | .neg a => !(a.holds w)
  | .conj a b => a.holds w && b.holds w
  | .disj a b => a.holds w || b.holds w

/-- The valuation extends every locally assigned fact in the search node. -/
def Compatible (f : Facts) (w : World) : Prop :=
  (∀ k b, f.bools.lookup k = some b → w.boolean k = b) ∧
  (∀ k n, f.numbers.lookup k = some n → w.number k = n)

private def consistent3 (p : Option Bool) (v : Bool) : Prop := ∀ b, p = some b → v = b

private theorem and3_consistent (a b : Option Bool) (x y : Bool)
    (ha : consistent3 a x) (hb : consistent3 b y) : consistent3 (and3 a b) (x && y) := by
  cases a with
  | none => cases b with
    | none => simp [consistent3, and3]
    | some b => cases b <;> simp_all [consistent3, and3]
  | some a => cases a <;> cases b with
    | none => simp_all [consistent3, and3]
    | some b => cases b <;> simp_all [consistent3, and3]

private theorem or3_consistent (a b : Option Bool) (x y : Bool)
    (ha : consistent3 a x) (hb : consistent3 b y) : consistent3 (or3 a b) (x || y) := by
  cases a with
  | none => cases b with
    | none => simp [consistent3, or3]
    | some b => cases b <;> simp_all [consistent3, or3]
  | some a => cases a <;> cases b with
    | none => simp_all [consistent3, or3]
    | some b => cases b <;> simp_all [consistent3, or3]

theorem partial_agrees (e : Expr) (f : Facts) (w : World) (h : Compatible f w) :
    ∀ v, e.eval f = some v → e.holds w = v := by
  induction e with
  | always => simp [Expr.eval, Expr.holds]
  | atom k => exact h.1 k
  | cmp k op t =>
    cases hv : f.numbers.lookup k with
    | none => simp [Expr.eval, hv]
    | some n => simp [Expr.eval, hv, Expr.holds, h.2 k n hv]
  | neg a ih =>
    cases hv : a.eval f with
    | none => simp [Expr.eval, hv]
    | some b => cases b <;> simp [Expr.eval, hv, Expr.holds, ih _ hv]
  | conj a b ia ib => exact and3_consistent _ _ _ _ ia ib
  | disj a b ia ib => exact or3_consistent _ _ _ _ ia ib

def compressed (w : World) (ts : List (String × Nat)) : World :=
  ⟨w.boolean, fun k => representative (w.number k) (cutsFor ts k)⟩

theorem compressed_equivalent (e : Expr) (w : World) (ts : List (String × Nat))
    (h : ∀ t ∈ e.thresholds, t ∈ ts) : e.holds (compressed w ts) = e.holds w := by
  induction e with
  | always | atom => rfl
  | cmp k op t =>
    have hm := h (k,t) (by simp [Expr.thresholds])
    have haf : (k,t) ∈ ts.filter (fun x => x.1 == k) := by simp [hm]
    apply representative_comparison
    · exact List.mem_flatMap.mpr ⟨(k,t), haf, by simp⟩
    · exact List.mem_flatMap.mpr ⟨(k,t), haf, by simp⟩
  | neg a ih => simp [Expr.holds, ih h]
  | conj a b ia ib | disj a b ia ib =>
    have ha := ia (fun t ht => h t (by simp [Expr.thresholds, ht]))
    have hb := ib (fun t ht => h t (by simp [Expr.thresholds, ht]))
    simp [Expr.holds, ha, hb]

def Var.allowed (w : World) : Var → Prop
  | .bool _ => True
  | .num k ns => w.number k ∈ ns

private theorem allowed_root (e : Expr) (w : World) :
    ∀ v ∈ e.variables, v.allowed (compressed w e.thresholds) := by
  intro v hv
  simp only [Expr.variables, List.mem_append, List.mem_map] at hv
  rcases hv with ⟨k, _, rfl⟩ | ⟨k, _, rfl⟩
  · trivial
  · simp only [Var.allowed, compressed, candidates, List.mem_mergeSort, mem_uniqueCuts, List.mem_cons]
    exact representative_is_candidate _ _

private theorem compatible_child (v : Var) (f : Facts) (w : World)
    (hf : Compatible f w) (hv : v.allowed w) :
    ∃ g ∈ v.branches f, Compatible g w := by
  cases v with
  | bool k =>
    refine ⟨{f with bools := (k,w.boolean k) :: f.bools}, ?_, ?_, hf.2⟩
    · cases h : w.boolean k <;> simp [Var.branches, h]
    · intro key b hb
      by_cases he : key = k
      · subst key; simpa using hb
      · apply hf.1; simpa [List.lookup, (beq_eq_false_iff_ne.mpr he)] using hb
  | num k ns =>
    refine ⟨{f with numbers := (k,w.number k) :: f.numbers}, ?_, hf.1, ?_⟩
    · exact List.mem_map.mpr ⟨w.number k, hv, rfl⟩
    · intro key n hn
      by_cases he : key = k
      · subst key; simpa using hn
      · apply hf.2; simpa [List.lookup, (beq_eq_false_iff_ne.mpr he)] using hn

/-- A node on the search frontier still admits the specified world. -/
private def OpenNode (w : World) (node : List Var × Facts) : Prop :=
  Compatible node.2 w ∧ ∀ v ∈ node.1, v.allowed w

private theorem unsat_excludes (e : Expr) (fuel : Nat) (stack : List (List Var × Facts))
    (w : World) (hw : e.holds w = true) (hu : search e fuel stack = .unsat) :
    ∀ n ∈ stack, ¬ OpenNode w n := by
  induction fuel generalizing stack with
  | zero =>
    cases stack with
    | nil => simp
    | cons n ns => simp [search] at hu
  | succ fuel ih =>
    cases stack with
    | nil => simp
    | cons head tail =>
      rcases head with ⟨vars, facts⟩
      intro node hmem hn
      cases hp : e.eval facts with
      | some p =>
        cases p with
        | true => simp [search, hp] at hu
        | false =>
          rcases List.mem_cons.mp hmem with he | ht
          · subst node
            have := partial_agrees e facts w hn.1 false hp
            simp [hw] at this
          · exact ih tail (by simpa [search, hp] using hu) node ht hn
      | none =>
        cases vars with
        | nil => simp [search, hp] at hu
        | cons v vs =>
          have hnext := ih _ (by simpa [search, hp] using hu)
          rcases List.mem_cons.mp hmem with he | ht
          · subst node
            have hv := hn.2 v (by simp)
            obtain ⟨g, hg, hgood⟩ := compatible_child v facts w hn.1 hv
            apply hnext (vs,g) (List.mem_append_left _ (List.mem_map.mpr ⟨g,hg,rfl⟩))
            exact ⟨hgood, fun t ht => hn.2 t (List.mem_cons_of_mem _ ht)⟩
          · exact hnext node (List.mem_append_right _ ht) hn

/-- An unsat answer excludes *all* Boolean and natural-valued assignments, irrespective
    of the fuel limit. Exhaustion returns unknown instead. -/
theorem unsat_sound (e : Expr) (fuel : Nat) (h : solve e fuel = .unsat) (w : World) :
    e.holds w = false := by
  cases hw : e.holds w with
  | false => rfl
  | true =>
    have hc : e.holds (compressed w e.thresholds) = true := by
      rw [compressed_equivalent e w _ (fun _ h => h), hw]
    have exclude := unsat_excludes e fuel _ _ hc h
    exact False.elim (exclude (e.variables, {}) (by simp)
      ⟨by simp [Compatible, Facts.bools, Facts.numbers, List.lookup], allowed_root e w⟩)

/-- A reported witness remains valid under any consistent completion of its omitted facts. -/
theorem sat_sound (e : Expr) (fuel : Nat) (f : Facts) (w : World)
    (h : solve e fuel = .sat f) (hw : Compatible f w) : e.holds w = true :=
  partial_agrees e f w hw true (sat_replays e fuel _ f h)

theorem no_counterexample_entails (a b : Expr) (fuel : Nat)
    (h : solve (.conj a (.neg b)) fuel = .unsat) (w : World)
    (leftHolds : a.holds w = true) : b.holds w = true := by
  have impossible := unsat_sound _ fuel h w
  simpa [Expr.holds, leftHolds] using impossible

theorem impossible_joint_excludes (a b : Expr) (fuel : Nat)
    (h : solve (.conj a b) fuel = .unsat) (w : World)
    (leftHolds : a.holds w = true) : b.holds w = false := by
  have impossible := unsat_sound _ fuel h w
  simpa [Expr.holds, leftHolds] using impossible

/-- Only the actually occurring typed variables can affect a condition. -/
theorem agrees_on_support (e : Expr) (u v : World)
    (hb : ∀ k ∈ e.bools, u.boolean k = v.boolean k)
    (hn : ∀ kt ∈ e.thresholds, u.number kt.1 = v.number kt.1) :
    e.holds u = e.holds v := by
  induction e with
  | always => rfl
  | atom k => exact hb k (by simp [Expr.bools])
  | cmp k op t =>
    have hh := hn (k,t) (by simp [Expr.thresholds])
    simp [Expr.holds, hh]
  | neg a ih => simp [Expr.holds, ih hb hn]
  | conj a b ia ib | disj a b ia ib =>
    have ha := ia (fun k hk => hb k (by simp [Expr.bools, hk]))
      (fun kt ht => hn kt (by simp [Expr.thresholds, ht]))
    have hc := ib (fun k hk => hb k (by simp [Expr.bools, hk]))
      (fun kt ht => hn kt (by simp [Expr.thresholds, ht]))
    simp [Expr.holds, ha, hc]

/-- Disjoint supports make every pair of separately attainable truth values jointly
    attainable. This justifies the product shortcut in the exhaustive index checker. -/
theorem independent_product (a b : Expr) (left right : World)
    (db : ∀ k ∈ b.bools, k ∉ a.bools)
    (dn : ∀ kt ∈ b.thresholds, kt.1 ∉ a.thresholds.map Prod.fst) :
    ∃ w : World, a.holds w = a.holds left ∧ b.holds w = b.holds right := by
  let merged : World :=
    ⟨fun k => if k ∈ a.bools then left.boolean k else right.boolean k,
     fun k => if k ∈ a.thresholds.map Prod.fst then left.number k else right.number k⟩
  refine ⟨merged, agrees_on_support _ _ _ ?_ ?_, agrees_on_support _ _ _ ?_ ?_⟩
  · intro k hk; simp [merged, hk]
  · intro kt hk
    have hm : kt.1 ∈ a.thresholds.map Prod.fst := List.mem_map.mpr ⟨kt,hk,rfl⟩
    simp [merged, hm]
  · intro k hk; simp [merged, db k hk]
  · intro kt hk; simp [merged, dn kt hk]

end LawRelations
