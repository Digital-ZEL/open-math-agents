"""Create a single Mathlib-only Lean source from the two proof packages."""
from pathlib import Path
import sys
root = Path(__file__).resolve().parent
base = root.parent / 'certified-cubes'
modules = 'Overlap Saturation Ramp Threshold TwoShape NoCycle TwoWitness Prescribed'.split()
theorems = 'overlap_start Free.shortfall endpoint_limits two_shape no_cycle_three two_witness two_minimum'.split()

def combine():
    body=(base/'MinimalNumberCubes.lean').read_text().split('#check NumberCube.integer_optimum')[0]
    out=[body.rstrip(),'''/- Prescribed starts. Main result: NumberCube.two_minimum.
The preceding proof supplies the free-start construction and incidence bound. -/''']
    seen={'Shifts'}
    for name in modules:
        part=['/- Source module '+name+' -/']
        for line in (root/(name+'.lean')).read_text().splitlines():
            if line.startswith('import '):
                if line.split()[1] not in seen:
                    raise ValueError('Unknown import '+line)
            else:
                part.append(line)
        out.append('\n'.join(part).rstrip())
        seen.add(name)
    out.extend('#check NumberCube.'+t+'\n#print axioms NumberCube.'+t for t in theorems)
    return '\n\n'.join(out)+'\n'

if __name__=='__main__':
    sys.stdout.write(combine())
