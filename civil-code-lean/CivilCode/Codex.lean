import CivilCode.Codex.Arts0001
import CivilCode.Codex.Arts0051
import CivilCode.Codex.Arts0101
import CivilCode.Codex.Arts0151
import CivilCode.Codex.Arts0201
import CivilCode.Codex.Arts0251
import CivilCode.Codex.Arts0301
import CivilCode.Codex.Arts0351
import CivilCode.Codex.Arts0401
import CivilCode.Codex.Arts0451
import CivilCode.Codex.Arts0501
import CivilCode.Codex.Arts0551
import CivilCode.Codex.Arts0601
import CivilCode.Codex.Arts0651
import CivilCode.Codex.Arts0701
import CivilCode.Codex.Arts0751
import CivilCode.Codex.Arts0801
import CivilCode.Codex.Arts0851
import CivilCode.Codex.Arts0901
import CivilCode.Codex.Arts0951
import CivilCode.Codex.Arts1001
import CivilCode.Codex.Arts1051
import CivilCode.Codex.Arts1101
import CivilCode.Codex.Arts1151
import CivilCode.Codex.Arts1201
import CivilCode.Codex.Arts1251

namespace CivilCode.Codex
open CivilCode.Norm

def articles : Array (Array Rule) :=
  block1 ++ block51 ++ block101 ++ block151 ++ block201 ++ block251 ++ block301 ++ block351 ++ block401 ++ block451 ++ block501 ++ block551 ++ block601 ++ block651 ++ block701 ++ block751 ++ block801 ++ block851 ++ block901 ++ block951 ++ block1001 ++ block1051 ++ block1101 ++ block1151 ++ block1201 ++ block1251

def forArticle (n : Nat) : Option (Array Rule) :=
  if n = 0 then none else articles[n - 1]?

end CivilCode.Codex
