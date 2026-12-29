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
    n, low, high = 49, 1807, 1822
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
    claim = audit_module("Window49", "NumberCube.window49")
    require(claim == """NumberCube.window49 (a : ℤ) (lo : 1807 ≤ NumberCube.endStart 49 a) (hi : NumberCube.endStart 49 a ≤ 1822) :
  IsLeast (NumberCube.fixedSupport 49 a)
    (if NumberCube.endStart 49 a = 1807 then 3602 else if NumberCube.endStart 49 a = 1822 then 3604 else 3603)""",
            "incorrect window")
    print("Matched 16 arrays, prefix totals, line samples and inverse orders for 1807 through 1822.")
    from verify import check
    for t in range(7353,7357):
        name = f"Band99At{t}"
        statement = audit_module(name, f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport 99 {t}) "
                f"(NumberCube.correctedFloor 99 {t})", "wrong side-99 statement")
        cells = json.loads((BASE.parent/f"Cube-99-{t}.json").read_bytes())
        require(check(99,t,cells)==14702, "wrong side-99 witness")
        require(check(99,1-3*99**2-t,[[p,-x] for p,x in cells])==14702, "wrong reflection")
        require((BASE/(name+".lean")).read_text() == encode(99,t,cells), "side-99 source mismatch")
    print("Matched the side-99 certificates at 7353 through 7356.")
    print("Matched 22 source files to their manifests and recorded Lean replays.")


if __name__ == "__main__":
    audit()
