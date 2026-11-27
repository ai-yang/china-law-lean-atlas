#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
tool_bin=.tools/lean-4.20.0-darwin_aarch64/bin
if [ -x "$tool_bin/lake" ]; then
    PATH="$PWD/$tool_bin:$PATH"
    export PATH
fi
python3 scripts/corpus.py --check "$@"
python3 scripts/references.py --check
python3 scripts/models.py --check
python3 scripts/rule_coverage.py --check
lake env lean --version
lake build
lake exe civil-audit
python3 scripts/branch_cases.py
lake exe civil-audit check-cases data/contract_tort_cases.json
