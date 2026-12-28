from pathlib import Path as P
import subprocess,concurrent.futures as F,sys,time
def run(p):
 k=p.stem
 if P(k+'.sha256').exists() and not subprocess.call(['sha256sum','--quiet','-c',k+'.sha256']):return
 start=time.time()
 proc=subprocess.run(['bash','checkProject',k],capture_output=True,text=True)
 print(k,proc.returncode,round(time.time()-start),proc.stdout[:250] if proc.returncode else '',proc.stderr[:150],flush=True)
 if proc.returncode:raise RuntimeError(k)
with F.ThreadPoolExecutor(int(sys.argv[1])) as e:list(e.map(run,sorted(P('.').glob('Uni*B*.lean'))[int(sys.argv[2]):]))
