from pathlib import Path as P
import sys
if not __debug__:raise RuntimeError
def predicate(a):
 if len(a)==1:return f'decide (x = {a[0]})'
 i=len(a)//2
 return f'(if x < {a[i]} then {predicate(a[:i])} else {predicate(a[i:])})'
old=sorted(int(l.split()[0]) for l in P(sys.argv[1]).read_text().splitlines())
assert len(set(old))==len(old)==79
P('Bounds64.lean').write_text(P('Bounds64.txt').read_text().replace('TREE',predicate(old)))
chunks=[]
for start in range(0,329,12):
 names=[f'Batch{i:03}' for i in range(start,min(start+12,329))]
 keys=[]
 for name in names:
  s=(P(sys.argv[2])/(name+".lean")).read_text().split('List Nat := [')[1].split(']')[0]
  keys.extend(int(t)%(1<<78) for t in s.split(','))
 assert keys==sorted(set(keys))
 chunks.append((names,keys[0],len(keys)))
assert sum(t[2] for t in chunks)==63027
names64=[]
bounds=[t[1] for t in chunks]+[1<<78]
for i,(names,lo,n) in enumerate(chunks):
 name=f'Range64_{i:02}'
 names64.append(name)
 P(name+'.lean').write_text('import Bounds64\n'+'\n'.join('import '+j for j in names)+f'''
namespace {name}
set_option maxRecDepth 60000
set_option maxHeartbeats 90000000
def rows : Bounds64.Rows := [
'''+',\n'.join(j+'.rows' for j in names)+f'''].flatten

theorem checked : Bounds64.Good rows {lo} {bounds[i+1]} {n} := by
  apply Bounds64.block
  · decide +kernel
  · simp only [rows,List.all_flatten,List.all_cons,List.all_nil,
      '''+',\n      '.join(j+'.checked' for j in names)+f''',Bool.true_and]
  · decide +kernel
  · decide +kernel
end {name}
''')
def combine(ns):
 if len(ns)==1:return ns[0]+'.rows',ns[0]+'.checked'
 k=len(ns)//2
 x,h=combine(ns[:k]);y,j=combine(ns[k:])
 return f'({x} ++ {y})',f'(Bounds64.join {h} {j} (by decide) (by decide))'
body,proof=combine(names64)
P('Mass64.lean').write_text('\n'.join('import '+n for n in names64)+f'''
/-! All new entries plus the previously checked 3,045. -/
namespace Mass64
set_option maxRecDepth 12000
set_option maxHeartbeats 9000000
def additional := {body}
theorem checked : Bounds64.Good additional {bounds[0]} {bounds[-1]} 63027 :=
  {proof}

def rows := additional ++ Census79.rows
theorem verified : rows.length = 66072 ∧ (rows.map Prod.fst).Nodup ∧
    rows.all Aligned.valid = true :=
  Bounds64.combine checked Census79.verified Bounds64.earlier
end Mass64
''')
