"""Emit checked references into the ancestors and parents proof tables."""
from pathlib import Path as P
from collections import defaultdict
import json,sys
if not __debug__:raise RuntimeError
def mask(l):return int(''.join(f'{ord(x)-63:06b}' for x in l.split()[0][1:])[::-1],2)
def index(a,b):
 slots={}
 for path,n,tag,d in [(a,192,'Batch',3),(b,96,'Group',2)]:
  for i,v in enumerate(sorted(map(mask,P(path).read_text().splitlines()))):
   assert v not in slots
   slots[v]=(f'{tag}{i//n:0{d}}',i%n)
 assert len(slots)==66072
 return slots
def part(i,m,hints):
 shift=i*(i-1)//2
 moves=[]
 for h in hints:
  v,s=h.split('|')
  if int(v)%2**shift!=m:continue
  assert len(s)%2==0
  moves.append((int(v)>>shift,[(ord(x)-48,ord(y)-48) for x,y in zip(s[::2],s[1::2])]))
 checker='RowMask.check' if i==12 else 'BandStep.check 11'
 return f"""def moves : PivotRows.Table := {moves}
theorem walked : {checker} {m} keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H {i} = LiveBranch.unpack {m}) : LiveBranch.Valid H := by
"""
def cases(keys,names):
 return '  simp only [List.mem_cons,List.not_mem_nil,or_false] at h\n  rcases h with '+' | '.join(['rfl']*len(keys))+'\n'+''.join('  · exact '+n+'.sound H peak he\n' for n in names)
def emit(name,imports,body):
 P(name+'.lean').write_text(''.join('import '+m+'\n' for m in sorted(imports))+'set_option maxRecDepth 120000\nset_option maxHeartbeats 900000000\n'+body)
def leaf(name,keys,slots,m,hints,imports):
 tail='ExactSlot.empty'
 for v in reversed(keys):
  tag,i=slots[v]
  imports.add(tag)
  tail=f'(ExactSlot.add (ExactSlot.entry {tag}.checked {i} (v := {v}) (by decide +kernel))\n'+tail+')'
 return f"""namespace {name}
def keys : List Nat := {keys}
theorem checked : ExactSlot.covered keys :=
  {tail}
"""+part(12,m,hints)+f"""  exact ExactSlot.finish peak checked (RowMask.step peak {m} keys moves eq walked)
end {name}
"""
name=sys.argv[1]
assert name.isalpha() and name.isascii()
slots=index(*sys.argv[2:])
d=json.loads(P('moves.json').read_text())
byparent=defaultdict(list)
for line in P('selected.out').read_text().splitlines():
 m=mask(line)
 byparent[m%2**66].append(m)
names=[]
for j,(r,(ps,a,b)) in enumerate(d.items()):
 root=int(r)
 subs=[]
 blocks=set()
 buffer=''; size=0; imports={'LastRow'}
 for k,p in enumerate(ps):
  keys=sorted(byparent.pop(p))
  tag=f'{name}Leaf{j}x{k}'
  subs.append(tag)
  buffer+=leaf(tag,keys,slots,p,b,imports)
  size+=len(keys)+sum(int(t.split('|')[0])%2**66==p for t in b)
  if size>=155 or k+1==len(ps):
   block=f'{name}Block{j}x{k}'
   blocks.add(block)
   emit(block,imports,buffer)
   buffer='';size=0;imports={'LastRow'}
 mod=f'{name}Root{j}'
 names.append(mod)
 emit(mod,blocks,f'namespace {mod}\ndef keys : List Nat := {ps}\n'+part(11,root,a)+f'  obtain ⟨v,h,he⟩ := BandStep.step peak 11 {root} keys moves eq walked\n  unfold keys at h\n'+cases(ps,subs)+f'end {mod}\n')
assert not byparent
emit(name+'New',names,f'''namespace {name}New
def roots : List Nat := {list(map(int,d))}
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
'''+cases(d,names)+f'end {name}New\n')
