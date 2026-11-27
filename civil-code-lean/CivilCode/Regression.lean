import CivilCode.Codex

/-! 从固定底本手工选取输入和期望法律效果。测试同时匹配款、规范类型和效果，
并在给定事实下实际求值。每组相邻样例只改变与法条有关的事实。 -/
namespace CivilCode.Regression
open Norm Codex

private def hasResult (rules : Array Rule) (p : Nat) (k : Kind) (effect : String)
    (f : Facts) (expected : Truth) : Bool :=
  rules.any fun r =>
    r.paragraph == p && r.kind == k && r.effect == effect && r.applies f == expected

-- 总则。成年年龄及意外失踪的二年/通常失踪的四年规则。
#guard hasResult art17 1 .status "成年人" { quantities := [("年龄", 18)] } .yes
#guard hasResult art17 1 .status "成年人" { quantities := [("年龄", 17)] } .no
#guard hasResult art46 1 .power "利害关系人可以向人民法院申请宣告该自然人死亡"
  { quantities := [("下落不明年数", 2)], asserted := ["因意外事件下落不明"] } .yes
#guard hasResult art46 1 .power "利害关系人可以向人民法院申请宣告该自然人死亡"
  { quantities := [("下落不明年数", 2)], denied := ["因意外事件下落不明"] } .no
#guard hasResult art46 1 .power "利害关系人可以向人民法院申请宣告该自然人死亡"
  { quantities := [("下落不明年数", 4)] } .yes

-- 物权。另有出租约定只影响出租限制。担保价款的抵押权还须审查登记和留置权。
#guard hasResult art369 1 .forbid "居住权不得转让、继承"
  { asserted := ["居住权", "当事人另有出租约定"] } .yes
#guard hasResult art369 1 .forbid "设立居住权的住宅不得出租"
  { asserted := ["住宅设有居住权", "当事人另有出租约定"] } .no
#guard hasResult art369 1 .forbid "设立居住权的住宅不得出租"
  { asserted := ["住宅设有居住权"] } .unknown
private def purchaseMoney (n : Nat) (competingLien : Bool) : Facts :=
  { asserted := ["动产抵押担保的主债权是抵押物的价款", "交付后已办理抵押登记"] ++
      (if competingLien then ["竞争权利人为留置权人"] else [])
    denied := if competingLien then [] else ["竞争权利人为留置权人"]
    quantities := [("按期间规则计算的交付后登记日数", n)] }
#guard hasResult art416 1 .priority "该抵押权人优先于抵押物买受人的其他担保物权人受偿"
  (purchaseMoney 10 false) .yes
#guard hasResult art416 1 .priority "该抵押权人优先于抵押物买受人的其他担保物权人受偿"
  (purchaseMoney 11 false) .no
#guard hasResult art416 1 .priority "该抵押权人优先于抵押物买受人的其他担保物权人受偿"
  (purchaseMoney 10 true) .no

-- 合同。不能达成补充协议才进入相关条款与交易习惯路径。
#guard hasResult art510 1 .procedure "依相关条款或交易习惯确定"
  { asserted := ["合同生效", "合同内容欠缺或不明", "补充协议不成"] } .yes
#guard hasResult art510 1 .procedure "依相关条款或交易习惯确定"
  { asserted := ["合同生效", "合同内容欠缺或不明"], denied := ["补充协议不成"] } .no
#guard hasResult art626 1 .duty "买受人依约定数额和方式支付"
  { asserted := ["买卖价款数额及支付方式已约定"] } .yes
#guard hasResult art626 1 .procedure "依510条补充确定，仍不能确定时数额依511条第二项、方式依第五项处理"
  { asserted := ["买卖价款数额或支付方式欠缺或不明"] } .yes

-- 人格权。在同意、法定许可、公开信息处理例外之间分别改变事实。
#guard hasResult art1019 1 .forbid "制作、使用、公开他人肖像"
  { denied := ["肖像权人同意", "法律另有允许使用肖像的规定"] } .yes
