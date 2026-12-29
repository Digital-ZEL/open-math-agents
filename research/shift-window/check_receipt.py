"""Check the recorded Lean evidence against this source. For replay see README."""
import hashlib
import json
from pathlib import Path

root = Path(__file__).resolve().parent
def digest(name):
    return hashlib.sha256((root/name).read_bytes()).hexdigest()


if __name__ == "__main__":
    receipt = json.loads((root/"ShiftWindow.receipt.json").read_text())
    manifest = json.loads((root/"ShiftWindow.json").read_text())
    replay = receipt["reviewed_replay"]
    assert receipt["indexed"] and receipt["library_id"]==1701
    assert replay["verdict"]=="pass" and not replay["unexpected_axioms"]
    assert replay["axioms"]==["Classical.choice","Quot.sound","propext"]
    assert replay["manifest_sha256"]==digest("ShiftWindow.json")
    assert replay["theorem"]==manifest["theorem"]=="ShiftWindow.locality"
    assert (hashlib.sha256(replay["statement"].encode()).hexdigest()
            ==replay["statement_sha256"]==manifest["statement_sha256"])
    module = dict(name="ShiftWindow",sha256=digest("ShiftWindow.lean"))
    assert manifest["modules"]==[module] and manifest["version"]=="4.33.1"
    assert replay["modules"]==[dict(module,replay="replaying ShiftWindow")]
    assert replay["olean_sha256"]=="dabb3c72c1c5175801a1299c092218688a71635ad872c7a2ce02f0239a5fb93e"
    print(replay["statement"])
    print("Recorded digests agree. This script does not execute Lean.")
