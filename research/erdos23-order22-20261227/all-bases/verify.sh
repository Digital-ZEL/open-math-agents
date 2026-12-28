#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
python3 build.py
python3 packed.py
(cd higher/dense && python3 build13.py && python3 build.py && python3 ../../packed.py)
(cd wide && python3 build.py && python3 ../packed.py)
python3 audit_weighted.py weights14 > checks.log
python3 audit_weighted.py higher/dense/weights14 higher/dense/weights13 > higher/dense/checks.log
python3 audit_weighted.py wide/weights14 > wide/checks.log
python3 counts.py
sha256sum --quiet -c sources.sha256
sha256sum --quiet -c generated.sha256
