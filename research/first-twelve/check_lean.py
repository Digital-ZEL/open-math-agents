"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from staircase import construct, check, require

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
    from early import seeds,inspect,delta,zero
    for mod,name in [("MarkedLines","seedComplete"),("MarkedSeeds","firstEight"),("MarkedMore","firstTwelve")]:
        statement = audit_module(mod,"NumberCube.MarkedLines."+name)
        if mod!="MarkedLines":
            limit = 8 if mod=="MarkedSeeds" else 12
            require(statement == f"NumberCube.MarkedLines.{name} (j t q : ℕ) (hj : j ≤ 5) (ht : 1 ≤ t) (hu : t ≤ {limit}) :\n"
                    "  NumberCube.MarkedLines.Labeled j q t","labeling statement")
    def pack(seq,bits):
        require(all(0<=x<2**bits for x in seq),"out of range")
        return hex(sum(x<<(i*bits) for i,x in enumerate(seq)))
    # Rebuild the three packed fields of each seed, including inverse mark lookup.
    for j in range(6):
        for t in range(1,13):
            p,cycles,alt = seeds()[j,t]
            size = inspect(j,t,p,cycles,alt)
            values = sum(cycles,[])
            slopes = [sum(d<=x for d in zero.cuts(p)) for x in values]
            ptr = [-1]*size
            i = 0
            for row in cycles:
                for x,y in zip(row,row[1:]+row[:1]):
                    ptr[x-t-1] = i
                    ptr[x+y+delta(alt,t,i)-t-1] = i
                    i += 1
            token = (f"seedComplete {str(alt).lower()} {j} {t} {pack(slopes,4)} {pack(values,8)} "
                     f"{pack(ptr,7)} ⟨{','.join(map(str,p))},[]⟩ ")
            module = "MarkedSeeds" if t<=8 else "MarkedMore"
            require((BASE/(module+".lean")).read_text().count(token)==1,"seed mismatch")
    for n,t in [(55,1),(55,2275),(55,2276),(55,2290)]:
        name = f"Band{n}At{t}"
        statement = audit_module(name,f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport {n} {t}) "
                f"(NumberCube.correctedFloor {n} {t})","wrong statement")
        cells = construct(n,t)
        check(n,t,cells)
        require(cells==json.loads((BASE.parent/f"Cube-{n}-{t}.json").read_bytes()),"array mismatch")
        require(encode(n,t,cells)==(BASE/(name+".lean")).read_text(),"packed source mismatch")
    print("Verified eight recorded receipts, five dependency digests, 72 labelings and four array encodings.")


if __name__=="__main__":
    audit()
