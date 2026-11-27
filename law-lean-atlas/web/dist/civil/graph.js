const SVG = "http://www.w3.org/2000/svg";
const colors = {
  out: "#468f80",
  in: "#8071bf",
  scope: "#aa7935",
  self: "#7785a1",
  neighbor: "#8490a9",
};
const summaries = {
  17: "成年与未成年",
  18: "完全民事行为能力",
  21: "无民事行为能力",
  24: "行为能力认定",
  31: "指定监护人",
  53: "撤销死亡宣告",
  145: "限制行为能力与追认",
  510: "合同条款补充确定",
  511: "约定不明的履行规则",
  602: "交付期限",
  626: "价款与支付方式",
  1176: "自甘风险",
  1198: "安全保障义务",
  1199: "无行为能力人校内受伤",
  1200: "限制行为能力人校内受伤",
  1201: "教育机构中第三人侵权",
};
const icons = {
  book: "M3 5.5c3.5-1 6.5.1 9 2 2.5-1.9 5.5-3 9-2v13c-3.5-1-6.5.1-9 2-2.5-1.9-5.5-3-9-2z M12 7.5v13",
  minus: "M5 12h14",
  plus: "M5 12h14 M12 5v14",
  fit: "M8 4H4v4 M16 4h4v4 M20 16v4h-4 M4 16v4h4",
  prev: "m14 6-6 6 6 6",
  next: "m10 6 6 6-6 6",
  scope: "M4 5h6l2 3h8v11H4z",
  self: "M8 8H5v-4 M5 8a8 8 0 1 1 0 7",
  close: "m6 6 12 12 M18 6 6 18",
};
const disposers = new WeakMap();
let serial = 0;

function svg(tag, attrs = {}, value) {
  const e = document.createElementNS(SVG, tag);
  for (const [name, v] of Object.entries(attrs)) e.setAttribute(name, v);
  if (value !== undefined) e.textContent = value;
  return e;
}
function html(tag, cn, text) {
  const e = document.createElement(tag);
  if (cn) e.className = cn;
  if (text !== undefined) e.textContent = text;
  return e;
}
function icon(name, size = 16) {
  const e = svg("svg", {
    viewBox: "0 0 24 24",
    width: size,
    height: size,
    "aria-hidden": "true",
    fill: "none",
    stroke: "currentColor",
    "stroke-width": 1.7,
    "stroke-linecap": "round",
    "stroke-linejoin": "round",
  });
  e.append(svg("path", { d: icons[name] }));
  return e;
}
function button(name, fn, glyph) {
  const b = html("button", "cg-btn", glyph ? undefined : name);
  b.type = "button";
  b.setAttribute("aria-label", name);
  b.title = name;
  if (glyph) b.append(icon(glyph));
  b.addEventListener("click", fn);
  return b;
}
function activate(el, label, fn) {
  el.setAttribute("role", "button");
  el.setAttribute("tabindex", "0");
  el.setAttribute("aria-label", label);
  el.addEventListener("click", fn);
  el.addEventListener("keydown", (e) => {
    if (e.key === "Enter" || e.key === " ") {
      e.preventDefault();
      fn();
    }
  });
}
function trim(text, n) {
  const t = [...text];
  return t.length > n ? t.slice(0, n - 1).join("") + "…" : text;
}
function heading(a) {
  return (
    summaries[a.number] ||
    a.text?.split(/[，。；：\n]/)[0]?.trim() ||
    a.chapter ||
    a.book
  );
}
function addr(a) {
  return (
    "第" +
    a.article +
    "条" +
    (a.paragraph ? "第" + a.paragraph + "段" : "") +
    (a.item ? "第" + a.item + "项" : "")
  );
}
function scopeParts(node) {
  return [node.book, node.division, node.chapter, node.section].filter(Boolean);
}
function collect(article, articles, references, hierarchy, mode) {
  if (mode === "neighbors") {
    const scope = article.chapter ? "同章" : "同编";
    const siblings = articles.filter(
      (a) =>
        a.book === article.book &&
        (!article.chapter ||
          (a.division === article.division && a.chapter === article.chapter)),
    );
    const pos = siblings.findIndex((a) => a.number === article.number);
    return siblings
      .slice(Math.max(0, pos - 2), pos + 3)
      .filter((a) => a.number !== article.number)
      .map((a) => ({
        type: "neighbor",
        number: a.number,
        title: "第 " + a.number + " 条",
        summary: heading(a),
        tooltip:
          "第" +
          a.number +
          "条 · " +
          heading(a) +
          "\n" +
          scope +
          "位置 · " +
          (a.number < article.number ? "前" : "后") +
          Math.abs(a.number - article.number) +
          "条",
      }));
  }
  const groups = new Map();
  function add(k, type, fields, r) {
    if (!groups.has(k)) groups.set(k, { type, entries: [], ...fields });
    groups.get(k).entries.push(r);
  }
  for (const r of references) {
    const a = r.source.article,
      b = r.target.article,
      n = article.number;
    if (a === n && b === n)
      add("self", "self", { title: "条内引文", summary: "查看款项位置" }, r);
    else if (a === n && mode !== "in") add("out" + b, "out", { number: b }, r);
    else if (b === n && mode !== "out") add("in" + a, "in", { number: a }, r);
  }
  for (const r of hierarchy) {
    if (r.source.article !== article.number || mode === "in") continue;
    const parts = scopeParts(r.target);
    add(
      parts.join("/"),
      "scope",
      {
        title: parts.at(-1).replace(/\s+/g, " "),
        summary: "编章目录引用",
        target: r.target,
      },
      r,
    );
  }
  return [...groups.values()].map((g) => {
    if (g.number) {
      const a = articles[g.number - 1];
      g.title = "第 " + a.number + " 条";
      g.summary = heading(a);
    }
    const pos = [
      ...new Set(g.entries.map((r) => addr(r.source) + "「" + r.quote + "」")),
    ].join("\n");
    g.tooltip = g.title + " · " + g.summary + "\n" + pos;
    return g;
  });
}

