import Std

namespace ChinaTax.Money

/-- 命令行金额以人民币元输入，至多两位小数。全程用整数。 -/
def parseFen (s : String) : Option Nat := do
  match s.splitOn "." with
  | [whole] => return (← whole.toNat?) * 100
  | [whole, cents] =>
    guard (cents.length == 1 || cents.length == 2)
    let n ← whole.toNat?
    let p ← cents.toNat?
    return n * 100 + p * (if cents.length == 1 then 10 else 1)
  | _ => none

private def decimalYuan (value digits : Nat) : String :=
  let scale := 10 ^ digits
  let rest := toString (value % scale)
  let pad := String.mk (List.replicate (digits - rest.length) '0')
  s!"{value / scale}.{pad}{rest} 元"

/-- 百分之一分转为元。保留四位小数，无隐含舍入。 -/
def exactYuan (hundredthFen : Nat) : String := decimalYuan hundredthFen 4

/-- 稿酬收入额折算后再乘税率，保留到万分之一分。 -/
def exactYuan6 (tenThousandthFen : Nat) : String := decimalYuan tenThousandthFen 6

#guard parseFen "36000.01" == some 3600001
#guard parseFen "3.5" == some 350
#guard (["-1", "0.001", ""].map parseFen).all Option.isNone
#guard exactYuan 3 == "0.0003 元"

end ChinaTax.Money
