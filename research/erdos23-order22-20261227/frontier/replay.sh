#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../two-trees:${LEAN_PATH:?Activate pinned Mathlib}"
export LEAN_NUM_THREADS=1
lean -DautoImplicit=false -o Frontier.olean Frontier.lean
leanchecker -v Frontier
lean FrontierCases.lean > frontier.actual
diff -u frontier.log frontier.actual
