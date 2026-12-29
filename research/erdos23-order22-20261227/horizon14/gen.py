from pathlib import Path as P
import sys,json
def table(m,rows):
 out=[]
 for k,c,s in rows:
  if s is None:continue
  path=[(c>>(i*(i-1)//2))%2**i for i in range(k,10,-1)]
  swaps=[(ord(i)-48,ord(j)-48) for i,j in zip(s[::2],s[1::2])]
  out.append((path,swaps))
 return out
def module(name,entries):
 text=f"""import DeepRows
import Direct
namespace {name}
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
"""
 for i,(m,_,rows) in enumerate(entries):
  text+=f"""def t{i} : DeepRows.Table := {table(m,rows)}
theorem e{i} : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack {m} :=
  DeepRows.exclude 0 rfl t{i} 3 11 _ (by decide +kernel)
"""
 text+=f"""def roots : List Nat := {[m for m,_,rows in entries]}
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with {' | '.join('rfl' for x in entries)}
"""+''.join(f'  · exact e{i}\n' for i in range(len(entries)))+'end '+name+'\n'
 P(name+'.lean').write_text(text)
if __name__=='__main__':
 data=json.loads(P('cases.json').read_text())
 for i in range(0,len(data),8):module(f'HorizonBlock{i//8:03d}',data[i:i+8])
