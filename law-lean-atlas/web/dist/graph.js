const colors = {
  civil: "#70A9FF",
  pit: "#AE91FF",
  vat: "#45D5C5",
  cit: "#F4AD65",
  external: "#A7B6C8",
};
const names = { citation: "原文明引", topic: "主题关联", contains: "收录条文" };
const edgeColors = {
  citation: "#83d5e6",
  topic: "#bb9ae4",
  contains: "#839bb5",
};
const tau = Math.PI * 2;
const clamp = (n, low, high) => Math.max(low, Math.min(high, n));
const cameraCache = new WeakMap();
const nodeId = (id) => (typeof id === "object" && id !== null ? id.id : id);
const freshCamera = () => ({
  yaw: 0.13,
  pitch: -0.14,
  zoom: 1,
  origin: [0, 0, 0],
});

function positions(nodes, selected) {
  const groups = new Map();
  for (const node of nodes) {
    const law = node.law || "external";
    if (!groups.has(law)) groups.set(law, []);
    groups.get(law).push(node);
  }
  const laws = [...groups.keys()].sort(
    (a, b) => Object.keys(colors).indexOf(a) - Object.keys(colors).indexOf(b),
  );
  const anchors = {
    1: [[0, 0, 0]],
    2: [
      [-0.71, -0.13, 0.07],
      [0.68, 0.14, -0.12],
    ],
    3: [
      [-0.85, 0.03, 0.1],
      [0.28, -0.45, -0.08],
      [0.48, 0.47, 0.04],
    ],
    4: [
      [-0.89, -0.02, 0.12],
      [-0.06, -0.52, -0.13],
      [0.88, -0.05, 0.02],
      [0.14, 0.53, 0.13],
    ],
    5: [
      [-0.89, -0.14, 0.12],
      [-0.05, -0.56, -0.09],
      [0.85, -0.07, -0.13],
      [0.31, 0.54, 0.1],
      [-0.65, 0.56, -0.17],
    ],
  };
  const result = [];
  laws.forEach((law, g) => {
    const members = groups.get(law);
    const theta = (tau * g) / laws.length;
    const [gx, gy, gz] = anchors[laws.length]?.[g] || [
      Math.cos(theta) * 0.86,
      Math.sin(theta) * 0.53,
      Math.sin(theta * 2) * 0.28,
    ];
    const hub =
      members.find((n) => n.type === "law") ||
      (laws.length === 1 && members.find((n) => n.id === selected));
    const satellites = members.filter((n) => n !== hub);
    if (hub) result.push({ ...hub, x: gx, y: gy, z: gz });
    satellites.forEach((node, i) => {
      if (!hub && satellites.length === 1) {
        result.push({ ...node, x: gx, y: gy, z: gz });
        return;
      }
      const phase = g * 0.79 + 0.45;
      let dx, dy, dz;
      if (satellites.length < 15) {
        const angle = (tau * i) / satellites.length + phase;
        dx = Math.cos(angle);
        dy = Math.sin(angle);
        dz = 0.65 * Math.sin(2 * angle + 1.2);
      } else {
        const depth = 1 - (2 * (i + 0.5)) / satellites.length;
        const ring = Math.sqrt(1 - depth * depth),
          angle = i * 2.3999632297 + phase;
        dx = ring * Math.cos(angle);
        dy = ring * Math.sin(angle);
        dz = depth;
      }
      const rx = laws.length === 1 ? 1.16 : 0.39,
        ry = laws.length === 1 ? 0.66 : 0.24,
        rz = laws.length === 1 ? 0.66 : 0.29;
      result.push({
        ...node,
        x: gx + rx * dx,
        y: gy + ry * dy,
        z: gz + rz * dz,
      });
    });
  });
  return result;
}

function rotate(x, y, z, camera) {
  const dx = x - camera.origin[0],
    dy = y - camera.origin[1],
    dz = z - camera.origin[2];
  const cy = Math.cos(camera.yaw),
    sy = Math.sin(camera.yaw);
  const cp = Math.cos(camera.pitch),
    sp = Math.sin(camera.pitch);
  const across = dx * cy + dz * sy,
    forward = dz * cy - dx * sy;
  const elevation = dy * cp - forward * sp,
    depth = dy * sp + forward * cp;
  const perspective = 4.5 / (4.5 - depth);
  return {
    x: across * perspective,
    y: elevation * perspective,
    depth,
    perspective,
  };
}

