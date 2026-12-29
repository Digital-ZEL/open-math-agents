from pathlib import Path
import sys
from collections import Counter
if not __debug__:raise RuntimeError
def read(p):return Path(p).read_text().splitlines()
data={}
for line in read('selected.out'):
 g,stage,*a=line.split()
 assert len(g)==14 and g[0]=='L' and all(63<=ord(c)<=126 for c in g[1:])
 m=int(''.join(f'{ord(x)-63:06b}' for x in g[1:])[::-1],2)
 assert m not in data and stage in ("0","2")
 cuts=[(int(s[1:]),int(w)) for s,w in zip(a[::2],a[1::2],strict=True) if s[0]=='S']
 assert len(cuts)*2==len(a) and cuts and all(0<s<8192 and w>0 for s,w in cuts)
 assert len(dict(cuts))==len(cuts)
 adj=[0]*13
 for i in range(13):
  for j in range(i):
   if (m>>(i*(i-1)//2+j))&1:adj[i]|=1<<j;adj[j]|=1<<i
 maxima=[]
 def extend(t,avail,blocked):
  if not avail|blocked:maxima.append(t);return
  while avail:
   bit=avail&-avail;avail-=bit
   excluded=adj[bit.bit_length()-1]
   extend(t|bit,avail&~excluded,blocked&~excluded)
   blocked|=bit
 extend(0,8191,0)
 code=sum(x<<(13*i) for i,x in enumerate(adj))
 assert len(maxima)<256 and len(cuts)<256 and all(w<1<<32 for _,w in cuts)
 z=m+(code<<78)+(len(cuts)<<247)+(len(maxima)<<255)
 z+=sum((v+(w<<13))<<(263+45*i) for i,(v,w) in enumerate(cuts))
 z+=sum(t<<(263+45*len(cuts)+13*i) for i,t in enumerate(sorted(maxima)))
 data[m]=str(z)
import json
roots=json.loads(Path('moves.json').read_text())
header="""import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
"""
def part(i,m,keys,hints):
 shift=i*(i-1)//2
 moves=[]
 for h in hints:
  v,s=h.split('|')
  if int(v)%2**shift!=m:continue
  assert len(s)%2==0
  moves.append((int(v)>>shift,[(ord(x)-48,ord(y)-48) for x,y in zip(s[::2],s[1::2])]))
 return f"""def moves : PivotRows.Table := {moves}
theorem walked : BandStep.check {i} {m} {keys} moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H {i} = LiveBranch.unpack {m}) : LiveBranch.Valid H := by
"""
def cases(keys,names):
 return '  simp only [List.mem_cons,List.not_mem_nil,or_false] at h\n  rcases h with '+' | '.join(['rfl']*len(keys))+'\n'+''.join('  · exact '+n+'.sound H peak he\n' for n in names)
names=[]
for j,(root,(parents,a,b)) in enumerate(roots.items()):
 subs=[]
 for k,p in enumerate(parents):
  name=f'SixteenLeaf{j}x{k}'
  subs.append(name)
  packed=[data[m] for m in sorted(data) if m%2**66==p]
  Path(name+'.lean').write_text(header+f'namespace {name}\ndef packed : List Nat := ['+',\n'.join(packed)+''']
def rows := packed.map Compact64.unpack
theorem checked : rows.all Aligned.valid = true := by decide +kernel
'''+part(12,p,'(rows.map Prod.fst)',b)+f'  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 {p} _ moves eq walked)\nend {name}\n')
 name=f'SixteenRoot{j}'
 names.append(name)
 Path(name+'.lean').write_text(''.join('import '+s+'\n' for s in subs)+header+f'namespace {name}\n'+part(11,int(root),parents,a)+f'  obtain ⟨v,h,he⟩ := BandStep.step peak 11 {root} _ moves eq walked\n'+cases(parents,subs)+f'end {name}\n')
Path('VolumeFour.lean').write_text(''.join('import '+s+'\n' for s in names)+header+f'''namespace VolumeFour
def roots : List Nat := {list(map(int,roots))}
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
'''+cases(roots,names)+'end VolumeFour\n')
# Prove each group separately and link the explicit keys to the packed rows.
for file in Path('.').glob('SixteenLeaf*.lean'):
 s=file.read_text()
 a=s.index('def packed : List Nat := [')+len('def packed : List Nat := [')
 raw=[int(x) for x in s[a:s.index(']',a)].split(',')]
 keys=[x%2**78 for x in raw]
 chunks=[]
 body=''
 for j in range(0,len(raw),8):
  x=f'chunk{j}'
  chunks.append(x)
  body+=f'def {x} := ({raw[j:j+8]} : List Nat).map Compact64.unpack\ntheorem ok{j} : {x}.all Aligned.valid = true := by decide +kernel\n'
 body+='def rows := '+' ++ '.join(chunks)+'\ntheorem checked : rows.all Aligned.valid = true := by\n  simp only [rows,List.all_append,'+', '.join('ok'+x[5:] for x in chunks)+',Bool.and_self]\n'
 body+=f'def keys : List Nat := {keys}\ntheorem linked : rows.map Prod.fst = keys := by decide +kernel\n'
 file.write_text(s[:s.index('def packed')]+body+s[s.index('def moves'):].replace('(rows.map Prod.fst) moves = true','keys moves = true').replace(' _ moves eq walked)', ' _ moves eq (by rw [linked]; exact walked))'))
