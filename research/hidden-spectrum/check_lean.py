"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from spectrum import require, table, lean_data, limits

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

CLAIMS = {'LastFour': ['NumberCube.LastFour.rigidity', '8bfea0e697c91213b6076199b77c427f2b59836ea8b0f0876ec7b1f45710c5a5'], 'SingleWeight': ['NumberCube.SingleWeight.bounds', '6e9f5f000cf6fbbb2b63784609a51d039b82ac6352041aecdc41d3ebef307509'], 'NeighborBounds': ['NumberCube.NeighborBounds.byOverlap', 'c30e5a053ae1ccc722390881e8d231d7b989a033e61c377a1b128f72f458ebea'], 'ResidueGap': ['NumberCube.ResidueGap.exception', '7cd0a98aa45cf4a36061e510054aa42de38e19f2cfb9101a348f97eb8cacebe7'], 'FiveCheck': ['NumberCube.FiveCheck.covers', '3491f5e0c16f1aed7be4e4fff282b99e0adad64b3a9c0a59b265e94e4b591a1d'], 'FiveSpectrum': ['NumberCube.FiveSpectrum.complete', '508c831320618db14e3592bd83d4c7e53b171e84bda2437e2d78c8149cf4c831'], 'DistinctShifts': ['DistinctShifts.window', 'f61fbf249577be5082bdc64fd69eaac2565e370ef609fb04bc15c3ac2c359d6f'], 'ResidueEnergy': ['DistinctShifts.modular', '237c3ecde170461eaefee5cc296e027633f306a91fa579f98e1072781aae078d']}

def audit():
    for mod,h in DEPENDENCIES.items():
        require(digest(BASE/(mod+".lean"))==h,"dependency digest")
    for mod,(claim,h) in CLAIMS.items():
        require(sha256(audit_module(mod,claim).encode()).hexdigest()==h,"statement changed")
    source = (BASE/"FiveSpectrum.lean").read_text()
    for c in range(3):
        pts = table()[c]["points"]
        mask = hex(sum(1 << (25*x+5*y+z) for x,y,z in pts))
        require(f"def mask{c} : ℕ := {mask}\n" in source, "placement mask")
        require(pts[:2]==[[0,0,0],[1,1,int(c==0)]], "hidden pair")
        for t in range(22,26):
            lo,hi = limits(t,c)
            grid,rank = lean_data(t,c)
            require(f"def grid{t}_{c} := field 1000 {grid}\n" in source, "packed grid")
            require(f"def order{t}_{c} := field 600 {rank}\n" in source, "line inverse")
            require(f"theorem range{t}_{c} : ∀ y : ℤ, ({lo}) ≤ y → y ≤ {hi} → y ≠ 0 → Realized {t} {c} y" in source, "range")
    print("Verified eight receipts, five dependencies, three placements and all 597 packed arrays.")


if __name__ == "__main__":
    audit()
