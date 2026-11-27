import CivilCode.OwnersVote
import CivilCode.ContractGaps

/-!
在项目根目录用 `lake env lean examples/DraftingReview.lean` 复核。
本例对照两种写法在既有模型中的输出。人数及面积的归属、事实认定沿用模型的输入口径。
-/

namespace CivilCode.DraftingReview
open OwnersVote

/-- 第278条的制表方案。每一栏均明确分母，门槛转换为最小整数人数或面积单位。 -/
private def meetsParticipation (total participating : Nat) : Bool :=
  decide ((2 * total + 2) / 3 ≤ participating)

private def meetsConsent (m : Matter) (participating agreeing : Nat) : Bool :=
  match m with
  | .raiseRepairs | .rebuild | .repurposeCommon =>
      decide ((3 * participating + 3) / 4 ≤ agreeing)
  | _ => decide (participating / 2 + 1 ≤ agreeing)

theorem participationTableAgrees (b : Ballot) :
    (meetsParticipation b.totalPeople b.presentPeople &&
     meetsParticipation b.totalArea b.presentArea) = quorum b := by
  simp only [meetsParticipation, quorum]
  congr 1 <;> apply decide_eq_decide.mpr <;> omega

theorem consentTableAgrees (m : Matter) (b : Ballot) :
    (meetsConsent m b.presentPeople b.yesPeople &&
     meetsConsent m b.presentArea b.yesArea) = consent m b := by
  cases m <;> simp only [meetsConsent, consent] <;>
    congr 1 <;> apply decide_eq_decide.mpr <;> omega

/-- 六户面积均为100，四户参与，两户同意。改成“半数以上”会把平票变成通过。 -/
private def tiedVote : Ballot := ⟨6, 600, 4, 400, 2, 200⟩

example : decideVote .spendRepairs tiedVote = .insufficientConsent ∧
    quorum tiedVote = true ∧
    2 * tiedVote.yesPeople ≥ tiedVote.presentPeople ∧
    2 * tiedVote.yesArea ≥ tiedVote.presentArea := by decide

/-- 对使用维修资金的表决，两道门槛共同保证赞成票超过总数的三分之一。
    这里分别对人数和面积推导，不假设每户面积相同。 -/
theorem spendingSupportExceedsOneThird (b : Ballot)
    (participation : quorum b = true) (agreement : consent .spendRepairs b = true) :
    3 * b.yesPeople > b.totalPeople ∧ 3 * b.yesArea > b.totalArea := by
  simp [quorum] at participation
  simp [consent] at agreement
  constructor <;> omega

/-- 十二户各100面积单位，八户参与，五户同意。若另要求全体至少半数同意，
    这组数据在现有规则与提案下会产生不同结果。 -/
private def fiveOfTwelve : Ballot := ⟨12, 1200, 8, 800, 5, 500⟩

example : decideVote .spendRepairs fiveOfTwelve = .passed ∧
    2 * fiveOfTwelve.yesPeople < fiveOfTwelve.totalPeople ∧
    2 * fiveOfTwelve.yesArea < fiveOfTwelve.totalArea := by decide

open ContractGaps

/-- 第626条中只缺支付方式的情形。假定方式依第510条仍无法确定，
    且已经查明下列候选方式有利于实现合同目的。金额以分计。 -/
example :
    salePrice ⟨.established 1000000, .absent, .absent⟩
      (.established false) .absent (.established 1200000) =
        .resolved .agreed 1000000 ∧
    paymentMethod (gaps String) (.established "银行转账") =
        .resolved .statutory "银行转账" := by decide

end CivilCode.DraftingReview
