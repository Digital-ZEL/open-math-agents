"""Check the five previously separated bounds and export their optimal arrays."""
import json
from pathlib import Path
import argparse
from odd_bands import construct, check, formula, require
from audit import dense

CASES = [(57,2498,4878,4887),(75,4280,8442,8451),(81,4982,9846,9855),
         (87,5738,11358,11367),(93,6548,12978,12987)]


def run(folder=None):
    if folder:
        folder.mkdir(parents=True, exist_ok=True)
    for n,t,s,old in CASES:
        N = 3*n*n
        require(t==(N+137)//4+27 and s==(N+5)//2+2 and old==s+9,"benchmark")
        for a in (t,1-N-t):
            info = formula(n,a)
            require(info["minimum"]==s and info["j"]==1,"minimum")
            cells = construct(n,a)
            check(n,a,cells)
            dense(n,a,cells)
            if folder and a==t:
                (folder/f"Cube-{n}-{t}.json").write_text(json.dumps(cells,separators=(",",":"))+"\n")
        print(f"Side {n}, starts {t} and {1-N-t}, minimum {s}, previous upper bound {old}.")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--export",type=Path)
    run(parser.parse_args().export)
