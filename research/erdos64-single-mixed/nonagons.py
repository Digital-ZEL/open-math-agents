from local9 import paths,combinations
def norm(E):
 return min(tuple(sorted(tuple(sorted(((a*i+b)%9,(a*j+b)%9))) for i,j in E)) for a in [-1,1] for b in range(9))
def valid(E):
 if len(set(sum(E,())))!=2*len(E):return False
 return all(not paths(E[:i],x,y)&{4,8} for i,(x,y) in enumerate(E))
N=sorted(set(norm(E) for n in range(5) for E in combinations([(i,(i+4)%9) for i in range(9)],n) if valid(E)))
def word(c):return ''.join(map(str,sorted(c)))
def free(E):return sorted(set(range(9))-set(sum(E,())))
if __name__=='__main__':
 for E in N:
  print(E)
  for x in free(E):print(x,[word(paths(E,x,y)) for y in free(E) if y!=x])