function markers(defs, id) {
  for (const [type, color] of Object.entries(colors)) {
    const mark = svg("marker", {
      id: id + type,
      viewBox: "0 0 8 8",
      refX: 7,
      refY: 4,
      markerWidth: 6,
      markerHeight: 6,
      orient: "auto-start-reverse",
    });
    mark.append(
      svg("path", {
        d: "M1 1L7 4L1 7",
        fill: "none",
        stroke: color,
        "stroke-width": 1.4,
        "stroke-linecap": "round",
        "stroke-linejoin": "round",
      }),
    );
    defs.append(mark);
  }
  const gradient = svg("linearGradient", {
    id: id + "hub",
    x1: "0%",
    y1: "0%",
    x2: "100%",
    y2: "100%",
  });
  gradient.append(
    svg("stop", { offset: "0%", "stop-color": "#626cda" }),
    svg("stop", { offset: "100%", "stop-color": "#414caa" }),
  );
  defs.append(gradient);
}
function hub(layer, a, x, y, r, id) {
  const g = svg("g", {
    transform: "translate(" + x + " " + y + ")",
    class: "cg-hub",
  });
  g.append(svg("title", {}, "当前条文，第" + a.number + "条 · " + heading(a)));
  g.append(
    svg("circle", {
      r: r + 12,
      fill: "none",
      stroke: "#b2b9e8",
      "stroke-width": 1,
      "stroke-dasharray": "2 6",
    }),
  );
  g.append(
    svg("circle", {
      r: r + 6,
      fill: "#e6e8fa",
      stroke: "#c8cef1",
      "stroke-width": 0.7,
    }),
  );
  g.append(svg("circle", { r, fill: "url(#" + id + "hub)" }));
  const glyph = icon("book", 21);
  glyph.setAttribute("x", -10.5);
  glyph.setAttribute("y", -30);
  glyph.style.color = "#f6f7ff";
  g.append(glyph);
  g.append(
    svg(
      "text",
      { y: 10, class: "cg-root-title", "text-anchor": "middle" },
      "第 " + a.number + " 条",
    ),
  );
  g.append(
    svg(
      "text",
      { y: 28, class: "cg-root-topic", "text-anchor": "middle" },
      trim(heading(a), 6),
    ),
  );
  layer.append(g);
}
function card(layer, n, spot, width, height, open) {
  const g = svg("g", {
    class: "cg-card cg-" + n.type,
    transform: "translate(" + spot.x + " " + spot.y + ")",
  });
  const x = -width / 2,
    y = -height / 2,
    narrow = width < 135;
  g.append(svg("title", {}, n.tooltip));
  g.append(svg("rect", { x, y, width, height, rx: 8, class: "cg-box" }));
  const iconX = x + (narrow ? 8 : 12),
    sz = narrow ? 21 : 28;
  g.append(
    svg("rect", {
      x: iconX,
      y: -sz / 2,
      width: sz,
      height: sz,
      rx: 6,
      class: "cg-chip",
    }),
  );
  const glyph = icon(
    n.type === "scope" ? "scope" : n.type === "self" ? "self" : "book",
    narrow ? 13 : 16,
  );
  glyph.setAttribute("x", iconX + (narrow ? 4 : 6));
  glyph.setAttribute("y", narrow ? -6.5 : -8);
  g.append(glyph);
  const tx = iconX + sz + (narrow ? 6 : 10);
  g.append(
    svg(
      "text",
      { x: tx, y: -2, class: "cg-card-title" },
      trim(n.title, narrow ? 8 : 11),
    ),
  );
  g.append(
    svg(
      "text",
      { x: tx, y: 16, class: "cg-card-caption" },
      trim(n.summary, Math.max(5, Math.floor((width / 2 - tx - 5) / 11.8))),
    ),
  );
  activate(g, n.tooltip, () => open(n));
  layer.append(g);
}
function layout(count, w, h, cw, ch) {
  const mobile = w < 510;
  const left = cw / 2 + (mobile ? 7 : 17),
    right = w - left;
  let shape;
  if (count === 1) shape = [[0.88, 0.53]];
  else if (count === 2)
    shape = [
      [0.08, 0.35],
      [0.92, 0.67],
    ];
  else if (count === 3)
    shape = [
      [0.06, 0.48],
      [0.92, 0.2],
      [0.92, 0.78],
    ];
  else if (count === 4)
    shape = [
      [0.09, 0.21],
      [0.9, 0.21],
      [0.08, 0.79],
      [0.91, 0.79],
    ];
  else if (count === 5)
    shape = [
      [0.1, 0.14],
      [0.91, 0.18],
      [0.04, 0.55],
      [0.88, 0.78],
      [0.22, 0.88],
    ];
  else
    shape = [
      [0.1, 0.12],
      [0.9, 0.12],
      [0, 0.49],
      [1, 0.49],
      [0.1, 0.88],
      [0.9, 0.88],
    ];
  return shape.map(([x, y]) => ({
    x: left + x * (right - left),
    y: ch / 2 + y * (h - ch),
  }));
}

