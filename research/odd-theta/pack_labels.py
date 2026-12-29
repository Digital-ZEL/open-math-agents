"""Regenerate the coverage and positivity witnesses from the 25 seeds."""
from pathlib import Path as P
from collections import defaultdict
import json
data=json.loads(P(__file__).resolve().with_name('theta.json').read_bytes())
def add(x,y):return tuple(i+j for i,j in zip(x,y,strict=True))
def cert(d):
 w=d['core']
 fixed=w[2:]+[add(w[i],w[1 if i in (5,13,37) else i+1])for i in range(2,38)]+[add(w[0],w[i])for i in (2,6,14)]
 pieces=[(tuple(x),(1,0,0),'.point '+str(i)) for i,x in enumerate(fixed)]
 for j,row in enumerate(d['rows']):
    a='true'if j else 'false'
    ext=row+[add(x,y) for x,y in zip(row,row[1:]+row[:1])]
    groups=defaultdict(list)
    for i,(k,u,v,s)in enumerate(ext):
        if s<0:
            if j:v+=s
            else:u+=s
            k-=s
        groups[u,v,s].append((k,i))
    for (u,v,s),ls in groups.items():
        ls.sort()
        while ls:
            group=ls[:abs(s)];ls=ls[abs(s):]
            k=group[0][0]
            assert [x[0]for x in group]==list(range(k,k+abs(s)))
            op={1:'up',-1:'down',2:'evenOdd',-2:'reversed'}[s]
            pieces.append(((k,u,v),(0,0,abs(s)) if j else (0,abs(s),0),f'.{op} {a} '+' '.join(str(i)for k,i in group)))
 cur=tuple(d['start'])
 out=[]
 for val,width,op in sorted(pieces,key=lambda o:sum(o[0])):
    assert cur==val,(cur,val,op)
    out.append(op)
    cur=add(val,width)
 assert cur==add(d['start'],[75,12,12])
 return out
def form(p):return '⟨'+','.join(map(str,p))+'⟩'
def run(p):return '⟨'+form(p[:3])+','+str(p[3])+'⟩'
def block(xs,n=5):return '[\n    '+',\n    '.join(', '.join(xs[i:i+n])for i in range(0,len(xs),n))+']'
def record(t):
 d=data['seeds'][t-1]
 core=block(list(map(form,d['core'])),6)
 a,b=[block(list(map(run,r)),3) for r in d['rows']]
 code=block(cert(d),6)
 return f'''def seed{t} : Seed where
  vertex := {core}
  left := {a}
  right := {b}

private theorem verified{t} : Law {form(d['start'])} := by
  refine certify seed{t} {code} ?_
  decide +kernel

'''
intro='''import AffineCover

namespace NumberCube.Theta
open NumberCube.AffineCover

set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

/-- Positions 0 and 1 are hidden. The three paths have interior positions
    2 through 5, 6 through 13 and 14 through 37, respectively. -/
structure Seed where
  vertex : List Form
  left : List Run
  right : List Run

def vertex (d : Seed) (i : Nat) : Form := d.vertex.getD i ⟨0,0,0⟩

def fixed (d : Seed) (k : Nat) : Form :=
  if k < 36 then vertex d (k+2)
  else if k < 72 then
    let i := k-34
    plus (vertex d i) (vertex d (if i = 5 ∨ i = 13 ∨ i = 37 then 1 else i+1))
  else plus (vertex d 0) (vertex d (if k = 72 then 2 else if k = 73 then 6 else 14))

def entry (d : Seed) (b : Bool) (i : Nat) : Run :=
  (if b then d.right else d.left).getD i ⟨⟨0,0,0⟩,0⟩

def moving (d : Seed) (b : Bool) (k : Nat) : Run :=
  if k < 6 then entry d b k else
    let x := entry d b (k-6)
    let y := entry d b ((k-5)%6)
    ⟨plus x.start y.start,x.step+y.step⟩

def system (d : Seed) : AffineCover.System := ⟨fixed d, moving d, 75, 12⟩

/-- Every integer in the interval is a singleton or an adjacent pair sum.
    The interval length equals the total number of marks. -/
def Realizes (q t : Int) : Prop :=
  ∃ (d : Seed) (u v : Int), 0 ≤ u ∧ 0 ≤ v ∧ u+v = q ∧
    ∀ z : Int, t ≤ z → z < t+75+12*q → Hit (system d) u v z

private def Law (f : Form) : Prop :=
  ∀ u v : Int, 0 ≤ u → 0 ≤ v → Realizes (u+v) (f.val u v)

private theorem certify {f : Form} (d : Seed) (steps : List Tile)
    (h : check (system d) (plus f ⟨75,12,12⟩) f steps = true) : Law f := by
  intro u v hu hv
  refine ⟨d,u,v,hu,hv,rfl,?_⟩
  intro z lo hi
  refine sound h lo ?_
  rw [val_plus]
  have e : (Form.mk 75 12 12).val u v = 75+12*u+12*v := rfl
  rw [e]
  omega

'''
end='''/-- One theta graph and q six-cycles realize the entire positive plateau. -/
theorem coverage (q t : Int) (hq : 0 ≤ q) (ht : 1 ≤ t) (h : t ≤ 3*q+25) :
    Realizes q t := by
  by_cases low : t ≤ q+1
  · have H := verified1 (q+1-t) (t-1) (by omega) (by omega)
    simp only [Form.val] at H
    convert H using 1 <;> omega
'''
for t in range(2,24):
 end+=f'''  by_cases band{t} : t = q+{t}
  · have H := verified{t} q 0 hq (by omega)
    simp only [Form.val] at H
    convert H using 1 <;> omega
'''
end+='''  by_cases parity : (t-q-24)%2 = 0
  · have H := verified24 ((t-q-24)/2) (q-(t-q-24)/2) (by omega) (by omega)
    simp only [Form.val] at H
    convert H using 1 <;> omega
  · have H := verified25 ((t-q-25)/2) (q-(t-q-25)/2) (by omega) (by omega)
    simp only [Form.val] at H
    convert H using 1 <;> omega

end NumberCube.Theta
'''
end=end.replace('    convert H using 1 <;> omega','    exact transport H (by omega) (by omega)')
intro+='''private theorem transport {q t q' t' : Int} (h : Realizes q t)
    (hq : q = q') (ht : t = t') : Realizes q' t' := by
  rwa [← hq,← ht]

'''

