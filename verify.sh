#!/bin/sh
# Rebuild the law models before checking the integrated site and pair index.
set -eu
cd "$(dirname "$0")"
./civil-code-lean/scripts/verify.sh
./china-tax-lean/scripts/verify.sh
python3 civil-code-lean/scripts/web_data.py --check
python3 china-tax-lean/scripts/web_data.py --check
cd law-lean-atlas
python3 scripts/build_atlas.py --check
python3 scripts/sync_tools.py --check
python3 scripts/build_relations.py --check
python3 scripts/audit_relations.py --check
./relations/run.sh web/dist/relations.json --verify-index web/dist/condition-index.json
python3 scripts/check_context.py
python3 review/check.py
