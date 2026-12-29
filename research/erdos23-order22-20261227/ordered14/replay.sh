#!/usr/bin/env bash
set -eu
sha256sum --quiet -c sources.sha256
python3 -B verify.py
python3 -B test_erdos23_ordered.py
export LEAN_PATH="$PWD:${LEAN_PATH:?Build dependencies first}"
for n in OrderedBound OrderedMeet Corner?.lean RowBound??.lean RowMeet??.lean OrderedCases;do
 m=${n%.lean}
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
