#include <bits/stdc++.h>
#include <omp.h>
using namespace std;
using U=uint64_t;
constexpr int cap=62;
constexpr U bit(int i){return U(1)<<i;}
int pop(U& a){int v=__builtin_ctzll(a);a&=a-1;return v;}
int count(U x){return __builtin_popcountll(x);}
int width=6;
struct Graph {
 U A[cap]{},live=0;
 int n=0;
 Graph()=default;
 Graph(const string &s){
    int i=-1;
    for(unsigned char b:s){
        if(b<2){i++;if(b)live|=bit(i);}
        else {A[i]|=bit(b-2);A[b-2]|=bit(i);}
    }
    n=i+1;
 }
 string key()const{
    uint64_t c[cap],d[cap];int idx[cap],rank[cap];
    for(int i=0;i<n;i++){idx[i]=i;c[i]=2*count(A[i])+!!(bit(i)&live);}
    for(int j=0;j<5;j++){
        for(int i=0;i<n;i++){
            U s=A[i],w=c[i]*1000003;
            while(s){U x=c[pop(s)];w+=x*x+31*x+7;}
            d[i]=w;
        }
        copy(d,d+n,c);
    }
    sort(idx,idx+n,[&](int a,int b){return c[a]==c[b]?a<b:c[a]<c[b];});
    for(int i=0;i<n;i++)rank[idx[i]]=i;
    string k;k.reserve(n*3);
    for(int i=0;i<n;i++){
        int v=idx[i];k+=char(!!(live&bit(v)));
        U m=A[v],e=0;
        while(m){int t=rank[pop(m)];if(t<i)e|=bit(t);}
        while(e)k+=char(pop(e)+2);
    }
    return k;
 }
 // Delete from targets all endpoints reachable in a prohibited length.
 void filter(int x,U visited,int rem,U& targets)const{
    U s=A[x]&~visited;
    if(rem==1 || (width<=4 ? rem==2 : width==5 ? (rem==5 || rem==6) : (rem==9 || rem==13 || rem==14)))targets&=~s;
    if(rem==1||!targets)return;
    while(s && targets){int y=pop(s);filter(y,visited|bit(y),rem-1,targets);}
 }
 template<class F> void extend(F emit)const{
    int bound=width<=4 ? 4 : width==5 ? 8 : 16;
    U choices=live|bit(n);
    while(choices){
        int v=pop(choices);
        U other=live&~bit(v),valid=other;
        int room=width-count(other);
        if(v<n)filter(v,bit(v),bound-1,valid);
        if(count(A[v])+count(valid)+room<3)continue;
        U no[cap],t=valid;
        while(t){
            int w=pop(t);U allowed=t;
            if(allowed)filter(w,bit(w)|bit(v),bound-2,allowed);
            no[w]=t^allowed;
        }
        for(U sub=valid;;sub=(sub-1)&valid){
            U m=sub;bool ok=true;
            while(m){int w=pop(m);if(no[w]&m){ok=false;break;}}
            if(ok)for(int f=max(0,3-count(A[v])-count(sub));f<=room;f++){
                Graph h=*this;
                h.live=other;
                if(v==n)h.n++;
                U add=sub;
                for(int j=0;j<f;j++){add|=bit(h.n);h.live|=bit(h.n++);}
                h.A[v]|=add;
                while(add)h.A[pop(add)]|=bit(v);
                if(!h.live){cerr<<"completion\n";exit(2);}
                emit(h.key());
            }
            if(!sub)break;
        }
    }
 }
};
int main(int argc,char**argv){
 if(argc>1)width=atoi(argv[1]);
 if(width<3||width>8)return 1;
 vector<string> cur(1);
 double start=omp_get_wtime();
 for(int t=0;!cur.empty();t++){
    cout<<t<<" "<<cur.size()<<" "<<omp_get_wtime()-start<<endl;
    if(cur.size()>3000000)return 4;
    if(t+width+1>=cap)return 3;
    constexpr int buckets=256;
    vector<unordered_set<string>> sets(buckets);
    array<mutex,buckets> locks;
    long long len=cur.size();
    #pragma omp parallel for schedule(dynamic,128)
    for(long long i=0;i<len;i++){
        Graph g(cur[i]);
        g.extend([&](string key){
            size_t b=hash<string>{}(key)%buckets;
            lock_guard<mutex> guard(locks[b]);
            sets[b].insert(move(key));
        });
    }
    cur.clear();
    for(auto &b:sets)while(!b.empty())cur.push_back(move(b.extract(b.begin()).value()));
 }
 cout<<"exhausted"<<endl;return 0;
}
