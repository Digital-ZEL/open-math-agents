"""Deterministic differential benchmark. No solver or network dependency."""
import random
from itertools import product
import affine_identity as ai
from endpoint_check import endpoint_check
from test_affine_identity import row,split,brute


def need(ok):
    if not ok:
        raise ValueError("benchmark disagreement")


def run():
    rng = random.Random(8810005)
    solved = [0,0]
    count = 0
    for k in range(4):
        for _ in range(200):
            left,right = [],[]
            for j in range(1+rng.randrange(4)):
                a = [rng.randint(-8,8) for _ in range(k+1)]
                n = [rng.randint(1,4)]+[rng.randint(0,3) for _ in range(k)]
                whole,parts = split(row(a,n,rng.choice([-7,-3,-1,1,4,9]),1+rng.randrange(3)),
                                    rng.randint(2,6))
                left.append(whole)
                right.extend(parts)
            for corrupt in (False,True):
                if corrupt:
                    rng.choice(right)["first"][rng.randrange(k+1)] += rng.choice([1,2,-3])
                result = ai.affine_identity(k,left,right)
                need(result["equal"]!=corrupt and ai.verify(k,left,right,result))
                need(endpoint_check(k,left,right)["equal"]==result["equal"])
                solved[int(corrupt)] += 1
                bad = False
                for values in product(range(3),repeat=k):
                    need((brute(left,values)==brute(right,values)) or corrupt)
                    bad |= brute(left,values)!=brute(right,values)
                    count += 1
                need(bad==corrupt)
    print("Identities, counterexamples, brute comparisons",*solved,count)
    k = 0
    for a,b,d,e in product(range(-7,8),range(-6,7),range(1,12),range(1,10)):
        X,Y = (a,a+13*d,d,1),(b,b+12*e,e,1)
        v = ai._intersection(X,Y)
        got = set() if not v else set(range(v[0],v[1]+1,v[2]))
        need(got==set(range(a,a+14*d,d))&set(range(b,b+13*e,e)))
        k += 1
    print("Finite intersection comparisons",k)


if __name__=="__main__":
    run()
