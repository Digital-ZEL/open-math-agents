set -eu
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
lean -DautoImplicit=false -o Native.olean -c Native.c Native.lean
lean -DautoImplicit=false -c Enumerate.c Enumerate.lean
leanc -O3 -o enumerate Native.c Enumerate.c
lean -DautoImplicit=false -c Cap.c Cap.lean
leanc -O3 -o cap Native.c Cap.c
