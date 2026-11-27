"""Copy the two verified workbenches into the atlas and connect their article routes."""
import argparse
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
DIST = ROOT / "web" / "dist"
WORKBENCHES = {"civil": "civil-code-lean", "tax": "china-tax-lean"}
NAMES = {"civil": "民法典研究台", "tax": "税法测算工作台"}
LINKS = {"civil": "../civil/#atlas/1176", "tax": "../tax/#calc/pit"}

BRIDGE_CSS = """
.atlas-tools-nav {
  background: #182a45;
  color: #ebf1fc;
  font: 500 14px/1.5 system-ui, "PingFang SC", "Microsoft YaHei", sans-serif;
}
.atlas-tools-inner {
  width: min(1320px, calc(100% - 64px));
  margin: auto;
  display: flex;
  align-items: center;
  gap: 20px;
  min-height: 38px;
}
.atlas-tools-inner a {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  min-height: 36px;
  color: inherit;
  text-decoration: none;
}
.atlas-tools-inner a:hover { text-decoration: underline; text-underline-offset: 4px; }
.atlas-tools-inner a:focus-visible { outline: 2px solid #a8ceff; outline-offset: 1px; }
.atlas-tools-home { font-weight: 670; }
.atlas-tools-home svg { width: 17px; height: 17px; }
.atlas-tools-inner a + a { margin-left: auto; }
a.atlas-article-link {
  display: inline-block;
  color: #314f91;
  font: 600 14px/1.5 system-ui, "PingFang SC", "Microsoft YaHei", sans-serif;
  text-decoration: underline;
  text-underline-offset: 3px;
  padding: 5px 0;
  margin-top: 8px;
}
@media(max-width:640px){
  .atlas-tools-inner { width: calc(100% - 28px); gap: 10px; min-height: 36px; }
}
""".lstrip()


def navigation(tool):
    other = "tax" if tool == "civil" else "civil"
    return f'''<nav class="atlas-tools-nav" aria-label="四法研究工具">
      <div class="atlas-tools-inner">
        <a class="atlas-tools-home" href="../"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" aria-hidden="true"><path d="m6 17 5-10 8 7-13 3"/><circle cx="6" cy="17" r="2.4" fill="#182a45"/><circle cx="11" cy="7" r="2.4" fill="#182a45"/><circle cx="19" cy="14" r="2.4" fill="#182a45"/></svg>返回四法关系图</a>
        <a href="../compare/">法条比对</a>
        <a href="{LINKS[other]}">{NAMES[other]}</a>
      </div>
    </nav>
    '''


def substitute(text, marker, replacement):
    if text.count(marker) != 1:
        raise ValueError(f"上游页面结构已变化，请核对接入点 {marker!r}")
    return text.replace(marker, replacement)


def connect(tool, name, raw):
    if name == "index.html":
        html = raw.decode()
        html = substitute(html, "</head>", '<link rel="stylesheet" href="./atlas-nav.css" />\n  </head>')
        html = substitute(html, "<header ", navigation(tool) + "<header ")
        return html.encode()
    if tool == "civil" and name == "app.js":
        original = """    paraMarkup(a) +
    '</div></div><div class="article-actions">"""
        replacement = """    paraMarkup(a) +
    '</div><a class="atlas-article-link" href="../#node/civil:' +
    a.number + '">在四法关系图中查看本条</a> · <a class="atlas-article-link" href="../compare/#civil:' +
    a.number + '">与其他法条比对</a></div><div class="article-actions">"""
        return substitute(raw.decode(), original, replacement).encode()
    if tool == "tax" and name == "reader.js":
        original = '    const nav = el("nav", "rd-neighbors");'
        replacement = '''    card.append(anchor("在四法关系图中查看本条", "../#node/" + law + ":" + selected.number, "atlas-article-link"));
    card.append(anchor("与其他法条比对", "../compare/#" + law + ":" + selected.number, "atlas-article-link"));
''' + original
        return substitute(raw.decode(), original, replacement).encode()
    return raw


def sync(tool, project, check):
    source = ROOT.parent / project / "web" / "dist"
    if not (source / "index.html").is_file():
        raise FileNotFoundError(source / "index.html")
    dest = DIST / tool
    files = {p.relative_to(source): connect(tool, p.name, p.read_bytes())
             for p in source.rglob("*") if p.is_file() and not p.name.startswith(".")}
    files[Path("atlas-nav.css")] = BRIDGE_CSS.encode()
    for name, content in files.items():
        out = dest / name
        if out.is_file() and out.read_bytes() == content:
            continue
        if check:
            raise SystemExit(f"工作台需要同步：{out}")
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_bytes(content)
    print(f"{NAMES[tool]}：{len(files)} 个站内资源已核对。")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--check", action="store_true", help="逐字节比对整合后的版本")
    args = cli.parse_args()
    for key, project in WORKBENCHES.items():
        sync(key, project, args.check)