function sceneEdges(edges, byId) {
  const counts = new Map();
  return edges.flatMap((edge) => {
    const a = byId.get(nodeId(edge.source)),
      b = byId.get(nodeId(edge.target));
    if (!a || !b) return [];
    const key = [String(a.id), String(b.id)].sort().join("/");
    const lane = counts.get(key) || 0;
    counts.set(key, lane + 1);
    return [{ edge, a, b, lane }];
  });
}

function distanceToSegment(x, y, a, b) {
  const dx = b.x - a.x,
    dy = b.y - a.y;
  const t = clamp(
    ((x - a.x) * dx + (y - a.y) * dy) / (dx * dx + dy * dy || 1),
    0,
    1,
  );
  return Math.hypot(x - a.x - t * dx, y - a.y - t * dy);
}
function curvePoint(a, c, b, t) {
  const s = 1 - t;
  return {
    x: s * s * a.x + 2 * s * t * c.x + t * t * b.x,
    y: s * s * a.y + 2 * s * t * c.y + t * t * b.y,
  };
}
function toolButton(label, path, click) {
  const b = document.createElement("button");
  b.type = "button";
  b.title = label;
  b.setAttribute("aria-label", label);
  b.innerHTML =
    '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="' +
    path +
    '"/></svg>';
  b.addEventListener("click", click);
  return b;
}

