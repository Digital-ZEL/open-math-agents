#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
python3 generate.py
python3 join.py ../aligned/children.out .
sha256sum --quiet -c generated.txt
sha256sum --quiet -c sources.sha256
python3 generatePacked.py
