// Return a path closed by the current link, or zero.
#include <cassert>
#include <algorithm>
struct Search {
    int *path; int size=0;
    int adj[108][3], degree[108]={};
    bool used[108]={};
    void join(int u,int v) {
        assert(u>=0 && u<108 && degree[u]<3);
        adj[u][degree[u]++]=v;
    }
    bool visit(int u,int v,int length) {
        path[length-1]=u;
        if(u==v){
            if(length>=4 && (length&(length-1))==0){size=length;return true;}
            return false;
        }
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
extern "C" int witness(int mask,int count,const int *edges,int *path) {
    Search s; s.path=path;
    int group[12]; for(int i=0;i<12;i++)group[i]=i;
    for(int i=0;i<12;i++){
        int n=(mask>>i&1)?9:7;
        for(int u=0;u<n;u++)
            for(int d:{1,n-1})s.join(9*i+u,9*i+(u+d)%n);
    }
    // Any non-rim cycle has a last link in this insertion order.
    for(int j=0;j<count;j++){
        int a=edges[2*j],b=edges[2*j+1];
        int x=group[a/9],y=group[b/9];
        if(x==y){ if(s.visit(a,b,1))return s.size; }
        else for(int &i:group)if(i==x)i=y;
        s.join(a,b);
        s.join(b,a);
    }
    return 0;
}
