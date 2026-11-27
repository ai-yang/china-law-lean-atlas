#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for law in pit vat cit; do
  python3 "data/$law/extract.py" --check
done
python3 scripts/build_models.py --check
./scripts/lake.sh build
python3 scripts/check_rules.py
python3 scripts/check_examples.py
