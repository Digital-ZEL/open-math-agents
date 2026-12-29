"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from verify import require, line_sums
from side46 import construct, minimum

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
    from encode import encode
    n = 46
    audit_module("IntervalSamples", "NumberCube.IntervalSamples.sharp")
    for t in (1572, *range(1588, 1603)):
        name = f"Band{n}At{t}"
        statement = audit_module(name, f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport {n} {t}) "
                f"(NumberCube.correctedFloor {n} {t})", "wrong statement")
        cells = construct(t)
        require(len(cells) == minimum(t), "support mismatch")
        require(sorted(line_sums(n,cells)) == list(range(t,t+3*n*n)), "wrong sums")
        expected = encode(n,t,cells)
        require((BASE/(name+".lean")).read_text() == expected, "packed source mismatch")
    claim = audit_module("Window46", "NumberCube.window46")
    require(claim == """NumberCube.window46 (a : ℤ) (lo : 1572 ≤ NumberCube.endStart 46 a) (hi : NumberCube.endStart 46 a ≤ 1602) :
  IsLeast (NumberCube.fixedSupport 46 a)
    (if NumberCube.endStart 46 a ≤ 1587 then 3174 else if NumberCube.endStart 46 a ≤ 1601 then 3175 else 3176)""",
            "incorrect window")
    for t in range(1572,1603):
        for a in (t,-6347-t):
            require(minimum(a) == (3174 if t <= 1587 else 3175 if t <= 1601 else 3176),
                    "window and formula disagree")
    print("Matched 16 arrays, prefix totals, line samples and inverse orders.")
    print("Matched 18 source files to their manifests and recorded Lean replays.")
    print("Checked the formula on both signs for the 31 reflected starts in window46.")


if __name__ == "__main__":
    audit()
