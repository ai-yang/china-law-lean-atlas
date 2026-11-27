#!/bin/sh
set -eu
# Preserve the caller's working directory so relative input paths behave normally.
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
bundled="$here/../../civil-code-lean/.tools/lean-4.20.0-darwin_aarch64/bin/lake"
if [ -x "$bundled" ] && [ "$(uname -s)" = Darwin ] && [ "$(uname -m)" = arm64 ]; then
  lake="$bundled"
else
  lake=lake
fi
(cd "$here" && "$lake" build compare-laws >&2)
exec "$here/.lake/build/bin/compare-laws" "$@"
