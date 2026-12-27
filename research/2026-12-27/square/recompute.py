"""Build the actual C++ sources and compare new results with the recorded CSVs.
Default checks representative blocks. With --full this repeats every block.
"""
import subprocess, tempfile, argparse, os, csv
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from escape.test import reference
from ledger import run, require
from split import brute
from h2checks import spec
base=Path(__file__).resolve().parent
def compile_sources(tmp):
    files=['direct','reverse','extended/direct','extended/reverse','escape/escape','classify/check']
    targets={}
    for label in files:
        src=base/(label+'.cpp'); out=Path(tmp)/label.replace('/','-')
        subprocess.run([os.environ.get('CXX','g++'),'-std=c++17','-O3',str(src),'-o',str(out)],check=True)
        targets[label]=out
    return targets
def call(prog,lo,hi):
    data=subprocess.check_output([str(prog),str(lo),str(hi)],timeout=300,text=True)
    return list(map(int,data.strip().split(',')))
def direct_reference(lo,hi):
    steps=stops=peak=peak_at=longest=longest_at=starts=0
    for n in range(lo|1,hi+1,2):
        if n in (1,11):continue
        value,count,top=run(n)
        starts+=1;steps+=count;stops+=value
        if count>longest:longest=count;longest_at=n
        if top>peak:peak=top;peak_at=n
    return [lo,hi,starts,steps,stops%(2**64),peak,peak_at,longest,longest_at]
def tests(tools):
    for lo,hi in [(1,50000),(8,200),(99991,102000),(38034087953,38034087953),(221679975373,221679975373)]:
        ref=direct_reference(lo,hi)
        for name in ['direct','reverse']:
            require(call(tools['extended/'+name],lo,hi)==ref,'wide mismatch',name,lo)
            if hi<10**6:require(call(tools[name],lo,hi)==ref,'narrow mismatch',name,lo)
        if hi<10**6:require(call(tools['escape/escape'],lo,hi)==reference(lo,hi),'H2 mismatch',lo)
    for name in ['direct','reverse']:
        # The early executables must stop on this excursion. Suppress core files.
        import resource
        resource.setrlimit(resource.RLIMIT_CORE,(0,0))
        r=subprocess.run([str(tools[name]),'38034087953','38034087953'],capture_output=True)
        require(r.returncode!=0,'missed safety bound',name)
    c=brute(1000000)
    ref=[1,1000000]+[c[k,t] for k in range(2,64) for t in ['land','interrupted']]
    require(call(tools['classify/check'],1,1000000)==ref,'incorrect classification')
    print('Reference checks passed. Early overflow guards triggered. Both widened programs match Python integers.',flush=True)
def replay(tools,full,jobs):
    todo=[]
    for name in ['direct','reverse','escape','classify']:
        with (base/'ledger'/(name+'.csv')).open() as stream:
            rows=csv.reader(stream);next(rows)
            table=[list(map(int,row)) for row in rows]
        select=set(range(len(table))) if full else {0,len(table)-1}
        if name in ['direct','reverse'] and not full:
            select.update([379,380,max(range(len(table)),key=lambda i:table[i][5]),max(range(len(table)),key=lambda i:table[i][7])])
        for i in sorted(select):
            label=name
            if name in spec:label=name+'/'+spec[name][0]
            elif i>=380:label='extended/'+name
            todo.append((tools[label],table[i]))
    def test(pair):
        exe,row=pair
        require(call(exe,*row[:2])==row,exe.name,row[:2])
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        for i,_ in enumerate(pool.map(test,todo)):
            if i%100==99:print(i+1,'of',len(todo),flush=True)
    print(len(todo),'recorded block rows regenerated exactly.')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--full',action='store_true')
    p.add_argument('--jobs',type=int,choices=range(1,9),default=1)
    a=p.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        programs=compile_sources(tmp)
        tests(programs)
        replay(programs,a.full,a.jobs)
