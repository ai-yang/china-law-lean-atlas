import { mountGraph } from "./graph.js";
import {
  laws,
  kinds,
  prepare,
  view,
  nameOf,
  readerURL,
  searchNodes,
} from "./network.js";

const $ = (s) => document.querySelector(s);
const state = {
  mode: "overview",
  scope: "all",
  types: new Set(Object.keys(kinds)),
  focus: null,
  theme: "",
};
let db,
  scene,
  graph,
  activeEdge,
  page = 0,
  searchLimit = 35;
const pageSize = 8;
const esc = (s) =>
  String(s ?? "").replace(
    /[&<>"']/g,
    (c) =>
      ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[
        c
      ],
  );
const short = (s) =>
  String(s || "")
    .replace(/^第[零〇一二三四五六七八九十百千]+条[\s　]*/, "")
    .trim();
const tag = (t) => '<span class="tag ' + t + '">' + kinds[t] + "</span>";
function goNode(id) {
  const target = "#node/" + encodeURIComponent(id).replace(/%3A/gi, ":");
  if (location.hash === target) {
    state.focus = id;
    activeEdge = null;
    draw();
  } else location.hash = target;
}
function modeLink(mode) {
  if (location.hash === "#" + mode) route();
  else location.hash = mode;
}
function nodeLink(id, label, cls = "") {
  return (
    '<a class="' +
    cls +
    '" href="#node/' +
    encodeURIComponent(id).replace(/%3A/gi, ":") +
    '">' +
    esc(label ?? nameOf(db.byId.get(id))) +
    "</a>"
  );
}
function openSearch() {
  if (!db) return;
  const dlg = $("#search-dialog");
  if (!dlg.open) dlg.showModal();
  const q = $("#query");
  q.focus();
  q.select();
  searchLimit = 35;
  search();
}
function search() {
  const q = $("#query").value.trim();
  const hits = searchNodes(db, q);
  const shown = hits.slice(0, searchLimit);
  $("#search-info").textContent = q
    ? "找到 " + hits.length + " 个匹配节点"
    : "可按法律名称、条号、正文关键词定位节点";
  $("#hits").innerHTML =
    shown
      .map(
        (n) =>
          '<a class="hit" href="#node/' +
          esc(n.id) +
          '"><b>' +
          esc(nameOf(n)) +
          "</b><span>" +
          esc(short(n.text) || n.title || "查看法律节点") +
          "</span></a>",
      )
      .join("") +
    (hits.length > shown.length
      ? '<button id="more-search">显示更多结果</button>'
      : "");
}
function route() {
  if (!db) return;
  const h = location.hash.slice(1);
  let node = "";
  if (h.startsWith("node/")) {
    try {
      node = decodeURIComponent(h.slice(5));
    } catch {}
  }
  state.focus = db.byId.has(node) ? node : null;
  state.theme = "";
  if (h.startsWith("topic/")) {
    try {
      state.theme = decodeURIComponent(h.slice(6));
    } catch {}
  }
  $("#topic-picker").value = state.theme;
  state.mode = state.theme
    ? "theme"
    : state.focus
      ? "focus"
      : h === "all"
        ? "all"
        : "overview";
  if (state.focus) state.scope = "all";
  $("#law-filter").value = state.scope;
  $("#edge-search").value = "";
  activeEdge = null;
  if ($("#search-dialog").open) $("#search-dialog").close();
  draw();
}
function draw() {
  scene = view(db, state);
  page = 0;
  for (const btn of document.querySelectorAll("[data-mode]")) {
    btn.hidden = btn.dataset.mode === "focus" && state.mode !== "focus";
    btn.setAttribute("aria-pressed", String(btn.dataset.mode === state.mode));
  }
  if (!scene.edges.some((e) => e.idx === activeEdge)) activeEdge = null;
  if (activeEdge === null && !state.focus) {
    const first =
      scene.edges.find((e) => e.type === "topic") ||
      scene.edges.find((e) => e.type === "citation");
    if (first) activeEdge = first.idx;
  }
  $("#view-count").textContent =
    scene.nodes.length.toLocaleString() +
    " 个节点 · " +
    scene.edges.length.toLocaleString() +
    " 条连线";
  graph?.destroy();
  $("#graph").replaceChildren();
  if (scene.nodes.length) {
    graph = mountGraph($("#graph"), {
      ...scene,
      selected: state.focus,
      onNode: (n) => goNode(typeof n === "string" ? n : n.id),
      onEdge: (e) => showEdge(e),
    });
  } else {
    graph = null;
    $("#graph").innerHTML =
      '<p class="loading">当前筛选下没有节点。请调整范围。</p>';
  }
  graph?.highlightEdge(db.edgeById.get(activeEdge) || null);
  detail();
  index();
}
function showEdge(e) {
  if (!e) return;
  activeEdge = e.idx;
  graph?.highlightEdge(e);
  detail();
  index();
  if (
    window.matchMedia("(max-width:760px)").matches ||
    $(".inspector").getBoundingClientRect().bottom < 120
  )
    $("#ins-title").scrollIntoView({ block: "start" });
}
function quote(n, txt, loc) {
  return (
    '<section class="quote"><div>' +
    nodeLink(n.id, nameOf(n), "qtitle") +
    (loc && loc.replace(/\s/g, "") !== nameOf(n).replace(/\s/g, "")
      ? "<small>" + esc(loc) + "</small>"
      : "") +
    "</div><blockquote>" +
    esc(txt) +
    "</blockquote></section>"
  );
}
function locationText(x) {
  return typeof x === "string" ? x : "";
}
function detail() {
  const host = $("#detail");
  const edge = db.edgeById.get(activeEdge);
  if (edge) {
    const a = db.byId.get(edge.source),
      b = db.byId.get(edge.target);
    const both = edge.type === "topic";
    let html =
      tag(edge.type) + "<h3>" + esc(edge.label || kinds[edge.type]) + "</h3>";
    html +=
      '<p class="why">' +
      esc(
        edge.reason ||
          (both
            ? "两条规定涉及同一事项，可结合下列原文对照阅读。"
            : edge.type === "contains"
              ? "该条文编入这部法律。"
              : "从引用条文指向被引用的条文或法律。"),
      ) +
      "</p>";
    if (edge.quotes?.length) {
      html += edge.quotes
        .map((q) =>
          quote(db.byId.get(q.node) || a, q.quote, locationText(q.location)),
        )
        .join("");
    } else if (edge.evidence) {
      html += "<blockquote>" + esc(edge.evidence) + "</blockquote>";
    }
    if (!both) {
      html +=
        '<div class="to-node"><small>' +
        { citation: "指向", contains: "所属条文" }[edge.type] +
        "</small>" +
        nodeLink(b.id, nameOf(b)) +
        "</div>";
    }
    if (both)
      html +=
        '<small class="hint">主题关联来自编辑对读，两端可分别进入条文邻域。</small>' +
        (state.theme === edge.label
          ? ""
          : '<p><a class="action" href="#topic/' +
            encodeURIComponent(edge.label) +
            '">展开本主题</a></p>');
    if (a.type === "article" && b.type === "article") {
      html += '<p><a class="action" href="./compare/#' + esc(a.id) +
        '/' + esc(b.id) + '">比对这两条的规则</a></p>';
    }
    if (state.focus) html += '<button class="back-focus">返回所选节点</button>';
    host.innerHTML = html;
    host.querySelector(".back-focus")?.addEventListener("click", () => {
      activeEdge = null;
      graph?.highlightEdge(null);
      detail();
      index();
    });
    return;
  }
  const n = db.byId.get(state.focus);
  if (!n) {
    host.innerHTML =
      '<h3>选择节点或连线</h3><p class="why">点击法律或条文可以展开相邻关系，点击连线可核对来源与引文。</p>';
    return;
  }
  const relatives = db.edges.filter(
    (e) => e.type !== "contains" && (e.source === n.id || e.target === n.id),
  );
  const url = readerURL(n);
  let header =
    '<span class="node-tag">' +
    esc(laws[n.law] || "法律") +
    "</span><h3>" +
    esc(nameOf(n)) +
    "</h3>";
  if (n.type === "law")
    header +=
      '<p class="why">收录 ' +
      db.counts[n.law] +
      " 条法条。切换下方关系页或使用顶部搜索，可定位具体条号。</p>";
  if (n.type === "article")
    header +=
      '<p class="crumb">' +
      esc([n.book, n.chapter].filter(Boolean).join(" · ")) +
      '</p><blockquote class="bodytext">' +
      esc(short(n.text)) +
      "</blockquote>";
  if (n.type === "external")
    header +=
      '<p class="why">其他条文明确提及了这部法律。此节点显示其与收录法律的联系。</p>';
  if (url)
    header +=
      '<a class="action" href="' +
      url +
      '">' +
      (n.type === "article" ? "阅读原文与规则" : "打开法条目录") +
      "</a>";
  if (n.type === "article")
    header += '<p><a class="action" href="./compare/#' + esc(n.id) +
      '">选择另一条进行比对</a></p>';
  header +=
    '<p class="hint">与此节点相连的原文引用及主题关联共 ' +
    relatives.length +
    " 条。</p>";
  if (n.hierarchyRefs?.length)
    header +=
      "<details><summary>原文中的编、章、节指向（" +
      n.hierarchyRefs.length +
      "）</summary>" +
      n.hierarchyRefs
        .map(
          (h) =>
            '<p class="crumb">' +
            esc(h.location) +
            " · " +
            esc(
              Object.values(h.target || {})
                .filter(Boolean)
                .join(" / "),
            ) +
            "</p><blockquote>" +
            esc(h.context || h.quote) +
            "</blockquote>",
        )
        .join("") +
      "</details>";
  host.innerHTML = header;
}
function index() {
  const query = $("#edge-search").value.trim().toLowerCase();
  const filtered = scene.edges.filter(
    (e) =>
      !query ||
      [
        nameOf(db.byId.get(e.source)),
        nameOf(db.byId.get(e.target)),
        e.label,
        e.evidence,
        kinds[e.type],
      ]
        .join(" ")
        .toLowerCase()
        .includes(query),
  );
  const pages = Math.max(1, Math.ceil(filtered.length / pageSize));
  page = Math.min(page, pages - 1);
  $("#index-summary").textContent =
    "当前匹配 " +
    filtered.length.toLocaleString() +
    " 条连线。选择一项查看两端与依据。";
  $("#edge-list").innerHTML =
    filtered
      .slice(page * pageSize, (page + 1) * pageSize)
      .map(
        (e) =>
          '<button class="edge-item' +
          (e.idx === activeEdge ? " active" : "") +
          '" data-edge="' +
          e.idx +
          '" aria-pressed="' +
          (e.idx === activeEdge) +
          '">' +
          tag(e.type) +
          "<strong>" +
          esc(e.label || kinds[e.type]) +
          "</strong><span>" +
          esc(nameOf(db.byId.get(e.source))) +
          "<i>" +
          (e.type === "topic" ? "与" : "至") +
          "</i>" +
          esc(nameOf(db.byId.get(e.target))) +
          "</span></button>",
      )
      .join("") ||
    (state.focus
      ? "<p>当前筛选下没有连线。可切换视图或查看原文。</p>"
      : "<p>没有匹配的连线。</p>");
  $("#paging").innerHTML =
    pages > 1
      ? '<button id="prev" ' +
        (page === 0 ? "disabled" : "") +
        ">上一页</button><span>" +
        (page + 1) +
        " / " +
        pages +
        '</span><button id="next" ' +
        (page + 1 >= pages ? "disabled" : "") +
        ">下一页</button>"
      : "";
}
$("#find").onclick = openSearch;
document.addEventListener("keydown", (e) => {
  if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === "k") {
    e.preventDefault();
    openSearch();
  }
});
$("#search-dialog").onclick = (e) => {
  if (e.target === $("#search-dialog")) $("#search-dialog").close();
};
$("#query").oninput = () => {
  searchLimit = 35;
  $("#hits").scrollTop = 0;
  search();
};
$("#hits").onclick = (e) => {
  if (e.target.id === "more-search") {
    searchLimit += 35;
    search();
  }
  const link = e.target.closest("a");
  if (link) {
    e.preventDefault();
    $("#search-dialog").close();
    goNode(decodeURIComponent(link.hash.slice(6)));
  }
};
$("#edge-search").oninput = () => {
  page = 0;
  index();
};
$("#edge-list").onclick = (e) => {
  const b = e.target.closest("[data-edge]");
  if (b) showEdge(db.edgeById.get(+b.dataset.edge));
};
$("#paging").onclick = (e) => {
  if (e.target.id === "prev") page--;
  else if (e.target.id === "next") page++;
  else return;
  index();
};
$(".segments").onclick = (e) => {
  const b = e.target.closest("[data-mode]");
  if (b && b.dataset.mode !== "focus") modeLink(b.dataset.mode);
};
$("#topic-picker").onchange = (e) => {
  if (!e.target.value) {
    modeLink("overview");
    return;
  }
  state.types.add("topic");
  document.querySelector('input[value="topic"]').checked = true;
  location.hash = "topic/" + encodeURIComponent(e.target.value);
};
$("#law-filter").onchange = (e) => {
  state.scope = e.target.value;
  if (state.mode === "focus") modeLink("overview");
  else draw();
};
$(".edge-filter").onchange = (e) => {
  const el = e.target;
  if (el.checked) state.types.add(el.value);
  else state.types.delete(el.value);
  activeEdge = null;
  draw();
};
$(".skip").onclick = (e) => {
  e.preventDefault();
  $("#main").focus();
};
if (!/Mac|iPhone|iPad/.test(navigator.platform))
  $("kbd").textContent = "Ctrl K";
window.addEventListener("hashchange", route);
try {
  const response = await fetch("./atlas.json");
  if (!response.ok) throw Error("读取失败");
  db = prepare(await response.json());
  for (const topic of [
    "*",
    ...new Set(db.edges.filter((e) => e.type === "topic").map((e) => e.label)),
  ]) {
    const option = document.createElement("option");
    option.value = topic;
    option.textContent = topic === "*" ? "所有主题" : topic;
    $("#topic-picker").append(option);
  }
  $("#count").textContent = db.nodes
    .filter((n) => n.type === "article")
    .length.toLocaleString();
  route();
} catch (err) {
  console.error(err);
  $("#graph").innerHTML =
    '<p class="loading" role="alert">图谱未能载入，请刷新重试。</p>';
}
