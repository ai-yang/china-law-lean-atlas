import Std

/-!
《个人所得税法》（2018年修正）第三、六条及附表。计算以人民币分输入。
annualTax100、businessTax100、monthlyTax100 的输入已经扣除适用费用并认定应税，
返回法定税率下税额的精确百分之一分。税收优惠、境外抵免、预缴和结算舍入另行处理。
-/
namespace ChinaTax.Personal

/-- 一个截止于指定金额的边际税档；无上限一档的税率单独传入。 -/
abbrev Band := Nat × Nat

/-- 税率表一，有限档上界（元）和边际税率（百分数）。 -/
def annualBands : List Band :=
  [(36000, 3), (144000, 10), (300000, 20), (420000, 25), (660000, 30), (960000, 35)]

/-- 税率表二，金额单位与表一相同。 -/
def businessBands : List Band :=
  [(30000, 5), (90000, 10), (300000, 20), (500000, 30)]

/-- 统一量纲。税档上界与所得额均已转换成相同货币单位。
返回值为该单位的百分之一，以便在档间相加时保留精度。 -/
def marginalCharge (income lower topRate : Nat) : List Band → Nat
  | [] => (income - lower) * topRate
  | (cap, rate) :: tail =>
      (min income cap - lower) * rate + marginalCharge income cap topRate tail

private def scaledBands (bands : List Band) (unitsPerYuan periods : Nat) : List Band :=
  bands.map fun (cap, rate) => (cap * unitsPerYuan / periods, rate)

/-- 居民综合所得的年度应纳税所得额（分）→ 税额（百分之一分）。 -/
def annualTax100 (taxableFen : Nat) : Nat :=
  marginalCharge taxableFen 0 45 (scaledBands annualBands 100 1)

/-- 经营所得的年度应纳税所得额（分）→ 税额（百分之一分）。 -/
def businessTax100 (taxableFen : Nat) : Nat :=
  marginalCharge taxableFen 0 35 (scaledBands businessBands 100 1)

/-- 非居民四项所得，按表一将各级上界除以12。输入为月工资薪金应税额或
一次劳务、稿酬、特许权使用费的应税收入额，单位为分。 -/
def monthlyTax100 (taxableFen : Nat) : Nat :=
  marginalCharge taxableFen 0 45 (scaledBands annualBands 100 12)

/-- 第六条，非居民工资薪金每月减除五千元。 -/
def wageTaxableFen (monthlyGrossFen : Nat) : Nat := monthlyGrossFen - 500000

/-- 第六条，年度四类收入（单位为分）折算为法定收入额（百分之一分）。
劳务和特许权减除20%费用，稿酬在减除费用后再折为70%。 -/
def comprehensiveIncome100 (salary labor manuscript royalties : Nat) : Nat :=
  salary * 100 + labor * 80 + manuscript * 56 + royalties * 80

/-- 居民年度综合所得，输入已按法定条件核准的各项扣除（单位分）。
金额以百分之一分保留收入额折算的精度。 -/
def comprehensiveBase100 (salary labor manuscript royalties special additional other : Nat) : Nat :=
  comprehensiveIncome100 salary labor manuscript royalties -
    (6000000 + special + additional + other) * 100

/-- 输入已折算的应税基数（百分之一分），税额单位进一步细化为万分之一分。 -/
def comprehensiveTax10000 (base100 : Nat) : Nat :=
  marginalCharge base100 0 45 (scaledBands annualBands 10000 1)

/-- 已认定符合法定扣除条件的经营成本、费用和损失（分）。 -/
def businessBaseFen (gross costs expenses losses : Nat) : Nat :=
  gross - (costs + expenses + losses)

/-- 第三条第（三）项20%法定税率，以分输入、百分之一分输出。 -/
def proportionalTax100 (taxableFen : Nat) : Nat := taxableFen * 20

/-- 第六条每次财产租赁收入的一般费用扣除，不含其他另行认定的减免。 -/
def rentalBase100 (incomeFen : Nat) : Nat :=
  if incomeFen ≤ 400000 then (incomeFen - 80000) * 100 else incomeFen * 80

/-- 第七条。仅处理中国法下对相应境外所得已算出的抵免限额（分）。 -/
def foreignCreditFen (foreignTax domesticLimit : Nat) : Nat := min foreignTax domesticLimit

/-- 固定同一档表后，任何金额增加均不会降低按档计算的税额。 -/
theorem marginalCharge_monotone (bands : List Band) (smaller larger topRate : Nat)
    (h : smaller ≤ larger) (lower : Nat) :
    marginalCharge smaller lower topRate bands ≤ marginalCharge larger lower topRate bands := by
  induction bands generalizing lower with
  | nil => exact Nat.mul_le_mul_right _ (Nat.sub_le_sub_right h _)
  | cons band tail ih =>
    rcases band with ⟨cap, rate⟩
    have minLe : min smaller cap ≤ min larger cap :=
      Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left ..) h, Nat.min_le_right ..⟩
    exact Nat.add_le_add
      (Nat.mul_le_mul_right _ (Nat.sub_le_sub_right minLe _)) (ih cap)

theorem annualTax_monotone {lower upper : Nat} (h : lower ≤ upper) :
    annualTax100 lower ≤ annualTax100 upper := marginalCharge_monotone _ _ _ _ h _

theorem businessTax_monotone {lower upper : Nat} (h : lower ≤ upper) :
    businessTax100 lower ≤ businessTax100 upper := marginalCharge_monotone _ _ _ _ h _

theorem monthlyTax_monotone {lower upper : Nat} (h : lower ≤ upper) :
    monthlyTax100 lower ≤ monthlyTax100 upper := marginalCharge_monotone _ _ _ _ h _

theorem foreignCredit_within_limit (paid cap : Nat) : foreignCreditFen paid cap ≤ cap :=
  Nat.min_le_right ..

-- 逐一检查每一档的最后一分和下一档的第一分。每个元素为边界（分）、两侧的税率。
private def checkEdges (tax : Nat → Nat) (edges : List (Nat × Nat × Nat)) : Bool :=
  edges.all fun (edge, left, right) =>
    tax edge == tax (edge - 1) + left && tax (edge + 1) == tax edge + right

example : checkEdges annualTax100 [(3600000,3,10), (14400000,10,20), (30000000,20,25),
    (42000000,25,30), (66000000,30,35), (96000000,35,45)] = true := by decide
example : checkEdges businessTax100 [(3000000,5,10), (9000000,10,20), (30000000,20,30),
    (50000000,30,35)] = true := by decide
example : checkEdges monthlyTax100 [(300000,3,10), (1200000,10,20), (2500000,20,25),
    (3500000,25,30), (5500000,30,35), (8000000,35,45)] = true := by decide
example : annualTax100 3600100 = 10801000 := by decide
example : businessTax100 60000000 = 1445000000 := by decide
example : monthlyTax100 (wageTaxableFen 800000) = 900000 := by decide
example : comprehensiveIncome100 0 0 1 0 = 56 := by decide
example : comprehensiveBase100 6000000 0 0 0 0 0 0 = 0 := by decide
example : comprehensiveTax10000 (comprehensiveBase100 9600000 0 1 0 0 0 0) =
    1080000560 := by decide
example : rentalBase100 400000 = 32000000 ∧ rentalBase100 400001 = 32000080 := by decide

end ChinaTax.Personal