def labels():
 return intro+''.join(record(t)for t in range(1,26))+end

def positive():
 s="import ThetaCore\n\nnamespace NumberCube.Theta\nopen NumberCube.AffineCover\nset_option maxRecDepth 8192\nset_option maxHeartbeats 18000000\n\ndef goodCore (p : Form) : Prop := 0 < p.c ∧ 0 ≤ p.a ∧ 0 ≤ p.b\n\ndef goodRow (b : Bool) (p : Run) : Prop :=\n  let c := if b then p.start.b else p.start.a\n  0 ≤ p.start.a ∧ 0 ≤ p.start.b ∧ 0 < p.start.c+c ∧ 0 ≤ p.step+c\n\nprivate theorem core_pos {p : Form} (h : goodCore p) {u v : Int}\n    (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 < p.val u v := by\n  obtain ⟨ha,hb,hc⟩ := h\n  have h1 := Int.mul_nonneg hb hu\n  have h2 := Int.mul_nonneg hc hv\n  unfold Form.val\n  omega\n\nprivate theorem row_pos {p : Run} {b : Bool} (h : goodRow b p) {u v i : Int}\n    (hu : 0 ≤ u) (hv : 0 ≤ v) (hi : 0 ≤ i) (hi' : i < count b u v) :\n    0 < p.start.val u v+p.step*i := by\n  unfold Form.val\n  cases b <;> simp only [goodRow,count,Bool.false_eq_true,if_false,if_true] at h hi'\n  · obtain ⟨ha,hb,hc,hd⟩ := h\n    have A := Int.mul_nonneg ha (show 0 ≤ u-i-1 by omega)\n    have B := Int.mul_nonneg hb hv\n    have D := Int.mul_nonneg hd hi\n    simp only [Int.mul_sub,Int.mul_one,Int.add_mul] at A D\n    omega\n  · obtain ⟨ha,hb,hc,hd⟩ := h\n    have A := Int.mul_nonneg ha hu\n    have B := Int.mul_nonneg hb (show 0 ≤ v-i-1 by omega)\n    have D := Int.mul_nonneg hd hi\n    simp only [Int.mul_sub,Int.mul_one,Int.add_mul] at B D\n    omega\n\ndef positive (d : Seed) : Prop :=\n  (∀ i : Fin 38, goodCore (vertex d i.val)) ∧\n    (∀ j : Fin 6, goodRow false (entry d false j.val) ∧ goodRow true (entry d true j.val))\n\nlocal instance (p : Form) : Decidable (goodCore p) := by unfold goodCore; infer_instance\nlocal instance (b : Bool) (p : Run) : Decidable (goodRow b p) := by unfold goodRow; dsimp; infer_instance\nlocal instance (d : Seed) : Decidable (positive d) := by unfold positive; infer_instance\n\ndef PositiveRealization (q t : Int) : Prop :=\n  ∃ (d : Seed) (u v : Int), 0 ≤ u ∧ 0 ≤ v ∧ u+v = q ∧\n    (∀ j : Nat, j < 38 → 0 < (vertex d j).val u v) ∧\n    (∀ b j i, j < 6 → 0 ≤ i → i < count b u v →\n      0 < (entry d b j).start.val u v + (entry d b j).step*i) ∧\n    ∀ z : Int, t ≤ z → z < t+75+12*q → Hit (system d) u v z\n\nprivate def Strong (f : Form) : Prop :=\n  ∀ u v : Int, 0 ≤ u → 0 ≤ v → PositiveRealization (u+v) (f.val u v)\n\nprivate theorem strong {f : Form} (d : Seed) (steps : List Tile) (hp : positive d)\n    (h : check (system d) (plus f ⟨75,12,12⟩) f steps = true) : Strong f := by\n  intro u v hu hv\n  refine ⟨d,u,v,hu,hv,rfl,?_,?_,?_⟩\n  · intro j hj\n    exact core_pos (hp.1 ⟨j,hj⟩) hu hv\n  · intro b j i hj hi hi'\n    apply row_pos _ hu hv hi hi'\n    cases b\n    · exact (hp.2 ⟨j,hj⟩).1\n    · exact (hp.2 ⟨j,hj⟩).2\n  · intro z lo hi\n    refine sound h lo ?_\n    rw [val_plus]\n    have e : (Form.mk 75 12 12).val u v = 75+12*u+12*v := rfl\n    rw [e]\n    omega\n\n"
 for t in range(1,26):
  x=record(t)
  x=x[x.index('private theorem'):]
  s+=x.replace('verified','pos').replace(' : Law ',' : Strong ').replace('certify seed','strong seed').replace('] ?_','] (by decide +kernel) ?_')
 s+=intro[intro.index('private theorem transport'):].replace('transport','castStrong').replace('Realizes','PositiveRealization')
 s+=end.replace('coverage','positiveCoverage').replace('Realizes','PositiveRealization').replace('verified','pos').replace('transport','castStrong')
 return s

if __name__=="__main__":
 target=P(__file__).resolve().parent/"lean"
 (target/"ThetaLabels.lean").write_text(labels())
 (target/"ThetaPositive.lean").write_text(positive())
