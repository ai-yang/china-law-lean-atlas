import Std

/-!
民法典总则编：自然人亲自实施民事法律行为时的行为能力问题。
文本基准见 https://www.court.gov.cn/zixun/xiangqing/233181.html 。
周岁、辨认能力、收入来源、法定代理人身份与行为是否相适应均为已查明的事实。
相适应性的认定标准另见民法典总则编司法解释第五条。
本模块的能力结论仅供下游规则引用。代理人代为实施的行为、身份行为的特别条件、
第24条的申请和法院认定程序、第146条起的其他效力瑕疵都在模块范围以外。
-/

namespace CivilCode.Capacity

inductive Understanding where
  | absent | partialRecognition | complete
  deriving DecidableEq, Repr

inductive Level where
  | noCapacity | limited | full
  deriving DecidableEq, Repr

/-- 第17条。年龄以行为时已满周岁计。 -/
def adult (age : Nat) : Bool := decide (18 ≤ age)

/-- 第17—22条。none 表示本模型将该组交叉事实留给法律审查。
第18条第2款对以自己的劳动收入为主要生活来源的未成年人作了特别规定；
此类人若只能部分辨认行为且未满18周岁，第22条文字以成年人为对象，
这里不自行决定交叉适用的结果。完全不能辨认的另依第21条第2款。
-/
def classify (age : Nat) (understanding : Understanding)
    (ownLaborMainSupport : Bool) : Option Level :=
  if age < 8 then some .noCapacity
  else match understanding with
    | .absent => some .noCapacity
    | .partialRecognition =>
        if !adult age && decide (16 ≤ age) && ownLaborMainSupport then none
        else some .limited
    | .complete =>
        if adult age || (decide (16 ≤ age) && ownLaborMainSupport) then some .full
        else some .limited

/-- 第145条第1款。相适应性是对本次行为的判断；年龄、价款单独都不足以确定。 -/
structure Act where
  purelyBeneficial : Bool
  appropriate : Bool
  deriving Repr

/-- 法定代理人对需要授权的行为的处理及第145条第2款撤销情况，按发生顺序更新。 -/
inductive Authorization where
  | awaiting | consented | ratified | refused | withdrawn
  deriving DecidableEq, Repr

inductive Event where
  | ratification | refusal
  /-- 法定代理人已收到催告且依法计算的三十日期间已经届满，期间内未作表示。 -/
  | silenceAfterDemandDeadline
  /-- 善意与否是已认定事实。此事件表示撤销通知已发生效力。 -/
  | withdrawalNotice (goodFaith : Bool)
  deriving DecidableEq, Repr

/-- 第145条第2款。对需授权的行为，在行为作出时按有无事先同意取初始状态；
其后按时间先后输入事件。期限届满和通知生效的日期需由调用方依法确定。 -/
def advance (auth : Authorization) (event : Event) : Authorization :=
  match auth with
  | .awaiting =>
    match event with
    | .ratification => .ratified
    | .refusal | .silenceAfterDemandDeadline => .refused
    | .withdrawalNotice goodFaith => if goodFaith then .withdrawn else .awaiting
  | finalState => finalState

inductive CapacityEffect where
  | requirementMet | voidByArt144 | pendingRatification | ratificationRefused | withdrawn
  deriving DecidableEq, Repr

/-- 第18—22、144、145条在行为能力维度的结论；调用者提供行为人亲自实施的行为。 -/
def assess (level : Level) (act : Act) (auth : Authorization) : CapacityEffect :=
  match level with
  | .noCapacity => .voidByArt144
  | .full => .requirementMet
  | .limited =>
    if act.purelyBeneficial || act.appropriate then .requirementMet
    else match auth with
      | .consented | .ratified => .requirementMet
      | .awaiting => .pendingRatification
      | .refused => .ratificationRefused
      | .withdrawn => .withdrawn

/-- 第143条的三项一般要件。返回 false 时仅说明此处未满足这一组充分条件；
例如违反强制性规定时，第153条中例外规定仍需单独审查。
返回 true 表示满足第143条清单；特别规定及撤销事由另外审查。 -/
def meetsArt143 (capacity : CapacityEffect)
    (genuineIntent compliesWithMandatoryRules accordsWithPublicOrderAndMorals : Bool) : Bool :=
  decide (capacity = .requirementMet) && genuineIntent &&
    compliesWithMandatoryRules && accordsWithPublicOrderAndMorals

