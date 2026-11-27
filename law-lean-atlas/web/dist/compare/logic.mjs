const symbols = { lt: "<", le: "≤", eq: "=", ge: "≥", gt: ">" };
export function factName(key) {
  return key.slice(key.indexOf("|") + 1);
}
export function conditionText(p) {
  switch (p[0]) {
    case "t":
      return "无附加前提";
    case "f":
      return factName(p[1]);
    case "cmp":
      return factName(p[1]) + " " + symbols[p[2]] + " " + p[3];
    case "not":
      return "非（" + conditionText(p[1]) + "）";
    case "and":
      return "（" + conditionText(p[1]) + " 且 " + conditionText(p[2]) + "）";
    case "or":
      return "（" + conditionText(p[1]) + " 或 " + conditionText(p[2]) + "）";
    default:
      throw new Error("无法识别的条件表达式");
  }
}
function dimensions(a, b) {
  const booleans = new Set(),
    numbers = new Map();
  function visit(p) {
    switch (p[0]) {
      case "f":
        booleans.add(p[1]);
        break;
      case "cmp": {
        let cuts = numbers.get(p[1]);
        if (!cuts) {
          cuts = new Set([0]);
          numbers.set(p[1], cuts);
        }
        cuts.add(p[3]);
        cuts.add(p[3] + 1);
        break;
      }
      case "not":
        visit(p[1]);
        break;
      case "and":
      case "or":
        visit(p[1]);
        visit(p[2]);
        break;
      case "t":
        break;
      default:
        throw new Error("无法识别的条件表达式");
    }
  }
  visit(a);
  visit(b);
  return [
    ...Array.from(booleans, (key) => ({
      kind: "bools",
      key,
      values: [false, true],
    })),
    ...Array.from(numbers, ([key, cuts]) => ({
      kind: "numbers",
      key,
      values: [...cuts].sort((x, y) => x - y),
    })),
  ];
}
export function factKeys(p) {
  return dimensions(p, ["t"]).map((d) => d.kind + " " + d.key);
}
function conjunction(a, b) {
  if (a === false || b === false) return false;
  return a === true && b === true ? true : null;
}
function negate(a) {
  return a === null ? null : !a;
}
export function evaluate(p, assignment) {
  switch (p[0]) {
    case "t":
      return true;
    case "f":
      return assignment.bools[p[1]] ?? null;
    case "cmp": {
      const n = assignment.numbers[p[1]];
      if (n === undefined) return null;
      const threshold = p[3];
      switch (p[2]) {
        case "lt":
          return n < threshold;
        case "le":
          return n <= threshold;
        case "eq":
          return n === threshold;
        case "ge":
          return n >= threshold;
        case "gt":
          return n > threshold;
        default:
          throw new Error("无法识别的数量比较");
      }
    }
    case "not":
      return negate(evaluate(p[1], assignment));
    case "and":
      return conjunction(
        evaluate(p[1], assignment),
        evaluate(p[2], assignment),
      );
    case "or":
      return negate(
        conjunction(
          negate(evaluate(p[1], assignment)),
          negate(evaluate(p[2], assignment)),
        ),
      );
    default:
      throw new Error("无法识别的条件表达式");
  }
}
function solve(a, b, wantA, wantB, dims, fuel) {
  const assignment = {
    bools: Object.create(null),
    numbers: Object.create(null),
  };
  let remaining = fuel;
  function search(index) {
    if (remaining-- <= 0) return { status: "unknown" };
    const vA = evaluate(a, assignment),
      vB = evaluate(b, assignment);
    if ((vA !== null && vA !== wantA) || (vB !== null && vB !== wantB))
      return { status: "unsat" };
    if (vA === wantA && vB === wantB)
      return {
        status: "sat",
        witness: {
          bools: { ...assignment.bools },
          numbers: { ...assignment.numbers },
        },
      };
    if (index === dims.length) throw new Error("条件含有未识别的输入");
    const { kind, key, values } = dims[index],
      target = assignment[kind];
    for (const value of values) {
      target[key] = value;
      const result = search(index + 1);
      delete target[key];
      if (result.status !== "unsat") return result;
    }
    return { status: "unsat" };
  }
  return search(0);
}
export function compare(a, b, fuel = 20000) {
  const dims = dimensions(a, b);
  return {
    both: solve(a, b, true, true, dims, fuel),
    leftOnly: solve(a, b, true, false, dims, fuel),
    rightOnly: solve(a, b, false, true, dims, fuel),
  };
}

export function neither(a, b, fuel = 20000) {
  return solve(a, b, false, false, dimensions(a, b), fuel);
}

export function possibleMask(index, a, ruleA, b, ruleB) {
  const idA = a + "#" + ruleA,
    idB = b + "#" + ruleB,
    reverse = idA > idB;
  const key = reverse ? idB + "~" + idA : idA + "~" + idB;
  const encoded = index.correlations[key];
  if (encoded !== undefined) {
    return reverse
      ? (encoded & 9) | ((encoded & 2) << 1) | ((encoded & 4) >> 1)
      : encoded;
  }
  const left = index.possible[a][ruleA - 1],
    right = index.possible[b][ruleB - 1];
  return (
    (left & 1 && right & 1 ? 1 : 0) |
    (left & 1 && right & 2 ? 2 : 0) |
    (left & 2 && right & 1 ? 4 : 0) |
    (left & 2 && right & 2 ? 8 : 0)
  );
}
