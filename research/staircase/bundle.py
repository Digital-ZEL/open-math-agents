"""Rebuild the extension of the single-file UniformStarts module."""
from pathlib import Path
ROOT=Path(__file__).resolve().parent
def bundle():
    lines=['import UniformStarts','import Mathlib.Tactic.IntervalCases','']
    for name in ['Staircase','CycleLabels','SixTail']:
        lines.append('/- Module '+name+' -/')
        lines.extend(l for l in (ROOT/(name+'.lean')).read_text().splitlines() if not l.startswith('import '))
    for name in ['staircase_lower','staircase_exact','Cycles.joint','six_tail']:
        lines.append('#check NumberCube.'+name)
        lines.append('#print axioms NumberCube.'+name)
    return '\n'.join(lines)+'\n'
if __name__=='__main__':print(bundle(),end='')
