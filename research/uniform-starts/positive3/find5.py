"""Reproduce the sparse order-five witnesses using the bounded C++ path search."""
import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from check5 import HERE, check, validate, load

# The original zero-start order-five solution from certified-cubes/odd5.json.
# The first 22 and last 15 positions form disjoint cycles in the graph of lines
# containing two occupied cells. All coordinates are zero-based.
positions = """002 202 212 412 411 311 314 324 424 434 034 030 230 233 333 303
403 443 440 340 342 042 013 113 110 120 122 132 131 101 104 144 244 241 221 021 023""".split()
base = [6,35,19,26,7,24,5,68,2,21,15,25,3,55,8,39,12,22,16,56,13,44,
        18,53,14,48,11,32,17,20,10,42,4,60,1,65,9]

def solve(exe,a):
    if a:
        text = subprocess.check_output([exe,str(a)], text=True)
        parts = [list(map(int,line.split())) for line in text.splitlines()]
    if a<0:
        cycle,other = sorted(parts,key=len,reverse=True)
        if len(cycle)!=22 or len(other)!=15:
            raise RuntimeError(f"Wrong component sizes at {a}")
        values=cycle+other
    elif a>0:
        (x,y,z,w),path,other = parts
        if len(path)!=19 or len(other)!=15:
            raise RuntimeError(f"Wrong path sizes at {a}")
        cycle=[None]*22
        cycle[16:19]=[x,w,y]
        for k,v in enumerate(path):
            cycle[(15-k)%22]=v
        values=cycle+other
    else:
        values=base
    entries=[[list(map(int,p)),v] for p,v in zip(positions,values,strict=True)]
    if a>0:
        entries.append([[4,0,0],z])
    check(a,entries)
    return entries

def search():
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'five-search'
        subprocess.run(['g++','-O3','-std=c++17',HERE/'five_search.cc','-o',exe], check=True)
        return {a:solve(exe,a) for a in range(-37,26)}

if __name__=='__main__':
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--output',type=Path,help='Save the newly found tables separately')
    args=cli.parse_args()
    table=search()
    tests=validate(table)
    print('Starts verified:',tests)
    print('All representatives identical to five.json:',table==load())
    if args.output:
        args.output.write_text('{\n'+',\n'.join(f'  "{a}": '+json.dumps(v,separators=(',',':')) for a,v in table.items())+'\n}\n')
