from verify import *
def homs():
    x=[]
    def rec(i):
        if i==13:
            yield tuple(x)
            return
        for v in V:
            if all((j,i) not in E or tuple(sorted((x[j],v))) in E for j in range(i)):
                x.append(v)
                yield from rec(i+1)
                x.pop()
    return list(rec(0))
