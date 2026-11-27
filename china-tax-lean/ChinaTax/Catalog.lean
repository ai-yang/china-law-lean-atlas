import ChinaTax.Codex.Pit
import ChinaTax.Codex.Vat
import ChinaTax.Codex.Cit

namespace ChinaTax

inductive Law where
  | pit | vat | cit
  deriving Repr, DecidableEq

def Law.parse : String → Option Law
  | "pit" | "个税" | "个人所得税法" => some .pit
  | "vat" | "增值税" | "增值税法" => some .vat
  | "cit" | "企税" | "企业所得税法" => some .cit
  | _ => none

def Law.title : Law → String
  | .pit => "个人所得税法"
  | .vat => "增值税法"
  | .cit => "企业所得税法"

def Law.articles : Law → Array Article
  | .pit => Codex.Pit.articles
  | .vat => Codex.Vat.articles
  | .cit => Codex.Cit.articles

def Law.lookup (law : Law) (n : Nat) : Option Article :=
  if n = 0 then none else law.articles[n - 1]?

end ChinaTax