function drawLocal(layer, a, entries, w, h, id, open, select) {
  const short = w < 510,
    count = entries.length;
  const cw = short ? Math.min(128, w * 0.39) : Math.min(172, w * 0.25);
  const ch = short ? 47 : 58;
  const spots = count ? layout(count, w, h, cw, ch) : [];
  const x = count === 1 ? w * 0.31 : w * 0.5,
    y = h * 0.49;
  const r = short ? 39 : 48;
  spots.forEach((s, i) => {
    const type = entries[i].type,
      dx = s.x - x,
      dy = s.y - y,
      len = Math.hypot(dx, dy) || 1;
    const edge = Math.min(
      (cw / 2 + 2) / (Math.abs(dx) || 0.00001),
      (ch / 2 + 2) / (Math.abs(dy) || 0.00001),
    );
    const side = { x: s.x - dx * edge, y: s.y - dy * edge },
      core = { x: x + (dx / len) * (r + 7), y: y + (dy / len) * (r + 7) };
    const mx = (core.x + side.x) / 2;
    const line = svg("path", {
      d:
        "M" +
        core.x +
        "," +
        core.y +
        " C" +
        mx +
        "," +
        core.y +
        " " +
        mx +
        "," +
        side.y +
        " " +
        side.x +
        "," +
        side.y,
      fill: "none",
      stroke: colors[type],
      "stroke-width": type === "neighbor" ? 1.15 : 1.55,
      "stroke-dasharray":
        type === "neighbor" ? "2 5" : type === "scope" ? "4 4" : "none",
    });
    if (type !== "neighbor")
      line.setAttribute(
        type === "in" ? "marker-start" : "marker-end",
        "url(#" + id + type + ")",
      );
    line.append(svg("title", {}, entries[i].tooltip));
    layer.append(line);
  });
  hub(layer, a, x, y, r, id);
  entries.forEach((n, i) =>
    card(layer, n, spots[i], cw, ch, n.number ? () => select(n.number) : open),
  );
}

