import { evaluate, factName } from "./logic.mjs";

export function inputs(p, out = new Map()) {
  const [tag, key] = p;
  if (tag === "f" || tag === "cmp") out.set(key, tag === "f" ? "bools" : "numbers");
  if (tag === "not") inputs(p[1], out);
  if (tag === "and" || tag === "or") {
    inputs(p[1], out);
    inputs(p[2], out);
  }
  return out;
}

// Only an established source and a confirmed linkage may supply one target fact.
// State is copied so propagation cannot retrospectively establish its own source.
export function oneStep(a, b, facts, supply, confirmed) {
  const before = evaluate(b, facts);
  const source = evaluate(a, facts);
  if (source !== true || !confirmed) return {source,before,after:before,status:"withheld"};
  const kind = inputs(b).get(supply.key);
  const value = supply.value;
  if ((kind === "bools" && typeof value !== "boolean") ||
      (kind === "numbers" && (!Number.isSafeInteger(value) || value < 0)) || !kind)
    return {source,before,after:before,status:"invalid"};
  const existing = facts[kind][supply.key];
  if (existing !== undefined && existing !== value)
    return {source,before,after:before,status:"contradiction"};
  const next = {...facts, [kind]:{...facts[kind],[supply.key]:value}};
  return {source,before,after:evaluate(b,next),status:"supplied"};
}

function el(tag, text, cls) {
  const n = document.createElement(tag);
  if (text !== undefined) n.textContent = text;
  if (cls) n.className = cls;
  return n;
}
const option = (value, label) => new Option(label,value);
function factControl(kind) {
  if (kind === "bools") {
    const select = el("select");
    select.add(option("","待认定")); select.add(option("true","成立")); select.add(option("false","不成立"));
    return select;
  }
  const field = el("input");
  field.type="number"; field.min="0"; field.step="1"; field.placeholder="待认定";
  return field;
}
function parseValue(control, kind) {
  if (control.value === "") return undefined;
  if (kind === "bools") return control.value === "true";
  const value = control.valueAsNumber;
  return Number.isSafeInteger(value) && value >= 0 ? value : undefined;
}
const truth = value => value === true ? "满足" : value === false ? "不满足" : "待认定";

export function renderChain(host, {a,b,ra,rb,links}) {
  host.replaceChildren();
  const left=inputs(ra.p), right=inputs(rb.p);
  if (!right.size) return;
  if (!document.querySelector("link[data-chain-css]")) {
    const style=document.createElement("link");
    style.rel="stylesheet"; style.href=new URL("./chain.css",import.meta.url); style.dataset.chainCss="";
    document.head.append(style);
  }
  const bridges=links.filter(x=>x.type==="bridge" && x.source===a.id && x.target===b.id &&
    x.sourceRule===ra.n && x.targetRule===rb.n && x.supply && right.has(x.supply.key));
  const box=el("details",undefined,"chain-box"), heading=el("summary","用同一组事实试算规则衔接");
  box.append(heading); host.append(box);
  const form=el("div",undefined,"chain-body");
  box.append(form);
  const selector=el("select");
  const label=el("label","衔接依据","chain-field"); label.append(selector); form.append(label);
  bridges.forEach((x,i)=>selector.add(option(String(i),x.label)));
  selector.add(option("custom","自拟假设"));
  const description=el("p"), custom=el("div",undefined,"chain-custom");
  form.append(description,custom);
  const target=el("select"), targetLabel=el("label","假设前条规则适用时，可给后条提供这项事实","chain-field");
  for (const k of right.keys()) target.add(option(k,factName(k)));
  targetLabel.append(target); custom.append(targetLabel);
  const valueLabel=el("label","假设提供的值","chain-field");
  let suppliedValue;
  custom.append(valueLabel);
  function setupValue() {
    valueLabel.replaceChildren(document.createTextNode("假设提供的值"));
    suppliedValue=factControl(right.get(target.value));
    if (right.get(target.value)==="bools") suppliedValue.value="true";
    valueLabel.append(suppliedValue);
  }
  setupValue();
  const confirm=el("input"); confirm.type="checkbox";
  const confirmLabel=el("label",undefined,"chain-confirm");
  const confirmText=el("span");
  confirmLabel.append(confirm,confirmText); form.append(confirmLabel);
  const controls=new Map();
  const fields=el("div",undefined,"chain-grid"); form.append(fields);
  for (const [k,kind] of new Map([...left,...right])) {
    const side=left.has(k) && right.has(k) ? "A、B" : left.has(k) ? "A" : "B";
    const label=el("label",side+" · "+factName(k),"chain-field"); label.title=k;
    const input=factControl(kind); label.append(input); fields.append(label);
    controls.set(k,{input,kind});
  }
  const result=el("p",undefined,"chain-result");
  result.setAttribute("aria-live","polite"); form.append(result);
  const save=el("button","保存情景以供 Lean 复核","chain-export"); save.type="button"; form.append(save);
  let scenario;
  save.addEventListener("click",()=>{
    if (!scenario) return;
    const file=new Blob([JSON.stringify(scenario,null,2)],{type:"application/json"});
    const url=URL.createObjectURL(file), link=el("a");
    link.href=url; link.download="法条比对情景.json"; link.click();
    setTimeout(()=>URL.revokeObjectURL(url),1000);
  });
  function update() {
    scenario=null; save.disabled=true;
    const author=selector.value==="custom", link=author ? null : bridges[Number(selector.value)];
    const supply=author ? {key:target.value,value:parseValue(suppliedValue,right.get(target.value))} : link.supply;
    description.textContent=author ? "此项假设由你提出。结果只适用于这一假设和下方事实。" :
      link.guard + "　可传给 B 的事实为“"+factName(supply.key)+"”。";
    custom.hidden=!author;
    confirmText.textContent=author ? "在本例中采用此自拟假设" : "已核对同一案件中的上述附加前提";
    const facts={bools:Object.create(null),numbers:Object.create(null)};
    for (const [key,{input,kind}] of controls) {
      const v=parseValue(input,kind);
      if (input.validity.badInput || (input.value!=="" && v===undefined)) {
        result.textContent="数量请输入安全范围内的非负整数。"; return;
      }
      if (v!==undefined) facts[kind][key]=v;
    }
    const s=oneStep(ra.p,rb.p,facts,supply,confirm.checked);
    if (supply.value!==undefined) {
      scenario={left:[a.id,ra.n],right:[b.id,rb.n],facts,confirmed:confirm.checked,
        ...(author ? {hypothesis:supply} : {bridge:link.id})};
      save.disabled=false;
    }
    const detail={withheld:"尚未传递事实。需要 A 满足并确认衔接前提。", supplied:"已代入一项事实，B 的其他前提仍按各自输入判断。",
      contradiction:"拟传递的值与已输入事实相抵触。请核对主体、时点和事实取值。", invalid:"请补全假设中的有效取值。"}[s.status];
    result.textContent="A "+truth(s.source)+" ｜ B 代入前"+truth(s.before)+"，代入后"+truth(s.after)+"。"+detail;
  }
  selector.addEventListener("change",()=>{confirm.checked=false;update()});
  target.addEventListener("change",()=>{confirm.checked=false;setupValue();update()});
  custom.addEventListener("input",()=>{confirm.checked=false;update()});
  form.addEventListener("input",update);
  update();
}
