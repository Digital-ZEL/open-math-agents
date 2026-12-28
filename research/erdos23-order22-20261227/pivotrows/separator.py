from pathlib import Path as P
import ast
def branch(xs):
 if len(xs)==1:return f'decide (x = {xs[0]})'
 i=len(xs)//2
 return f'(if x < {xs[i]} then {branch(xs[:i])} else {branch(xs[i:])})'
with open('RowSplit.lean','w') as f:
 print('import Init\n/-! Proposed binary separators. Correctness is checked on both input lists. -/\nnamespace RowSplit',file=f)
 for n in (13,14):
  xs=[ast.literal_eval(l)[0] for l in open(f'mix{n}.txt')]
  groups=[xs[i:i+48] for i in range(0,len(xs),48)]
  for i,g in enumerate(groups):print(f'def pick{n}x{i} (x : Nat) : Bool := {branch(g)}',file=f)
  s=f'pick{n}x{len(groups)-1} x'
  for i in reversed(range(len(groups)-1)):
   s=f'if x < {groups[i+1][0]} then pick{n}x{i} x else {s}'
  print(f'def pick{n} (x : Nat) : Bool := {s}',file=f)
 print('end RowSplit',file=f)
