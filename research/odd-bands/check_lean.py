"""Check the recorded Lean modules and statements. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from odd_bands import require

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
    want = {"Shifted":"NumberCube.shifted_lower",
            "SixNine":"NumberCube.SixNine.label_sets",
            "JoinCycles":"NumberCube.SixNine.join_identities",
            "OddBandLower":"NumberCube.oddBandLower"}
    for name,theorem in want.items():
        print(audit_module(name,theorem))
    require(digest(BASE/"UniformStarts.lean")==
            "d7d420cd8364749fad29a47f7520013064a5c48b3d62ba10fc9bdbfb3724457e", "dependency hash")
    print("Verified four receipts and the UniformStarts source.")


if __name__ == "__main__":
    audit()
