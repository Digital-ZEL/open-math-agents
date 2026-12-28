"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
import re
from verify import table, require, line_sums, construct, minimum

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
    count = 0
    for n, low, high, parts in [(40,1214,1228,8),(41,1267,1282,8)]:
        N = 3*n*n
        seen = []
        data = {t: row for t, row in table(n) if low <= t <= high}
        for index in range(1,parts+2):
            name = f"Band{n}Part{index}" if index <= parts else f"Window{n}"
            goal = f"NumberCube.{name}.sharp" if index <= parts else f"NumberCube.window{n}"
            audit_module(name,goal)
            count += 1
            if index > parts:
                continue
            text = (BASE/(name+".lean")).read_text()
            width = (N-1).bit_length()
            require(f"Sparse.field {width} p k.val" in text, "index width")
            bits = 12 if n == 40 and index in (5,7) else 13
            require(f"Sparse.field {bits} (Sparse.field {bits*n*n} t x.val) ({n}*y.val+z.val)" in text, "cell width")
            declared = json.loads(re.search(r"def starts : List ℤ := (\[.*\])", text)[1])
            packets = re.findall(r"exact certificate \((\d+)\) (\d+)\s+(0x[0-9a-f]+)\s+(0x[0-9a-f]+)",text)
            require(declared == [int(p[0]) for p in packets], "start list mismatch")
            for raw, size, packed, order in packets:
                t = int(raw)
                seen.append(t)
                require(all(0 < v < 2**bits for i,v in data[t]), "unrepresentable cell")
                require(int(size) == len(data[t]) == minimum(n,t), "support mismatch")
                require(int(packed,16) == sum(v << (bits*i) for i,v in data[t]), "cell mismatch")
                values = line_sums(n,construct(n,t))
                require(sorted(values) == list(range(t,t+N)), "line targets")
                inverse = [0]*N
                for i in range(n*n):
                    for axis in range(3):
                        inverse[values[3*i+axis]-t] = axis*n*n+i
                require(int(order,16) == sum(v << ((N-1).bit_length()*i) for i,v in enumerate(inverse)), "line order")
        require(seen == list(range(low, high+1)), "coverage")
        print(f"Matched {len(seen)} packed arrays on side {n}, reflected starts {low} through {high}.")
    audit_module("Shifted","NumberCube.shifted_lower")
    audit_module("Separated","NumberCube.separated_count")
    count += 2
    audit_module("CycleBand","NumberCube.SixNine.minimum")
    count += 1
    audit_module("JoinCycles","NumberCube.SixNine.join_identities")
    count += 1
    audit_module("SixNine","NumberCube.SixNine.label_sets")
    count += 1
    audit_module("ThreeGap","NumberCube.ThreeGap.minimum")
    count += 1
    audit_module("ScaledSupport","NumberCube.scaled_support_lower")
    count += 1
    audit_module("EvenSix","NumberCube.EvenSix.label_sets")
    count += 1
    audit_module("EvenBand","NumberCube.EvenSix.minimum")
    count += 1
    print(f"Matched {count} source files to their manifests and recorded Lean replays.")

if __name__ == "__main__":
    audit()
