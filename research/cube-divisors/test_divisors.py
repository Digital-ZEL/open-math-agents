"""Use the accompanying cube-affine generator for dense verification."""
import sys
from pathlib import Path
from divisors import starts
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'cube-affine'))
from formulas import build


def test():
    for n in (2,3,5,13):
        try:
            starts(n)
        except ValueError:
            continue
        raise ValueError('outside domain accepted')
    count = lines = 0
    for k in range(2,501):
        table = starts(2*k)
        square = k*k
        expected = {w for w in range(1,square//4+1,2) if square%w == 0}
        if set(table)!=expected:
            raise ValueError("wrong multipliers")
        if k>32:
            continue
        for w,values in table.items():
            if len(values)!=34:
                raise ValueError("wrong group size")
            for a in values:
                info,cells = build(2*k,a)
                if info['minimum']!=len(cells) or len(cells)!=6*square:
                    raise ValueError("wrong support")
                count += 1
                lines += 12*square
    print('499 multiplier sets,',count,'signed arrays,',lines,'line sums')


if __name__ == '__main__':
    test()
