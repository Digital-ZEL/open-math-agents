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
    from pack_frames import generate
    import two_rows
    require(generate()==(BASE/"OddFrames.lean").read_text(),"frame data mismatch")
    stmt = audit_module("OddFrames","NumberCube.Geometry.OddFrames.tiles")
    expected = "NumberCube.Geometry.OddFrames.tiles : "+" ∧ ".join(
        f"NumberCube.Geometry.OddFrames.Frame {m} {h} {q}"
        for m,h,q in [(12,5,66),(12,7,78),(16,5,104),(18,5,126),(20,5,150),(22,5,176),(26,5,234)])
    require(" ".join(stmt.split())==expected,"frame statement")
    stmt = audit_module("TwoRows","NumberCube.TwoRows.coverage")
    require(stmt=='NumberCube.TwoRows.coverage (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) (x : Int) (lo : 7 + v ≤ x)\n  (hi : x ≤ 81 + 12 * u + 13 * v) : NumberCube.TwoRows.Hit u v x',"coverage statement")
    for n,t in [(59,1),(63,993),(67,1123),(99,2451)]:
        cells = two_rows.construct(n,t)
        two_rows.check(n,t,cells)
        require(cells==json.loads((BASE.parent/f"Cube-{n}-{t}.json").read_bytes()),"frame example")
    for n,t in [(57,1),(57,2443),(57,2444),(57,2458)]:
        name = f"Band{n}At{t}"
        statement = audit_module(name,f"NumberCube.{name}.sharp")
        require(statement == f"NumberCube.{name}.sharp : IsLeast (NumberCube.fixedSupport {n} {t}) "
                f"(NumberCube.correctedFloor {n} {t})","wrong statement")
        cells = construct(n,t)
        check(n,t,cells)
        require(cells==json.loads((BASE.parent/f"Cube-{n}-{t}.json").read_bytes()),"array mismatch")
        require(encode(n,t,cells)==(BASE/(name+".lean")).read_text(),"packed source mismatch")
    print("Verified seven recorded receipts, five dependency digests, seven frames, four sparse encodings and eight arrays.")


if __name__=="__main__":
    audit()
