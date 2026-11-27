import CivilCode.Codex

/-!
宋某祯诉周某身体权纠纷案。2020年4月28日，宋某祯在自愿参加的羽毛球
比赛中被对手周某击出的球打中右眼。法院认定杀球是正常技术动作，未认定
故意或重大过失。2021年1月4日一审驳回全部诉请，二审维持原判。

下列例子采用法院对自愿参赛、损害原因和主观过错的认定，检查第1176条
第一款对其他参加者责任请求的限制。法律适用时点沿用裁判认定。
案例来源为最高人民法院2022年2月25日发布的《人民法院贯彻实施民法典
典型案例（第一批）》案例十。https://www.court.gov.cn/zixun/xiangqing/347181.html
-/
namespace CivilCode.CourtCase
open CivilCode.Norm CivilCode.Codex

private def sportFacts : List String :=
  ["自愿参加有一定风险文体活动", "受其他参加者行为损害"]

private def restriction (facts : Facts) : Option Truth :=
  (art1176.find? fun rule =>
    rule.paragraph == 1 && rule.kind == .forbid &&
    rule.effect == "向该参加者请求侵权责任").map (fun rule => rule.applies facts)

/-- 依据个案已认定的事实，第1176条第一款限制宋某祯对周某的请求。 -/
theorem songBadminton : restriction
    { asserted := sportFacts, denied := ["该参加者故意或重大过失"] } = some .yes := by decide

/-- 反事实：若已经认定对方有重大过失，同款的请求限制即不适用。 -/
example : restriction
    { asserted := "该参加者故意或重大过失" :: sportFacts } = some .no := by decide

/-- 对方的故意或重大过失仍待认定时，暂不作出请求受限的结论。 -/
example : restriction { asserted := sportFacts } = some .unknown := by decide

end CivilCode.CourtCase
