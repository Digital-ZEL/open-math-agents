"""Build UniformStarts.lean using the predecessor file plus the new modules."""
from pathlib import Path
import sys
root=Path(__file__).resolve().parent
base=root.parent/'certified-cubes'
fixed=root.parent/'fixed-start'
old='Overlap Saturation Ramp Threshold TwoShape NoCycle TwoWitness Prescribed BoundariesFixed'.split()
modules=('Shape3Check Shape3 Formula3 ThreeFixed Latin3 FourMiddle FiveSmall BandCost Weighted '
         'WeightedBound AffineShift FarStarts Tile Piece EmbedTile IdemLatin JoiningTiles FrameMap Holes '
         'FrameAll AllStarts FourOuter FiveOuter SmallBands BoundaryCases SubLatin SharpCore Outside LastThird').split()
tests=['TestBands','IdemLatinCheck','SubLatinCheck']
theorems=('three_minimum four_iff five_small latin_thirds deficit_limit latin_four latin_five '
          'four_table five_table four_from_endpoints five_from_endpoints '
          'uniform_construction tail_minimum last_third minimax').split()

def combine():
    body=(fixed/'FixedStart.lean').read_text().split('#check NumberCube.overlap_start')[0]
    out=['import Mathlib.Tactic.Linarith',body.rstrip(),'''/- Prescribed intervals at every order. The main unconditional results are
NumberCube.uniform_construction, NumberCube.tail_minimum and NumberCube.minimax.
The last four finite exclusions for the small-order refinements are separate
from this file. Read the hypotheses of the two *_from_endpoints theorems. -/''']
    seen={'Distinct','Masks','Prescribed','Mathlib.Tactic.Linarith'}
    for name in modules:
        part=['/- Source module '+name+' -/']
        for line in (root/(name+'.lean')).read_text().splitlines():
            if line.startswith('import '):
                if line.split()[1] not in seen:raise ValueError(line)
            else:part.append(line)
        out.append('\n'.join(part).rstrip())
        seen.add(name)
    out.extend('#check NumberCube.'+t+'\n#print axioms NumberCube.'+t for t in theorems)
    return '\n\n'.join(out)+'\n'

if __name__=='__main__':sys.stdout.write(combine())
