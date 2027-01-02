// Cubic specialization with forbidden live pairs and an unseen-neighbour exchange.
// Build with g++ -std=c++20 -O3 -fopenmp cubic.cpp -o cubic
#include <algorithm>
#include <fstream>
#include <cstdio>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <mutex>
#include <string>
#include <unordered_set>
#include <vector>
#include <omp.h>

using Bits = __uint128_t;
constexpr int N = 126;
constexpr Bits at(int v){ return Bits{1}<<v; }
int first(Bits b){ return uint64_t(b)?std::countr_zero(uint64_t(b)):64+std::countr_zero(uint64_t(b>>64)); }
int sizeOf(Bits b){ return std::popcount(uint64_t(b))+std::popcount(uint64_t(b>>64)); }

struct State {
    Bits edge[N]{}, ban[N]{}, front=0;
    int n=0;

    State()=default;
    explicit State(const std::string& code){
        for (unsigned char t:code) {
            if(t<4) {
                if (t) front|=at(n);
                ++n;
            } else if(t>=130){
                ban[t-130]|=at(n-1);
                ban[n-1]|=at(t-130);
            } else {
                edge[t-4]|=at(n-1);
                edge[n-1]|=at(t-4);
            }
        }
    }
    // The label ordering only improves reuse. The entire marked graph is stored.
    std::string pack() const {
        unsigned id[N], inv[N];
        uint64_t hue[N], buf[N];
        for (int i=0;i<n;++i) {
            id[i]=i;
            hue[i]=sizeOf(edge[i])*128+2*sizeOf(ban[i])+status(i);
        }
        for (int r=0;r<7;++r) {
            for(int i=0;i<n;++i) {
                uint64_t h=hue[i]*0x9e3779b97f4a7c15ULL;
                for(Bits m=edge[i];m;m&=m-1) {
                    uint64_t a=hue[first(m)];
                    h+=(a+13)*(a+5);
                }
                for(Bits m=ban[i];m;m&=m-1) h+=11*hue[first(m)];
                buf[i]=h;
            }
            std::copy_n(buf,n,hue);
        }
        std::sort(id,id+n,[&](int u,int v) {
            if(hue[u]!=hue[v]) return hue[u]<hue[v];
            return u<v;
        });
        for(int i=0;i<n;++i) inv[id[i]]=i;
        std::string code;
        code.reserve(n*3);
        for(int i=0;i<n;++i){
            int u=id[i];
            code.push_back(status(u));
            Bits prev=0;
            for(Bits m=edge[u];m;m&=m-1) prev|=at(inv[first(m)]);
            for(prev&=at(i)-1;prev;prev&=prev-1) code.push_back(4+first(prev));
            prev=0;
            for(Bits m=ban[u];m;m&=m-1) prev|=at(inv[first(m)]);
            for(prev&=at(i)-1;prev;prev&=prev-1) code.push_back(130+first(prev));
        }
        return code;
    }
    int status(int v) const {
        Bits t=at(v);
        return t&front?1:0;
    }

    // Split at a middle vertex. A left and right path can join exactly
    // when their other vertices are disjoint. Omit both original endpoints.
    struct Path {Bits mask;int prev;};
    void collect(int u,int rem,Bits available,Bits used,int *head,std::vector<Path>& nodes)const{
        if(rem==0){
            nodes.push_back({used&~at(u),head[u]});
            head[u]=int(nodes.size()-1);
            return;
        }
        for(Bits choices=edge[u]&available;choices;choices&=choices-1){
            int y=first(choices);
            collect(y,rem-1,available^at(y),used|at(y),head,nodes);
        }
    }
    bool join(int u,int rem,Bits available,Bits used,const int *head,const std::vector<Path>& nodes)const{
        if(!rem){
            for(int k=head[u];k>=0;k=nodes[k].prev)
                if((used&nodes[k].mask)==0)return true;
            return false;
        }
        for(Bits choices=edge[u]&available;choices;choices&=choices-1){
            int y=first(choices);
            if(join(y,rem-1,available^at(y),used|at(y),head,nodes))return true;
        }
        return false;
    }
    bool exact(int a,int b,int len,Bits pool)const{
        if(len==1)return edge[a]&at(b);
        if(sizeOf(pool)<len-1)return false;
        thread_local std::vector<Path> nodes;
        nodes.clear();
        int head[N];
        std::fill(head,head+N,-1);
        collect(a,len/2,pool,0,head,nodes);
        return !nodes.empty() && join(b,len-len/2,pool,0,head,nodes);
    }
};


