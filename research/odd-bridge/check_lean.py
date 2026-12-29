"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from odd_bridge import require
from combined import combined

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

DEPENDENCIES = {'CubeIntervals': '8a91dbfbef4043d6dfa5ed4248288b57288c7154a8ee7fe129231c3301f8ad6d', 'DenseNine': 'aba5d5c273f83f658381421b9fffca8d01aa0879eed4afc4d23e0680fcc185e0', 'Odd': 'a23e41cb1106435efc0b9d785b602aebfa7da6f3bd72ff9cb852dde38ffb1ec0', 'SharpFloor': '71602081a68be2932c1554343eded1a56e2559d09ab35216f32519db7794f943', 'UniformStarts': 'd7d420cd8364749fad29a47f7520013064a5c48b3d62ba10fc9bdbfb3724457e'}

def audit():
    from encode import encode
    for name,sha in DEPENDENCIES.items():
        require(digest(BASE/(name+".lean"))==sha,"dependency digest")
    audit_module("IntervalSamples","NumberCube.IntervalSamples.sharp")
    audit_module("OddBridgeLower","NumberCube.oddBridgeLower")
    audit_module("HexJoin","NumberCube.OddBridge.hexIdentities")
    for t in range(1958,1999):
        name = f"Band51At{t}"
        statement = audit_module(name,f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport 51 {t}) "
                f"(NumberCube.correctedFloor 51 {t})","wrong statement")
        cells = combined(51,t)
        require(len(cells)==3903+int(t>=1972)+int(t>=1986),"support mismatch")
        require(encode(51,t,cells)==(BASE/(name+".lean")).read_text(),"packed source mismatch")
    statement = audit_module("Window51","NumberCube.window51")
    require(statement == """NumberCube.window51 (a : ℤ) (lo : 1958 ≤ NumberCube.endStart 51 a) (hi : NumberCube.endStart 51 a ≤ 1998) :
  IsLeast (NumberCube.fixedSupport 51 a)
    (if NumberCube.endStart 51 a ≤ 1971 then 3903 else if NumberCube.endStart 51 a ≤ 1985 then 3904 else 3905)""","window statement")
    print("Verified 45 recorded receipts, five dependency digests and all 41 encodings.")


if __name__=="__main__":
    audit()
