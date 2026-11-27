"""复核四法条文初筛和本目录的 Lean 证明。"""

import argparse
import json
import re
import shutil
import subprocess
from pathlib import Path


REVIEW = Path(__file__).resolve().parent
ATLAS = REVIEW.parent
WORKSPACE = ATLAS.parent
CIVIL = WORKSPACE / "civil-code-lean"
TAX = WORKSPACE / "china-tax-lean"
MARKERS = {
    "含数额、比例或上限用语": r"起征点|不超过|不得超过|[%％]|分之|过半数|半数以上|[万千百十〇零一二三四五六七八九\d]元",
    "含跨期扣除或抵补用语": r"结转|以后[一二三四五六七八九十]*个?(?:纳税)?年度|抵补",
    "待具体认定的期限": r"合理期限",
}


def screen(show_articles):
    dataset = json.loads((ATLAS / "web/dist/atlas.json").read_text(encoding="utf-8"))
    articles = [n for n in dataset["nodes"] if n["type"] == "article"]
    print("法律\t正文条数\t" + "\t".join(MARKERS))
    for law, name in dataset["lawNames"].items():
        selected = [n for n in articles if n["law"] == law]
        hits = [[a["number"] for a in selected if re.search(pattern, a["text"])]
                for pattern in MARKERS.values()]
        print("\t".join([name, str(len(selected)), *(str(len(h)) for h in hits)]))
        if show_articles:
            for label, numbers in zip(MARKERS, hits):
                print(f"  {label}　{', '.join(map(str, numbers)) or '无'}")


def check_lean():
    lake = shutil.which("lake")
    if not lake:
        bundled = CIVIL / ".tools/lean-4.20.0-darwin_aarch64/bin/lake"
        if not bundled.is_file():
            raise SystemExit("请先根据两个源码项目的 lean-toolchain 安装 Lean，再运行本命令。")
        lake = str(bundled)
    for project, files in [
        (CIVIL, ["Civil.lean"]),
        (TAX, ["SmallProfit.lean", "TaxThresholds.lean", "Corporate.lean"]),
    ]:
        subprocess.run([lake, "build"], cwd=project, check=True)
        for filename in files:
            subprocess.run([lake, "env", "lean", str(REVIEW / filename)], cwd=project, check=True)
            print(f"通过　{filename}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--list", action="store_true", help="列出命中初筛词的条号")
    parser.add_argument("--screen-only", action="store_true", help="仅统计条文，无需安装 Lean")
    args = parser.parse_args()
    screen(args.list)
    if not args.screen_only:
        check_lean()
