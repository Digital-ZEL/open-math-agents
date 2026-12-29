set -eu
: "${LEAN_PATH:?Provide the pinned earlier research imports, including LaurelCheck}"
export LEAN_PATH="$PWD:$LEAN_PATH"
sha256sum --quiet -c sources.sha256
while read -r name; do
  lean -DautoImplicit=false -o "$name.olean" "$name.lean"
  leanchecker -v "$name" > "$name.replay" 2>&1
  grep -x "replaying $name" "$name.replay"
done < modules.txt
printf 'import Relay\n/-! Inspect final obligations. -/\n#check Relay14Coverage.coverage\n#check Relay14Check.checked\n#print axioms Relay14Check.checked\n' | lean --stdin
