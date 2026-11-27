import CivilCode.Deposit

/-!
民法典第584、586—588条与《民法典合同编通则司法解释》第68条。
以下两组检查分别处理已接受部分履行的定金基数、全合同定金罚则与损失差额。
两组场景的金额不相加。出处见最高人民法院公布的原文：
https://www.court.gov.cn/zixun/xiangqing/233181.html
https://www.court.gov.cn/zixun/xiangqing/419382.html
-/
namespace LawReview.Civil
open CivilCode.Deposit

/-- 部分履行已经被接受。用同质同价的批次表示已经认定的履行比例。
  全合同分支还假设已经主张按合同整体适用，且未履行部分导致合同目的不能实现。
  返回定金基数的分子；分母为批次总数，金额单位为五分之一分。
  交叉相乘保留精确比例，无需假设最后结算时的舍入方法。 -/
def penaltyBaseNumerator (priceFen paidFen totalLots : Nat)
    (unfulfilled : Fin (totalLots + 1)) (_positive : 0 < totalLots)
    (wholeContractGrounds : Bool) : Nat :=
  effectiveFifths priceFen paidFen * (if wholeContractGrounds then totalLots else unfulfilled.val)

theorem proportionalBaseBound (priceFen paidFen totalLots : Nat)
    (unfulfilled : Fin (totalLots + 1)) (h : 0 < totalLots) :
    penaltyBaseNumerator priceFen paidFen totalLots unfulfilled h false ≤
      effectiveFifths priceFen paidFen * totalLots := by
  exact Nat.mul_le_mul_left _ (Nat.lt_succ_iff.mp unfulfilled.isLt)

/-- 合同10万元，交付定金2万元；十批同价货物，接受九批，只余一批。
  按比例适用时所涉定金基数2,000元。
  若认定该批缺失使整体目的落空并主张整体罚则，演算的基数是20,000元。
  金额仅表示适用罚则的基数；已履行部分抵价、最终返还总额另行判断。 -/
theorem oneOutstandingLot :
    penaltyBaseNumerator 10000000 2000000 10 ⟨1, by decide⟩ (by decide) false =
      (2000 * 500) * 10 ∧
    penaltyBaseNumerator 10000000 2000000 10 ⟨1, by decide⟩ (by decide) true =
      (20000 * 500) * 10 := by decide

/-- 原项目的专用函数把部分履行等其他情形留给事实审查。 -/
example : outcome 10000000 2000000 .otherOrUnresolved = .needsAssessment := by decide

/-- 收受方一方根本违约，致使合同目的不能实现；适用定金条款。
  损失已经依法认定，金额不含定金本金，并已请求、获支持相应损失差额。
  d 是有效定金，loss 是可赔损失，两者单位相同。 -/
def transferToPayer (d loss : Nat) : Nat := 2 * d + (loss - d)

theorem principalPlusRemedy (d loss : Nat) :
    transferToPayer d loss = d + max d loss := by
  simp [transferToPayer]
  omega

/-- 对给付方，应收总额由本金与净救济组成。主合同10万元、实交2万元，
  可赔损失3万元；双倍返还项4万元，超出定金的损失1万元，合计5万元。 -/
theorem lossAboveDeposit :
    outcome 10000000 2000000 .recipientBreachDefeatsPurpose = .returnDouble (40000 * 500) ∧
    transferToPayer (effectiveFifths 10000000 2000000) (30000 * 500) = 50000 * 500 := by
  decide

/-! 第1127、1128、1152条的顺序边界。遗产在民法典施行后依照法定继承处理；
原被继承人甲无第一顺序继承人，乙是甲已先亡的兄弟的唯一子女，丙是乙的独女和唯一
继承人。无遗嘱、遗赠扶养协议、丧失资格或放弃继承；不涉第1131条酌分请求。
这里只追踪丙能否循此亲属支系取得份额。日期已查明；同日无法区分先后时需另审。
第1128条第二款将旁系代位限定在被继承人兄弟姐妹的子女。 -/
inductive SharePath where
  | directRepresentation | transmittedShare | noShareByTheseRoutes | outsideScenario
  deriving DecidableEq, Repr

/-- 考察甲的兄弟姐妹一支。maxGeneration 从该兄弟姐妹本人向下数代。
  现行第1128条第二款填1，假设扩至孙辈的政策方案填2。 -/
def grandniecePath (maxGeneration originalDeath parentDeath partition : Nat) : SharePath :=
  if parentDeath < originalDeath then
    if 2 ≤ maxGeneration then .directRepresentation else .noShareByTheseRoutes
  else if originalDeath < parentDeath && parentDeath < partition && 1 ≤ maxGeneration then
    .transmittedShare
  else .outsideScenario

/-- 固定甲第10天死亡、第30天分割。仅改变乙死亡时间即可产生不同继承路径。
  假设将旁系代位扩及兄弟姐妹的孙辈，早亡一组转为直接代位，晚亡一组仍为转继承。 -/
theorem survivalChangesRoute :
    grandniecePath 1 10 9 30 = .noShareByTheseRoutes ∧
    grandniecePath 1 10 11 30 = .transmittedShare ∧
    grandniecePath 2 10 9 30 = .directRepresentation ∧
    grandniecePath 2 10 11 30 = .transmittedShare := by decide

end LawReview.Civil
