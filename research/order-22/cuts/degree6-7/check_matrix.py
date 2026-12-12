from degree3 import masks,test
from itertools import product
from collections import Counter
# Generate every row of allowed size directly. Avoid generating the two
# off-diagonal blocks separately. Use bit counts on transposed columns.
def rows():
    lower=[x for x in range(64) if 2<=x.bit_count()<=4]
    upper=[x for x in lower if not x&7]
    def groups(opts):
        by={i:[] for i in range(3)}
        for seq in product(opts,repeat=3):
            k=sum(v.bit_count()!=3 for v in seq)
            if k<=2:by[k].append((seq,sum(v<<(6*j) for j,v in enumerate(seq))))
        return by
    bottom=groups(lower)
    for miss,group in groups(upper).items():
        for top,t in group:
            for h in range(3-miss):
                for low,l in bottom[h]:
                    value=t+(l<<18)
                    e=0
                    for col in range(6):
                        d=(value&(0x41041041<<col)).bit_count()
                        if d<2 or d>4:break
                        e+=int(d!=3)
                        if e>2:break
                    else:yield top+low
if __name__=='__main__':
    original=set(masks()); independent=set(rows())
    assert original==independent
    report=Counter(test(a)[0] for a in independent)
    print('Independent matrix enumeration',len(original),sorted(report.items()))
    assert max(report)<=17
