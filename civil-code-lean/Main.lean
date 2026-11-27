import Lean
import CivilCode
import CivilCode.Evaluate

open Lean

namespace CivilCode.Audit

structure Item where
  number : Nat
  text : String
  deriving FromJson

structure Paragraph where
  number : Nat
  text : String
  items : Array Item
  deriving FromJson

structure Article where
  number : Nat
  label : String
  book : String
  division : Option String
  chapter : Option String
  «section» : Option String
  text : String
  paragraphs : Array Paragraph
  deriving FromJson

structure Address where
  article : Nat
  paragraph : Nat
  item : Nat
  deriving FromJson, Repr

structure Node where
  book : String
  division : Option String
  chapter : Option String
  «section» : Option String
  deriving FromJson, Repr

structure Mention where
  source : Address
  start : Nat
  «end» : Nat
  quote : String
  deriving FromJson

structure Citation extends Mention where
  target : Address
  deriving FromJson

structure HierarchyCitation extends Mention where
  target : Node
  deriving FromJson

def readJson [FromJson α] (path : System.FilePath) : IO α := do
  let input ← IO.FS.readFile path
  match Json.parse input >>= fromJson? with
  | .ok x => pure x
  | .error msg => throw <| IO.userError s!"{path}: {msg}"

def contiguous (numbers : Array Nat) : Bool := Id.run do
  for i in [:numbers.size] do
    if numbers[i]? != some (i + 1) then return false
  return true

/-- 直接在语料中定位条款项；仅写条、项时要求全条中该项号唯一。 -/
def locate (articles : Array Article) (addr : Address) : Option String := do
  guard (addr.article > 0)
  let a ← articles[addr.article - 1]?
  guard (a.number = addr.article)
  if addr.paragraph = 0 then
    if addr.item = 0 then return a.text
    let found := (a.paragraphs.flatMap (·.items)).filter (fun i => i.number == addr.item)
    guard (found.size = 1)
    return (← found[0]?).text
  let p ← a.paragraphs[addr.paragraph - 1]?
  guard (p.number = addr.paragraph)
  if addr.item = 0 then return p.text
  let i ← p.items[addr.item - 1]?
  guard (i.number = addr.item)
  return i.text

def check (ok : Bool) (message : String) : IO Unit :=
  unless ok do throw <| IO.userError message

def checkMention (articles : Array Article) (m : Mention) : IO Unit := do
  let some src := locate articles m.source
    | throw <| IO.userError s!"无效引文出处 {repr m.source}"
  check (!m.quote.isEmpty && m.start < m.end && m.end ≤ src.length &&
    String.mk ((src.toList.drop m.start).take (m.end - m.start)) == m.quote)
    s!"引文与原文坐标不符 {repr m.source} {m.quote}"

def belongsTo (a : Article) (n : Node) : Bool :=
  a.book == n.book &&
    (if n.section.isSome then
      a.division == n.division && a.chapter == n.chapter && a.section == n.section
    else if n.chapter.isSome then a.division == n.division && a.chapter == n.chapter
    else n.division.isNone || a.division == n.division)

def addressText (a : Address) : String :=
  let para := if a.paragraph = 0 then "" else s!"第{a.paragraph}段"
  let item := if a.item = 0 then "" else s!"第{a.item}项"
  s!"第{a.article}条{para}{item}"


def validate (articles : Array Article) (citations : Array Citation)
    (nodes : Array HierarchyCitation) : IO Unit := do
  check (articles.size == 1260 && contiguous (articles.map (·.number))) "条号或条数错误"
  for a in articles do
    check (!a.paragraphs.isEmpty && contiguous (a.paragraphs.map (·.number)))
      s!"第{a.number}条的段落编号错误"
    for p in a.paragraphs do
      check (contiguous (p.items.map (·.number))) s!"第{a.number}条第{p.number}段列项编号错误"
  check (!citations.isEmpty) "引文集为空"
  for r in citations do
    checkMention articles r.toMention
    check ((locate articles r.target).isSome) s!"引文目标不存在 {repr r.target} {r.quote}"
  check (!nodes.isEmpty) "结构引文集为空"
  for n in nodes do
    checkMention articles n.toMention
    check (articles.any (fun a => belongsTo a n.target)) s!"无此结构结点 {repr n.target}"
  IO.println s!"Lean 核验通过：{articles.size} 条，{citations.size} 条条款项引文边，{nodes.size} 处编章节定位。"


end CivilCode.Audit

open CivilCode.Audit in
def main (args : List String) : IO Unit := do
  if let "eval-json" :: id :: inputs := args then
    return ← CivilCode.Evaluate.evalJson id inputs
  let articles : Array Article ← readJson "data/articles.json"
  let citations : Array Citation ← readJson "data/references.json"
  let nodes : Array HierarchyCitation ← readJson "data/hierarchy_references.json"
  match args with
  | [] =>
    validate articles citations nodes
    IO.println s!"行为能力边界搜索（周岁）：{CivilCode.Capacity.searchIndependentMinors}"
    let first := CivilCode.Deposit.firstExcess 100 50
    IO.println s!"主合同100分，实付0至50分，首个超出上限的金额（分）：{repr first}"
    check (CivilCode.Codex.articles.size == articles.size) "建模条数不符"
    for a in articles do
      let rs := CivilCode.Codex.articles[a.number - 1]!
      for p in a.paragraphs do
        check (rs.any (fun r => r.paragraph == p.number)) s!"第{a.number}条第{p.number}段缺少模型"
    let count := CivilCode.Codex.articles.foldl (fun n rs => n + rs.size) 0
    IO.println s!"全部 {articles.size} 条均有 Lean 规则，共 {count} 个条件与法律效果。"
  | ["rules", id] => CivilCode.Evaluate.showRules id none
  | "eval" :: id :: inputs => CivilCode.Evaluate.showRules id (some inputs)
  | ["price", a, s, i, mode, gov, market] => CivilCode.Evaluate.price a s i mode gov market
  | ["check-cases", path] => CivilCode.Evaluate.checkCases (← readJson path)
  | ["article", id] =>
    let some n := id.toNat? | throw <| IO.userError "请输入阿拉伯数字条号"
    let some a := articles.find? (fun a => a.number == n) | throw <| IO.userError "条号不存在"
    IO.println s!"{a.book}　{a.label}\n{a.text}"
    for c in citations.filter (fun c => c.source.article == n) do
      IO.println s!"{c.quote} → {addressText c.target}"
  | ["refs-to", id] =>
    let some n := id.toNat? | throw <| IO.userError "请输入阿拉伯数字条号"
    check (0 < n && n ≤ articles.size) "条号不存在"
    for c in citations.filter (fun c => c.target.article == n) do
      IO.println s!"第{c.source.article}条，第{c.source.paragraph}段　{c.quote}"
  | _ => throw <| IO.userError "用法：lake exe civil-audit [article 条号 | refs-to 目标条号 | rules 条号 | eval 条号 事实… | eval-json 条号 事实… | price 原约定 补充协议 解释结果 定价类型 政府价 市场价]"
