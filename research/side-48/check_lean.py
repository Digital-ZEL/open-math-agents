"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from verify import require, line_sums
from side48 import construct, minimum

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


def packed_seeds():
    """Check that the packed Lean row offsets and pointers match seeds.json."""
    import re
    from middle import seeds
    source = (BASE/"EvenCore.lean").read_text()
    fields = re.findall(r"exact certified (\d+) (0x[0-9a-f]+) (0x[0-9a-f]+)",source)
    require([int(q) for q,d,p in fields]==list(range(2,13)), "missing row counts")
    table = seeds()
    count = 0
    for Q,data,ptr in fields:
        q = int(Q)
        raw = int(data,16).to_bytes((6*q+6)*6*q,"little")
        bits = int(ptr,16)
        for i,t in enumerate(range(1-6*q,7)):
            if not t:
                continue
            R = table[q,t]
            for j,row in enumerate(R):
                start = (q*i+j)*6
                require([v+t for v in raw[start:start+6]]==row, "seed data")
            for x in range(12*q):
                j = (bits>>(4*(12*q*i+x)))&15
                require(j<q,"row pointer")
                row = R[j]
                require(t+x in row+[u+v for u,v in zip(row,row[1:]+row[:1])],"wrong pointer")
                count += 1
    require(count==51348, "seed total")
    print("Matched 51,348 pointers and all 517 middle cases to EvenCore.")


def audit():
    from encode import encode
    audit_module("IntervalSamples","NumberCube.IntervalSamples.sharp")
    for module,theorem in [("EvenCore","smallCore"),("EvenMiddle","evenMiddle"),
                           ("EvenTiers","scaledTiers"),("EvenCount","manyStarts")]:
        statement = audit_module(module,"NumberCube.Half."+theorem)
        require(statement.startswith("NumberCube.Half."+theorem+" "),"wrong name")
    packed_seeds()
    for t in (*range(1710,1714),*range(1729,1757)):
        name = f"Band48At{t}"
        claim = audit_module(name,f"NumberCube.{name}.sharp")
        require(claim == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport 48 {t}) "
                f"(NumberCube.correctedFloor 48 {t})", "wrong statement")
        cells = construct(t)
        require(len(cells)==minimum(t), "support mismatch")
        require(sorted(line_sums(48,cells))==list(range(t,t+6912)), "wrong sums")
        require((BASE/(name+".lean")).read_text()==encode(48,t,cells),"wrong source")
    claim = audit_module("Window48","NumberCube.window48")
    require(claim == """NumberCube.window48 (a : ℤ) (lo : 1710 ≤ NumberCube.endStart 48 a) (hi : NumberCube.endStart 48 a ≤ 1756) :
  IsLeast (NumberCube.fixedSupport 48 a)
    (if NumberCube.endStart 48 a ≤ 1728 then 3456
    else if NumberCube.endStart 48 a ≤ 1742 then 3457 else if NumberCube.endStart 48 a ≤ 1755 then 3458 else 3459)""",
            "wrong window")
    for t in range(1710,1757):
        for a in (t,-6911-t):
            require(minimum(a)==(3456 if t<=1728 else 3457 if t<=1742 else 3458 if t<=1755 else 3459),
                    "formula mismatch")
    print("Matched 38 sources, manifests and recorded kernel replays, including 32 side-48 arrays.")


if __name__=="__main__":
    audit()
