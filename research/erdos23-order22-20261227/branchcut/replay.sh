set -eu
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
for m in BaseCut MaxCert BranchCut BranchExact BranchFixed; do
  lean -DautoImplicit=false -o "$m.olean" "$m.lean"
  leanchecker -v "$m"
done
python3 batch.py
lean Batch.lean > actual.log
diff -u batch.log actual.log
python3 exhaustive.py > direct.log
diff -u exhaustive.log direct.log
