from pathlib import Path
s=Path('trace.cpp').read_text()
a=s.index('    // Is there a path')
b=s.index('\n};',a)
s=s[:a]+'''    // Split at a middle vertex. A left and right path can join exactly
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
    }''' +s[b:]
a=s.index('    Bits shortReach(')
b=s.index('    Bits shortOdd',a)
s=s[:a]+'''    Bits shortReach(int x,Bits allowed,int depth,Bits want)const{
        Bits reached=0;
        for(Bits m=want;m;m&=m-1){
            int y=first(m);
            for(int length:{depth-12,depth-8,depth}){
                if(g.exact(x,y,length,allowed&~at(y))){reached|=at(y);break;}
            }
        }
        return reached;
    }
''' +s[b:]
Path('alternate.cpp').write_text(s)
