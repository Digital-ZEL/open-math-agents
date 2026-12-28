"""Generate the remainders from scratch. Use Python 3.10+, g++ and nauty 2.8.8."""
import os,subprocess as sp,shutil,tempfile,sys,json
from pathlib import Path as P
from concurrent.futures import ThreadPoolExecutor
if not __debug__:raise RuntimeError("Enable assertions")
root=P(__file__).resolve().parent
jobs=int(os.environ.get('JOBS','4'))
geng=shutil.which(os.environ.get('GENG','nauty-geng')) or shutil.which('geng')
if not geng:raise RuntimeError('Set GENG to the nauty geng executable')
stages={'thirteen':(13,18,27,10),'fourteen':(14,18,26,16),'top':(14,27,27,12)}
def run(stage):
    n,lo,hi,count=stages[stage]
    def shard(i):
        # Files keep each stage independently checkable. No shell pipeline exit codes.
        with tempfile.TemporaryDirectory(dir=work) as d:
            t=P(d)
            def call(cmd,src,dst):
                with open(src,'rb') as inp,open(dst,'wb') as out:
                    return sp.run(cmd,stdin=inp,stdout=out,stderr=sp.PIPE,check=True).stderr.decode().splitlines()
            g=call([geng,'-tD'+str(20-n),str(n),f'{lo}:{hi}',f'{i}/{count}'],os.devnull,t/'all')
            assert g[-1].startswith('>Z ')
            generated=int(g[-1].split()[1])
            c=call([work/'census'],t/'all',t/'filtered')
            assert c[-1].startswith('total ')
            counters=list(map(int,c[-1].split()[1:]))
            assert sum(counters)==generated and counters[0]==0
            (t/'all').unlink()
            q=call([work/('fast' if stage=='fourteen' else 'independent')],t/'filtered',t/'retained')
            assert q[-1].startswith('summary ')
            processed,retained,terms=map(int,q[-1].split()[1:])
            assert processed==counters[-1]
            lines=(t/'retained').read_text().splitlines()
            assert len(lines)==retained
            r=call([work/'direct'],t/'retained',t/'bad')
            num,visited,complete,passed,fail=map(int,r[-1].split())
            assert num==retained and fail==0 and not (t/'bad').stat().st_size
            a=call([work/'audit'],t/'retained',t/'records')
            num2,other_nodes,after_pruning,passed2=map(int,a[-1].split())
            assert num2==num and passed2==passed
            records=(t/'records').read_text().splitlines()
            assert len(records)==passed
            print(stage,i,generated,processed,retained,passed,flush=True)
            return (generated,counters,lines,records)
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        out=list(pool.map(shard,range(count)))
    expected=json.loads((root/'statistics.json').read_text())[stage]
    assert [r[0] for r in out]==expected["partitions"]
    assert sum(r[0] for r in out)==expected['generated']
    assert [sum(col) for col in zip(*(r[1] for r in out))]==expected['screen']
    got=sorted(line for row in out for line in row[3])
    stored=sorted(line for line in (root/('extra.txt' if stage=='fourteen' else 'families.txt')).read_text().splitlines() if group(line)==stage)
    print(stage,'retained',sum(len(row[2]) for row in out),'final families',len(got))
    if got!=stored:
        # Different simplex trajectories can send additional graphs to exact branching.
        raise AssertionError('Different retained families. Inspect generator version and floating-point trajectory.')
    print(stage,'reproduced',flush=True)
def group(line):
    s=line.split()[0]
    if s[0]=='L':return 'thirteen'
    assert s[0]=='M'
    return 'top' if sum((ord(ch)-63).bit_count() for ch in s[1:])==27 else 'fourteen'
with tempfile.TemporaryDirectory() as d:
    work=P(d)
    for name in ['census','independent','fast','direct','audit']:
        sp.run(['g++','-O3','-march=native','-std=c++17',root/(name+'.cpp'),'-o',work/name],check=True)
    for stage in sys.argv[1:] or stages:run(stage)