/-- 第20、144条。未满八周岁者亲自实施的行为，代理人事后追认也无法补足。 -/
theorem underEight_personalAct (age : Nat) (young : age < 8)
    (u : Understanding) (labor : Bool) (act : Act) (auth : Authorization) :
    (classify age u labor).map (fun level => assess level act auth) = some .voidByArt144 := by
  simp [classify, young, assess]

/-- 第17、18条。满足劳动收入条件、能完全辨认自己行为的16—17岁自然人仍属未成年人。 -/
theorem workingMinor (age : Nat) (oldEnough : 16 ≤ age) (minor : age < 18) :
    adult age = false ∧ classify age .complete true = some .full := by
  have notUnderEight : ¬ age < 8 := by omega
  have notAdult : ¬ 18 ≤ age := by omega
  simp [adult, classify, notUnderEight, oldEnough, notAdult]

/-- 第21条。不能辨认自己行为时，年龄或劳动收入均不能单独产生完全行为能力。 -/
theorem absentUnderstanding (age : Nat) (labor : Bool) :
    classify age .absent labor = some .noCapacity := by
  by_cases h : age < 8 <;> simp [classify, h]

/-- 第145条第1款。纯获利益或相适应的行为均无需追认。 -/
theorem limitedIndependent (act : Act) (auth : Authorization)
    (allowed : act.purelyBeneficial = true ∨ act.appropriate = true) :
    assess .limited act auth = .requirementMet := by
  rcases allowed with h | h <;> simp [assess, h]

/-- 第145条第2款。先追认再收到善意相对人的撤销通知，与先撤销再试图追认结果不同。 -/
theorem ratificationOrderMatters :
    advance (advance .awaiting .ratification) (.withdrawalNotice true) ≠
    advance (advance .awaiting (.withdrawalNotice true)) .ratification := by decide

/-- 将“所有未成年人都不能独立实施此行为”作为候选命题，在0—17周岁枚举反例。
此搜索固定可完全辨认、劳动收入为主要生活来源，且行为非纯获利益、与其状况不相适应。 -/
def searchIndependentMinors : List Nat :=
  (List.range 18).filter fun age =>
    (classify age .complete true).map
      (fun level => assess level ⟨false, false⟩ .awaiting) == some .requirementMet

theorem searchIndependentMinors_result : searchIndependentMinors = [16, 17] := by decide

-- 边界输入和发生顺序；decide 通过 Lean 内核核验具体值。
example : classify 7 .complete false = some .noCapacity := by decide
example : classify 8 .complete false = some .limited := by decide
example : classify 15 .complete true = some .limited := by decide
example : classify 16 .complete false = some .limited := by decide
example : classify 16 .partialRecognition true = none := by decide
example : classify 18 .complete false = some .full := by decide
example : classify 18 .partialRecognition false = some .limited := by decide
example : assess .limited ⟨false, false⟩ .consented = .requirementMet := by decide
example : assess .limited ⟨false, false⟩ .ratified = .requirementMet := by decide
example : advance .awaiting (.withdrawalNotice false) = .awaiting := by decide
example : advance .awaiting .silenceAfterDemandDeadline = .refused := by decide
example : meetsArt143 .requirementMet true true false = false := by decide
example : meetsArt143 .pendingRatification true true true = false := by decide
example : meetsArt143 .requirementMet true true true = true := by decide

/-- 最高法《网络消费典型案例》案例3，张某某诉某数码科技有限公司：
2022年，2011年出生的女孩四次购买点卡，共5949.87元。裁判认定不相适应，
法定代理人不予追认。将上述裁判认定作为输入；本例验证追认环节的结论。
原文仅给出生年份，10与11两种可能的已满周岁均检验。无能力减损、劳动收入非主要
生活来源为计算年龄分类时的示例输入；个案材料直接确认其为限制民事行为能力人。
款项返还及其金额另依其他规则。
https://www.court.gov.cn/zixun/xiangqing/393481.html -/
theorem spcGameCardCase :
    [10, 11].all (fun age =>
      (classify age .complete false).map
        (fun level => assess level ⟨false, false⟩ (advance .awaiting .refusal)) ==
        some .ratificationRefused) = true := by decide

end CivilCode.Capacity
