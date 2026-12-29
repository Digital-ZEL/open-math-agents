"""Compare every public affine template to the actual Lean row definitions."""
import copy
import re
from pathlib import Path
from formulas import TABLE, base
from verify import require


def term(pair):
    u,v = pair
    if u == 0:
        return str(v) if v >= 0 else f'({v})'
    return ('m' if u==1 else f'{u}*m') + (f'{v:+d}' if v else '')


def row(values, moving):
    require(len(values)==6, 'wrong row length')
    suffix = [' + i',' + i',' - 2*i']*2 if moving else ['']*6
    return '⟨'+', '.join(term(x)+s for x,s in zip(values,suffix))+'⟩'


def match(band):
    name = band['name']
    text = (Path(__file__).parent/'lean'/(name+'.lean')).read_text()
    blocks = re.split(r'private def fixed[0-9]+ ',text)[1:]
    require(len(blocks)==len(band['templates'])==band['hi']-band['lo']+1, name)
    for j,(block,(fixed,moving)) in enumerate(zip(blocks,band['templates'])):
        definitions, proof = block.split('private theorem cover',1)
        rows = re.findall('⟨[^⟩]*⟩',definitions)
        require(rows==[row(x,False) for x in fixed]+[row(x,True) for x in moving],
                f'row mismatch in {name} at index {j}')
        a = base(band,len(fixed))+band['lo']+j
        d = base(band,len(fixed)+len(moving))-base(band,len(fixed))
        shift = str(a) if name=='Offset18' else f'({a})'
        require(f'Covers q ({d}*m+{shift}) := by' in proof, f'start mismatch in {name}')
        require(len(fixed)<=band['q'] and (band['q']-len(fixed))%len(moving)==0,
                f'bad seed in {name}')


if __name__ == '__main__':
    for item in TABLE:
        match(item)
        changed = copy.deepcopy(item)
        changed['templates'][0][0][0][0][1] += 1
        try:
            match(changed)
        except ValueError:
            continue
        raise RuntimeError('changed label passed')
    print(len(TABLE),'modules matched,',sum(len(d['templates']) for d in TABLE),
          'templates matched and',len(TABLE),'changed labels rejected')
