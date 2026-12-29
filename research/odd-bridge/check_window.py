"""Check both signs of all 41 starts. Exercise the plain and reflected endpoints."""
from combined import combined
from audit import dense
from odd_bridge import require
from pathlib import Path
import json


def run():
    arrays = sums = 0
    for n in range(47,502,2):
        N = 3*n*n
        for i in range(41):
            t = (N+29)//4+i
            for a in (t,1-N-t):
                result = combined(n,a,summary=True)
                require(result["minimum"]==(N+3)//2+int(i>=14)+int(i>=28),"wrong minimum")
                require(result["reflected"]==(a!=t),"reflection")
                if n<=101 or n in (147,201):
                    cells = combined(n,a)
                    dense(n,a,cells)
                    arrays += 1
                    sums += N
                    path = Path(__file__).with_name(f"Cube-{n}-{a}.json")
                    if path.exists():
                        require(cells==json.loads(path.read_text()),"wrong example")
    print("Checked 228 odd sides through 501 and both signs of 41 starts.")
    print("Reconstructed",arrays,"arrays and checked",sums,"sums per method.")




def side51():
    count = 0
    for t in range(1900,2013):
        for a in (t,-7802-t):
            cells = combined(51,a)
            dense(51,a,cells)
            need = 3902+sum(t>=i for i in (1958,1972,1986,1999))
            require(len(cells)==need,"side 51 transition")
            path = Path(__file__).with_name(f"Cube-51-{a}.json")
            if path.exists():
                require(cells==json.loads(path.read_text()),"incorrect sample")
            count += 1
    print("Side 51, starts 1900 through 2012 and reflections:",count,"arrays and",7803*count,"sums per method.")


if __name__=="__main__":
    run()
    side51()
