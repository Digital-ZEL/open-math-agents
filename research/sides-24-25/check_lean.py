"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
import re
from verify import table, require, line_sums, construct

BASE = Path(__file__).resolve().parent/"lean"

def digest(path):
    return sha256(path.read_bytes()).hexdigest()

def audit():
    count = 0
    for n, low, high, parts in [(24,1094,1108,5),(25,475,490,4)]:
        N = 3*n*n
        seen = []
        data = dict(table(n))
        for index in range(1,parts+2):
            name = f"Band{n}Part{index}" if index <= parts else f"Window{n}"
            src = BASE/(name+".lean")
            manifest = BASE/(name+".json")
            cfg = json.loads(manifest.read_text())
            entry = json.loads((BASE/(name+".receipt.json")).read_text())
            receipt = entry["reviewed_replay"]
            goal = f"NumberCube.{name}.sharp" if index <= parts else f"NumberCube.window{n}"
            require(entry["indexed"] and receipt["verdict"] == "pass", name)
            require(receipt["theorem"] == cfg["theorem"] == goal, "theorem name")
            require(receipt["manifest_sha256"] == digest(manifest), "manifest hash")
            require(cfg["modules"] == [{"name":name,"sha256":digest(src)}], "module hash")
            require(receipt["modules"][0]["sha256"] == digest(src), "receipt module hash")
            require(receipt["statement_sha256"] == cfg["statement_sha256"] ==
                    sha256(receipt["statement"].encode()).hexdigest(), "statement hash")
            require(not receipt["unexpected_axioms"] and
                    set(receipt["axioms"]) <= {"propext","Classical.choice","Quot.sound"}, "axioms")
            count += 1
            if index > parts:
                continue
            text = src.read_text()
            declared = json.loads(re.search(r"def starts : List ℤ := (\[.*\])", text)[1])
            packets = re.findall(r"exact certificate \((\d+)\) (\d+)\s+(0x[0-9a-f]+)\s+(0x[0-9a-f]+)",text)
            require(declared == [int(p[0]) for p in packets], "start list mismatch")
            for raw, size, packed, order in packets:
                t = int(raw)
                seen.append(t)
                require(int(size) == len(data[t]), "support mismatch")
                require(int(packed,16) == sum(v << (12*i) for i,v in data[t]), "cell mismatch")
                values = line_sums(n,construct(n,t))
                inverse = [0]*N
                for i in range(n*n):
                    for axis in range(3):
                        inverse[values[3*i+axis]-t] = axis*n*n+i
                require(int(order,16) == sum(v << (11*i) for i,v in enumerate(inverse)), "line order")
        require(seen == list(range(low, high+1)), "coverage")
        print(f"Matched {len(seen)} packed arrays on side {n}, reflected starts {low} through {high}.")
    print(f"Matched {count} source files to their manifests and recorded Lean replays.")

if __name__ == "__main__":
    audit()
