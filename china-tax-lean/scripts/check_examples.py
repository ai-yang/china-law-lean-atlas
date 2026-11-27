"""独立从个税法附表计算期望税额；再以预先写定的算例检查原生命令行。"""
import json
import re
import subprocess
from decimal import Decimal
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EXE = ROOT / ".lake/build/bin/tax"


def render(fen):
    return f"{fen // 100}.{fen % 100:02d}"


def amounts(args):
    text = subprocess.check_output([EXE, "calc", *args], text=True)
    return [Decimal(n) for n in re.findall(r"(-?\d+\.\d+) 元", text)]


def check_bands():
    general, business = json.loads((ROOT / "data/pit/tables.json").read_text())
    checks = 0
    for mode, table, divisor in [("annual", general, 1), ("business", business, 1),
                                 ("monthly", general, 12)]:
        points = {0, 1, 10**12}
        bands = []
        for row in table["bands"]:
            low = row["lower_yuan"] * 100 // divisor
            high = row["upper_yuan"]
            if high is not None:
                high = high * 100 // divisor
                points.update([high - 1, high, high + 1])
            bands.append((low, high, row["rate_percent"]))
        for base in sorted(points):
            expected = sum(max(0, (base if high is None else min(high, base)) - low) * rate
                           for low, high, rate in bands)
            assert amounts(["pit", mode, render(base)]) == [Decimal(expected) / 10000], (mode, base)
            checks += 1
    return checks


def main():
    checks = check_bands()
    cases = [
        (["pit", "resident", "96000", "0", "0.01", "0", "0", "0", "0"],
         ["36000.0056", "1080.000560"]),
        (["pit", "resident", "50000", "0", "0", "0", "0", "0", "0"], [0, 0]),
        (["vat", "general", "1300", "1500"], [0, 200]),
        (["vat", "general", "1300", "800"], [500, 0]),
        (["vat", "general", "800", "800"], [0, 0]),
        (["vat", "simple", "10000"], [300]),
        (["vat", "output", "13", "10000"], [1300]),
        (["vat", "output", "9", "10000"], [900]),
        (["vat", "output", "6", "10000"], [600]),
        (["vat", "output", "0", "10000"], [0]),
        (["vat", "simple", "0.01"], ["0.0003"]),
        (["cit", "ordinary", "100000"], [25000]),
        (["cit", "ordinary", "0"], [0]),
        (["cit", "balance", "100000", "10000", "5000", "20000", "10000"], [55000]),
        (["cit", "balance", "100000", "0", "0", "110000", "0"], [-10000]),
        (["cit", "annual", "100000", "10000", "5000", "20000", "10000", "1000", "750"],
         [55000, 12000]),
    ]
    for args, expected in cases:
        assert amounts(args) == list(map(Decimal, expected)), args
        checks += 1
    for args in [
        ["article", "vat", "0"], ["article", "cit", "61"], ["article", "pit", "23"],
        ["calc", "vat", "output", "20", "100"], ["calc", "cit", "ordinary", "-1"],
        ["calc", "pit", "annual", "0.001"],
        ["calc", "cit", "balance", "100", "90", "20", "0", "0"],
        ["calc", "cit", "balance", "100", "0", "0", "105", "10"],
        ["calc", "cit", "annual", "100", "0", "0", "0", "0", "26", "0"],
        ["eval", "pit", "1", "+没有这个事实"],
    ]:
        assert subprocess.run([EXE, *args], capture_output=True).returncode != 0, args
        checks += 1
    print(f"通过 {checks} 个独立税率、金额及输入边界算例。")


if __name__ == "__main__":
    main()
