import json,sys
from pathlib import Path
entries=[]
for p,stem in zip(sys.argv[1:],['LeafLive','BandLeaf','TwelveLeaf'],strict=True):
 data=json.loads(Path(p).read_text())
 for i,(root,(ps,_,_)) in enumerate(data.items()):
  for j,parent in enumerate(ps):
   assert parent%2**55==int(root)
   entries.append(f'({parent}, {stem}{i}x{j}.rows.map Prod.fst)')
assert len(entries)==181
Path('KeyCensus.lean').write_text('''import TwelveRoots
import KeyGroups
/-! Count and separate the keys projected directly from the 181 parent tables. -/
namespace KeyCensus
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups : List KeyGroups.Group := [
  '''+',\n  '.join(entries)+''']
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
theorem verified :
    parents.length = 181 ∧ parents.Nodup ∧ terminals.length = 2404 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    parents.all (fun p => TwelveRoots.roots.contains (p % 2^55)) = true ∧
    TwelveRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  have unique : parents.Nodup := by decide +kernel
  have ok : groups.all KeyGroups.fits = true := by decide +kernel
  exact ⟨by decide +kernel, unique, by decide +kernel, KeyGroups.distinct groups unique ok,
    ok, by decide +kernel, by decide +kernel⟩
end KeyCensus
''')