const bookColors = [
  "#6869b8",
  "#3c8d7a",
  "#657dc6",
  "#bf8253",
  "#986ca1",
  "#7d9053",
  "#507f99",
];
function drawOverview(layer, articles, references, w, h, id, select) {
  const byArticle = new Map(),
    links = new Map();
  for (const r of references) {
    for (const n of [r.source.article, r.target.article]) {
      if (!byArticle.has(n))
        byArticle.set(n, { id: n, degree: 0, self: false });
      byArticle.get(n).degree++;
    }
    const start = r.source.article,
      end = r.target.article;
    if (start === end) byArticle.get(start).self = true;
    else
      links.set(start + ":" + end, [byArticle.get(start), byArticle.get(end)]);
  }
  const bookOrder = [...new Set(articles.map((a) => a.book))].slice(0, 7);
  // Contract has over half of the cited nodes; its larger island preserves hit targets.
  const bands = [
    [0.16, 0.23, 0.13, 0.14],
    [0.18, 0.66, 0.16, 0.18],
    [0.5, 0.47, 0.19, 0.34],
    [0.79, 0.15, 0.13, 0.075],
    [0.81, 0.4, 0.13, 0.11],
    [0.89, 0.68, 0.06, 0.06],
    [0.71, 0.78, 0.12, 0.11],
  ];
  const short = w < 510,
    sizes = [];
  bookOrder.forEach((book, i) => {
    const items = [...byArticle.values()]
      .filter((n) => articles[n.id - 1].book === book)
      .sort((a, b) => b.degree - a.degree || a.id - b.id);
    const [cx, cy, rx, ry] = bands[i];
    const mx = w * cx,
      my = h * cy;
    layer.append(
      svg("ellipse", {
        cx: mx,
        cy: my,
        rx: w * rx + 5,
        ry: h * ry + 6,
        fill: bookColors[i],
        "fill-opacity": 0.045,
        stroke: bookColors[i],
        "stroke-opacity": 0.22,
        "stroke-dasharray": "3 4",
      }),
    );
    layer.append(
      svg(
        "text",
        {
          x: mx,
          y: my - h * ry - 11,
          "text-anchor": "middle",
          class: "cg-island-name",
          fill: bookColors[i],
        },
        book.split(/\s+/).at(-1),
      ),
    );
    items.forEach((n, j) => {
      const radius = Math.sqrt(j / Math.max(1, items.length)),
        angle = j * Math.PI * (3 - Math.sqrt(5));
      n.x = mx + w * rx * radius * Math.cos(angle);
      n.y = my + h * ry * radius * Math.sin(angle);
      n.color = bookColors[i];
      n.r = (short ? 2 : 2.8) + Math.min(3, Math.sqrt(n.degree) * 0.5);
      sizes.push(n);
    });
  });
  for (const [a, b] of links.values()) {
    const dx = b.x - a.x,
      dy = b.y - a.y,
      len = Math.hypot(dx, dy) || 1,
      margin = b.r + 1;
    layer.append(
      svg("path", {
        d:
          "M" +
          a.x +
          " " +
          a.y +
          " Q" +
          ((a.x + b.x) / 2 - dy * 0.07) +
          " " +
          ((a.y + b.y) / 2 + dx * 0.07) +
          " " +
          (b.x - (dx / len) * margin) +
          " " +
          (b.y - (dy / len) * margin),
        fill: "none",
        stroke: "#7d8eac",
        "stroke-width": 0.95,
        "stroke-opacity": 0.57,
        "marker-end": "url(#" + id + "self)",
      }),
    );
  }
  for (const n of sizes) {
    const label = "第" + n.id + "条 · " + heading(articles[n.id - 1]);
    const g = svg("g", {
      transform: "translate(" + n.x + " " + n.y + ")",
      class: "cg-overview-node",
    });
    g.append(
      svg("title", {}, label),
      svg("circle", { r: Math.max(6, n.r + 1.5), fill: "transparent" }),
    );
    if (n.self)
      g.append(
        svg("circle", {
          cx: n.r * 0.7,
          cy: -n.r * 0.82,
          r: n.r * 0.82,
          fill: "none",
          stroke: n.color,
          "stroke-width": 1,
          "stroke-opacity": 0.78,
        }),
      );
    g.append(
      svg("circle", {
        r: n.r,
        fill: n.color,
        stroke: "#fff",
        "stroke-width": 0.7,
      }),
    );
    if (n.degree >= 12)
      g.append(
        svg(
          "text",
          {
            x: 0,
            y: n.r + 12,
            "text-anchor": "middle",
            class: "cg-overview-label",
          },
          String(n.id),
        ),
      );
    activate(g, label, () => select(n.id));
    layer.append(g);
  }
}

