// Fixed bag proof. A key is an exact ordered graph with live flags.
// Refinement is only a heuristic for choosing an order.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
U adj[40];
U bit(int i){return U(1)<<i;}
uint64_t calls;
int peak;
unordered_set<string> seen;

bool path(int x,int y,U visited,int length){
    if(length==1)return adj[x]&bit(y);
    U m=adj[x]&~(visited|bit(y));
    if(length==2)return adj[y]&m;
    while(m){
        int z=__builtin_ctzll(m);
        m&=m-1;
        if(path(z,y,visited|bit(z),length-1))return true;
    }
    return false;
}

string key(int n,U bag){
    vector<int> perm(n),c(n),d(n);
    iota(perm.begin(),perm.end(),0);
    for(int i=0;i<n;i++)c[i]=!!(bag&bit(i));
    int classes=2;
    for(;;){
        vector<vector<int>> sig(n);
        for(int i=0;i<n;i++){
            sig[i]={c[i]};
            U a=adj[i];
            while(a){
                int y=__builtin_ctzll(a);
                a&=a-1;
                sig[i].push_back(c[y]);
            }
            sort(sig[i].begin()+1,sig[i].end());
        }
        sort(perm.begin(),perm.end(),[&](int i,int j){return sig[i]<sig[j];});
        int t=1;
        d[perm[0]]=0;
        for(int i=1;i<n;i++){
            if(sig[perm[i]]!=sig[perm[i-1]])t++;
            d[perm[i]]=t-1;
        }
        c.swap(d);
        if(t==classes||t==n)break;
        classes=t;
    }
    string out(1,char(n));
    for(int i=0;i<n;i++){
        out+=char(!!(bag&bit(perm[i])));
        for(int j=0;j<i;j++)if(adj[perm[i]]&bit(perm[j]))out+=char(j+2);
    }
    return out;
}

void dfs(int n,U bag){
    ++calls;
    if(!seen.insert(key(n,bag)).second)return;
    peak=max(peak,n-6);
    if(n>=37){cerr<<"31st step reached\n";exit(2);}
    U choices=bag;
    bool usedBlank=false;
    while(choices){
        int x=__builtin_ctzll(choices);
        choices&=choices-1;
        if(!adj[x]){
            if(usedBlank)continue;
            usedBlank=true;
        }
        U others=bag^bit(x);
        for(U mask=others;;mask=(mask-1)&others){
            if(__builtin_popcountll(mask|adj[x])>=3){
                U targets=mask,used=0;
                bool ok=true;
                while(targets){
                    int y=__builtin_ctzll(targets);
                    targets&=targets-1;
                    for(int p:{4,8,16})if(p<=n && path(x,y,bit(x),p-1)){ok=false;break;}
                    if(!ok)break;
                    adj[x]|=bit(y);
                    adj[y]|=bit(x);
                    used|=bit(y);
                }
                if(ok){
                    U live=others;
                    while(live && !adj[__builtin_ctzll(live)])live&=live-1;
                    if(!live){cerr<<"completion\n";exit(3);}
                    dfs(n+1,others|bit(n));
                }
                adj[x]^=used;
                while(used){
                    int y=__builtin_ctzll(used);
                    used&=used-1;
                    adj[y]^=bit(x);
                }
            }
            if(!mask)break;
        }
    }
}
int main(){
    dfs(6,bit(6)-1);
    cout<<"stored "<<seen.size()<<" visits "<<calls<<" maximum steps "<<peak<<endl;
    return peak!=30;
}
