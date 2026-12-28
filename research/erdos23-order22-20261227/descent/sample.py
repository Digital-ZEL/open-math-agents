from pathlib import Path
import sys
base=Path(sys.argv[1])
for n in (13,14):
 roots=set(map(int,(base/f'kept11-{n}.txt').read_text().split()))
 prior=set(map(int,Path(sys.argv[2]).read_text().split()))
 roots-=prior
 parents={int(m)%(1<<55) for m in (Path(sys.argv[3])/f'kept12-{n}.actual').open()}
 with open(f'sample{n}.txt','w') as f:
  for m in sorted(roots-parents):print(m,file=f)
  for m in sorted(roots&parents)[:4]:print(m,file=f)
