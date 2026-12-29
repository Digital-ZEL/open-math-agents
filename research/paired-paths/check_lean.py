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
    from extremes import small
    small()
    claims = {'LastFour': 'NumberCube.LastFour.rigidity (n q : ℕ) (a : ℤ) (C : NumberCube.Free.Array3 ℤ n) (hn : 3 * n ^ 2 = 2 * q + 9)\n  (hq : 4 ≤ q) (ha : ↑q + 11 ≤ 2 * a) (hi : NumberCube.Free.Distinct C)\n  (hr : Finset.image (NumberCube.Free.line C) Finset.univ = Finset.Icc a (a + 3 * ↑n ^ 2 - 1))\n  (hs : NumberCube.Free.support C = q + 5) :\n  (NumberCube.OddEdge.supp C \\ NumberCube.OddEdge.seen (NumberCube.OddEdge.supp C)).card = 2 ∧\n    (∀ (l : NumberCube.Line n), (NumberCube.OddEdge.onL (NumberCube.OddEdge.supp C) l).card ≤ 2) ∧\n      ∀ (l : NumberCube.Line n),\n        (NumberCube.OddEdge.onL (NumberCube.OddEdge.supp C \\ NumberCube.OddEdge.seen (NumberCube.OddEdge.supp C))\n              l).card ≤\n          1', 'SingleWeight': "NumberCube.SingleWeight.bounds (n q : ℕ) (a e z : ℤ) (C : NumberCube.Free.Array3 ℤ n) (hn : 3 * n ^ 2 = 2 * q + 9)\n  (hq : 4 ≤ q) (he : 1 ≤ e ∧ e ≤ 4) (ha : 2 * a + 2 * e = ↑q + 19) (hz : 3 * z = 27 + e * ↑q)\n  (hi : NumberCube.Free.Distinct C)\n  (hr : Finset.image (NumberCube.Free.line C) Finset.univ = Finset.Icc a (a + 3 * ↑n ^ 2 - 1))\n  (hs : NumberCube.Free.support C = q + 5) (p r : NumberCube.OddEdge.Point n)\n  (hp : p ∈ NumberCube.OddEdge.supp C \\ NumberCube.OddEdge.seen (NumberCube.OddEdge.supp C))\n  (hr' : r ∈ NumberCube.OddEdge.supp C \\ NumberCube.OddEdge.seen (NumberCube.OddEdge.supp C)) (ne : p ≠ r) :\n  -z ≤ 2 * NumberCube.OddEdge.w C p ∧\n    NumberCube.OddEdge.w C p ≤ z - 3 ∧ (NumberCube.OddEdge.w C p = z - 3 → NumberCube.OddEdge.w C r = 3)", 'Extremes': 'NumberCube.Extremes.sharp :\n  NumberCube.Extremes.Attains NumberCube.Extremes.low25 25 (-10) (0, 0, 0) ∧\n    NumberCube.Extremes.Attains NumberCube.Extremes.high25 25 17 (1, 1, 1) ∧\n      NumberCube.Extremes.Attains NumberCube.Extremes.low24 24 (-15) (0, 0, 0) ∧\n        NumberCube.Extremes.Attains NumberCube.Extremes.high24 24 28 (1, 1, 1) ∧\n          NumberCube.Extremes.Attains NumberCube.Extremes.low23 23 (-21) (0, 0, 0) ∧\n            NumberCube.Extremes.Attains NumberCube.Extremes.high23 23 39 (1, 1, 1) ∧\n              NumberCube.Extremes.Attains NumberCube.Extremes.low22 22 (-26) (0, 0, 0) ∧\n                NumberCube.Extremes.Attains NumberCube.Extremes.high22 22 50 (1, 1, 1)'}
    for mod,statement in claims.items():
        require(audit_module(mod,statement.split()[0])==statement,"claim mismatch")
    example_source = (BASE/"Extremes.lean").read_text()
    for t in range(22,26):
        for which in ("low","high"):
            cells = json.loads((BASE.parent/f"Bound-5-{t}-{which}.json").read_bytes())
            data = bytearray([32]*125)
            for (i,j,k),w in cells:
                data[25*i+5*j+k] = 32+w
            word = hex(int.from_bytes(data,"little"))
            require(f"def {which}{t} : Free.Array3 ℤ 5 := cube {word}\n" in example_source,
                    "side-five encoding")
    for n,t in [(n,t) for n in (67,69) for t in ((3*n*n+25)//4,(3*n*n+29)//4)]:
        name = f"Band{n}At{t}"
        statement = audit_module(name,f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport {n} {t}) "
                f"(NumberCube.correctedFloor {n} {t})","wrong statement")
        cells = construct(n,t)
        check(n,t,cells)
        require(cells==json.loads((BASE.parent/f"Cube-{n}-{t}.json").read_bytes()),"array mismatch")
        require(encode(n,t,cells)==(BASE/(name+".lean")).read_text(),"packed source mismatch")
    print("Verified eight recorded receipts, five dependency digests, eight dense and four sparse encodings.")


if __name__=="__main__":
    audit()
