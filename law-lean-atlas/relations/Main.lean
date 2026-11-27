import Lean.Data.Json
import IndexCheck

open Lean LawRelations

abbrev Parse := Except String

def parseOp : String → Parse Cmp
  | "lt" => .ok .lt
  | "le" => .ok .le
  | "eq" => .ok .eq
  | "ge" => .ok .ge
  | "gt" => .ok .gt
  | s => .error s!"unknown comparison {s}"

private def key (j : Json) : Parse String := do
  let k ← j.getStr?
  if k.isEmpty then throw "empty fact identifier"
  return k

partial def parseExpr (j : Json) : Parse Expr := do
  let args ← j.getArr?
  match args.toList with
  | [.str "t"] => return .always
  | [.str "f", k] => return .atom (← key k)
  | [.str "cmp", k, op, n] => return .cmp (← key k) (← parseOp (← op.getStr?)) (← n.getNat?)
  | [.str "not", a] => return .neg (← parseExpr a)
  | [.str "and", a, b] => return .conj (← parseExpr a) (← parseExpr b)
  | [.str "or", a, b] => return .disj (← parseExpr a) (← parseExpr b)
  | _ => throw s!"unrecognized condition {j.compress}"

abbrev Corpus := Std.TreeMap String (Array Expr)

def parseCorpus (j : Json) : Parse Corpus := do
  let articles ← (← j.getObjVal? "articles").getArr?
  let mut corpus : Corpus := {}
  for article in articles do
    let id ← key (← article.getObjVal? "id")
    if corpus.contains id then throw s!"duplicate article {id}"
    let rules ← (← article.getObjVal? "rules").getArr?
    if rules.isEmpty then throw s!"{id} has no rules"
    let mut conditions := #[]
    for rule in rules do
      if let .ok declared := rule.getObjVal? "n" then
        if (← declared.getNat?) != conditions.size + 1 then
          throw s!"{id}: incorrect rule index"
      conditions := conditions.push (← parseExpr (← rule.getObjVal? "p"))
    corpus := corpus.insert id conditions
  return corpus

def lookupRule (corpus : Corpus) (id : String) (oneBased : Nat) : Parse Expr := do
  let some rules := corpus.get? id | throw s!"unknown article {id}"
  if oneBased == 0 then throw "rule indexes start at 1"
  let some expr := rules[oneBased-1]? | throw s!"unknown rule {id}/{oneBased}"
  return expr

def encodeFacts (f : Facts) : Json := Json.mkObj [
  ("bools", Json.mkObj (f.bools.map fun (k,v) => (k,toJson v))),
  ("numbers", Json.mkObj (f.numbers.map fun (k,v) => (k,toJson v)))]

def encodeResult : Result → Json
  | .sat f => Json.mkObj [("status", "sat"), ("witness", encodeFacts f)]
  | .unsat => Json.mkObj [("status", "unsat")]
  | .unknown => Json.mkObj [("status", "unknown")]

-- A⇒B is qualified separately when A is unsatisfiable (vacuous).
def implication (both only : Result) : String :=
  match both, only with
  | _, .sat _ => "counterexample"
  | .unsat, .unsat => "vacuous"
  | .sat _, .unsat => "holds"
  | _, _ => "unknown"

def compareRules (corpus : Corpus) (left : String) (li : Nat) (right : String)
    (ri fuel : Nat) : Parse Json := do
  let a ← lookupRule corpus left li
  let b ← lookupRule corpus right ri
  let both := solve (.conj a b) fuel
  let lo := solve (.conj a (.neg b)) fuel
  let ro := solve (.conj (.neg a) b) fuel
  return Json.mkObj [("left", toJson (left,li)), ("right", toJson (right,ri)),
    ("both", encodeResult both), ("leftOnly", encodeResult lo), ("rightOnly", encodeResult ro),
    ("leftImpliesRight", toJson (implication both lo)), ("rightImpliesLeft", toJson (implication both ro))]

def parseNat (s : String) : Parse Nat :=
  match s.toNat? with
  | some n => .ok n
  | none => .error s!"expected natural number, got {s}"

def batchItem (corpus : Corpus) (j : Json) : Parse Json := do
  match (← j.getArr?).toList with
  | [l,li,r,ri] => compareRules corpus (← key l) (← li.getNat?) (← key r) (← ri.getNat?) 20000
  | [l,li,r,ri,fuel] =>
    compareRules corpus (← key l) (← li.getNat?) (← key r) (← ri.getNat?) (← fuel.getNat?)
  | _ => throw "expected [left article, rule index, right article, rule index, optional fuel]"

def parseFacts (j : Json) : Parse Facts := do
  let bs ← (← j.getObjVal? "bools").getObj?
  let ns ← (← j.getObjVal? "numbers").getObj?
  return ⟨← bs.foldM (fun values k v => do pure ((k, ← v.getBool?) :: values)) [],
          ← ns.foldM (fun values k v => do pure ((k, ← v.getNat?) :: values)) []⟩

def readJson (file : String) : IO Json := do
  IO.ofExcept (Json.parse (← IO.FS.readFile file))

def audit (corpus : Corpus) : Json := Id.run do
  let mut sat := 0
  let mut unsat := 0
  let mut unknown := 0
  for (_,rules) in corpus.toList do
    for e in rules do
      match solve e with
      | .sat _ => sat := sat+1
      | .unsat => unsat := unsat+1
      | .unknown => unknown := unknown+1
  return Json.mkObj [("articles", toJson corpus.size), ("rules", toJson (sat+unsat+unknown)),
    ("sat", toJson sat), ("unsat", toJson unsat), ("unknown", toJson unknown)]

def usage := "compare-laws DATA (--check | --verify-index INDEX.json | --articles LEFT_ID RIGHT_ID | --batch QUERIES.json | LEFT_ID RULE RIGHT_ID RULE [VISITS] | --replay ID RULE FACTS.json)"

def main (args : List String) : IO UInt32 := do
  try
    let data :: query := args | throw (IO.userError usage)
    let corpus ← IO.ofExcept (parseCorpus (← readJson data))
    match query with
    | ["--verify-index", path] =>
      IO.println (← IO.ofExcept (IndexCheck.verify corpus (← readJson path))).compress
    | ["--check"] => IO.println (audit corpus).compress
    | ["--articles", left, right] =>
      let some a := corpus.get? left | throw (IO.userError s!"unknown article {left}")
      let some b := corpus.get? right | throw (IO.userError s!"unknown article {right}")
      for i in [:a.size] do
        for j in [:b.size] do
          IO.println (← IO.ofExcept (compareRules corpus left (i+1) right (j+1) 20000)).compress
    | ["--batch", path] =>
      for item in ← IO.ofExcept (← readJson path).getArr? do
        IO.println (← IO.ofExcept (batchItem corpus item)).compress
    | ["--replay", id, i, path] =>
      let e ← IO.ofExcept (lookupRule corpus id (← IO.ofExcept (parseNat i)))
      let f ← IO.ofExcept (parseFacts (← readJson path))
      IO.println (toJson (e.eval f)).compress
    | [left,li,right,ri] | [left,li,right,ri,_] =>
      let fuel ← IO.ofExcept (parseNat (query[4]?.getD "20000"))
      let result ← IO.ofExcept (compareRules corpus left (← IO.ofExcept (parseNat li))
        right (← IO.ofExcept (parseNat ri)) fuel)
      IO.println result.compress
    | _ => throw (IO.userError usage)
    return 0
  catch err =>
    IO.eprintln err
    return 1
