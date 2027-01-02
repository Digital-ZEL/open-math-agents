#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
umask 077
d=$(mktemp -d)
echo "Working directory $d"
cp -R seven link64 raw64 free64 "$d/"
cd "$d"
cp link64/read.log expected.links
cp free64/generate.log expected.paths
bash link64/generate.sh
bash link64/build.sh
cmp link64/read.log expected.links
bash link64/replay.sh
bash raw64/run.sh
bash raw64/forced.sh
bash free64/run.sh generate
cmp free64/generate.log expected.paths
(cd free64 && sha256sum -c paths.sha256)
