from pathlib import Path
import sys
rule=[(1,1),(1,2),(2,1),(3,4),(1,1),(2,3)]
loss=[min(t+1-d-2*(1+d) for t,d in zip((7,9),r)) for r in rule]
assert sum(loss)>=0
need=[3-min(sum((loss+loss)[j:j+k]) for k in range(7)) for j in range(6)]
assert need==[3,5,7,7,3,4]
def costs(t,d):return {1+d,t+1-d}
def add(s,t):return frozenset(i+j for i in s for j in t)
def literal(states):
 return '['+', '.join('⟨%s,%s,%s⟩'%(sum(1<<x for x in s),i,h) for s,i,h in states)+']'
states=[(frozenset([0]),i,0) for i in range(6)]
# Initial state for a closing already included with the first exceptional turn.
for a in (7,9):
 for u in [1,*range(3,a)]:
  s=add(costs(a,u),costs(9,4)) | add(costs(a,abs(u-2)),costs(9,1))
  states.append((s,0,2))
start=literal(states)
out=Path('base.lean').read_text()
for n in range(15):
 rows=[];nxt=[]
 for s,i,h in states:
  row=[]
  j=(i+1)%6
  for x in [costs(t,d) for t,d in zip((7,9),rule[i])]+([{2,5,6,9}] if i==5 and n>0 else []):
   v=add(s,x)
   mode=1 if len(x)==4 and h==0 else h
   m=next((k for k in sorted(v) if k>=3 and set(range(k,2*k+need[j]+1))<=v),0)
   if not m:
    if mode==2:assert (n==0 and sum(1<<x for x in v) in [35403840,20872320,142407744,17723520,70807680]) or (n==1 and sum(1<<x for x in v) in [2078208000,1943957504]) or (n==2 and sum(1<<x for x in v)==2323574034432) or v&{4,8,16,32,64,128,256}
    if mode!=2 and n>=(1 if mode else 5):
     for u in (7,9):
      for e in range(1,u//2+1):
       assert (n==1 and sum(1<<x for x in v)==313744 and (u,e)==(7,2)) or add(v,costs(u,e))&{4,8,16,32,64,128,256}
    if (v,j,mode) not in nxt:nxt.append((v,j,mode))
   row.append(m)
  rows.append(row)
 out+=f'def l{n} : List State := {literal(states)}\ndef w{n} : List (List Nat) := {rows}\n'
 states=nxt
 print(n+1,len(states))
assert not states
out+='def l15 : List State := []\ndef verify : Bool :=\n  '+' &&\n  '.join(f'layer {i+1} l{i} w{i} l{i+1}' for i in range(15))+'\n'
out+=f'''set_option maxRecDepth 32000
set_option maxHeartbeats 100000000
theorem certificate : l0 = {start} ∧ verify = true ∧ l15 = [] := by
  decide +kernel
end Triangle
#print axioms Triangle.certificate
'''
if '--write' in sys.argv:Path('Triangle.lean').write_text(out)
else:assert Path('Triangle.lean').read_text()==out
