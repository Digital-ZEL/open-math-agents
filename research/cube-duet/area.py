from paired import _pair_boxes
from fractions import Fraction as F
def share(L):
    s=0
    for a,b,c,d in _pair_boxes(L):
        x=max(F(a,b),F(1,125));y=min(F(c,d),F(1,25))
        s+=12*y/(1-y)-12*x/(1-x)
    return 1-s/(F(1,2)-F(3,31))
if __name__=='__main__':
    for L in (128,512,1024,2048,4096):
        print(L,len(_pair_boxes(L)),float(share(L)))
