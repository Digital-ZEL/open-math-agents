#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../aligned:$PWD/../eleven:${LEAN_PATH:?Build OpenEnd and Outside87 first}" LEAN_NUM_THREADS=1
lean -DautoImplicit=false -o Dispatch79.olean Dispatch79.lean
leanchecker -v Dispatch79
lean --run IndexTests.lean
bash walks.sh ../aligned/children.out
