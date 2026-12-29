"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from verify import require, line_sums, construct, minimum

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
    n, low, high = 47, 1663, 1678
    audit_module("IntervalSamples", "NumberCube.IntervalSamples.sharp")
    for t in range(low, high+1):
        name = f"Band{n}At{t}"
        statement = audit_module(name, f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport {n} {t}) "
                f"(NumberCube.correctedFloor {n} {t})", "wrong statement")
        cells = construct(n,t)
        require(len(cells) == minimum(n,t), "support mismatch")
        require(sorted(line_sums(n,cells)) == list(range(t,t+3*n*n)), "wrong sums")
        expected = encode(n,t,cells)
        require((BASE/(name+".lean")).read_text() == expected, "packed source mismatch")
    claim = audit_module("Window47", "NumberCube.window47")
    require(claim == """NumberCube.window47 (a : ℤ) (lo : 1663 ≤ NumberCube.endStart 47 a) (hi : NumberCube.endStart 47 a ≤ 1678) :
  IsLeast (NumberCube.fixedSupport 47 a)
    (if NumberCube.endStart 47 a = 1663 then 3314 else if NumberCube.endStart 47 a = 1678 then 3316 else 3315)""",
            "incorrect window")
    print("Matched 16 arrays, prefix totals, line samples and inverse orders for 1663 through 1678.")
    import side99
    for t in (7357,7358,7641):
        name = f"Band99At{t}"
        statement = audit_module(name, f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport 99 {t}) "
                f"(NumberCube.correctedFloor 99 {t})", "wrong side-99 statement")
        cells = side99.verify_start(t)
        require((BASE/(name+".lean")).read_text() == encode(99,t,cells), "side-99 source mismatch")
    print("Matched the side-99 certificates at 7357, 7358 and 7641.")
    print("Matched 21 source files to their manifests and recorded Lean replays.")


if __name__ == "__main__":
    audit()
