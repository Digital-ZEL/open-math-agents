from pathlib import Path
s=Path("alternate.cpp").read_text()
s=s[:s.index('struct Search')] + r'''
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
''' +s[s.index('#ifndef UNIT'):]
Path('moves.cpp').write_text(s)
