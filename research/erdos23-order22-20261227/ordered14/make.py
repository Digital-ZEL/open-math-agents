from pathlib import Path as P
a,b,c,d=[set(map(int,open(f))) for f in ('rejected','ordered.txt','capacity.txt','meet.txt')]
assert (len(a),len(b),len(c-a),len(d-c-a),len(b-a-c-d))==(1839,2015,58,115,3)
assert a|c|d<=b
for family,values in [('Bound',sorted(c-a)),('Meet',sorted(d-a-c))]:
 for i in range(0,len(values),4):
    name='Row'+family+str(i//4).zfill(2)
    xs=values[i:i+4]
    P(name+'.lean').write_text(f'''import Ordered{family}
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace {name}
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := {xs}
theorem checked : masks.all (fun m => Ordered{family}.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by decide +kernel
end {name}
''')
modules=sorted(p.stem for p in P('.').glob('Row*.lean'))
assert len(modules)==44
s=''.join('import '+m+'\n' for m in modules)+'import HazelJoint\n'
s+='''/-! Distinct depth-twelve cases obtained using the order of the visible rows. -/
namespace OrderedCases
open DuoSeven
set_option maxHeartbeats 120000000
set_option maxRecDepth 160000
'''
for family in ('Bound','Meet'):
    parts=[m for m in modules if m.startswith('Row'+family)]
    s+='def list'+family+' := '+' ++ '.join(m+'.masks' for m in parts)+'\n'
    s+=f'theorem ok{family} : list{family}.all (fun m => Ordered{family}.reject 0 7 36 12 (unpack m)) = true := by\n'
    s+='  simp only [list'+family+',List.all_append,'+',\n    '.join(m+'.checked' for m in parts)+',Bool.and_self]\n'
s+='''def selected := (listBound ++ listMeet).map unpack
theorem exclusions :
    listBound.length = 58 ∧ listMeet.length = 115 ∧ selected.length = 173 ∧
    selected.Nodup ∧
    ∀ E ∈ selected, ¬ ∃ H : BaseCut.Matrix 14,
      RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 12 = E := by
  refine ⟨rfl,rfl,rfl,HazelJoint.distinct (by decide +kernel) (by decide +kernel),?_⟩
  intro E he
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp he
  rcases List.mem_append.mp hm with h|h
  · exact OrderedBound.exclude 0 rfl 12 _ (List.all_eq_true.mp okBound m h)
  exact OrderedMeet.exclude 0 rfl 12 _ (List.all_eq_true.mp okMeet m h)
end OrderedCases
'''
P('OrderedCases.lean').write_text(s)
extra=sorted(b-a-c-d)
s='import Corner0\nimport Corner1\nimport Corner2\n'+s
s=s.replace('def selected := (listBound ++ listMeet).map unpack','def corners : List Nat := '+str(extra)+'\ndef selected := ((listBound ++ listMeet) ++ corners).map unpack')
s=s.replace('selected.length = 173','corners.length = 3 ∧ selected.length = 176').replace('rfl,rfl,rfl,HazelJoint','rfl,rfl,rfl,rfl,HazelJoint')
s=s.replace('  rcases List.mem_append.mp hm with h|h','''  rcases List.mem_append.mp hm with main|extra
  · rcases List.mem_append.mp main with h|h''').replace('  · exact OrderedBound.exclude','    · exact OrderedBound.exclude').replace('  exact OrderedMeet.exclude','    exact OrderedMeet.exclude')
s=s.replace('end OrderedCases','''  simp only [corners,List.mem_cons,List.not_mem_nil,or_false] at extra
  rcases extra with rfl|rfl|rfl
  · exact Corner0.excluded
  · exact Corner1.excluded
  exact Corner2.excluded
end OrderedCases''')
P('OrderedCases.lean').write_text(s)
