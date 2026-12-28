from mirror import tree
def find(key):
 e=[(1<<x)|(1<<y) for x in range(9) for y in range(x) if key>>(9*x+y)&1]
 ind=[j for j in range(512) if not any(j&t==t for t in e)]
 def margin(s):
    loss=sum((s&t) in (0,t) for t in e)
    return 18-loss-7*max(min((j&s).bit_count(),1+(j&~s).bit_count()) for j in ind)
 m,s=max((margin(s),s) for s in range(512))
 return key,m,s
if __name__=='__main__':
 print([find(k) for k in tree(9,7)])
