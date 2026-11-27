#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
if command -v lake >/dev/null; then exec lake "$@"; fi
local_lake="../civil-code-lean/.tools/lean-4.20.0-darwin_aarch64/bin/lake"
if [[ "$(uname -sm)" == "Darwin arm64" && -x "$local_lake" ]]; then
  exec "$local_lake" "$@"
fi
echo "请安装 elan 以启用 lean-toolchain 指定的 Lean 4.20.0，或将该版本的 lake 加入 PATH。" >&2
exit 1
