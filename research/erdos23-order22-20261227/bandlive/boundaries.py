from pathlib import Path
import json
from census import choices,mask
d=json.loads(Path('moves.json').read_text())
rows={mask(l) for l in Path('selected.out').read_text().splitlines()}
cases={i:[] for i in [17,18,27,28,29]}
for r,(ps,a,b) in d.items():
 for j,p in enumerate(ps):
  for c in choices(p,12):
   n=c.bit_count()
   if n in cases and (c in rows or n<18 or n>27):
    cases[n].append(c)
print({n:len(ms) for n,ms in cases.items()})
assert [len(cases[n]) for n in [17,28,29]]==[1,29,2]
s="""import BandStep
/-! Exact final volume checks on the rejected graphs and on both endpoints. -/
namespace BandControls
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def fits (m : Nat) := RangeTree.room 36 54 8 13 (LiveBranch.unpack m)
"""
for n,ms in cases.items():
 assert ms
 s+=f'def edge{n} : List Nat := {sorted(ms)}\n'
 s+=f'example : edge{n}.all (fun m => fits m == {str(18<=n<=27).lower()}) = true := by decide +kernel\n'
s+='end BandControls\n'
Path('BandControls.lean').write_text(s)
