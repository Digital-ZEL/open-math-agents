// Independent reproduction of two-terminal obstruction search.
// Distinct from fragments.cpp: branch by smallest domain (short cycle filter),
// generate all endpoints of simple paths from each pivot before adding edges,
// and test the full terminal distance set by bit collisions.
#include <array>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <cstdlib>
#include <algorithm>
using namespace std;
using Set=uint32_t;
constexpr Set singleton(int v){return Set(1)<<v;}
constexpr Set below(int v){return singleton(v)-1;}
int cnt(Set x){return __builtin_popcount(x);}
int pop(Set &x){int i=__builtin_ctz(x);x&=x-1;return i;}
int limit;
Set ed[30];
uint64_t calls;
Set badEnds(int v, Set visited,int depth,int maxd) {
    Set result=(depth==3 || depth==7 || depth==15)?singleton(v):0;
    if(depth<maxd) {
        Set rem=ed[v]&~visited;
        while(rem){
            int j=pop(rem);
            result |=badEnds(j,visited|singleton(j),depth+1,maxd);
        }
    }
    return result;
}
Set distances(int v,Set visited) {
    if(v==0)return singleton(cnt(visited)-1);
    Set out=0, rem=ed[v]&~visited;
    while(rem){
        int j=pop(rem);
        out|=distances(j,visited|singleton(j));
    }
    return out;
}
bool blocked(){
    if(!ed[0]||!ed[1])return false;
    Set ds=distances(1,singleton(1));
    // Two copies of the same path length are allowed.
    if(ds&(singleton(2)|singleton(4)|singleton(8)|singleton(16)))return true;
    Set small=ds&below(16);
    while(small){
        int d=pop(small);
        for(int p:{8,16,32})if(p>d && p-d<limit && (ds&singleton(p-d)))return true;
    }
    return false;
}
void dfs(int n);
void complete(int n,int v,int need,Set choices){
    if(need==0){if(!blocked())dfs(n);return;}
    if(cnt(choices)+limit-n<need)return;
    // Different pre-existing neighbours in increasing ID order, then any fresh ones.
    while(choices){
        int j=pop(choices);
        ed[j]|=singleton(v);
        ed[v]|=singleton(j);
        // Within one batch a second new edge must not close a short cycle
        // using one of the earlier new edges.
        Set next=choices;
        if(need>1 && next)next &= ~badEnds(v,singleton(v),0,n>=16?15:n>=8?7:3);
        complete(n,v,need-1,next);
        ed[j]^=singleton(v);
        ed[v]^=singleton(j);
    }
    if(n+need<=limit){
        Set fresh=below(n+need)^below(n);
        ed[v] |=fresh;
        for(int j=n;j<n+need;++j)ed[j]=singleton(v);
        dfs(n+need);
        ed[v]^=fresh;
        for(int j=n;j<n+need;++j)ed[j]=0;
    }
}
void dfs(int n){
    ++calls;
    if(blocked())return;
    int v=-1,score=100000000;
    for(int i=2;i<n;++i)if(cnt(ed[i])<3){
        Set opts=below(n)&~(ed[i]|singleton(i));
        opts &=~badEnds(i,singleton(i),0,3);
        int slack=cnt(opts)+limit-n-(3-cnt(ed[i]));
        if(slack<0)return;
        int cost=100*slack+i;
        if(cost<score){score=cost;v=i;}
    }
    if(v<0){cerr<<"counterexample found\n";exit(2);}
    Set choices=below(n)&~(ed[v]|singleton(v));
    choices &=~badEnds(v,singleton(v),0,n>=16?15:n>=8?7:3);
    complete(n,v,3-cnt(ed[v]),choices);
}
int main(int argc,char**argv){
    if(argc>2)return 1;
    limit=argc==2 ? atoi(argv[1]) : 23;
    if(limit<3 || limit>23)return 1;
    dfs(3);
    cout<<"audit cap "<<limit<<" no candidates, calls "<<calls<<endl;
}
