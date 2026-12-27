"""Optional example search with an independent acceptance check. No certificates are replaced."""
from design import cycles
from validate import verify
import subprocess,sys,json
from pathlib import Path
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable Python assertions.')
    n=int(sys.argv[1])
    if n%2==0 or not 13<=n<=49:raise ValueError('use odd n between 13 and 49')
    rows=cycles(n)
    solver=Path(__file__).with_name('cycles').resolve()
    seed=int(sys.argv[2]) if len(sys.argv)>2 else n
    budget=5000 if n>=35 else 1600
    p=subprocess.run([str(solver),str(budget),'180',str(seed)],
        input=' '.join(str(len(row)) for row in rows),text=True,capture_output=True)
    if p.returncode:sys.exit('No certificate found in this run. The search is inconclusive.')
    values=list(map(int,p.stdout.split()))
    cells=[c for row in rows for c in row]
    assert len(cells)==len(values)
    result=list(zip(cells,values))
    print(verify(n,result),file=sys.stderr)
    print(json.dumps(result))