struct Search {
    State& g;
    int width;
    template<class Emit> void advance(Emit emit){
        int live[8], k=0, force=-1;
        for(int i=0;i<g.n;i++){
            int d=sizeOf(g.edge[i]);
            if(g.front&at(i)){
                if(d<1||d>3||g.edge[i]&g.front)std::abort();
                if(d>=2&&force<0)force=i;
                live[k++]=i;
            }else if(d!=3||g.ban[i])std::abort();
        }
        live[k]=g.n;
        for(int t=0;t<=k;t++){
            int v=live[t];
            if(force!=-1&&v!=force)continue;
            int slots=3-sizeOf(g.edge[v]);
            int spare=width-k+(t<k);
            int chords[8]={}, through[8][8]={};
            auto forms=[&](int x,int y,int len,int& memo){
                if(!memo){
                    Bits pool=(at(g.n)-1)&~(at(x)|at(y)|at(v));
                    memo=-1;
                    for(int c=4;c<=32;c*=2)
                        if(g.exact(x,y,c-len,pool)){memo=1;break;}
                }
                return memo==1;
            };
            for(int subset=0;subset<(1<<k);subset++){
                if(subset&(1<<t))continue;
                int leaves=slots-std::popcount(unsigned(subset));
                if(leaves<0||leaves>spare)continue;
                int skip=force!=-1?0:((t==k||!subset)?k:t);
                if(t<k && (subset&((1<<skip)-1)))continue;
                bool good=true;
                for(int i=0;i<k&&good;i++)if(subset&(1<<i)){
                    int u=live[i];
                    if(sizeOf(g.edge[u])>=3 || (g.ban[u]&at(v)) ||
                        (t<k && forms(v,u,1,chords[i]))){good=false;break;}
                    for(int j=0;j<i;j++)if((subset&(1<<j))&&forms(live[j],u,2,through[j][i])){good=false;break;}
                }
                if(!good)continue;
                State h=g;
                h.front=0;
                h.n+=(t==k);
                auto connect=[&](int u){h.edge[u]|=at(v);h.edge[v]|=at(u);};
                h.ban[v]=0;
                for(int i=0;i<k;i++)if(i!=t){
                    int u=live[i];
                    h.front|=at(u);
                    h.ban[u]=0;
                    for(int j=0;j<k;j++)if(j!=t&&j!=i){
                        if(i<skip||j<skip||(g.ban[u]&at(live[j])))h.ban[u]|=at(live[j]);
                    }
                    if(subset&(1<<i))connect(u);
                }
                for(int i=0;i<leaves;i++){h.front|=at(h.n);connect(h.n++);}
                emit(h);
            }
        }
    }
};
#ifndef UNIT
int main(int argc,char** argv){
    int w=argc>1?std::stoi(argv[1]):6;
    if(w<3||w>7) return 1;
    std::vector<std::string> curr(1);
    double start=omp_get_wtime();
    for(int step=0;!curr.empty();++step){
        std::cout<<step<<' '<<curr.size()<<' '<<omp_get_wtime()-start<<std::endl;
        bool guard=step+w+1>=N||curr.size()>1750000;
        if(argc==3){
            std::sort(curr.begin(),curr.end());
            std::ofstream out("wide.tmp",std::ios::binary);
            out<<w<<" "<<step<<" "<<curr.size()<<"\n";
            for(const auto& key:curr) {
                if(key.size()>=65536) return 4;
                out.put(key.size()/256);
                out.put(key.size()%256);
                out.write(key.data(),key.size());
            }
            out.close();
            if(!out || std::system("sha256sum wide.tmp | cut -c1-64 >> digests"))return 4;
            if(step==54 && std::rename("wide.tmp","wide.bin"))return 4;
        }
        if(guard) return 2;
        std::array<std::unordered_set<std::string>,128> next;
        std::mutex locks[128];
        long long sz=curr.size();
        #pragma omp parallel for num_threads(4) schedule(dynamic,128)
        for(long long i=0;i<sz;++i){
            State s(curr[i]);
            if(s.n-sizeOf(s.front)!=step||sizeOf(s.front)>w) std::abort();
            Search(s,w).advance([&](const State& h){
                if(!h.front){std::cerr<<"completion\n";std::exit(3);}
                auto key=h.pack();
                auto bucket=std::hash<std::string>{}(key)%next.size();
                std::lock_guard lock(locks[bucket]);
                next[bucket].emplace(std::move(key));
            });
        }
        curr.clear();
        for(auto& group:next) while(!group.empty()){
            curr.emplace_back(std::move(group.extract(group.begin()).value()));
        }
    }
    std::cout<<"exhausted"<<std::endl;
}
#endif
