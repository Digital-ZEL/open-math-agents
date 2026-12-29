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
    from structure import small
    small()
    claims = {'LastFour': 'NumberCube.LastFour.rigidity (n q : ℕ) (a : ℤ) (C : NumberCube.Free.Array3 ℤ n) (hn : 3 * n ^ 2 = 2 * q + 9)\n  (hq : 4 ≤ q) (ha : ↑q + 11 ≤ 2 * a) (hi : NumberCube.Free.Distinct C)\n  (hr : Finset.image (NumberCube.Free.line C) Finset.univ = Finset.Icc a (a + 3 * ↑n ^ 2 - 1))\n  (hs : NumberCube.Free.support C = q + 5) :\n  (NumberCube.OddEdge.supp C \\ NumberCube.OddEdge.seen (NumberCube.OddEdge.supp C)).card = 2 ∧\n    (∀ (l : NumberCube.Line n), (NumberCube.OddEdge.onL (NumberCube.OddEdge.supp C) l).card ≤ 2) ∧\n      ∀ (l : NumberCube.Line n),\n        (NumberCube.OddEdge.onL (NumberCube.OddEdge.supp C \\ NumberCube.OddEdge.seen (NumberCube.OddEdge.supp C))\n              l).card ≤\n          1', 'FifthStart': 'NumberCube.FifthStart.sharp :\n  NumberCube.FifthStart.Good NumberCube.FifthStart.one ∧\n    NumberCube.FifthStart.Good NumberCube.FifthStart.two ∧\n      (NumberCube.OddEdge.supp NumberCube.FifthStart.one \\\n              NumberCube.OddEdge.seen (NumberCube.OddEdge.supp NumberCube.FifthStart.one)).card =\n          1 ∧\n        (NumberCube.OddEdge.onL (NumberCube.OddEdge.supp NumberCube.FifthStart.one) (0, 0, 0)).card = 3 ∧\n          (NumberCube.OddEdge.supp NumberCube.FifthStart.two \\\n                  NumberCube.OddEdge.seen (NumberCube.OddEdge.supp NumberCube.FifthStart.two)).card =\n              2 ∧\n            (NumberCube.OddEdge.onL\n                    (NumberCube.OddEdge.supp NumberCube.FifthStart.two \\\n                      NumberCube.OddEdge.seen (NumberCube.OddEdge.supp NumberCube.FifthStart.two))\n                    (2, 0, 0)).card =\n                2 ∧\n              IsLeast (NumberCube.fixedSupport 5 21) 38', 'VisibleLimit': 'NumberCube.VisibleLimit.cutoff :\n  (∀ (n q : ℕ) (a : ℤ) (C : NumberCube.Free.Array3 ℤ n),\n      3 * n ^ 2 = 2 * q + 9 →\n        NumberCube.Free.Distinct C →\n          Finset.image (NumberCube.Free.line C) Finset.univ = Finset.Icc a (a + 3 * ↑n ^ 2 - 1) →\n            NumberCube.Free.support C = q + 5 →\n              NumberCube.OddEdge.seen (NumberCube.OddEdge.supp C) = NumberCube.OddEdge.supp C → 2 * a ≤ ↑q + 2) ∧\n    NumberCube.Free.Distinct NumberCube.VisibleLimit.exampleFive ∧\n      Finset.image (NumberCube.Free.line NumberCube.VisibleLimit.exampleFive) Finset.univ = Finset.Icc 17 91 ∧\n        NumberCube.Free.support NumberCube.VisibleLimit.exampleFive = 38 ∧\n          NumberCube.OddEdge.seen (NumberCube.OddEdge.supp NumberCube.VisibleLimit.exampleFive) =\n              NumberCube.OddEdge.supp NumberCube.VisibleLimit.exampleFive ∧\n            IsLeast (NumberCube.fixedSupport 5 17) 38'}
    for mod,statement in claims.items():
        require(audit_module(mod,statement.split()[0])==statement,"claim mismatch")
    for i in range(3):
        mod = "FifthStart" if i else "VisibleLimit"
        cells = json.loads((BASE.parent/f"Sharp-5-{i}.json").read_bytes())
        packed = sum(w<<(7*(25*x+5*y+z)) for (x,y,z),w in cells)
        require(all(0<w<128 for p,w in cells) and hex(packed) in (BASE/(mod+".lean")).read_text(),
                "five-cube encoding")
    for n,t in [(n,t) for n in (59,61,63,65) for t in ((3*n*n+25)//4,(3*n*n+29)//4)]:
        name = f"Band{n}At{t}"
        statement = audit_module(name,f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport {n} {t}) "
                f"(NumberCube.correctedFloor {n} {t})","wrong statement")
        cells = construct(n,t)
        check(n,t,cells)
        require(cells==json.loads((BASE.parent/f"Cube-{n}-{t}.json").read_bytes()),"array mismatch")
        require(encode(n,t,cells)==(BASE/(name+".lean")).read_text(),"packed source mismatch")
    print("Verified twelve recorded receipts, five dependency digests, eight sparse encodings and three dense examples.")


if __name__=="__main__":
    audit()
