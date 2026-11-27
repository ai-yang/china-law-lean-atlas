import Std

/-!
《中华人民共和国增值税法》。法定税率与征收率分别表示。金额以人民币分输入，
销售额为不含税金额。乘法以百分之一分输出，保留精度。这里计算法律正文的基准结果；
专项减免、具体扣税凭证资格、应税交易归类及退税条件需要依适用期的配套规定认定。
-/
namespace ChinaTax.Vat

/-- 第9条的法定默认标准。销售额为年应征增值税销售额，以分计。 -/
def statutorySmall (annualSalesFen : Nat) : Bool :=
  decide (annualSalesFen ≤ 500000000)

inductive Rate where
  | thirteen | nine | six | zero
  deriving DecidableEq, Repr

def Rate.percent : Rate → Nat
  | .thirteen => 13
  | .nine => 9
  | .six => 6
  | .zero => 0

/-- 第10条。先认定国家规定的出口例外、跨境零税率范围和交易类别，再选取组别。 -/
inductive TaxableGroup where
  | ordinaryGoodsProcessingMovableLeasesOrImports
  | listedReducedGoodsOrServices
  | residualServicesOrIntangibles
  | qualifyingGoodsExport
  | qualifyingCrossBorderServicesOrIntangibles
  deriving DecidableEq, Repr

def rateFor : TaxableGroup → Rate
  | .ordinaryGoodsProcessingMovableLeasesOrImports => .thirteen
  | .listedReducedGoodsOrServices => .nine
  | .residualServicesOrIntangibles => .six
  | .qualifyingGoodsExport | .qualifyingCrossBorderServicesOrIntangibles => .zero

/-- 第16条。不含税销售额 × 已认定的适用税率。 -/
def outputTaxHundredthFen (netSalesFen : Nat) (rate : Rate) : Nat :=
  netSalesFen * rate.percent

/-- 第11、14条。适用简易计税、按法定3%计算，收入为不含税销售额。 -/
def simpleTaxHundredthFen (netSalesFen : Nat) : Nat := netSalesFen * 3

/-- 第14条第三款。国务院另有规定时应另行确定计税价格。 -/
def importTaxHundredthFen (customsValueFen dutyFen consumptionTaxFen : Nat)
    (rate : Rate) : Nat :=
  outputTaxHundredthFen (customsValueFen + dutyFen + consumptionTaxFen) rate

/-- 第14、21条。两项结果均与输入使用相同单位。留抵差额须按国务院规定
选择以后期间抵扣或申请退还，差额本身不代表已核准的现金退款。 -/
structure Settlement where
  payable : Nat
  excessInput : Nat
  deriving DecidableEq, Repr

/-- 一般计税的当期销项和当期可抵扣进项。两项金额已完成口径审核，且不含历史留抵。 -/
def general (outputTax deductibleInputTax : Nat) : Settlement :=
  ⟨outputTax - deductibleInputTax, deductibleInputTax - outputTax⟩

theorem balance (outputTax inputTax : Nat) :
    outputTax + (general outputTax inputTax).excessInput =
    inputTax + (general outputTax inputTax).payable := by
  simp only [general]
  omega

theorem payableOrExcessZero (outputTax inputTax : Nat) :
    (general outputTax inputTax).payable = 0 ∨
    (general outputTax inputTax).excessInput = 0 := by
  simp only [general]
  omega

theorem equalTaxesClearBalance (tax : Nat) : general tax tax = ⟨0, 0⟩ := by
  simp [general]

/-- 第23条。输入已查明的起征点及相同计税期间的销售额，两者以分计。
该函数仅报告法条的起征点效果；其他免减及阶段性政策单独判断。 -/
inductive ThresholdResult where
  | exemptBelow | fullSalesBase (netSalesFen : Nat)
  deriving DecidableEq, Repr

def smallThreshold (netSalesFen thresholdFen : Nat) : ThresholdResult :=
  if netSalesFen < thresholdFen then .exemptBelow else .fullSalesBase netSalesFen

theorem exactlyAtThreshold (thresholdFen : Nat) :
    smallThreshold thresholdFen thresholdFen = .fullSalesBase thresholdFen := by
  simp [smallThreshold]

example : statutorySmall 500000000 = true ∧ statutorySmall 500000001 = false := by decide
example : general 13000 15000 = ⟨0, 2000⟩ ∧ general 13000 10000 = ⟨3000, 0⟩ := by decide
example : outputTaxHundredthFen 1 .thirteen = 13 ∧ simpleTaxHundredthFen 1 = 3 := by decide
example : importTaxHundredthFen 100000 4000 1000 .nine = 945000 := by decide
example : rateFor .qualifyingCrossBorderServicesOrIntangibles = .zero ∧
    rateFor .residualServicesOrIntangibles = .six := by decide
example : smallThreshold 999 1000 = .exemptBelow ∧
    smallThreshold 1000 1000 = .fullSalesBase 1000 := by decide

end ChinaTax.Vat
