// Independent enumeration: allocate each of eight vertices to labeled slots,
// quotienting only slots that have identical contents before the allocation.
// Use all ordered capacity vectors, even when swapping x and y gives a duplicate.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using namespace std;
#ifdef NDEBUG
#error Enable assertions
#endif
using Eight=array<int,8>;
using Six=array<int,6>;
int bits(int x){return __builtin_popcount(x);}
struct Totals{long long states=0,products=0,fills=0,passed=0;};
struct Verify{
 Eight D,aa,bb;
 int deg[8],need[256],peak;
 Totals& out;
 Verify(Eight g,Totals& t):D(g),out(t){}
 vector<Six> enumerate(const Eight& freq,const Eight& other){
    vector<Six> ret;
    Six block{},minimum{};
    auto go=[&](auto&& self,int k)->void{
        if(k==8){
            for(int j=0;j<6;j++)if(bits(block[j])<minimum[j])return;
            for(int p:block){
                int w=bits(p);
                for(int i=0;i<8;i++)if(p>>i&1)w+=deg[i];
                if(w>14)return;
            }
            ret.push_back(block);return;
        }
        int can=0,equal=0;
        for(int j=0;j<6;j++){
            if((block[j]&D[k])==0)can|=1<<j;
            if(j>0 && block[j]==block[j-1])equal|=1<<j;
        }
        if(freq[k]==0){self(self,k+1);return;}
        for(int set=can;set>0;set=(set-1)&can){
            if(bits(set)!=freq[k])continue;
            // Within an equal group use an initial segment, respecting transitivity.
            if(set & equal & ~(set<<1))continue;
            Six save=minimum;
            for(int j=0;j<6;j++)if((set>>j)&1){
                block[j]|=1<<k; minimum[j]=max(minimum[j],other[k]);
            }
            self(self,k+1);
            minimum=save;for(int& u:block)u&=~(1<<k);
        }
    };
    go(go,0);
    return ret;
 }
 void stitch(const Six& l,const Six& r){
    // Assign actual edges by columns. Rows that share a neighbor cannot be joined.
    int available[6]={},remaining[6]={},cross[6]={},back[6]={};
    for(int j=0;j<6;j++){
        for(int i=0;i<6;i++)if(!(l[i]&r[j]))available[j]|=1<<i;
        if(bits(available[j])+bits(r[j])<6)return;
        remaining[j]=6-bits(l[j]);
    }
    int future[7][6]={};
    for(int j=5;j>=0;j--)for(int i=0;i<6;i++)
        future[j][i]=future[j+1][i]+((available[j]>>i)&1);
    auto link=[&](auto&& self,int j)->void{
        for(int i=0;i<6;i++)if(remaining[i]>future[j][i])return;
        if(j==6){audit(l,r,cross,back);return;}
        int can=available[j];
        for(int i=0;i<6;i++)if(!remaining[i])can&=~(1<<i);
        for(int c=can;;c=(c-1)&can){
            if(bits(c)+bits(r[j])==6){
                back[j]=c;
                for(int i=0;i<6;i++)if(c>>i&1){--remaining[i];cross[i]|=1<<j;}
                self(self,j+1);
                for(int i=0;i<6;i++)if(c>>i&1){++remaining[i];cross[i]^=1<<j;}
            }
            if(!c)break;
        }
    };
    link(link,0);
 }
 void audit(const Six& l,const Six& r,const int* cross,const int* back){
    out.fills++;
    int g[22]={};
    g[20]=(1<<21)|(63<<8);
    g[21]=(1<<20)|(63<<14);
    for(int i=0;i<6;i++){
        g[8+i]=(1<<20)|l[i]|(cross[i]<<14);
        g[14+i]=(1<<21)|r[i]|(back[i]<<8);
    }
    for(int j=0;j<8;j++){
        g[j]=D[j];
        for(int i=8;i<20;i++)if(g[i]>>j&1)g[j]|=1<<i;
    }
    for(int u=0;u<22;u++){
        assert(bits(g[u])==7);

        for(int v=0;v<22;v++)if(g[u]>>v&1){
            assert((g[v]>>u&1)&&!(g[u]&g[v]));

        }

    }

    // Search all edges for a direct cut with at least 61 crossings.
    for(int u=0;u<22;u++)for(int v=u+1;v<22;v++)if(g[u]>>v&1){
        int side=(g[u]|g[v])&~((1<<u)|(1<<v)),cost=0;
        for(int j=0;j<22;j++)if(side>>j&1)cost+=bits(g[j]&~side);
        // cut size = 68 - 2*residual
        if(cost>=61 || cost<68-2*peak)return;
    }
    out.passed++;
    // If the edge cuts are inconclusive, fix vertex zero on the left.
    // Minimize loss over its seven independent neighbors after each
    // coloring of the fourteen vertices outside the closed neighborhood.
    int freeBits=4194303-1-g[0];
    for(int s=0;;s=(s-freeBits)&freeBits){
        int same=0;
        for(int j=0;j<22;j++){
            if(g[0]>>j&1){
                int r=bits(g[j]&s);
                same+=2*min(r,7-r);
            } else {
                int equal=(s>>j&1)?s:~s;
                same+=bits(g[j]&freeBits&equal);
            }
        }
        if(same<=32)return;
        if(s==freeBits)break;
    }
    cerr<<"No witness:";for(int j:g)cerr<<" "<<j;cerr<<endl;abort();
 }
 void distribute(int i,int left){
    if(i<8){
        for(int v=0;v<=7-deg[i] && v<=left;v++){
            aa[i]=v;bb[i]=7-deg[i]-v;
            if(aa[i]>6||bb[i]>6)continue;
            bool ok=true;
            for(int j=0;j<i;j++)if(D[i]>>j&1)
                if(aa[i]+aa[j]>6 || bb[i]+bb[j]>6)ok=false;
            if(ok)distribute(i+1,left-v);
        }
        return;
    }
    if(left!=0)return;
    // Direct graph-cut limits for both choices of a fixed neighborhood.
    for(int s=1;s<256;s++){
        int l=0,r=0;
        for(int j=0;j<8;j++)if(s>>j&1){l+=2*aa[j];r+=2*bb[j];}
        if(min(l,r)<need[s])return;
    }
    out.states++;
    auto L=enumerate(aa,bb),R=enumerate(bb,aa);
    out.products+=(long long)L.size()*R.size();
    for(const auto& l:L)for(const auto& r:R)stitch(l,r);
 }
 void run(){
    int total=0;
    for(int i=0;i<8;i++){deg[i]=bits(D[i]);total+=7-deg[i];}
    for(int s=1;s<256;s++){
        int twice=0;
        for(int j=0;j<8;j++)if(s>>j&1)twice+=bits(D[j]&s);
        int base=bits(s)*7-twice;
        if(base+12>60)return;
        need[s]=base+49-60;
    }
    peak=28-total/2;
    distribute(0,total/2);
 }
};
int main(int argc,char**argv){
    assert(argc==2);
    int m=atoi(argv[1]),n=0;
    Eight D{};
    Totals t;
    while(cin>>D[0]){
        for(int i=1;i<8;i++)if(!(cin>>D[i]))abort();
        int sum=0;for(auto x:D)sum+=bits(x);
        if(sum==2*m)Verify(D,t).run();
        ++n;
    }
    assert(n==410);
    cout<<m<<" "<<t.states<<" "<<t.products<<" "<<t.fills<<" "<<t.passed<<endl;
}