export function mountGraph(
  host,
  { nodes = [], edges = [], selected = null, onNode, onEdge },
) {
  const focusId = nodeId(selected);
  const points = positions(nodes, focusId),
    byId = new Map(points.map((n) => [n.id, n]));
  const originalNodes = new Map(nodes.map((n) => [n.id, n]));
  const links = sceneEdges(edges, byId);
  const neighbors = new Set();
  const degrees = new Map();
  for (const { a, b } of links) {
    degrees.set(a.id, (degrees.get(a.id) || 0) + 1);
    degrees.set(b.id, (degrees.get(b.id) || 0) + 1);
    if (a.id === focusId) neighbors.add(b.id);
    if (b.id === focusId) neighbors.add(a.id);
  }
  const frame = document.createElement("div");
  frame.className = "lg-space";
  const canvas = document.createElement("canvas");
  canvas.className = "lg-canvas";
  canvas.tabIndex = 0;
  canvas.setAttribute("role", "img");
  canvas.setAttribute(
    "aria-label",
    "三维法律关系图，" +
      points.length +
      "个节点、" +
      links.length +
      "条连线。方向键旋转，加减键缩放，Home键复位。",
  );
  const hint = document.createElement("div");
  hint.className = "lg-hint";
  hint.textContent = matchMedia("(pointer: coarse)").matches
    ? "单指旋转 · 双指缩放"
    : "拖动旋转 · 滚轮缩放";
  const tools = document.createElement("div");
  tools.className = "lg-tools";
  tools.setAttribute("role", "group");
  tools.setAttribute("aria-label", "图谱视角");
  const tooltip = document.createElement("div");
  tooltip.className = "lg-tip";
  tooltip.hidden = true;
  frame.append(canvas, hint, tools, tooltip);
  host.replaceChildren(frame);
  const ctx = canvas.getContext("2d");
  if (!ctx || !points.length) {
    const empty = document.createElement("div");
    empty.className = "lg-empty";
    empty.textContent = points.length
      ? "当前浏览器无法绘制画布，可使用关系清单浏览。"
      : "当前筛选下没有可显示的节点。";
    frame.append(empty);
    tools.hidden = true;
    hint.hidden = true;
    return { destroy: () => frame.remove(), highlightEdge() {} };
  }

  let camera = freshCamera();
  const signature = [
    nodes.length,
    nodes[0]?.id,
    nodes[nodes.length - 1]?.id,
  ].join(":");
  const prior = cameraCache.get(host);
  if (prior?.signature === signature)
    camera = { ...prior.camera, origin: [...prior.camera.origin] };
  let width = 0,
    height = 0,
    scale = 0,
    ox = 0,
    oy = 0,
    raf = 0,
    disposed = false,
    hover = null,
    marked = null;
  const markedEnd = (node) =>
    marked && (node === marked.a || node === marked.b);
  let drawn = [],
    drawnLinks = [],
    labels = [];
  const dense = points.length > 150;
  const bounds = points.map((n) => rotate(n.x, n.y, n.z, freshCamera()));
  const xs = bounds.map((p) => p.x),
    ys = bounds.map((p) => p.y);
  const xMin = Math.min(...xs),
    xMax = Math.max(...xs),
    yMin = Math.min(...ys),
    yMax = Math.max(...ys);
  const schedule = () => {
    if (!disposed && !raf) raf = requestAnimationFrame(draw);
  };
  function resize() {
    const size = canvas.getBoundingClientRect();
    if (!size.width || !size.height) return;
    width = size.width;
    height = size.height;
    const ratio = Math.min(window.devicePixelRatio || 1, 2);
    canvas.width = Math.round(width * ratio);
    canvas.height = Math.round(height * ratio);
    ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
    const xPad = width > 580 ? 92 : 44,
      yPad = height > 400 ? 105 : 92;
    scale = Math.min(
      (width - xPad) / Math.max(xMax - xMin, 1.5),
      (height - yPad) / Math.max(yMax - yMin, 0.89),
    );
    ox = width / 2;
    oy = (height - 23) / 2;
    schedule();
  }
  function project(x, y, z) {
    const r = rotate(x, y, z, camera);
    const centerX = camera.origin.some(Boolean) ? 0 : (xMin + xMax) / 2;
    const centerY = camera.origin.some(Boolean) ? 0 : (yMin + yMax) / 2;
    return {
      x: ox + (r.x - centerX) * scale * camera.zoom,
      y: oy + (r.y - centerY) * scale * camera.zoom,
      depth: r.depth,
      k: r.perspective,
    };
  }
  function floorGrid() {
    ctx.save();
    ctx.lineWidth = 0.7;
    ctx.strokeStyle = "rgba(129,170,208,.10)";
    ctx.beginPath();
    for (let i = -8; i <= 8; i++) {
      const t = i * 0.28;
      for (const [a, b] of [
        [project(t, 0.92, -2.24), project(t, 0.92, 2.24)],
        [project(-2.24, 0.92, t), project(2.24, 0.92, t)],
      ]) {
        ctx.moveTo(a.x, a.y);
        ctx.lineTo(b.x, b.y);
      }
    }
    ctx.stroke();
    ctx.restore();
  }

  function arrow(end, angle, size) {
    ctx.save();
    ctx.translate(end.x, end.y);
    ctx.rotate(angle);
    ctx.beginPath();
    ctx.moveTo(0, 0);
    ctx.lineTo(-size, -size * 0.48);
    ctx.lineTo(-size, size * 0.48);
    ctx.closePath();
    ctx.fill();
    ctx.restore();
  }
  function drawLink(link) {
    const { a, b, edge, lane } = link,
      start = a.screen,
      end = b.screen;
    const active = hover?.link === link || marked === link;
    const near = a.id === focusId || b.id === focusId;
    const type = edge.type,
      tint = edgeColors[type] || edgeColors.contains;
    const reduced = !!focusId && !near;
    ctx.strokeStyle = tint;
    ctx.fillStyle = tint;
    ctx.globalAlpha = active
      ? 1
      : near
        ? 0.92
        : (type === "contains" ? (dense ? 0.08 : 0.36) : dense ? 0.35 : 0.78) *
          (reduced ? 0.7 : 1);
    ctx.lineWidth = active
      ? 2.8
      : near
        ? 1.9
        : type === "contains"
          ? 0.8
          : 1.25;
    ctx.setLineDash(type === "topic" ? [5, 4] : []);
    const hit = [];
    ctx.beginPath();
    if (a.id === b.id) {
      const r = start.r + 7 + lane * 3,
        cx = start.x + r * 0.62,
        cy = start.y - r * 0.66;
      ctx.arc(cx, cy, r, 0, tau);
      for (let j = 0; j <= 12; j++)
        hit.push({
          x: cx + r * Math.cos((j * tau) / 12),
          y: cy + r * Math.sin((j * tau) / 12),
        });
      ctx.stroke();
      if (type === "citation") arrow({ x: cx + r, y: cy }, Math.PI / 2, 5);
    } else {
      const dx = end.x - start.x,
        dy = end.y - start.y,
        len = Math.hypot(dx, dy) || 1;
      const ux = dx / len,
        uy = dy / len;
      const d =
        (type === "contains" ? 0 : Math.min(len * 0.062, 18)) +
        lane * 11 * (a.id < b.id ? 1 : -1);
      const c = {
        x: (start.x + end.x) / 2 - uy * d,
        y: (start.y + end.y) / 2 + ux * d,
      };
      const tail = { x: end.x - c.x, y: end.y - c.y };
      const tailLen = Math.hypot(tail.x, tail.y) || 1;
      const finish = {
        x: end.x - (tail.x / tailLen) * (end.r + 1),
        y: end.y - (tail.y / tailLen) * (end.r + 1),
      };
      ctx.moveTo(start.x, start.y);
      ctx.quadraticCurveTo(c.x, c.y, finish.x, finish.y);
      ctx.stroke();
      if (type === "citation" && len > start.r + end.r + 12)
        arrow(finish, Math.atan2(tail.y, tail.x), near || active ? 7 : 5);
      if (d === 0) hit.push(start, finish);
      else
        for (let j = 0; j <= 6; j++)
          hit.push(curvePoint(start, c, finish, j / 6));
    }
    ctx.globalAlpha = 1;
    ctx.setLineDash([]);
    drawnLinks.push({ link, hit });
  }

  function drawPoint(node) {
    const p = node.screen,
      r = p.r,
      hub = node.type === "law",
      active = node.id === focusId || markedEnd(node),
      pointed = hover?.node === node;
    const tint = colors[node.law] || colors.external;
    if (p.x < -r || p.x > width + r || p.y < -r || p.y > height + r) return;
    if (hub || active || pointed) {
      const glow = ctx.createRadialGradient(
        p.x,
        p.y,
        r * 0.6,
        p.x,
        p.y,
        r * 2.8,
      );
      glow.addColorStop(0, tint + "54");
      glow.addColorStop(1, tint + "00");
      ctx.fillStyle = glow;
      ctx.beginPath();
      ctx.arc(p.x, p.y, r * 2.8, 0, tau);
      ctx.fill();
    }
    ctx.globalAlpha =
      hub || active || pointed
        ? 1
        : clamp(0.82 + p.depth * 0.16, 0.48, 0.99) *
          (focusId && !neighbors.has(node.id) ? 0.76 : 1);
    if (hub || active) {
      const st = ctx.createRadialGradient(
        p.x - r * 0.35,
        p.y - r * 0.4,
        0.2,
        p.x,
        p.y,
        r,
      );
      st.addColorStop(0, "#edf8ff");
      st.addColorStop(0.46, tint);
      st.addColorStop(1, tint + "ad");
      ctx.fillStyle = st;
    } else ctx.fillStyle = tint;
    ctx.beginPath();
    ctx.arc(p.x, p.y, r, 0, tau);
    ctx.fill();
    ctx.globalAlpha = 1;
    if (hub || active || pointed) {
      ctx.strokeStyle = active || pointed ? "#e4f2ff" : tint + "a5";
      ctx.lineWidth = active ? 1.7 : 0.8;
      ctx.beginPath();
      ctx.arc(p.x, p.y, r + 3.5, 0, tau);
      ctx.stroke();
    }
  }
  function drawLabels() {
    labels = [];
    const budget = width < 520 ? 9 : 19;
    const order = drawn.slice().sort((a, b) => priority(b) - priority(a));
    function priority(p) {
      return (
        (hover?.node === p ? 20000 : 0) +
        (p.id === focusId ? 10000 : 0) +
        (markedEnd(p) ? 8000 : 0) +
        (p.type === "law" ? 2500 : 0) +
        (neighbors.has(p.id) ? 320 : 0) +
        Math.min(50, degrees.get(p.id) || 0) * 2 +
        p.screen.depth
      );
    }
    for (const n of order) {
      if (labels.length >= budget) break;
      const { x, y, r } = n.screen,
        important =
          n.id === focusId ||
          n.type === "law" ||
          hover?.node === n ||
          markedEnd(n);
      if (dense && !important && !neighbors.has(n.id)) continue;
      const font = important ? 14 : 12,
        title = String(n.label || n.id);
      const short = title.length > 18 ? title.slice(0, 17) + "…" : title;
      ctx.font =
        (important ? "600 " : "400 ") +
        font +
        'px "PingFang SC","Microsoft YaHei",sans-serif';
      const w = ctx.measureText(short).width + 12,
        h = font + 8;
      const candidates = important
        ? [
            [x - w / 2, y + r + 6],
            [x - w / 2, y - r - h - 5],
            [x + r + 5, y - h / 2],
          ]
        : [
            [x + r + 4, y - h / 2],
            [x - w - r - 4, y - h / 2],
            [x - w / 2, y + r + 3],
          ];
      for (const [lx, ly] of candidates) {
        if (lx < 3 || ly < 3 || lx + w > width - 3 || ly + h > height - 48)
          continue;
        const overlaps = labels.some(
          (b) =>
            lx < b.x + b.w + 2 &&
            lx + w + 2 > b.x &&
            ly < b.y + b.h + 1 &&
            ly + h + 1 > b.y,
        );
        if (overlaps) continue;
        if (
          !dense &&
          drawn.some(
            (d) =>
              d !== n &&
              d.screen.x + d.screen.r > lx &&
              d.screen.x - d.screen.r < lx + w &&
              d.screen.y + d.screen.r > ly &&
              d.screen.y - d.screen.r < ly + h,
          )
        )
          continue;
        ctx.textBaseline = "middle";
        if (important) {
          ctx.fillStyle = "#0c1c2deb";
          ctx.fillRect(lx, ly, w, h);
          ctx.strokeStyle = (colors[n.law] || colors.external) + "77";
          ctx.lineWidth = 0.8;
          ctx.strokeRect(lx + 0.5, ly + 0.5, w - 1, h - 1);
        } else {
          ctx.lineWidth = 3.8;
          ctx.strokeStyle = "#102034";
          ctx.strokeText(short, lx + 6, ly + h / 2);
        }
        ctx.fillStyle = important ? "#eff6ff" : "#c8d8e8";
        ctx.fillText(short, lx + 6, ly + h / 2 + 0.2);
        labels.push({ x: lx, y: ly, w, h, node: n });
        break;
      }
    }
  }

  function draw() {
    raf = 0;
    if (disposed || !width) return;
    ctx.clearRect(0, 0, width, height);
    floorGrid();
    drawnLinks = [];
    for (const node of points) {
      const screen = project(node.x, node.y, node.z);
      const radius =
        node.type === "law"
          ? 10.5
          : node.id === focusId || markedEnd(node)
            ? 7.5
            : node.type === "external"
              ? 7
              : dense
                ? 2.05
                : 4.7;
      screen.r = clamp(
        radius * screen.k * Math.sqrt(camera.zoom),
        dense ? 1.3 : 2.8,
        19,
      );
      node.screen = screen;
    }
    drawn = points.slice().sort((a, b) => a.screen.depth - b.screen.depth);
    for (const link of links)
      if (link !== hover?.link && link !== marked) drawLink(link);
    if (marked && marked !== hover?.link) drawLink(marked);
    if (hover?.link) drawLink(hover.link);
    drawn.forEach(drawPoint);
    drawLabels();
  }

  function pick(x, y) {
    for (let i = drawn.length - 1; i >= 0; i--) {
      const n = drawn[i],
        p = n.screen;
      if (Math.hypot(x - p.x, y - p.y) <= p.r + 4) return { node: n };
    }
    for (const label of labels)
      if (
        x >= label.x &&
        x <= label.x + label.w &&
        y >= label.y &&
        y <= label.y + label.h
      )
        return { node: label.node };
    let shortest = 5,
      best = null;
    for (const { link, hit } of drawnLinks) {
      for (let k = 1; k < hit.length; k++) {
        const d = distanceToSegment(x, y, hit[k - 1], hit[k]);
        if (d < shortest) {
          shortest = d;
          best = link;
        }
      }
    }
    return best ? { link: best } : null;
  }
  function locate(e) {
    const box = canvas.getBoundingClientRect();
    return { x: e.clientX - box.left, y: e.clientY - box.top };
  }
  function moveHover(hit, p) {
    const changed = hover?.node !== hit?.node || hover?.link !== hit?.link;
    hover = hit;
    frame.classList.toggle("is-picking", !!hit);
    tooltip.hidden = !hit;
    if (hit) {
      tooltip.textContent = hit.node
        ? String(hit.node.label)
        : [
            names[hit.link.edge.type],
            hit.link.a.label + " · " + hit.link.b.label,
          ]
            .filter(Boolean)
            .join("　");
      tooltip.style.left =
        clamp(p.x + 12, 4, Math.max(4, width - tooltip.offsetWidth - 4)) + "px";
      tooltip.style.top =
        clamp(p.y + 14, 4, Math.max(4, height - tooltip.offsetHeight - 4)) +
        "px";
    }
    if (changed) schedule();
  }
  function spin(dx, dy) {
    camera.yaw += dx;
    camera.pitch = clamp(camera.pitch + dy, -1.4, 1.4);
    schedule();
  }
  function zoom(factor) {
    camera.zoom = clamp(camera.zoom * factor, 0.44, 5);
    schedule();
  }
  function reset() {
    camera = freshCamera();
    moveHover(null);
    schedule();
  }
  function center() {
    const n = byId.get(focusId);
    if (n) {
      camera.origin = [n.x, n.y, n.z];
      camera.zoom = Math.max(camera.zoom, 1.4);
      moveHover(null);
      schedule();
    }
  }
  tools.append(
    toolButton("放大", "M12 5v14M5 12h14", () => zoom(1.22)),
    toolButton("缩小", "M5 12h14", () => zoom(1 / 1.22)),
  );
  if (byId.has(focusId))
    tools.append(
      toolButton(
        "聚焦所选节点",
        "M4 9V4h5m6 0h5v5m0 6v5h-5m-6 0H4v-5m8-6a3 3 0 1 0 0 6 3 3 0 1 0 0-6",
        center,
      ),
    );
  tools.append(toolButton("还原视角", "M4 10a8 8 0 1 1 1 8M4 4v6h6", reset));
  const pointers = new Map();
  let dragging = false,
    pinching = false;
  const distance = () => {
    const [a, b] = pointers.values();
    return Math.hypot(a.x - b.x, a.y - b.y);
  };
  canvas.addEventListener("pointerdown", (e) => {
    if (e.button !== 0) return;
    const p = locate(e);
    canvas.setPointerCapture(e.pointerId);
    pointers.set(e.pointerId, { ...p, start: p });
    if (pointers.size === 1) {
      dragging = false;
      pinching = false;
    } else {
      pinching = true;
      dragging = true;
    }
    moveHover(null);
  });
  canvas.addEventListener("pointermove", (e) => {
    const p = locate(e),
      last = pointers.get(e.pointerId);
    if (!last) {
      moveHover(pick(p.x, p.y), p);
      return;
    }
    const before = pointers.size === 2 ? distance() : 0;
    pointers.set(e.pointerId, { ...p, start: last.start });
    if (before > 0) {
      zoom(distance() / before);
      return;
    }
    dragging =
      dragging || Math.hypot(p.x - last.start.x, p.y - last.start.y) > 4;
    if (dragging && pointers.size === 1) {
      frame.classList.add("is-dragging");
      spin((p.x - last.x) * 0.008, -(p.y - last.y) * 0.008);
    }
  });
  function release(e) {
    if (!pointers.has(e.pointerId)) return;
    pointers.delete(e.pointerId);
    if (!pointers.size) frame.classList.remove("is-dragging");
    if (e.type === "pointerup" && !dragging && !pinching) {
      const p = locate(e),
        hit = pick(p.x, p.y);
      if (hit?.node) onNode?.(originalNodes.get(hit.node.id));
      else if (hit?.link) onEdge?.(hit.link.edge);
    }
  }
  canvas.addEventListener("pointerup", release);
  canvas.addEventListener("pointercancel", release);
  canvas.addEventListener("lostpointercapture", release);
  canvas.addEventListener("pointerleave", () => moveHover(null));
  canvas.addEventListener(
    "wheel",
    (e) => {
      e.preventDefault();
      moveHover(null);
      zoom(Math.exp(-clamp(e.deltaY, -150, 150) * 0.002));
    },
    { passive: false },
  );
  canvas.addEventListener("keydown", (e) => {
    const actions = {
      ArrowLeft: () => spin(-0.12, 0),
      ArrowRight: () => spin(0.12, 0),
      ArrowUp: () => spin(0, 0.12),
      ArrowDown: () => spin(0, -0.12),
      "+": () => zoom(1.18),
      "=": () => zoom(1.18),
      "-": () => zoom(1 / 1.18),
      Home: reset,
      f: center,
      F: center,
    };
    if (actions[e.key]) {
      e.preventDefault();
      actions[e.key]();
    }
  });
  const observer = new ResizeObserver(resize);
  observer.observe(canvas);
  resize();
  return {
    highlightEdge(edge) {
      marked = edge
        ? links.find(
            (l) =>
              l.edge === edge || (edge.idx != null && l.edge.idx === edge.idx),
          ) || null
        : null;
      schedule();
    },
    destroy() {
      if (disposed) return;
      cameraCache.set(host, { signature, camera });
      disposed = true;
      observer.disconnect();
      cancelAnimationFrame(raf);
      frame.remove();
    },
  };
}
