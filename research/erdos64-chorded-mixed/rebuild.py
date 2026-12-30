from verify import *
from pathlib import Path
def mask(v):return sum(1<<i for i in v)
def step(v,s):return {x+y for x in v for y in s}
def run():
 states=[(1,i,0,False) for i in range(3)]
 layers=[]
 for n in range(1,15):
  layer=[];nexts=[]
  for bits,i,k,last in states:
   v=[a for a in range(bits.bit_length()) if bits>>a&1]
   row=[]
   for j,t in enumerate([W[i],a,f]+X+([V,L]+S+[g]+([U] if last or n==1 else []) if k<3 else [])):
    w=step(v,t)
    target=(mask(w),0 if j else (i+1)%3,max(k,3 if j>=6 else 2 if j>=3 else int(j!=0)),t==q or t in X)
    start=next((x for x in sorted(w) if x>=3 and set(range(x,2*x+3))<=w),0)
    if start:row.append(start)
    else:
     if target not in nexts:nexts.append(target)
     row.append(0)
   layer.append(row)
  layers.append((states,layer))
  states=nexts
  print(n,len(states))
 assert not states
 return layers
layers=run()
s=Path("Single.lean").read_text().split("def l0 :")[0]
for i,(states,rows) in enumerate(layers+ [([],[])]):
 s+=f'def l{i} : List State := ['+', '.join(('⟨%s,%s,%s,%s⟩'%t).lower() for t in states)+']\n'
 if rows:s+=f'def w{i} : List (List Nat) := {rows}\n'
s+='def verify : Bool :=\n  '+' &&\n  '.join(f'layer {i+1} l{i} w{i} l{i+1}' for i in range(14))+'\n'
s+='''set_option maxRecDepth 32000
set_option maxHeartbeats 100000000
theorem certificate :
    l0 = [⟨1,0,0,false⟩,⟨1,1,0,false⟩,⟨1,2,0,false⟩] ∧ verify = true ∧ l14 = [] := by
  decide +kernel
end Single
#print axioms Single.certificate
'''
assert Path("Single.lean").read_text()==s
