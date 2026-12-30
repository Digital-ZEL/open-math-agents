"""Quick file and witness audit. Optionally resolve every distinct terminal residual."""
from hashlib import sha256
import json
from pathlib import Path
import sys
from audit import audit, require
from pivot_completion import pivot_completion


def resolve(rows):
    edges = [[i, j] for j in range(16) for i in range(j) if rows[i] >> j & 1]
    result = pivot_completion(26, 9, edges, max_nodes=5000000, max_checks=20000000)
    require(result["status"] == "excluded", "residual not independently closed")
    return result["terminals"], result["checks"]


def main():
    summary = json.loads(Path("results.json").read_text())["summary"]
    require([row["edges"] for row in summary] == [30, 31, 32], "missing case")
    unique = set()
    for row in summary:
        m = row["edges"]
        path = Path(f"terminal-{m}.txt")
        data = path.read_bytes()
        require(sha256(data).hexdigest() == row["sha256"], "terminal digest")
        require(len(data.splitlines()) == row["witnesses"], "witness count")
        counts = audit(path, m)
        require(counts == list(map(tuple, row["costs"])), "witness costs")
        print(m, row["witnesses"], counts, flush=True)
        unique.update(tuple(map(int, line.split()[:16])) for line in data.splitlines())
    print(len(unique), "distinct labeled residuals", flush=True)
    if "--resolve" in sys.argv:
        from concurrent.futures import ProcessPoolExecutor
        import os
        with ProcessPoolExecutor(int(os.getenv("JOBS", "2"))) as pool:
            totals = list(map(sum, zip(*pool.map(resolve, sorted(unique)))))
        print("All residuals excluded by Python. Assignments and half checks", *totals)


if __name__ == "__main__":
    main()
