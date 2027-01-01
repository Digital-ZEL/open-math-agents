// Build all prefixes by forward neighbourhood. No isolated placeholders.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Bits=uint64_t;
constexpr int CAP=40;
Bits bit(int v){return Bits(1)<<v;}
int take(Bits& a){int i=__builtin_ctzll(a);a&=a-1;return i;}
struct Graph {
    array<Bits,CAP> adj{};
    Bits active=0;
    int n=0;
    // Use sorted colour signatures only to choose an order.
    // The key itself includes all edges and the boundary.
    string code() const {
        vector<pair<uint64_t,int>> order;
        vector<uint64_t> c(n);
        for(int i=0;i<n;i++)c[i]=2*__builtin_popcountll(adj[i])+!!(active&bit(i));
        for(int t=0;t<6;t++){
            vector<uint64_t> d(n);
            for(int i=0;i<n;i++){
                Bits a=adj[i];
                d[i]=c[i]*1000003;
                while(a){
                    uint64_t h=c[take(a)];
                    d[i]+=h*h+31*h+7;
                }
            }
            c.swap(d);
        }
        for(int i=0;i<n;i++)order.emplace_back(c[i],i);
        sort(order.begin(),order.end());
        string key(1,char(n));
        for(int i=0;i<n;i++){
            int v=order[i].second;
            key+=char(!!(active&bit(v)));
            for(int j=i+1;j<n;j++)if(adj[v]&bit(order[j].second))key+=char(2+j);
        }
        return key;
    }
    // A new cycle must contain x. Search from its neighbours, ignoring x.
    bool closes(int v,int length,Bits visited,Bits targets) const{
        if((length==2||length==6||length==14)&&(targets&bit(v)))return true;
        if(length==14)return false;
        Bits a=adj[v]&~visited;
        while(a){
            int w=take(a);
            if(closes(w,length+1,visited|bit(w),targets))return true;
        }
        return false;
    }
    bool forbidden(int x) const{
        Bits a=adj[x];
        while(a){
            int i=take(a);
            if(a && closes(i,0,bit(i)|bit(x),a))return true;
        }
        return false;
    }
};
int main(){
    unordered_map<string,Graph> layer,next;
    layer[""]=Graph{};
    uint64_t visits=0;
    for(int depth=0;!layer.empty();depth++){
        cout<<depth<<" "<<layer.size()<<endl;
        if(depth>30)return 2;
        for(auto const &it:layer){
            Graph const &g=it.second;
            // Process an existing live vertex or one never seen.
            Bits choices=g.active|bit(g.n);
            while(choices){
                int v=take(choices);
                Bits left=g.active&~bit(v);
                int room=5-__builtin_popcountll(left);
                for(Bits subset=left;;subset=(subset-1)&left){
                    for(int fresh=0;fresh<=room;fresh++){
                        if(__builtin_popcountll(g.adj[v])+__builtin_popcountll(subset)+fresh<3)continue;
                        ++visits;
                        Graph h=g;
                        if(v==h.n)++h.n;
                        h.active=left;
                        Bits add=subset;
                        for(int j=0;j<fresh;j++){
                            add|=bit(h.n);
                            h.active|=bit(h.n++);
                        }
                        h.adj[v]|=add;
                        while(add)h.adj[take(add)]|=bit(v);
                        if(h.forbidden(v))continue;
                        if(!h.active){cerr<<"completed graph"<<endl;return 3;}
                        next.emplace(h.code(),h);
                    }
                    if(!subset)break;
                }
            }
        }
        layer.clear();layer.swap(next);
    }
    cout<<"no completion or 31st step, attempts "<<visits<<endl;
}
