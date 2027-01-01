// Compare individual production steps with direct enumeration and full cycle tests.
#define main driver
#include "fast.cpp"
#undef main
bool cycle(const Graph &g,int v,int start,U used,int left){
    if(left==1)return g.A[v]&bit(start);
    for(U m=g.A[v]&~used;m;){
        int y=pop(m);
        if(cycle(g,y,start,used|bit(y),left-1))return true;
    }
    return false;
}
bool valid(const Graph &g){
    for(int v=0;v<g.n;v++){
        if(count(g.A[v])>=4)
            for(U m=g.A[v];m;)if(count(g.A[pop(m)])>=4)return false;
    }
    return true;
}
bool safe(const Graph &g,int x){
    for(int k:{4,8,16,32})if(k<=g.n && cycle(g,x,x,bit(x),k))return false;
    return true;
}
set<string> brute(const Graph &g){
    set<string> ans;
    vector<int> active;
    int forced=-1;
    for(int i=0;i<g.n;i++)if(g.live&bit(i)){
        active.push_back(i);
        if(count(g.A[i])>=2 && forced<0)
            for(U m=g.A[i];m;)if(count(g.A[pop(m)])>=4)forced=i;
    }
    vector<int> pivots=active;pivots.push_back(g.n);
    if(forced>=0)pivots={forced};
    for(int x:pivots){
        for(unsigned mask=0;mask<(1u<<active.size());mask++){
            Graph base=g;
            base.live&=~bit(x);
            if(x==g.n)base.n++;
            for(unsigned j=0;j<active.size();j++)if(mask>>j&1){
                int y=active[j];
                base.A[x]|=bit(y);base.A[y]|=bit(x);
            }
            if(base.A[x]&bit(x))continue;
            while(count(base.live)<=width){
                if(count(base.A[x])>=3 && valid(base) && safe(base,x))
                    ans.insert(base.key());
                int y=base.n++;
                base.live|=bit(y);base.A[x]|=bit(y);base.A[y]=bit(x);
            }
        }
    }
    return ans;
}
int main(){
    set<string> layer{""};
    long total=0;
    for(int d=0;d<=6;d++){
        set<string> next;
        for(auto &key:layer){
            Graph g(key);
            set<string> actual;
            g.extend([&](string s){if(valid(Graph(s)))actual.insert(s);});
            if(actual!=brute(g)){cerr<<"transition mismatch"<<endl;return 1;}
            next.insert(actual.begin(),actual.end());
            total++;
        }
        layer.swap(next);
    }
    cout<<total<<" direct transition comparisons"<<endl;
}
