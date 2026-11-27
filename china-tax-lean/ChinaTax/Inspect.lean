import Lean
import ChinaTax.Catalog

namespace ChinaTax.Inspect
open Lean

def readLaw (code : String) : IO Law := do
  let some law := Law.parse code | throw <| IO.userError "可用法律代码为 pit、vat、cit。"
  return law

def readArticle (code num : String) : IO Article := do
  let law ← readLaw code
  let some n := num.toNat? | throw <| IO.userError "请输入正整数条号。"
  let some art := law.lookup n | throw <| IO.userError s!"{law.title}的条号范围为 1 至 {law.articles.size}。"
  return art

def factsFrom (a : Article) (args : List String) : IO Facts := do
  let keys := a.rules.toList.flatMap (fun r => r.condition.keys)
  let mut f : Facts := {}
  for arg in args do
    let (positive, key) ← match arg.toList with
      | '+' :: cs => pure (true, String.mk cs)
      | '-' :: cs => pure (false, String.mk cs)
      | _ => throw <| IO.userError s!"事实须以 + 或 - 开头：{arg}"
    unless keys.contains key do throw <| IO.userError s!"本条未定义事实「{key}」，请用 rules 查看。"
    if (if positive then f.denied else f.asserted).contains key then
      throw <| IO.userError s!"同一事实不能同时成立和不成立：{key}"
    if positive then f := { f with asserted := key :: f.asserted }
    else f := { f with denied := key :: f.denied }
  return f

def showRules (a : Article) (facts : Option Facts) : IO Unit := do
  for i in [:a.rules.size] do
    let r := a.rules[i]!
    let desc := s!"规则{i+1}【{r.kind}】{r.condition.display} → {r.effect}"
    if let some f := facts then
      let result := r.condition.eval f
      IO.println s!"[{result.label}] {desc}"
      if result == .unknown then
        IO.println ("  待查事实：" ++ String.intercalate "、" (r.condition.missing f).eraseDups)
    else IO.println desc

def evalJson (a : Article) (f : Facts) : Json :=
  toJson (a.rules.mapIdx fun i r =>
    Json.mkObj [("rule", toJson (i + 1)), ("result", toJson (r.condition.eval f).label),
      ("missing", toJson (r.condition.missing f).eraseDups), ("effect", toJson r.effect)])

def summary : IO Unit := do
  for law in [Law.pit, Law.vat, Law.cit] do
    let articles := law.articles
    let rules := articles.foldl (fun n a => n + a.rules.size) 0
    IO.println s!"《{law.title}》{articles.size}条，{rules}条规则。"

end ChinaTax.Inspect