#guard hasResult art1019 1 .forbid "制作、使用、公开他人肖像"
  { asserted := ["法律另有允许使用肖像的规定"], denied := ["肖像权人同意"] } .no
#guard hasResult art1036 1 .exception "行为人不承担本条所指民事责任"
  { asserted := ["处理个人信息", "合理处理本人自行公开或其他已合法公开信息"],
    denied := ["本人明确拒绝", "处理侵害本人重大利益"] } .yes
#guard hasResult art1036 1 .exception "行为人不承担本条所指民事责任"
  { asserted := ["处理个人信息", "合理处理本人自行公开或其他已合法公开信息", "本人明确拒绝"],
    denied := ["在本人或监护人同意范围内合理处理", "为维护公共利益或本人合法权益合理实施其他行为"] } .no

-- 婚姻家庭。到龄各取临界点。离婚登记后一个三十日期间有独立效果。
#guard hasResult art1047 1 .status "双方达到一般法定婚龄"
  { quantities := [("男方周岁", 22), ("女方周岁", 20)] } .yes
#guard hasResult art1047 1 .status "双方达到一般法定婚龄"
  { quantities := [("男方周岁", 21), ("女方周岁", 20)] } .no
#guard hasResult art1047 1 .status "双方达到一般法定婚龄"
  { quantities := [("男方周岁", 22)] } .unknown
#guard hasResult art1077 2 .status "视为撤回离婚登记申请"
  { asserted := ["届满后的法定三十日期间已届满", "双方未申请发给离婚证"] } .yes
#guard hasResult art1077 2 .status "视为撤回离婚登记申请"
  { asserted := ["双方未申请发给离婚证"], denied := ["届满后的法定三十日期间已届满"] } .no

-- 继承。继承人与受遗赠人沉默的后果相异，见证人身份另行判断。
#guard hasResult art1124 1 .status "视为接受继承"
  { asserted := ["继承开始", "继承人未作放弃表示"] } .yes
#guard hasResult art1124 2 .status "视为放弃受遗赠"
  { asserted := ["受遗赠六十日法定期间届满", "受遗赠人未作表示"] } .yes
#guard hasResult art1140 1 .forbid "担任遗嘱见证人"
  { asserted := ["受遗赠人"] } .yes

-- 侵权。推定过错容许反证。具有人身意义的特定物涉及故意或者重大过失的门槛。
#guard hasResult art1165 2 .liability "行为人承担侵权责任"
  { asserted := ["侵害民事权益造成损害", "法律推定行为人有过错"], denied := ["行为人证明没有过错"] } .yes
#guard hasResult art1165 2 .liability "行为人承担侵权责任"
  { asserted := ["侵害民事权益造成损害", "法律推定行为人有过错", "行为人证明没有过错"] } .no
#guard hasResult art1183 2 .right "受害人可请求精神损害赔偿"
  { asserted := ["重大过失", "侵害自然人具有人身意义的特定物", "造成严重精神损害"] } .yes
#guard hasResult art1183 2 .right "受害人可请求精神损害赔偿"
  { asserted := ["侵害自然人具有人身意义的特定物", "造成严重精神损害"], denied := ["故意", "重大过失"] } .no

-- 附则。施行日期严格取自公布文本。此处检验固定日期，案情的溯及力另行判断。
#guard hasResult art1259 1 .definition "包括本数"
  { asserted := ["民法用语为以上、以下、以内或届满"] } .yes
#guard hasResult art1259 1 .definition "不包括本数"
  { asserted := ["民法用语为不满、超过或以外"] } .yes
private def enactment := "民法典施行，婚姻法、继承法、民法通则、收养法、担保法、合同法、物权法、侵权责任法、民法总则同时废止"
#guard hasResult art1260 1 .status enactment { quantities := [("公历日期", 20201231)] } .no
#guard hasResult art1260 1 .status enactment { quantities := [("公历日期", 20210101)] } .yes

end CivilCode.Regression
