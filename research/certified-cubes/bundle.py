"""Create a single Lean source file for a Mathlib checkout, without local imports."""
from pathlib import Path
import sys
root=Path(__file__).resolve().parent

def combine():
    modules=(root/'modules.txt').read_text().split()
    imports=[]
    blocks=[]
    seen=set()
    for name in modules:
        if name in {'Neg','Regression'}:continue
        body=[]
        for line in (root/(name+'.lean')).read_text().splitlines():
            if line.startswith('import '):
                mod=line.split()[1]
                if mod.startswith('Mathlib.'):
                    if line not in imports:imports.append(line)
                elif mod not in seen:raise ValueError('Check dependency order: '+mod)
            else:body.append(line)
        seen.add(name)
        blocks.append('/- Source module '+name+' -/\n'+'\n'.join(body).strip()+'\n')
    return '\n'.join(imports)+"""

/- Minimum support for number cubes of every order.
   Lean 4.33.1, Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.
   Main theorems near the end of the file:
   NumberCube.integer_optimum, NumberCube.minimum, NumberCube.admissible,
   NumberCube.any_start, NumberCube.odd_avoids_zero.
   Large hexadecimal literals encode finite data checked by kernel reduction.
   All imported modules above are Mathlib modules. No external calls are needed.
-/

"""+'\n'.join(blocks)+"""
#check NumberCube.integer_optimum
#check NumberCube.minimum
#check NumberCube.admissible
#check NumberCube.any_start
#print axioms NumberCube.integer_optimum
#print axioms NumberCube.minimum
#print axioms NumberCube.admissible
#print axioms NumberCube.any_start
#print axioms NumberCube.odd_avoids_zero
"""
if __name__=='__main__':
    sys.stdout.write(combine())
