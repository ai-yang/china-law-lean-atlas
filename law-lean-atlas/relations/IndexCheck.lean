import Lean.Data.Json
import Soundness

open Lean LawRelations
namespace IndexCheck

private def definitive (e : Expr) : Except String Bool :=
  match solve e with
  | .sat _ => .ok true
  | .unsat => .ok false
  | .unknown => .error "search budget exhausted; the index could not be certified"

private def flag (b : Bool) (weight : Nat) := if b then weight else 0

private def regionMask (a b : Expr) : Except String Nat := do
  let ff ← definitive (.conj (.neg a) (.neg b))
  let ft ← definitive (.conj (.neg a) b)
  let tf ← definitive (.conj a (.neg b))
  let tt ← definitive (.conj a b)
  return flag ff 1 + flag ft 2 + flag tf 4 + flag tt 8

private def productMask (a b : Nat) : Nat :=
  flag (a.testBit 0 && b.testBit 0) 1 + flag (a.testBit 0 && b.testBit 1) 2 +
  flag (a.testBit 1 && b.testBit 0) 4 + flag (a.testBit 1 && b.testBit 1) 8

private structure IndexedRule where
  article : String
  ruleKey : String
  expr : Expr
  possible : Nat
  varIDs : List Nat

private def mapSize (table : RBNode String (fun _ => Json)) : Nat :=
  table.fold (fun n _ _ => n+1) 0

def verify (corpus : Std.TreeMap String (Array Expr)) (index : Json) : Except String Json := do
  if (← (← index.getObjVal? "version").getNat?) != 1 then throw "unsupported index version"
  let singles ← index.getObjVal? "possible"
  if mapSize (← singles.getObj?) != corpus.size then throw "unexpected number of article keys in possible"
  let correlations ← index.getObjVal? "correlations"
  let corrCount := mapSize (← correlations.getObj?)
  let mut clauses : Array IndexedRule := #[]
  let mut ids : Std.TreeMap (Bool × String) Nat := {}
  for (article, exprs) in corpus.toList do
    let expected ← (← singles.getObjVal? article).getArr?
    if expected.size != exprs.size then throw s!"{article}: rule count mismatch"
    for i in [:exprs.size] do
      let some e := exprs[i]? | throw "internal index error"
      let ruleKey := s!"{article}#{i+1}"
      let yes ← definitive e
      let no ← definitive (.neg e)
      let possible := flag yes 2 + flag no 1
      if (← expected[i]!.getNat?) != possible then throw s!"{ruleKey}: incorrect individual possibilities"
      let mut vars := []
      let keys := (e.bools.map (true, ·)) ++ (e.thresholds.map (false, ·.1))
      for key in keys.eraseDups do
        let id := ids.getD key ids.size
        ids := ids.insert key id
        vars := id :: vars
      clauses := clauses.push ⟨article, ruleKey, e, possible, vars⟩
  clauses := clauses.qsort (fun a b => a.ruleKey < b.ruleKey)
  let mut exceptions := 0
  let mut exhaustive := 0
  let mut independent := 0
  let mut counts := Array.replicate 16 0
  let mut within := 0
  for i in [:clauses.size] do
    let some a := clauses[i]? | throw "internal index error"
    for j in [i:clauses.size] do
      let some b := clauses[j]? | throw "internal index error"
      let product := productMask a.possible b.possible
      let mut mask := product
      if i == j || a.varIDs.any b.varIDs.contains then
        exhaustive := exhaustive + 1
        mask ← regionMask a.expr b.expr
      else
        independent := independent + 1
      if mask != product then
        let pairKey := a.ruleKey ++ "~" ++ b.ruleKey
        if (← (← correlations.getObjVal? pairKey).getNat?) != mask then
          throw s!"{pairKey}: expected mask {mask}"
        exceptions := exceptions + 1
      if a.article == b.article then
        within := within + 1
      else
        counts := counts.modify mask (·+1)
  if exceptions != corrCount then throw "unexpected or redundant sparse correlation entries"
  let stats ← index.getObjVal? "stats"
  let cross := counts.toList.sum
  let pairs := corpus.size * (corpus.size-1) / 2
  for (name,n) in [("articles",corpus.size),("rules",clauses.size),("pairs",pairs),
                   ("rulePairsWithinArticlesIncludingDiagonal",within),("rulePairsAcrossArticles",cross)] do
    if (← (← stats.getObjVal? name).getNat?) != n then throw s!"incorrect statistic {name}"
  let histogram := Json.mkObj (counts.toList.zipIdx.filterMap fun (n,i) =>
    if n == 0 then none else some (toString i,toJson n))
  if (← stats.getObjVal? "conditionMaskCountsAcrossArticles") != histogram then throw "condition histogram mismatch"
  return Json.mkObj [("articles", toJson corpus.size), ("rules", toJson clauses.size),
    ("articlePairs", toJson pairs), ("rulePairsAcrossArticles", toJson cross),
    ("withinIncludingDiagonal", toJson within), ("rulePairsUsingProduct",toJson independent),
    ("rulePairsJointlySolved",toJson exhaustive), ("sparseExceptions",toJson exceptions)]

end IndexCheck
