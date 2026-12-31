// Single exempt vertex. Optional worker 0 to 9 partitions the tree.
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

void dfs(int n);
void complete(int n,int v,int need,Set choices){
    if(need==0){dfs(n);return;}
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
int worker;
bool inside=false;
void deeper(int n);
void dfs(int n){
 if(worker<0||inside||n<16){deeper(n);return;}
 unsigned long long h=0;
 for(int i=0;i<n;i++)h=(h^ed[i])*1099511628211ULL;
 h^=h>>32;
 if(h%10!=worker)return;
 inside=true;deeper(n);inside=false;
}
void deeper(int n){
    if(inside||worker<=0)++calls;

    int v=-1,score=100000000;
    for(int i=1;i<n;++i)if(cnt(ed[i])<3){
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
    if(argc>3)return 1;
    limit=argc>=2 ? atoi(argv[1]) : 23;
    if(limit<3 || limit>23)return 1;
    worker=argc==3?atoi(argv[2]):-1;
    if(worker < -1 || worker>9)return 1;
    dfs(2);
    if(worker>=0)cout<<"partition "<<worker<<" ";
    cout<<"single terminal cap "<<limit<<" no candidates, calls "<<calls<<endl;
}
