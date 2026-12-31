"""Finite model checks for choosing disjoint legs and adjusting a target."""
from itertools import product

def simple_cycle(legs):
    return (sum(len(p)-1 for p in legs)>=3 and
            all(p[-1]==legs[(i+1)%len(legs)][0] for i,p in enumerate(legs)) and
            len(set(x for p in legs for x in p[:-1]))==sum(len(p)-1 for p in legs))

def copy_tests():
    # Two copies can invent a four-cycle, even with no star traversals.
    assert simple_cycle([[0,'x',1],[1,'y',0]])
    assert not simple_cycle([[0,'x',1],[1,'x',0]])
    # A shared star centre likewise prevents a simple realization.
    assert not simple_cycle([[0,'a','s','b',1],[1,'c','s','d',0]])
    # Compare repeated lifting using distinct real supports.
    cases=0
    for t in range(2,8):
        for kinds in product(range(3),repeat=t):
            used=set()
            legs=[]
            # kind 0 avoids poles, 1 stays in one piece touching one pole,
            # 2 uses two distinct slots at one star.
            for kind in (2,1,0):
                for i,typ in enumerate(kinds):
                    if typ!=kind:continue
                    for z in range(10*t):
                        ends={z,z+1,z+2} if kind==2 else {z,z+1}
                        if ends.isdisjoint(used):break
                    else:raise AssertionError('no disjoint support')
                    used.update(ends)
                    mid=[('edge',z)]
                    if kind:mid.append(('pole',z))
                    if kind==2:mid.append(('other',z))
                    legs.append((i,[i]+mid+[(i+1)%t]))
            paths=[p for _,p in sorted(legs)]
            assert simple_cycle(paths)
            assert sum(len(p)-1 for p in paths)==sum(2+k for k in kinds)
            cases+=1
    print('simple lifted cycles',cases)

def test_parity():
    count=0
    for g in [3,12,48,96,160]:
        for t in range(1,6):
            for shifts in product(range(-2,3),repeat=t):
                delta=g*sum(shifts)
                adjusted=delta+g*(sum(shifts)%2)
                assert adjusted%(2*g)==0
                count+=1
    print('one-switch corrections',count)

def test_floor():
    count=0
    for h in range(1,21):
        p=2**18
        for f in [0,1,1000*h+1,1001*h]:
            m=(p-f)//2-20*h
            for dx,dy,z in product((0,7*h),(0,7*h),(-h,8*h)):
                gap=p-(f+2*m+dx+dy+z)
                assert 18*h<=gap<=41*h+1
                count+=1
    # A fixed leg can overshoot the target if it is omitted from planning.
    assert p-(1000*h+2*(p//2-20*h))<0
    print('threshold endpoints',count)

copy_tests()
test_parity()
test_floor()
