// Check explicit rim graphs by deleting each link and looking for paths on 4,8,16,32 vertices.
#include <cassert>
#include <algorithm>
struct Search {
    int adj[84][3], degree[84]={};
    bool used[84]={};
    void join(int u,int v) {
        assert(u>=0 && u<84 && degree[u]<3);
        adj[u][degree[u]++]=v;
    }
    bool visit(int u,int v,int length) {
        if(u==v)return length>=4 && (length&(length-1))==0;
        if(length==32)return false;
        used[u]=true;
        bool found=false;
        for(int j=0;j<degree[u] && !found;j++){
            int x=adj[u][j];
            if(!used[x])found=visit(x,v,length+1);
        }
        used[u]=false;
        return found;
    }
};
extern "C" int cycle(int count,const int *edges) {
    Search s;
    int group[12]; for(int i=0;i<12;i++)group[i]=i;
    for(int u=0;u<84;u++)
        for(int d:{1,6})s.join(u,u-u%7+(u+d)%7);
    // Any non-rim cycle has a last link in this insertion order.
    for(int j=0;j<count;j++){
        int a=edges[2*j],b=edges[2*j+1];
        int x=group[a/7],y=group[b/7];
        if(x==y){ if(s.visit(a,b,1))return 1; }
        else for(int &i:group)if(i==x)i=y;
        s.join(a,b);
        s.join(b,a);
    }
    return 0;
}
