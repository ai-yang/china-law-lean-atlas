"""把研究台、已固定的数据和图标打包成可离线打开的 HTML。构建时需要 esbuild。"""
import argparse
import base64
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DIST = ROOT / "web" / "dist"


def standalone(esbuild):
    script = subprocess.check_output(
        [esbuild, "app.js", "--bundle", "--format=esm", "--target=es2022",
         "--charset=utf8", "--log-level=error"], cwd=DIST, text=True)
    html = (DIST / "index.html").read_text()
    css_links = r'<link\s+rel="stylesheet"\s+href="\./([^"]+)"\s*/?>'
    html = re.sub(css_links, lambda m: "<style>\n" + (DIST / m[1]).read_text() + "\n</style>", html)
    logo = base64.b64encode((DIST / "mark.svg").read_bytes()).decode()
    html = html.replace("./mark.svg", "data:image/svg+xml;base64," + logo)
    data = (DIST / "data.json").read_text().replace("<", r"\u003c")
    embedded = '<script type="application/json" id="tax-data">' + data + '</script>\n'
    script = re.sub(r"</script", lambda _: r"<\/script", script, flags=re.I)
    html, count = re.subn(r'<script type="module" src="\./app.js"></script>',
                          lambda _: embedded + '<script type="module">\n' + script + '\n</script>', html)
    if count != 1:
        raise ValueError("网页入口已变化，请复核离线打包配置。")
    return html


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("out", type=Path)
    cli.add_argument("--esbuild", default="esbuild")
    args = cli.parse_args()
    args.out.write_text(standalone(args.esbuild), encoding="utf-8")
