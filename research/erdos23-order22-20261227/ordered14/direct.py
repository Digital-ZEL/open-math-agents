from corners import *
import ast
def proof(i):
    name=f'RowMeet{i:02d}'
    p=P(name+'.lean')
    xs=ast.literal_eval(p.read_text().split('List Nat := ')[1].splitlines()[0])
    s=f'''import DeepRows
import DuoSeven
/-! Direct checks of a subset of the candidates flagged by the intersection test. -/
namespace {name}
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := {xs}
'''
    for j,m in enumerate(xs):
        s+=f'''def hints{j} : DeepRows.Table := {list(visit(m,12,[]))}
theorem e{j} : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack {m} :=
  DeepRows.exclude 0 rfl hints{j} 2 12 _ (by decide +kernel)
'''
    s+='''theorem checked : ∀ m ∈ masks, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack m := by
  intro m hm
  simp only [masks,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with '''+'|'.join('rfl' for _ in xs)+'\n'
    s+=''.join('  · exact e'+str(j)+'\n' for j in range(len(xs)))
    p.write_text(s+'end '+name+'\n')
if __name__=='__main__':
 for i in [8]:proof(i)
