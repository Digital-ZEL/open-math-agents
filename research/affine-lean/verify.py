"""Match reviewed inputs and every generated theorem to the replay inventory."""
import hashlib
import json
from pathlib import Path
from affine_lean import affine_lean

ROOT = Path(__file__).resolve().parent
records = json.loads((ROOT/"replay.json").read_text())
if len(records)!=36:
    raise ValueError("expected eleven regression examples and 25 cube identities")
for name,record in records.items():
    path = ROOT/"examples"/name
    raw = path.with_suffix(".json").read_bytes()
    source = path.with_suffix(".lean").read_bytes()
    result = affine_lean(**json.loads(raw))
    if not (record["input_sha256"]==hashlib.sha256(raw).hexdigest() and
            result["status"]=="candidate" and result["source"].encode()==source and
            result["source_sha256"]==record["source_sha256"] and
            record["replay"]=="replaying "+name):
        raise ValueError("reproduction failed for "+name)
print("Matched 36 input and output pairs. This script does not execute Lean.")
