"""Read graph6, expand each pivot and its attachments, and exhibit an actual cut."""
from pathlib import Path
from collections import Counter
import sys
if not __debug__:raise RuntimeError('Enable assertions')
def decode(line):
    key,*fields=line.split()
    n=ord(key[0])-63
    A=list(map(int,fields))
    assert n in (13,14) and n+len(A)==21
    raw=''.join(f'{ord(c)-63:06b}' for c in key[1:])
    E=[(i,j) for j in range(n) for i in range(j) if raw[j*(j-1)//2+i]=='1']
    assert 18<=len(E)<=27
    for q,J in enumerate(A,n):
        assert J<1<<n and 3<=J.bit_count()<21-n
        E.extend((i,q) for i in range(n) if J>>i&1)
        E.append((q,21))
    N=[0]*22
    for i,j in E:
        N[i]|=1<<j
        N[j]|=1<<i
    assert all(4<=v.bit_count()<=21-n for v in N)
    assert all(not N[i]&N[j] for i,j in E)
    assert all(N[i]>>j&1 or N[i]&N[j] for j in range(22) for i in range(j))
    return n,E,N
def find(line):
    n,E,N=decode(line)
    for s in range(1,1<<n):
        # Center 21 is outside. Move an attachment to the side giving more crossings.
        mask=s+sum(1<<j for j in range(n,21) if 2*(N[j]&s).bit_count()<N[j].bit_count())
        c=sum((N[i]&~mask).bit_count() for i in range(21) if mask>>i&1)
        if len(E)-c<=17:
            assert sum(((mask>>i)^(mask>>j))&1 for i,j in E)==c
            return mask,len(E)-c
    raise AssertionError(line)
def generate(lines,vals):
    assert len(lines)==len(vals) and len(lines)==len(set(lines))
    result=['''import Mathlib.Algebra.BigOperators.Ring.Finset
/-! Check the number of monochromatic edges in explicit 22-vertex graphs.
The list for vertex j gives exactly its lower-numbered neighbors. -/
namespace TailCuts
def loss (s : Nat) (L : List (Nat × Nat)) : Nat :=
  (L.filter fun e => s.testBit e.1 == s.testBit e.2).length
set_option maxHeartbeats 2000000
'''.replace('The list for vertex j gives exactly its lower-numbered neighbors.', 'Each unordered edge occurs once, smaller vertex first.')]
    leaves=[]
    for i,(line,(s,c)) in enumerate(zip(lines,vals)):
        n,E,N=decode(line)
        assert 0<=s<1<<21 and sum((s>>a&1)==(s>>b&1) for a,b in E)==c and c<=17
        name=f'e{i}'
        el=','.join(f'({u},{v})' for u,v in E)
        result.append(f'def {name} : List (Nat × Nat) := [{el}]')
        claim=f'loss {s} {name} ≤ 17'
        result.append(f'theorem done{i} : {claim} := by decide')
        leaves.append((claim,f'done{i}'))
    def join(items):
        if len(items)==1:return items[0]
        mid=len(items)//2
        l,a=join(items[:mid]);r,b=join(items[mid:])
        return f'({l} ∧ {r})',f'⟨{a}, {b}⟩'
    goal,proof=join(leaves)
    result.append(f'def allCosts : Prop := {goal}\ntheorem verified : allCosts := {proof}\nend TailCuts\n')
    return '\n'.join(result)
if __name__=='__main__':
    lines=Path('families.txt').read_text().splitlines()
    if '--write' in sys.argv:
        from multiprocessing import Pool
        with Pool(3) as p:vals=p.map(find,lines)
        Path('costs.txt').write_text(''.join(f'{s} {c}\n' for s,c in vals))
        Path('TailCuts.lean').write_text(generate(lines,vals))
    else:
        vals=[tuple(map(int,v.split())) for v in Path('costs.txt').read_text().splitlines()]
        assert Path('TailCuts.lean').read_text()==generate(lines,vals)
    print('Explicit cut loss',dict(Counter(c for s,c in vals)))
