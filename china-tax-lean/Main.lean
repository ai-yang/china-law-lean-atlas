import ChinaTax
import ChinaTax.Inspect

open ChinaTax

private def usage := "用法（金额以人民币元输入，至多两位小数）
  tax summary
  tax article 法律 条号
  tax rules 法律 条号
  tax eval 法律 条号 [+事实|-事实 ...]
  tax eval-json 法律 条号 [+事实|-事实 ...]
  tax calc pit annual|business|monthly 应纳税所得额
  tax calc pit resident 工资薪金 劳务报酬 稿酬 特许权使用费 专项扣除 专项附加扣除 其他扣除
  tax calc vat general 销项税额 已认定可抵扣进项税额
  tax calc vat simple 不含税销售额
  tax calc vat output 法定税率(13|9|6|0) 不含税销售额
  tax calc cit ordinary 应纳税所得额
  tax calc cit balance 收入总额 不征税收入 免税收入 准予扣除 已核准用于本年弥补的亏损额
  tax calc cit annual 收入总额 不征税收入 免税收入 准予扣除 本年弥补亏损 减免税额 抵免税额
法律代码可用 pit（个税）、vat（增值税）、cit（企税）。"

private def amount (s : String) : IO Nat := do
  let some fen := Money.parseFen s | throw <| IO.userError s!"金额须为非负数，至多两位小数：{s}"
  return fen

private def annualBase (gross excluded exempt deduction loss : String) : IO Corporate.AnnualBase := do
  return ⟨← amount gross, ← amount excluded, ← amount exempt, ← amount deduction, ← amount loss⟩

private def balanceText (balance : Int) : String :=
  (if balance < 0 then "-" else "") ++ Money.exactYuan (100 * balance.natAbs)

private def balanceError : Corporate.BalanceError → String
  | .excludedAmountsExceedGross => "不征税收入和免税收入之和超过总收入。"
  | .priorLossExceedsAvailableIncome => "本年弥补以前年度亏损的金额超过本年弥补前的正所得。"

private def calculate : List String → IO Unit
  | ["pit", mode, value] => do
    let base ← amount value
    let (label, tax) ← match mode with
      | "annual" => pure ("居民综合所得（年度）", Personal.annualTax100 base)
      | "business" => pure ("经营所得（年度）", Personal.businessTax100 base)
      | "monthly" => pure ("非居民个人四项所得（月度换算税率表）", Personal.monthlyTax100 base)
      | _ => throw <| IO.userError usage
    IO.println s!"{label}税率表税额：{Money.exactYuan tax}（未扣减免、抵免或预缴）。"
  | ["pit", "resident", wages, labor, manuscript, royalties, special, additional, other] => do
    let base := Personal.comprehensiveBase100 (← amount wages) (← amount labor)
      (← amount manuscript) (← amount royalties) (← amount special) (← amount additional) (← amount other)
    IO.println s!"居民年度综合所得应纳税所得额：{Money.exactYuan base}"
    IO.println s!"税率表税额：{Money.exactYuan6 (Personal.comprehensiveTax10000 base)}（未扣减免、抵免或预缴）。"
  | ["vat", "general", output, deductible] => do
    let result := Vat.general (← amount output) (← amount deductible)
    IO.println s!"一般计税当期应纳税额（期初留抵为零）：{Money.exactYuan (100 * result.payable)}"
    IO.println s!"进项超出销项的差额：{Money.exactYuan (100 * result.excessInput)}（结转或退还依具体规定办理）。"
  | ["vat", "simple", sales] => do
    let tax := Vat.simpleTaxHundredthFen (← amount sales)
    IO.println s!"简易计税法定征收率 3% 的税额：{Money.exactYuan tax}（未计阶段性优惠）。"
  | ["vat", "output", rate, sales] => do
    let r ← match rate with
      | "13" => pure Vat.Rate.thirteen
      | "9" => pure Vat.Rate.nine
      | "6" => pure Vat.Rate.six
      | "0" => pure Vat.Rate.zero
      | _ => throw <| IO.userError "本命令适用增值税法第十条税率 13、9、6 或 0。"
    IO.println s!"按已确认适用的 {rate}% 计算销项税额：{Money.exactYuan (Vat.outputTaxHundredthFen (← amount sales) r)}"
  | ["cit", "ordinary", base] => do
    IO.println s!"企业所得税通常税率 25% 的税额：{Money.exactYuan (Corporate.ordinaryTax (← amount base))}（未计减免、抵免）。"
  | ["cit", "balance", gross, excluded, exempt, deduction, loss] => do
    let b ← annualBase gross excluded exempt deduction loss
    match Corporate.validatedBalance b with
    | .error e => throw <| IO.userError (balanceError e)
    | .ok balance => IO.println s!"企业所得税年度所得余额：{balanceText balance}"
  | ["cit", "annual", gross, excluded, exempt, deduction, loss, relief, credit] => do
    let b ← annualBase gross excluded exempt deduction loss
    match Corporate.assessAnnual b (some .ordinary) (← amount relief) (← amount credit) with
    | .excludedAmountsExceedGross => throw <| IO.userError (balanceError .excludedAmountsExceedGross)
    | .priorLossExceedsAvailableIncome => throw <| IO.userError (balanceError .priorLossExceedsAvailableIncome)
    | .adjustmentsExceedGrossTax => throw <| IO.userError "当期实际使用的减免、抵免额之和超过本期税额。"
    | .taxTreatmentUnresolved => throw <| IO.userError "适用税率待查。"
    | .determined balance tax =>
      IO.println s!"年度所得余额：{balanceText balance}"
      IO.println s!"按通常税率 25% 和输入的减免、抵免计算的税额：{Money.exactYuan tax}（未扣预缴）。"
  | _ => throw <| IO.userError usage

def main (args : List String) : IO Unit := do
  match args with
  | [] | ["help"] | ["--help"] => IO.println usage
  | ["summary"] => Inspect.summary
  | ["article", code, n] =>
    let law ← Inspect.readLaw code
    let a ← Inspect.readArticle code n
    IO.println s!"《{law.title}》第{a.number}条\n{a.text}"
  | ["rules", code, n] => Inspect.showRules (← Inspect.readArticle code n) none
  | command :: code :: n :: inputs =>
    if command == "calc" then calculate (code :: n :: inputs)
    else if command == "eval" || command == "eval-json" then
      let a ← Inspect.readArticle code n
      let f ← Inspect.factsFrom a inputs
      if command == "eval-json" then IO.println (Inspect.evalJson a f).compress
      else Inspect.showRules a (some f)
    else throw <| IO.userError usage
  | _ => throw <| IO.userError usage
