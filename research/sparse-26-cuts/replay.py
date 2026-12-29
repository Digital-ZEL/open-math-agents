"""Run consecutive chunks while keeping geng order and checking all exit statuses."""

from concurrent.futures import ThreadPoolExecutor
import hashlib
import os
from pathlib import Path
import subprocess
import sys


def main(work):
    work = Path(work).resolve()
    f, s = work / "large.g6", work / "small.g6"
    large = f.read_bytes().splitlines(keepends=True)
    small = s.read_bytes().splitlines()
    if (
        len(set(large)) != len(large)
        or len(large) != 55662
        or len(set(small)) != len(small)
        or len(small) != 34
    ):
        raise ValueError("unexpected geng output")

    def run(start):
        proc = subprocess.run(
            [work / "columns", s],
            input=b"".join(large[start : start + 500]),
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
        )
        if proc.returncode:
            raise RuntimeError((start, proc.returncode, proc.stderr.decode()))
        counts, depths = proc.stderr.decode().splitlines()
        return proc.stdout, list(map(int, counts.split()[1::2] + depths.split()[1:]))

    total = [0] * 17
    with ThreadPoolExecutor(int(os.getenv("JOBS", "2"))) as pool, (work / "terminal.txt").open(
        "wb"
    ) as out:
        for records, counts in pool.map(run, range(0, len(large), 500)):
            total = [x + y for x, y in zip(total, counts, strict=True)]
            out.write(records)
    print("large, eligible, started, assigned, terminal:", *total[:5])
    print("depths:", *total[5:])
    print("terminal SHA-256:", hashlib.sha256((work / "terminal.txt").read_bytes()).hexdigest())


if __name__ == "__main__":
    main(sys.argv[1])
