import { renderGraph } from "./graph.js";
import { renderEvaluator } from "./evaluator.js";

const $ = (s) => document.querySelector(s);
const escape = (s) =>
  String(s ?? "").replace(
    /[&<>"']/g,
    (c) =>
      ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[
        c
      ],
  );
const paths = {
  search: '<circle cx="10.8" cy="10.8" r="6.4"/><path d="m16 16 4.4 4.4"/>',
  book: '<path d="M3 5c3.7-1.1 6.7-.6 9 1.5C14.3 4.4 17.3 3.9 21 5v13c-3.7-1.1-6.7-.6-9 1.5C9.7 17.4 6.7 16.9 3 18z"/><path d="M12 6.5v13"/>',
  nodes:
    '<circle cx="5" cy="12" r="2.4"/><circle cx="18" cy="5" r="2.4"/><circle cx="18" cy="19" r="2.4"/><path d="m7 11 9-5m-9 7 9 5"/>',
  link: '<path d="m10 13 4-4m-6 2-2 2a3.6 3.6 0 1 0 5 5l3-3m-4-5 3-3a3.6 3.6 0 1 1 5 5l-2 2"/>',
  bookmark: '<path d="M6 4.5h12v16l-6-3.8-6 3.8z"/>',
  close: '<path d="m6 6 12 12M18 6 6 18"/>',
  chevron: '<path d="m7 10 5 5 5-5"/>',
  right: '<path d="m10 6 6 6-6 6"/>',
  play: '<path d="m7 4 13 8-13 8z"/>',
  doc: '<path d="M6 3h9l4 4v14H6zM14 3v5h5M9 12h7m-7 4h7"/>',
  expand: '<path d="M9 4H4v5m11-5h5v5M4 15v5h5m11-5v5h-5"/>',
  list: '<path d="M8 6h12M8 12h12M8 18h12"/><circle cx="4" cy="6" r=".7"/><circle cx="4" cy="12" r=".7"/><circle cx="4" cy="18" r=".7"/>',
};
function icon(name) {
  return (
    '<svg class="ico" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' +
    (paths[name] || "") +
    "</svg>"
  );
}
function paintIcons() {
  document.querySelectorAll("i[data-icon]").forEach((x) => {
    x.outerHTML = icon(x.dataset.icon);
  });
}
const topics = {
  1: "立法目的",
  2: "民法的调整范围",
  4: "平等原则",
  17: "成年人与未成年人",
  18: "完全民事行为能力",
  19: "限制民事行为能力",
  20: "不满八周岁的未成年人",
  53: "撤销死亡宣告后的财产返还",
  143: "民事法律行为的有效要件",
  144: "无民事行为能力人的行为",
  145: "限制民事行为能力人的行为",
  188: "普通诉讼时效",
  278: "业主共同决定事项",
  301: "共有财产的处分",
  510: "合同约定不明的补充",
  511: "约定不明时的履行规则",
  586: "定金数额与上限",
  587: "定金罚则",
  602: "交付期限不明",
  626: "价款与支付方式",
  1019: "肖像权保护",
  1032: "隐私权",
  1047: "法定婚龄",
  1077: "离婚登记申请的撤回",
  1125: "继承权的丧失",
  1127: "法定继承顺序",
  1165: "过错责任",
  1176: "自甘风险",
  1186: "分担损失",
  1198: "安全保障义务",
  1199: "无民事行为能力人在教育机构受伤",
  1200: "限制民事行为能力人在教育机构受伤",
  1201: "教育机构中的第三人侵权",
  1260: "施行日期与法律废止",
};
const name = (s) =>
  String(s || "")
    .split(/\s+/)
    .slice(1)
    .join(" ") ||
  s ||
  "";
const artNum = (n) => "第 " + n + " 条";
const numFmt = (n) => n.toLocaleString("en-US");
const subject = (a) =>
  topics[a.number] || name(a.section) || name(a.chapter) || name(a.book);
const bookShort = (a) => name(a.book);
const storageKey = "lvlancivilcode.saved.v1";
let saved;
try {
  saved = new Set(
    JSON.parse(localStorage.getItem(storageKey) || "[]").filter(
      (n) => Number.isInteger(n) && n >= 1 && n <= 1260,
    ),
  );
} catch {
  saved = new Set();
}
let db,
  view = "atlas",
  selected = 1176,
  mode = "all",
  relPage = 0,
  libPage = 0,
  libText = "",
  book = "",
  withRefs = false,
  libScope = null,
  timer;
let byNum = new Map(),
  linked = new Set();
function notice(msg) {
  const el = $("#toast");
  el.textContent = msg;
  el.classList.add("visible");
  clearTimeout(timer);
  timer = setTimeout(() => el.classList.remove("visible"), 1700);
}
function save(n) {
  const had = saved.has(n);
  if (had) saved.delete(n);
  else saved.add(n);
  try {
    localStorage.setItem(storageKey, JSON.stringify([...saved]));
  } catch {}
  notice(had ? "已取消收藏" : "已收藏条文");
  if (view === "atlas") updateBookmark();
  else renderLibrary();
}
function bookmark(n) {
  const on = saved.has(n);
  return (
    '<button class="icon-btn ' +
    (on ? "is-saved" : "") +
    '" data-save="' +
    n +
    '" title="' +
    (on ? "取消收藏" : "收藏本条") +
    '" aria-label="' +
    (on ? "取消收藏" : "收藏") +
    artNum(n) +
    '" aria-pressed="' +
    on +
    '">' +
    icon("bookmark") +
    "</button>"
  );
}
function updateBookmark() {
  const btn = document.querySelector(".article-panel [data-save]");
  if (btn) btn.outerHTML = bookmark(selected);
}
function gotoArticle(n) {
  n = Number(n);
  if (!byNum.has(n)) return;
  document.querySelectorAll("dialog[open]").forEach((d) => d.close());
  if (mode === "overview") mode = "all";
  if (location.hash === "#atlas/" + n) {
    selected = n;
    view = "atlas";
    relPage = 0;
    render();
    return;
  }
  location.hash = "atlas/" + n;
}
function switchView(v) {
  location.hash = v === "atlas" ? "atlas/" + selected : v;
}
function route() {
  if (location.hash === "#main") return;
  const m = location.hash.match(/^#(atlas|library|saved)(?:\/(\d+))?$/);
  view = m?.[1] || "atlas";
  if (view === "atlas" && m?.[2] && byNum.has(+m[2])) selected = +m[2];
  relPage = 0;
  libPage = 0;
  render();
}
function hero(title, caption) {
  return (
    '<section class="hero"><div><h1>' +
    title +
    "</h1><p>" +
    caption +
    '</p></div><div class="stats" aria-label="全典数据"><div class="stat"><b>' +
    numFmt(db.articles.length) +
    '</b><span>法典条文</span></div><div class="stat"><b>' +
    db.references.length +
    '</b><span>引文指向</span></div><div class="stat"><b>' +
    numFmt(Object.values(db.rules).reduce((s, r) => s + r.length, 0)) +
    "</b><span>可执行规则</span></div></div></section>"
  );
}
function selectBox(id, label, opts) {
  return (
    '<label class="select-wrap"><select id="' +
    id +
    '" aria-label="' +
    label +
    '">' +
    opts +
    "</select>" +
    icon("chevron") +
    "</label>"
  );
}
function opt(value, label, active) {
  return (
    '<option value="' +
    escape(value) +
    '"' +
    (active ? " selected" : "") +
    ">" +
    escape(label) +
    "</option>"
  );
}
function paraMarkup(a) {
  return a.paragraphs
    .map(
      (p, i) =>
        '<div class="law-para"><span class="num" aria-label="第' +
        p.number +
        '段">' +
        String(i + 1).padStart(2, "0") +
        "</span><p>" +
        escape(p.text) +
        p.items
          .map(
            (it) =>
              '<span class="item">' + escape(it.label + it.text) + "</span>",
          )
          .join("") +
        "</p></div>",
    )
    .join("");
}
function articlePanel(a) {
  return (
    '<aside class="panel article-panel"><div class="panel-header"><h2 class="head-title">' +
    icon("doc") +
    "条文详情</h2>" +
    bookmark(a.number) +
    '</div><div class="article-body"><div class="article-banner"><span class="book-pill">' +
    escape(a.book.replace(/\s+/g, " · ")) +
    "</span><span>" +
    escape(name(a.chapter)) +
    '</span></div><span class="article-num">' +
    artNum(a.number) +
    '</span><h3 title="阅读主题">' +
    escape(subject(a)) +
    '</h3><div class="article-text" aria-label="法条原文" tabindex="0">' +
    paraMarkup(a) +
    '</div><a class="atlas-article-link" href="../#node/civil:' +
    a.number + '">在四法关系图中查看本条</a> · <a class="atlas-article-link" href="../compare/#civil:' +
    a.number + '">与其他法条比对</a></div><div class="article-actions"><button class="run-btn" id="run-rules">' +
    icon("play") +
    "运行规则<span>（" +
    db.rules[a.number].length +
    '）</span></button><button class="secondary-btn" id="read-full" title="阅读全文">' +
    icon("expand") +
    "全文</button></div></aside>"
  );
}
function atlas() {
  const a = byNum.get(selected);
  $("#app").innerHTML =
    hero("法条关联图谱", "沿着条文之间的引用，查看法律原文与规则的适用条件。") +
    '<div class="workspace"><section class="panel graph-panel"><div class="panel-header"><h2 class="head-title">' +
    icon("nodes") +
    "引用关系</h2>" +
    selectBox(
      "graph-mode",
      "图谱关系范围",
      [
        ["all", "全部方向"],
        ["out", "本条引用"],
        ["in", "引用本条"],
        ["neighbors", a.chapter ? "同章位置" : "同编位置"],
        ["overview", "全典概览"],
      ]
        .map(([v, l]) => opt(v, l, v === mode))
        .join(""),
    ) +
    '</div><div id="graph" class="graph-root" aria-label="法条引用网络"></div></section>' +
    articlePanel(a) +
    '</div><section id="relations" class="panel relations-panel"></section>';
  draw();
  relations();
}
function draw() {
  renderGraph($("#graph"), {
    article: byNum.get(selected),
    articles: db.articles,
    references: db.references,
    hierarchy: db.hierarchy,
    mode,
    onSelect: gotoArticle,
    onModeChange: (v) => {
      mode = v;
      relPage = 0;
      $("#graph-mode").value = v;
      draw();
      relations();
    },
  });
}
function addr(x) {
  return (
    "第" +
    x.article +
    "条" +
    (x.paragraph ? "第" + x.paragraph + "段" : "") +
    (x.item ? "第" + x.item + "项" : "")
  );
}
function scopeText(t) {
  return [t.book, t.division, t.chapter, t.section]
    .filter(Boolean)
    .map((v) => v.replace(/\s+/g, " "))
    .join(" / ");
}
function nearby() {
  const a = byNum.get(selected);
  const same = db.articles.filter(
    (b) =>
      b.book === a.book &&
      (!a.chapter || (a.chapter === b.chapter && a.division === b.division)),
  );
  const at = same.findIndex((b) => b.number === a.number);
  return same
    .slice(Math.max(0, at - 2), at + 3)
    .filter((b) => b.number !== a.number);
}
function related() {
  const rows = [];
  if (mode === "neighbors") {
    const a = byNum.get(selected);
    return nearby().map((b) => ({
      n: b.number,
      typ: a.chapter ? "同章条文" : "同编条文",
      style: "neighbor",
      quote: b.text,
      location: [b.book, b.chapter].filter(Boolean).join(" / "),
      target: artNum(b.number),
    }));
  }
  for (const r of db.references) {
    const so = r.source.article,
      ta = r.target.article;
    if (so !== selected && ta !== selected) continue;
    const self = so === ta;
    const outgoing = so === selected;
    const typ = self ? "条内援引" : outgoing ? "本条引用" : "引用本条";
    if (!self && ((mode === "out" && !outgoing) || (mode === "in" && outgoing)))
      continue;
    rows.push({
      n: outgoing ? ta : so,
      typ,
      style: self ? "self" : outgoing ? "out" : "in",
      quote: r.quote,
      location: addr(r.source) + " → " + addr(r.target),
      target: outgoing ? addr(r.target) : addr(r.source),
    });
  }
  if (mode !== "in")
    for (const [i, h] of db.hierarchy.entries()) {
      if (h.source.article === selected)
        rows.push({
          h: i,
          typ: "编章节引用",
          style: "scope",
          quote: h.quote,
          location: scopeText(h.target),
          target: scopeText(h.target),
        });
    }
  return rows;
}
function relations() {
  const rows = related(),
    pages = Math.max(1, Math.ceil(rows.length / 8));
  relPage = Math.min(relPage, pages - 1);
  $("#relations").innerHTML =
    '<div class="panel-header"><h2 class="head-title">' +
    icon("link") +
    '关联明细<span class="count">' +
    rows.length +
    '</span></h2><span class="rel-source">' +
    (mode === "neighbors" ? "按法典编排位置" : "按原文引文定位") +
    "</span></div>" +
    (rows.length
      ? '<div class="rel-body"><table class="rel-table"><thead><tr><th>关联位置</th><th>关系</th><th>' +
        (mode === "neighbors" ? "条文原文" : "原文引文") +
        "</th><th></th></tr></thead><tbody>" +
        rows
          .slice(relPage * 8, relPage * 8 + 8)
          .map((r) => {
            const key = r.n
              ? 'data-go="' + r.n + '"'
              : 'data-hierarchy="' + r.h + '"';
            return (
              "<tr " +
              key +
              ' title="' +
              escape(r.location) +
              '"><td><button class="row-link" ' +
              key +
              ">" +
              escape(r.target) +
              '</button></td><td><span class="type-tag ' +
              r.style +
              '">' +
              r.typ +
              '</span></td><td><span class="quote" title="' +
              escape(r.quote) +
              '">' +
              escape(r.quote) +
              "</span></td><td>" +
              icon("right") +
              "</td></tr>"
            );
          })
          .join("") +
        "</tbody></table></div>" +
        (pages > 1
          ? '<div class="pager-inline"><button class="chip-btn" data-rpage="-1" ' +
            (relPage === 0 ? "disabled" : "") +
            ">上一页</button>" +
            (relPage + 1) +
            " / " +
            pages +
            '<button class="chip-btn" data-rpage="1" ' +
            (relPage + 1 === pages ? "disabled" : "") +
            ">下一页</button></div>"
          : "")
      : '<div class="empty">' +
        (mode === "neighbors"
          ? "此目录层级只有当前条文。"
          : "当前方向没有收录到可定位的明文援引。") +
        "</div>");
}
function openArticle() {
  const a = byNum.get(selected),
    d = $("#analysis-dialog");
  $("#analysis-title").textContent = a.label;
  $("#analysis-source").textContent = [a.book, a.division, a.chapter, a.section]
    .filter(Boolean)
    .join(" / ");
  $("#analysis-body").innerHTML = paraMarkup(a);
  d.showModal();
}
function openEval() {
  const a = byNum.get(selected);
  $("#analysis-title").textContent = "规则分析";
  $("#analysis-source").textContent = artNum(a.number) + " · " + subject(a);
  $("#analysis-body").replaceChildren();
  $("#analysis-dialog").showModal();
  renderEvaluator($("#analysis-body"), {
    article: a,
    rules: db.rules[a.number],
  });
}
function bookMatch(a, scope) {
  return !scope || Object.entries(scope).every(([k, v]) => !v || a[k] === v);
}
function matches(a, q) {
  if (!q) return true;
  const compact = q.replace(/\s/g, "");
  const n = compact.match(/^(?:第)?(\d+)(?:条)?$/);
  if (n) return a.number === Number(n[1]);
  return [
    a.label,
    topics[a.number],
    a.book,
    a.division,
    a.chapter,
    a.section,
    a.text,
  ].some((x) => x && x.replace(/\s/g, "").includes(compact));
}
function libResults() {
  const q = libText.trim();
  return db.articles.filter(
    (a) =>
      (view !== "saved" || saved.has(a.number)) &&
      (!book || a.book === book) &&
      (!withRefs || linked.has(a.number)) &&
      bookMatch(a, libScope) &&
      matches(a, q),
  );
}
function renderLibrary() {
  const isSaved = view === "saved";
  $("#app").innerHTML =
    hero(
      isSaved ? "我的收藏" : "法典目录",
      isSaved
        ? "收藏保存在当前浏览器，可以随时返回原文与图谱。"
        : "按编、条号或正文查找条文，进入图谱查看引用与规则。",
    ) +
    '<section class="panel library-panel"><div class="filters"><label class="filter-search">' +
    icon("search") +
    '<input type="search" id="lib-search" aria-label="搜索目录" placeholder="条号、主题或全文关键词" value="' +
    escape(libText) +
    '"></label>' +
    selectBox(
      "book-select",
      "按编筛选",
      opt("", "全部编", !book) +
        [...new Set(db.articles.map((a) => a.book))]
          .map((v) => opt(v, v.replace(/\s+/g, " · "), book === v))
          .join(""),
    ) +
    '<label style="font-size:13px"><input type="checkbox" id="only-linked" ' +
    (withRefs ? "checked" : "") +
    "> 有引文关联</label>" +
    (libScope
      ? '<button class="chip-btn" id="clear-scope" title="清除层级筛选">' +
        escape(scopeText(libScope)) +
        " ×</button>"
      : "") +
    '<span id="lib-count" class="filter-range"></span></div><div id="lib-items"></div></section>';
  updateLibraryRows();
}
function updateLibraryRows() {
  const list = libResults(),
    pages = Math.max(1, Math.ceil(list.length / 16));
  libPage = Math.min(libPage, pages - 1);
  $("#lib-count").textContent = "共 " + numFmt(list.length) + " 条";
  $("#lib-items").innerHTML = list.length
    ? '<div class="library-list">' +
      list
        .slice(libPage * 16, libPage * 16 + 16)
        .map(
          (a) =>
            '<div class="lib-row"><button class="lib-id" data-go="' +
            a.number +
            '">' +
            artNum(a.number) +
            '</button><button class="lib-main" data-go="' +
            a.number +
            '"><strong>' +
            escape(subject(a)) +
            ' <small style="display:inline">' +
            escape(a.book.replace(/\s+/g, " · ")) +
            "</small></strong><small>" +
            escape(a.text.replace(/\n/g, " ").slice(0, 140)) +
            "</small></button>" +
            bookmark(a.number) +
            "</div>",
        )
        .join("") +
      '</div><div class="pagination"><button class="chip-btn" data-page="-1" ' +
      (libPage === 0 ? "disabled" : "") +
      ">上一页</button><span>" +
      (libPage + 1) +
      " / " +
      pages +
      '</span><button class="chip-btn" data-page="1" ' +
      (libPage + 1 === pages ? "disabled" : "") +
      ">下一页</button></div>"
    : '<div class="empty">' +
      (view === "saved" && !saved.size
        ? "还没有收藏。打开一条法条，点击条文详情右上角的书签即可保存。"
        : "没有找到匹配的条文。") +
      "</div>";
}
function render() {
  document.querySelectorAll("[data-view]").forEach((b) => {
    b.classList.toggle("active", b.dataset.view === view);
    if (b.dataset.view === view) b.setAttribute("aria-current", "page");
    else b.removeAttribute("aria-current");
  });
  document.title =
    (view === "atlas"
      ? artNum(selected) + " · 关联图谱"
      : view === "library"
        ? "法典目录"
        : "我的收藏") + " | 律览";
  if (view === "atlas") atlas();
  else renderLibrary();
}
function openSearch() {
  if (!db) return;
  const d = $("#search-dialog");
  $("#search-input").value = "";
  searchResults();
  d.showModal();
  $("#search-input").focus();
}
function searchResults() {
  const q = $("#search-input").value.trim();
  const results = q
    ? db.articles
        .filter((a) => matches(a, q))
        .sort((a, b) => Number(b.label === q) - Number(a.label === q))
    : [1176, 510, 626, 1047, 278, 586].map((n) => byNum.get(n));
  const html = results
    .slice(0, 60)
    .map(
      (a) =>
        '<button class="search-result" data-go="' +
        a.number +
        '"><b>' +
        artNum(a.number) +
        "</b><small>" +
        escape(subject(a)) +
        "</small><span>" +
        escape(a.text.replace(/\n/g, " ")) +
        "</span></button>",
    )
    .join("");
  $("#search-results").innerHTML =
    (q
      ? '<div class="tiny-label" style="margin-left:12px">' +
        results.length +
        " 条匹配" +
        (results.length > 60 ? " · 显示前 60 条" : "") +
        "</div>"
      : '<div class="tiny-label" style="margin-left:12px">常用条文</div>') +
    (html || '<div class="empty">没有匹配的条文</div>');
}
function clearFilters() {
  libScope = null;
  book = "";
  libText = "";
  withRefs = false;
  libPage = 0;
}
document.addEventListener("click", (e) => {
  const x = e.target.closest("button,[data-go],[data-hierarchy]");
  if (!x || !db) return;
  if (x.hasAttribute("data-go")) gotoArticle(x.dataset.go);
  else if (x.hasAttribute("data-hierarchy")) {
    clearFilters();
    libScope = db.hierarchy[Number(x.dataset.hierarchy)].target;
    switchView("library");
  } else if (x.dataset.view) {
    clearFilters();
    if (view === x.dataset.view) render();
    else switchView(x.dataset.view);
  } else if (x.dataset.save) save(+x.dataset.save);
  else if (x.dataset.rpage) {
    relPage += +x.dataset.rpage;
    relations();
  } else if (x.dataset.page) {
    libPage += +x.dataset.page;
    updateLibraryRows();
    $("#lib-search").scrollIntoView({ block: "center" });
  } else if (x.hasAttribute("data-close")) x.closest("dialog").close();
  else if (x.id === "search-open") openSearch();
  else if (x.id === "read-full") openArticle();
  else if (x.id === "run-rules") openEval();
  else if (x.id === "clear-scope") {
    libScope = null;
    renderLibrary();
  }
});
document.addEventListener("input", (e) => {
  if (e.target.id === "search-input") searchResults();
  if (e.target.id === "lib-search") {
    libText = e.target.value;
    libPage = 0;
    updateLibraryRows();
  }
});
document.addEventListener("change", (e) => {
  if (e.target.id === "graph-mode") {
    mode = e.target.value;
    relPage = 0;
    draw();
    relations();
  }
  if (e.target.id === "book-select") {
    libScope = null;
    book = e.target.value;
    libPage = 0;
    renderLibrary();
  }
  if (e.target.id === "only-linked") {
    withRefs = e.target.checked;
    libPage = 0;
    updateLibraryRows();
  }
});
document.addEventListener("keydown", (e) => {
  if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") {
    e.preventDefault();
    if (!document.querySelector("dialog[open]")) openSearch();
  }
  if (e.key === "Enter" && e.target.id === "search-input")
    $("#search-results [data-go]")?.click();
});
document.querySelectorAll("dialog").forEach((d) =>
  d.addEventListener("click", (e) => {
    const r = d.getBoundingClientRect();
    if (
      e.target === d &&
      (e.clientX < r.left ||
        e.clientX > r.right ||
        e.clientY < r.top ||
        e.clientY > r.bottom)
    )
      d.close();
  }),
);
window.addEventListener("hashchange", () => {
  if (db) route();
});
paintIcons();
try {
  const res = await fetch("./corpus.json");
  if (!res.ok) throw Error("无法读取法典文件");
  db = await res.json();
  for (const a of db.articles) byNum.set(a.number, a);
  for (const r of db.references) {
    linked.add(r.source.article);
    linked.add(r.target.article);
  }
  for (const h of db.hierarchy) linked.add(h.source.article);
  route();
} catch (err) {
  $("#app").innerHTML =
    '<p class="empty">法典载入失败，请刷新页面或检查本地服务。</p>';
  console.error(err);
}
