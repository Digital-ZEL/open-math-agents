#define UNIT
#include "../seven/wide.cpp"
#include <cassert>
int main(){
 // Synthetic states for individual filters. Internal vertices have degree two.
 int tests=0;
 for(int offset:{0,62,86})for(int l=2;l<=34;l++)for(int extra:{1,2}){
    int a=offset,b=a+l;
    State s;
    s.n=b+1;
    s.front=at(a)|at(b);
    for(int i=a;i<b;i++){s.edge[i]|=at(i+1);s.edge[i+1]|=at(i);}
    int v=extra==1?a:s.n;
    bool hit=false;
    auto save=[&](const State& h){
        if((h.edge[v]&at(b))&&(extra==1||(h.edge[v]&at(a))))hit=true;
    };
    Search(s,7).pivot(v,0,1,0,save);
    int len=l+extra;
    assert(hit==(len!=4&&len!=8&&len!=16&&len!=32));
    tests++;
 }
 // Exercise byte labels at the storage bound, including signed-char conversions.
 State s;s.n=N;s.front=at(N)-1;
 for(int i=0;i<N;i++)s.ban[i]=s.front^at(i);
 auto key=s.pack();State t(key);
 assert(t.n==N&&t.front==s.front&&key==t.pack());
 for(int i=0;i<N;i++)assert(t.ban[i]==s.ban[i]&&!t.edge[i]);
 std::cout<<tests<<" path tests and dense ban roundtrip passed\n";
}
