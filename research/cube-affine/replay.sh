#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/lean"
export LEAN_PATH="$PWD${LEAN_PATH:+:$LEAN_PATH}"
case "$(lean --version)" in
    "Lean (version 4.33.1,"*) ;;
    *) echo 'Use Lean 4.33.1' >&2; exit 1 ;;
esac
build_module() {
    echo "Checking $1"
    lean -o "$1.olean" "$1.lean"
    leanchecker "$1"
}
for m in UniformStarts HalfLabels HalfCube HalfScale HalfThirteen HalfFifteen Offset15 Offset16 Offset17; do
    build_module "$m"
done
for file in *.lean; do
    case "$file" in
        UniformStarts.lean|Half*.lean|Offset15.lean|Offset16.lean|Offset17.lean|CommonBands.lean|MidBands.lean|Boundary22.lean|Many.lean|SharpCounts.lean) continue ;;
    esac
    build_module "${file%.lean}"
done
for m in CommonBands MidBands Boundary22 Many SharpCounts; do
    build_module "$m"
done
