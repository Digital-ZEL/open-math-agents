"""Produce kernel-checkable crossing counts for the retained graph records."""
from pathlib import Path as P
import json,sys
from graphs import read
if not __debug__:raise RuntimeError('Enable assertions')
def generate():
    s="""import Mathlib.Algebra.BigOperators.Ring.Finset
/-! Zero-based, undirected edges. Each pair occurs once. -/
namespace FinalCuts
def crossings (c : Nat) (E : List (Nat × Nat)) : Nat :=
  (E.filter fun e => c.testBit e.1 != c.testBit e.2).length

set_option maxHeartbeats 4000000
"""
    xs=list(read(P('records.txt').read_text()))
    ys=json.loads(P('cuts.json').read_bytes())
    assert len(xs)==len(ys)==32
    assert sum(bool(pairs) for d,pairs in xs)==3 and xs[1][1]==[[2,12],[3,18],[4,17]]
    names=[]
    for i,((d,missing),y) in enumerate(zip(xs,ys)):
        assert y['inputs']==d and y['workflow']=='triangle-cut'
        r=y['result']
        c=r['colors']
        assert set(c)=={0,1} and len(c)==22
        bad=[e for e in d['edges'] if c[e[0]]==c[e[1]]]
        assert bad==r['monochromatic_edges'] and len(bad)==r['minimum_monochromatic']==16
        assert r['maximum_cut']==61 and r['ordered_loss']==32
        mask=sum(z<<j for j,z in enumerate(c))
        edges=','.join(f'({a},{b})' for a,b in d['edges'])
        name=f'graph{i:02}'
        s+=f'def {name} : List (Nat × Nat) := [{edges}]\n'
        s+=f'theorem {name}_checked : crossings {mask} {name} = 61 := by decide\n'
        names.append((f'crossings {mask} {name} = 61',name+'_checked'))
    def tree(a):
        if len(a)==1:return a[0]
        k=len(a)//2
        l,p=tree(a[:k])
        r,q=tree(a[k:])
        return f'({l} ∧ {r})',f'⟨{p}, {q}⟩'
    goal,term=tree(names)
    return s+f'def allCounts : Prop := {goal}\ntheorem verified : allCounts := {term}\nend FinalCuts\n'
if __name__=='__main__':
    f=P('FinalCuts.lean')
    if '--write' in sys.argv:f.write_text(generate())
    else:assert f.read_text()==generate()
