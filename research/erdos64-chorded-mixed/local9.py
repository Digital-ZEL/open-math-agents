"""Check all local chord patterns, independently of the suffix search."""
from itertools import combinations
def paths(E,s,t):
 g=[{(i+1)%9,(i-1)%9} for i in range(9)]
 for i,j in E:g[i].add(j);g[j].add(i)
 def dfs(i,S):
  if i==t:yield len(S)
  else:
   for j in g[i]-S:yield from dfs(j,S|{j})
 return set(dfs(s,{s}))

