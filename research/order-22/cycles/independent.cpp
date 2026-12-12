// Independent finite audit. No symmetry quotient on either side.
// Generate the components of both sides by integer partitions. For each pair
// of A vertices, consult the actual cost with every nine-subset of B.
#include <array>
#include <bitset>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std;
using Mask=bitset<12>;
using Pool=bitset<256>;
using Graph=vector<pair<int,int>>;
using List=vector<int>;
Graph A,B;
vector<Mask> choices;
Pool allowed[2][256],initial[7];
int demand[10],sol[10];
bool adjacent[10][10];
long long calls,complete,cheap;
// Test every triple as soon as its last row is assigned. Cache the minimum
// contribution from a retained eight-set by the sorted triple of row IDs.
vector<pair<Mask,int>> eights;
signed char memo[256][256][256];
int minimum8(int a,int b,int c){
    if(a>b)swap(a,b);
    if(b>c)swap(b,c);
    if(a>b)swap(a,b);
    auto &value=memo[a][b][c];
    if(value<0){
        int res=100;
        for(auto [s,e]:eights)
            res=min(res,e+(int)((s&choices[a]).count()+(s&choices[b]).count()+(s&choices[c]).count()));
        value=res;
    }
    return value;
}
void search(int step, Pool *domain, array<int,12> count) {
    ++calls;
    if(step==10){
        ++complete;
        for(int x:count)assert(x==4);
        // Test induced sets containing 3 or 4 members of A directly.
        for(unsigned u=1;u<1024;u++){
            int m=__builtin_popcount(u);
            if(m!=3 && m!=4)continue;
            int internal=0;
            for(auto [x,y]:A)if((u>>x&1)&&(u>>y&1))internal++;
            for(int b=0;b<4096;b++)if(__builtin_popcount(b)==11-m){
                int cost=internal;
                for(auto [x,y]:B)if((b>>x&1)&&(b>>y&1))cost++;
                for(int i=0;i<10;i++)if(u>>i&1)cost+=(choices[sol[i]]&Mask(b)).count();
                if(cost<=9){cheap++;return;}
            }
        }
        cerr<<"unresolved assignment\n";exit(2);
    }
    int i=-1;
    for(int j=0;j<10;j++)if(sol[j]<0&&(i<0||domain[j].count()<domain[i].count()))i=j;
    if(domain[i].none())return;
    for(int r=0;r<(int)choices.size();r++)if(domain[i][r]){
        auto newcounts=count;
        bool ok=true;
        for(int j=0;j<12;j++)if((newcounts[j]+=choices[r][j])>4)ok=false;
        if(!ok)continue;
        Pool sub[10];
        for(int j=0;j<10;j++)if(j!=i && sol[j]<0){
            sub[j]=domain[j]&allowed[adjacent[i][j]][r];
            if(sub[j].none()){ok=false;break;}
        }
        for(int j=0;ok&&j<10;j++)if(sol[j]>=0)
            for(int k=0;k<j;k++)if(sol[k]>=0 &&
                minimum8(r,sol[j],sol[k])+adjacent[i][j]+adjacent[i][k]+adjacent[j][k]<10){
                ok=false;break;
            }
        if(ok){sol[i]=r;search(step+1,sub,newcounts);sol[i]=-1;}
    }
}
vector<List> partitions(int n,int minval=1){
    if(!n)return {List()};
    vector<List> out;
    for(int v=minval;v<=n;v++)for(auto rest:partitions(n-v,v)){
        rest.push_back(v);out.push_back(rest);
    }
    return out;
}
Graph graph(List paths,List rings){
    Graph g;int start=0;
    for(auto parts:{paths,rings}){
        for(int t:parts){
            for(int j=1;j<t;j++)g.emplace_back(start+j-1,start+j);
            start+=t;
        }
    }
    for(auto it=rings.rbegin();it!=rings.rend();it++){g.emplace_back(start-1,start-*it);start-=*it;}
    return g;
}
void prepare(){
    eights.clear();
    for(auto &p:memo)for(auto &q:p)fill(q,q+256,-1);
    choices.clear();for(auto &p:initial)p.reset();
    vector<pair<Mask,int>> tests;
    for(int v=0;v<4096;v++){
        Mask s(v);int e=0;
        for(auto [x,y]:B)e+=s[x]&&s[y];
        if(s.count()==8)eights.emplace_back(s,e);
        if(s.count()==9)tests.emplace_back(s,e);
        if(s.count()>=4&&s.count()<=6&&!e){initial[s.count()].set(choices.size());choices.push_back(s);}
    }
    assert(tests.size()==220 && eights.size()==495 && choices.size()<=256);
    for(size_t i=0;i<choices.size();i++){
        allowed[0][i].reset();allowed[1][i].reset();
        for(size_t j=0;j<choices.size();j++){
            int best=100;
            for(auto [s,c]:tests)best=min(best,c+(int)(s&choices[i]).count()+(int)(s&choices[j]).count());
            allowed[0][i][j]=best>=10;
            allowed[1][i][j]=(choices[i]&choices[j]).none()&&best>=9;
        }
    }
}
int main(){
    int templates=0;
    for(auto rings:partitions(12,4)){
        B=graph({},rings);prepare();
        for(int p=4;p<=10;p++)for(auto paths:partitions(p))if(paths.size()==4)
        for(auto extra:partitions(10-p,4)){
            A=graph(paths,extra);assert(A.size()==6&&B.size()==12);
            for(int i=0;i<10;i++){sol[i]=-1;demand[i]=6;for(int j=0;j<10;j++)adjacent[i][j]=false;}
            for(auto [u,v]:A){adjacent[u][v]=adjacent[v][u]=true;--demand[u];--demand[v];}
            Pool initialDomain[10];
            for(int i=0;i<10;i++)initialDomain[i]=initial[demand[i]];
            calls=complete=cheap=0;
            search(0,initialDomain,{});
            for(int t:rings)cout<<t<<".";
            cout<<","<<(10-p)<<",";for(int t:paths)cout<<t;
            cout<<","<<calls<<","<<complete<<","<<cheap<<endl;
            templates++;
        }
    }
    assert(templates==65);
}
