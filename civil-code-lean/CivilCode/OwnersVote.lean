import Std

namespace CivilCode.OwnersVote

/-- 第278条。人数和专有部分面积的分母分别由调用者依实际权属关系认定。
    面积须采用同一最小计量单位。同意数/面积限于参与表决的业主。 -/
structure Ballot where
  totalPeople : Nat
  totalArea : Nat
  presentPeople : Nat
  presentArea : Nat
  yesPeople : Nat
  yesArea : Nat
  deriving Repr

inductive Matter where
  | rulesOfProcedure | managementRules | electCommittee | appointManager
  | spendRepairs | raiseRepairs | rebuild | repurposeCommon | otherMajor
  deriving Repr, DecidableEq

inductive VoteResult where
  | inconsistentCounts | insufficientParticipation | insufficientConsent | passed
  deriving Repr, DecidableEq

private def sane (b : Ballot) : Bool :=
  b.totalPeople > 0 && b.totalArea > 0 &&
  b.yesPeople ≤ b.presentPeople && b.presentPeople ≤ b.totalPeople &&
  b.yesArea ≤ b.presentArea && b.presentArea ≤ b.totalArea &&
  (b.yesPeople == 0) == (b.yesArea == 0) &&
  (b.presentPeople == b.yesPeople) == (b.presentArea == b.yesArea) &&
  (b.totalPeople == b.presentPeople) == (b.totalArea == b.presentArea)

def quorum (b : Ballot) : Bool :=
  3 * b.presentPeople ≥ 2 * b.totalPeople && 3 * b.presentArea ≥ 2 * b.totalArea

def consent (m : Matter) (b : Ballot) : Bool :=
  match m with
  | .raiseRepairs | .rebuild | .repurposeCommon =>
      4 * b.yesPeople ≥ 3 * b.presentPeople && 4 * b.yesArea ≥ 3 * b.presentArea
  | _ => 2 * b.yesPeople > b.presentPeople && 2 * b.yesArea > b.presentArea

def decideVote (m : Matter) (b : Ballot) : VoteResult :=
  if !sane b then .inconsistentCounts
  else if !quorum b then .insufficientParticipation
  else if consent m b then .passed else .insufficientConsent

theorem passedRequiresQuorum (m : Matter) (b : Ballot)
    (h : decideVote m b = .passed) : quorum b = true := by
  cases hs : sane b <;> cases hq : quorum b <;> simp_all [decideVote]

theorem passingForRepairsRequiresThreeQuarters (b : Ballot)
    (h : decideVote .raiseRepairs b = .passed) :
    4 * b.yesPeople ≥ 3 * b.presentPeople ∧ 4 * b.yesArea ≥ 3 * b.presentArea := by
  cases hs : sane b <;> cases hq : quorum b <;> cases hc : consent .raiseRepairs b <;>
    simp_all [decideVote, consent]

/-- 第301条。范围限定为处分、重大修缮、改变共有物性质或用途。
    份额传入同分母的非负整数单位；另有约定时返回交由约定判断。 -/
inductive Ownership where | byShares | joint deriving Repr, DecidableEq
inductive ConsentResult where | invalidCounts | useAgreement | sufficient | insufficient
  deriving Repr, DecidableEq

def coownerConsent (o : Ownership) (differentAgreement : Bool)
    (consenting total : Nat) : ConsentResult :=
  if total = 0 ∨ consenting > total then .invalidCounts
  else if differentAgreement then .useAgreement
  else
    let enough := match o with
      | .byShares => decide (3 * consenting ≥ 2 * total)
      | .joint => consenting == total
    if enough then .sufficient else .insufficient

example : decideVote .raiseRepairs ⟨6, 600, 4, 400, 3, 300⟩ = .passed := by decide
example : decideVote .raiseRepairs ⟨6, 600, 4, 400, 3, 299⟩ = .insufficientConsent := by decide
example : decideVote .spendRepairs ⟨6, 600, 4, 400, 3, 299⟩ = .passed := by decide
example : decideVote .spendRepairs ⟨6, 600, 4, 400, 2, 201⟩ = .insufficientConsent := by decide
example : decideVote .rebuild ⟨6, 600, 4, 399, 4, 399⟩ = .insufficientParticipation := by decide
example : decideVote .electCommittee ⟨6, 600, 4, 400, 5, 300⟩ = .inconsistentCounts := by decide
example : coownerConsent .byShares false 2 3 = .sufficient := by decide
example : coownerConsent .joint false 2 3 = .insufficient := by decide
example : coownerConsent .joint true 2 3 = .useAgreement := by decide
example : coownerConsent .byShares false 4 3 = .invalidCounts := by decide

end CivilCode.OwnersVote
