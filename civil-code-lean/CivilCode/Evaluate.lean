import Lean
import CivilCode.Codex
import CivilCode.ContractGaps

namespace CivilCode.Evaluate
open Lean Norm Codex

def ruleSet (num : String) : IO (Nat × Array Rule) := do
  let some n := num.toNat? | throw <| IO.userError "条号须为正整数"
  let some rs := forArticle n | throw <| IO.userError "条号超出范围"
  return (n, rs)

def keys : Condition → List (Bool × String)
  | .always => []
  | .fact k => [(false, k)]
  | .compare k _ _ => [(true, k)]
  | .neg c => keys c
  | .both a b | .either a b => keys a ++ keys b

def parse (rules : Array Rule) (args : List String) : IO Facts := do
  let allowed := rules.toList.flatMap fun r => keys r.when
  let mut f : Facts := {}
  for arg in args do
    let (key, numeric) ← match arg.toList with
      | '+' :: cs | '-' :: cs => pure (String.mk cs, false)
      | _ => match arg.splitOn "=" with
        | [k, _] => pure (k, true)
        | _ => throw <| IO.userError s!"无法识别事实 {arg}，请使用 +事实、-事实 或 名称=整数"
    unless allowed.contains (numeric, key) do
      throw <| IO.userError s!"本条没有此输入 {key}，可先用 rules 命令查看"
    if numeric then
      let some v := (arg.splitOn "=")[1]!.toNat? | throw <| IO.userError "数值须为非负整数"
      f := {f with quantities := (key,v) :: f.quantities}
    else if arg.startsWith "+" then f := {f with asserted := key :: f.asserted}
    else f := {f with denied := key :: f.denied}
  unless f.consistent do throw <| IO.userError "同一事实正反冲突，或数值重复赋值"
  return f

/-- Return unknown inputs only in sub-expressions that can still change the result. -/
private def unresolved (f : Facts) : Condition → List String
  | .always => []
  | .fact k => if (Condition.fact k).eval f == .unknown then [k] else []
  | .compare k _ _ => if (f.quantities.lookup k).isNone then [k] else []
  | .neg e => unresolved f e
  | .both a b =>
    if (Condition.both a b).eval f == .unknown then unresolved f a ++ unresolved f b else []
  | .either a b =>
    if (Condition.either a b).eval f == .unknown then unresolved f a ++ unresolved f b else []

/-- Machine-readable result for the local web interface, using the same rules as the CLI. -/
def evalJson (id : String) (inputs : List String) : IO Unit := do
  let (_, rs) ← ruleSet id
  let facts ← parse rs inputs
  let results := rs.map fun r =>
    let result := r.applies facts
    let status := match result with
      | .yes => "yes" | .no => "no" | .unknown => "unknown"
    let missing := if result == .unknown then (unresolved facts r.when).eraseDups else []
    Json.mkObj [("status", toJson status), ("missing", toJson missing)]
  IO.println (Json.mkObj [("results", .arr results)]).compress

def showRules (id : String) (inputs : Option (List String)) : IO Unit := do
  let (n, rs) ← ruleSet id
  let f ← parse rs (inputs.getD [])
  for i in [:rs.size] do
    let r := rs[i]!
    let prefixText := if inputs.isSome then s!"[{(r.applies f).label}] " else ""
    IO.println s!"{prefixText}第{n}条第{r.paragraph}段（规则{i + 1}） {r.when.display} → 【{r.kind.label}】{r.effect}"
    if inputs.isSome && r.applies f == .unknown then
      IO.println ("  待补事实：" ++ String.intercalate "、" (unresolved f r.when).eraseDups)

/-- 价款以分为单位。“缺”表示已查明无法从这一来源确定，“待查”表示尚无认定。 -/
private def amount (s : String) : IO (ContractGaps.Evidence Nat) := do
  match s with
  | "缺" => return .absent
  | "待查" => return .unknown
  | _ =>
    let some n := s.toNat? | throw <| IO.userError s!"金额请填整数分、缺或待查：{s}"
    return .established n

def price (agreement supplement interpretation mode gov market : String) : IO Unit := do
  let regulated : ContractGaps.Evidence Bool ← match mode with
    | "政府" => pure (.established true)
    | "市场" => pure (.established false)
    | "待查" => pure .unknown
    | _ => throw <| IO.userError "法定价格依据应填政府、市场或待查"
  let s := ContractGaps.Sources.mk (← amount agreement) (← amount supplement) (← amount interpretation)
  match ContractGaps.salePrice s regulated (← amount gov) (← amount market) with
  | .outstanding => IO.println "价款待认定"
  | .resolved basis n =>
    let desc := match basis with
      | .agreed => "原合同约定" | .supplemented => "补充协议"
      | .interpreted => "合同相关条款或交易习惯" | .statutory => "法定补缺依据"
    IO.println s!"价款为 {n} 分，依据为{desc}。"

structure TestCase where
  article : Nat
  index : Nat
  asserted : List String
  denied : List String
  quantities : List (String × Nat)
  expected : String
  expectedEffect : Option String := none
  deriving FromJson

def checkCases (rows : Array TestCase) : IO Unit := do
  if rows.isEmpty then throw <| IO.userError "用例文件为空"
  for c in rows do
    let some rs := forArticle c.article | throw <| IO.userError s!"未收录的条号 {c.article}"
    let some r := rs[c.index]? | throw <| IO.userError s!"未收录的规则 {c.article}/{c.index}"
    if let some effect := c.expectedEffect then
      unless r.effect == effect do throw <| IO.userError s!"第{c.article}条规则{c.index+1}对应效果已变化，需复核"
    let f : Facts := ⟨c.asserted, c.denied, c.quantities⟩
    unless f.consistent do throw <| IO.userError "回归输入矛盾"
    let actual := match r.applies f with
      | .yes => "yes" | .no => "no" | .unknown => "unknown"
    unless actual == c.expected do
      throw <| IO.userError s!"第{c.article}条第{r.paragraph}段规则{c.index + 1}，预期 {c.expected}，得到 {actual}"
  IO.println s!"通过 {rows.size} 个 Lean 求值用例。"

end CivilCode.Evaluate
