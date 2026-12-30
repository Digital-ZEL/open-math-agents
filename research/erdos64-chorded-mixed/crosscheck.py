import escape
from ctypes import CDLL,c_int
cpp=CDLL('./mixed.so').cycle
def cpp_cycle(edges):
    flat=[x+2*(x//7) for e in sorted(edges) for x in e]
    return cpp(0,len(edges),(c_int*len(flat))(*flat))
for check in (escape.cycle,cpp_cycle):
    assert not check({(0,7),(1,10)})
    assert check({(0,7),(1,8)})
    escape.cycle=check
    escape.counts.clear()
    escape.run()
    assert escape.counts=={'unions':1128,'directly safe':248,'joint tests':28}
