"""Kernel certificates at the last start before and first start after each increase."""
from certs20 import core,packet,HERE,json
from functools import lru_cache

@lru_cache(None)
def cases(n):
    assert n in (21,22)
    table=dict(json.loads((HERE/f'side{n}.json').read_text()))
    tail=1311 if n==21 else 1444
    cuts=[t for t in range(1,tail) if len(table[t])!=len(table[t-1])]+[tail]
    assert len(cuts)==(74 if n==21 else 81)
    return table,[t for c in cuts for t in (c-1,c)]

def generate(n,i):
    data,allstarts=cases(n)
    chunk=allstarts[6*(i-1):6*i]
    assert 1<=i and chunk
    name=f'Change{n}Part{i}'
    tail=1311 if n==21 else 1444
    text=core(n,0,12,11).replace('import DenseNine','import DenseNine\nimport SharpFloor').replace(f'Span{n}',name)
    text+=f'''def starts : List ℤ := {chunk}

set_option maxHeartbeats 240000000 in
theorem sharp (a : ℤ) (h : endStart {n} a ∈ starts) :
    IsLeast (fixedSupport {n} a) (correctedFloor {n} a) := by
  refine ⟨?_, fun _ hu => corrected_floor_lower (by decide) hu⟩
  rw [folded {n} a]
  unfold correctedFloor allowance
  simp only [starts, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with { ' | '.join('h'+str(t) for t in chunk) }
'''
    for t in chunk:
        text+=f'  · rw [h{t}]\n'
        if t==tail:
            text+=f'    exact (tail_minimum {n} (by decide) {tail} (by decide)).1\n'
        else:
            text+=packet(n,t,data[t],0,12,11).replace('  · exact','    exact')
    return text+f'end NumberCube.{name}\n'

if __name__=='__main__':
    import sys
    print(generate(*map(int,sys.argv[1:])),end='')
