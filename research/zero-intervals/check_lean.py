"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from verify import require, line_sums
from intervals import cuts, patterns, load, EXTRA, construct, verify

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


def pack(values,bits):
    require(all(0 <= v < 2**bits for v in values), "out of range")
    return hex(sum(v << (bits*i) for i,v in enumerate(values)))


def packed_patterns():
    import re
    source = (BASE/"OddPatterns.lean").read_text()
    inputs = []
    for (j,m),(params,rows) in patterns().items():
        gaps = cuts(params)
        slopes,values = [],[]
        ptr = [None]*(75+24*j)
        ptr[m] = 0
        for row in rows:
            for x,y in zip(row,row[1:]+row[:1]):
                slope = lambda t: sum(v<=t for v in gaps)
                require(slope(x)+slope(y)==slope(x+y), "edge slope")
                for t in (x,x+y):
                    require(0<=t+m<len(ptr) and ptr[t+m] is None, "duplicate target")
                    ptr[t+m] = len(values)
                values.append(m+x)
                slopes.append(slope(x))
        require(None not in ptr,"incomplete seed")
        inputs.append(f"{j} {m} {pack(slopes,4)} {pack(values,8)} {pack(ptr,7)} "
                      f"⟨{','.join(map(str,params))},[]⟩")
    require(len(inputs)==198 and re.findall(r"exact seedComplete (.*?) \(by decide\)",source)==inputs,
            "affine data or pointers differ from Lean")
    source = (BASE/"OddStrip.lean").read_text()
    inputs = []
    for end,rows in load("strips.json").items():
        p = len(rows)
        t = int(end)-12*p+1
        ptr = [None]*(12*p)
        for i,row in enumerate(rows):
            for x,y in zip(row,row[1:]+row[:1]):
                for v in (x,x+y):
                    require(0<=v-t<len(ptr) and ptr[v-t] is None, "duplicate strip target")
                    ptr[v-t] = i
        offsets = [x-t for row in rows for x in row]
        require(None not in ptr,"incomplete strip")
        inputs.append(f"{p} {t} {pack(offsets,7)} {pack(ptr,3)}")
    require(len(inputs)==42 and re.findall(r"decide,certified (.*?) \(by decide",source)==inputs,
            "strip data or pointers differ from Lean")
    print("Matched all slopes, values and target pointers for 198 patterns and 42 strips.")


def audit():
    from encode import encode
    goals = dict(IntervalSamples="IntervalSamples.sharp",EvenCore="Half.smallCore",
                 EvenMiddle="Half.evenMiddle",OddLayout="Geometry.Middle.place",
                 SignedRing="SignedCore.signedRing",OddSeed="SignedCore.seedComplete",
                 OddStrip="SignedCore.stripRange",OddPatterns="SignedCore.smallCases",
                 OddMiddle="SignedCore.oddMiddle",ZeroIntervals="zeroIntervals")
    for name,suffix in goals.items():
        claim = audit_module(name,"NumberCube."+suffix)
        require(claim.startswith("NumberCube."+suffix+" "), "claim mismatch")
    require(claim == """NumberCube.zeroIntervals (n : ℕ) (a : ℤ) (hn : 47 ≤ n) (lo : 1 - 3 * ↑n ^ 2 ≤ a) (hi : a ≤ 0) :
  IsLeast (NumberCube.fixedSupport n a) (3 * n ^ 2 / 2)""", "general theorem mismatch")
    packed_patterns()
    packed_seeds()
    for (n,t),size in EXTRA.items():
        name = f"Band{n}At{t}"
        claim = audit_module(name,f"NumberCube.{name}.sharp")
        require(claim==f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport {n} {t}) "
                f"(NumberCube.correctedFloor {n} {t})","wrong statement")
        cells = construct(n,t)
        require(verify(n,t,cells)["minimum"]==size, "support mismatch")
        require(sorted(line_sums(n,cells))==list(range(t,t+3*n*n)), "wrong sums")
        require((BASE/(name+".lean")).read_text()==encode(n,t,cells),"wrong source")
    require(len(list(BASE.glob("*.receipt.json")))==14, "receipt count")
    print("Matched 14 sources, manifests and recorded replays, including all four sparse arrays.")


if __name__=="__main__":
    audit()
