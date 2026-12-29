from pathlib import Path as P
import ast,sys
from audit_order import rows
def fin(xs):
 return '{'+', '.join(str(x) for x in xs)+'}' if xs else '∅'
for f in sys.argv[1:]:
 p=P(f)
 s=p.read_text()
 xs=ast.literal_eval(s.split('List Nat := ')[1].splitlines()[0])
 proofs=''
 for i,x in enumerate(xs):
    sets=fin([fin(sorted(j)) for j,b in rows(x)[2] if b])
    proofs+=f'''theorem step{i} : OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack {x}) = true := by
  have h : ((OpenSetBound.choices (DuoSeven.unpack {x}) 12
      (Strong.bound 0 7 12 (DuoSeven.unpack {x}))).filter fun J =>
      OrderedBound.fits (DuoSeven.unpack {x}) 12 J = true) = {sets} := by decide +kernel
  simp only [OrderedMeet.reject,OrderedMeet.meet,OrderedBound.bound,h]
  decide +kernel
'''
 s=s.replace('theorem checked',proofs+'theorem checked').replace('true := by decide +kernel\nend','true := by\n  simp only [masks,List.all_cons,List.all_nil,'+','.join('step'+str(i) for i in range(len(xs)))+',Bool.and_self]\nend')
 p.write_text(s)
