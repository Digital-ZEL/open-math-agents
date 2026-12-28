#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
tmp=$(mktemp -d)
mkdir "$tmp/scripts"
cp ../all-bases/weighted_cut.py "$tmp/scripts/"
python3 -B tie_audit.py "${HARNESS:-$tmp}" ../all-bases > "$tmp/results"
diff -u tie-results.jsonl "$tmp/results"
