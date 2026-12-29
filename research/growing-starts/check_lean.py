"""Match the recorded module, claim and example arrays to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from two_rows import construct, check, require

BASE = Path(__file__).resolve().parent/"lean"

def digest(path):
    return sha256(path.read_bytes()).hexdigest()

def audit_module(name,goal):
    src = BASE/(name+".lean")
    manifest = BASE/(name+".json")
    cfg = json.loads(manifest.read_text())
    entry = json.loads((BASE/(name+".receipt.json")).read_text())
    receipt = entry["reviewed_replay"]
    require(entry["indexed"] and receipt["verdict"] == "pass", name)
    require(receipt["theorem"] == cfg["theorem"] == goal, "theorem name")
    require(receipt["manifest_sha256"] == digest(manifest), "manifest hash")
    require(cfg["modules"] == [{"name":name,"sha256":digest(src)}], "module hash")
    require(receipt["modules"][0]["sha256"] == digest(src), "receipt module hash")
    require(receipt["statement_sha256"] == cfg["statement_sha256"] ==
            sha256(receipt["statement"].encode()).hexdigest(), "statement hash")
    require(not receipt["unexpected_axioms"] and
            set(receipt["axioms"]) <= {"propext","Classical.choice","Quot.sound"}, "axioms")
    require(cfg["version"]=="4.33.1" and receipt["lean"].startswith("Lean (version 4.33.1,"), "version")
    require(len(receipt["modules"])==1 and receipt["modules"][0]["name"]==name, "module")
    require(receipt["modules"][0]["replay"]=="replaying "+name, "missing replay")
    return receipt["statement"]

def audit():
    statement = audit_module("TwoRows","NumberCube.TwoRows.coverage")
    require(statement == 'NumberCube.TwoRows.coverage (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) (x : Int) (lo : 7 + v ≤ x)\n  (hi : x ≤ 81 + 12 * u + 13 * v) : NumberCube.TwoRows.Hit u v x',"wrong statement")
    for n,t in [(65,13),(65,1057),(77,731),(101,2551)]:
        cells = construct(n,t)
        check(n,t,cells)
        require(cells==json.loads((BASE.parent/f"Cube-{n}-{t}.json").read_bytes()),"array mismatch")
    print("Matched the coverage receipt, statement and four arrays.")


if __name__=="__main__":
    audit()
