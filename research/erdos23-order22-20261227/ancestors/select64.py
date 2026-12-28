from pathlib import Path as P
import sys,hashlib
if not __debug__:raise RuntimeError
roots=sorted({int(l.split()[1]) for l in P(sys.argv[1]).read_text().splitlines()})
assert len(roots)==64
known={int(l.split()[0]) for l in P(sys.argv[2]).read_text().splitlines()}
data=P(sys.argv[3]).read_bytes()
assert hashlib.sha256(data).hexdigest()=='09fc1cad3ee50aa90eac04b34b03584ff700018390e91e59c953ce6fbff132c3'
R=set(roots)
parents={m for m in map(int,data.split()) if m%(1<<55) in R}
assert known<=parents and len(known)==79
for name,group in [('roots',R),('parents',parents),('new',parents-known)]:
 print(name,len(group))
 P(name+'.actual').write_text(''.join(f'{x}\n' for x in sorted(group)))