export function renderGraph(
  container,
  {
    article,
    articles,
    references,
    hierarchy = [],
    mode = "all",
    onSelect,
    onModeChange,
  },
) {
  disposers.get(container)?.();
  container.replaceChildren();
  const root = html("div", "cg-root"),
    viewport = html("div", "cg-viewport");
  const canvas = svg("svg", {
    class: "cg-canvas",
    role: "group",
    "aria-label":
      mode === "overview"
        ? "全典条文引用概览"
        : "第" +
          article.number +
          "条" +
          (mode === "neighbors" ? "目录位置图" : "引用关系图"),
  });
  const id = "cgraph-" + ++serial + "-",
    defs = svg("defs"),
    layer = svg("g");
  markers(defs, id);
  canvas.append(defs, layer);
  viewport.append(canvas);
  root.append(viewport);
  const top = html("div", "cg-legend");
  root.append(top);
  const bottom = html("div", "cg-foot"),
    tools = html("div", "cg-tools"),
    context = html("div", "cg-context");
  bottom.append(context, tools);
  root.append(bottom);
  container.append(root);
  const all =
    mode === "overview"
      ? []
      : collect(article, articles, references, hierarchy, mode);
  let page = 0,
    scale = 1,
    px = 0,
    py = 0,
    w = 0,
    h = 0,
    pageSize = 6,
    drag = null,
    popup = null;
  const select = (n) => onSelect?.(n);
  const adapt = () =>
    layer.setAttribute(
      "transform",
      "translate(" +
        (w / 2 + px) +
        " " +
        (h / 2 + py) +
        ") scale(" +
        scale +
        ") translate(" +
        -w / 2 +
        " " +
        -h / 2 +
        ")",
    );
  function focusZoom(value) {
    scale = Math.max(0.65, Math.min(3, Math.round(value * 100) / 100));
    adapt();
    syncTools();
  }
  const minus = button("缩小", () => focusZoom(scale / 1.25), "minus"),
    plus = button("放大", () => focusZoom(scale * 1.25), "plus");
  const fit = button(
    "还原视图",
    () => {
      px = py = 0;
      focusZoom(1);
    },
    "fit",
  );
  const percent = html("span", "cg-percent");
  percent.setAttribute("aria-live", "polite");
  const separator = html("span", "cg-tools-divider");
  tools.append(minus, percent, plus, separator, fit);
  function syncTools() {
    percent.textContent = Math.round(scale * 100) + "%";
    minus.disabled = scale <= 0.65;
    plus.disabled = scale >= 3;
  }
  function closePop() {
    if (popup) {
      popup.remove();
      popup = null;
    }
  }
  function showDetail(n) {
    closePop();
    popup = html("div", "cg-pop");
    popup.setAttribute("role", "region");
    popup.setAttribute("aria-label", "引文位置");
    const head = html("div", "cg-pop-head");
    const close = button("关闭引文位置", closePop, "close");
    head.append(html("strong", "", n.title), close);
    popup.append(head);
    for (const r of n.entries)
      popup.append(
        html(
          "p",
          "",
          addr(r.source) +
            "「" +
            r.quote +
            "」 → " +
            (n.type === "scope"
              ? scopeParts(r.target).join(" / ")
              : addr(r.target)),
        ),
      );
    if (n.target) {
      const first = articles.find((a) =>
        Object.entries(n.target).every(
          ([key, value]) => !value || a[key] === value,
        ),
      );
      if (first)
        popup.append(
          button("查看目录首条 · 第 " + first.number + " 条", () =>
            select(first.number),
          ),
        );
    }
    root.append(popup);
    close.focus();
  }
  const legendItem = (label, cls) => {
    const e = html("span", "cg-legend-item");
    e.append(html("i", "cg-key cg-key-" + cls), document.createTextNode(label));
    top.append(e);
  };
  if (mode === "overview") {
    legendItem("条间引用", "out");
    legendItem("条内引用", "self");
  } else {
    legendItem("当前条文", "hub");
    if (mode === "neighbors")
      legendItem(article.chapter ? "同章位置" : "同编位置", "neighbor");
    if (all.some((e) => e.type === "out")) legendItem("本条引用", "out");
    if (all.some((e) => e.type === "in")) legendItem("引用本条", "in");
    if (all.some((e) => e.type === "scope")) legendItem("目录引用", "scope");
    if (all.some((e) => e.type === "self")) legendItem("条内引用", "self");
  }
  function draw() {
    closePop();
    layer.replaceChildren();
    context.replaceChildren();
    canvas.setAttribute("viewBox", "0 0 " + w + " " + h);
    if (mode === "overview") {
      drawOverview(layer, articles, references, w, h, id, select);
      const count = new Set(
        references.flatMap((r) => [r.source.article, r.target.article]),
      ).size;
      context.textContent =
        count + " 条法条 · " + references.length + " 条指向";
    } else {
      pageSize = w < 510 ? 4 : 6;
      page = Math.min(page, Math.max(0, Math.ceil(all.length / pageSize) - 1));
      const visible = all.slice(page * pageSize, (page + 1) * pageSize);
      drawLocal(layer, article, visible, w, h, id, showDetail, select);
      if (all.length > pageSize) {
        const pages = Math.ceil(all.length / pageSize);
        const prev = button(
            "上一组关联",
            () => {
              page--;
              resetView();
              draw();
            },
            "prev",
          ),
          next = button(
            "下一组关联",
            () => {
              page++;
              resetView();
              draw();
            },
            "next",
          );
        prev.disabled = page === 0;
        next.disabled = page === pages - 1;
        context.append(
          prev,
          html("span", "", "第 " + (page + 1) + " / " + pages + " 组"),
          next,
        );
      } else if (!all.length) {
        if (mode === "neighbors")
          context.textContent = article.chapter
            ? "本章没有其他条文"
            : "本编没有其他条文";
        else {
          context.textContent =
            mode === "in"
              ? "未检索到条文引用本条"
              : mode === "out"
                ? "本条未检索到明确引文"
                : "本条未检索到明确引文";
          if (onModeChange) {
            const browse = button(
              article.chapter ? "查看同章条文" : "查看同编条文",
              () => onModeChange("neighbors"),
            );
            browse.classList.add("cg-browse");
            context.append(browse);
          }
        }
      } else {
        context.textContent =
          mode === "neighbors"
            ? visible.length + (article.chapter ? " 条同章条文" : " 条同编条文")
            : visible.length + " 个关联节点";
      }
    }
    adapt();
    syncTools();
  }
  function resetView() {
    px = 0;
    py = 0;
    scale = 1;
  }
  function resize() {
    const nw = Math.round(viewport.clientWidth),
      nh = Math.round(viewport.clientHeight);
    if (!nw || !nh || (nw === w && nh === h)) return;
    w = nw;
    h = nh;
    resetView();
    draw();
  }
  canvas.addEventListener("pointerdown", (e) => {
    if (e.button !== 0 || e.target.closest("[role=button]")) return;
    drag = { x: e.clientX, y: e.clientY, px, py };
    canvas.setPointerCapture(e.pointerId);
    canvas.classList.add("cg-grabbing");
  });
  canvas.addEventListener("pointermove", (e) => {
    if (!drag) return;
    px = drag.px + (e.clientX - drag.x);
    py = drag.py + (e.clientY - drag.y);
    adapt();
  });
  const endDrag = () => {
    drag = null;
    canvas.classList.remove("cg-grabbing");
  };
  canvas.addEventListener("pointerup", endDrag);
  canvas.addEventListener("pointercancel", endDrag);
  root.addEventListener("keydown", (e) => {
    if (e.key === "Escape") closePop();
  });
  const observer = new ResizeObserver(resize);
  observer.observe(viewport);
  disposers.set(container, () => observer.disconnect());
  resize();
}
