// Search six-regular triangle-free graphs with a 10+12 split of costs 6 and 12.
// A is the ten-side; B is a union of cycles. Assign the B-neighborhood of
// each vertex in A. Every rejection uses an explicit necessary condition.
#include <bits/stdc++.h>
using namespace std;
int pc(int v){return __builtin_popcount((unsigned)v);}
int a[10],b[12],w[10],deg[12],eb[4096],ea[1024],tried[10];
long long nodes[11],leaves,prunes[11];
vector<int> row[7],opt[13],starts[7],eqs;
int pred[10];
string pat;
bool test(int S){
    // Take S on A, and delete |S|+1 vertices D from B to leave 11 total.
    // Internal edges = e_A(S) + e_B(B minus D) + all remaining cross edges.
    int m=pc(S),base=ea[S]+10-2*m;
    int cnt[12]={};
    for(int s=S;s;s&=s-1){
        int x=__builtin_ctz(s);
        base+=pc(w[x]);
        for(int r=w[x];r;r&=r-1)cnt[__builtin_ctz(r)]++;
    }
    // Free lower bound by ignoring all penalties for edges inside D.
    int freq[11]={};
    for(int x:cnt)freq[x]++;
    int left=m+1,bound=base;
    for(int j=m;j&&left;j--){int take=min(freq[j],left);bound-=j*take;left-=take;}
    if(bound>=10)return true;
    for(int D:opt[m+1]){
        if(bound+eb[D]>=10)break;
        int cost=base+eb[D];
        for(int t=D;t;t&=t-1)cost-=cnt[__builtin_ctz(t)];
        if(cost<=9)return false;
    }
    return true;
}
void dfs(int n){
    ++nodes[n];
    if(n==10){
        ++leaves;
        for(int s=1;s<1024;s++)if(!test(s)){prunes[pc(s)]++;return;}
        cerr<<"SURVIVOR "<<pat<<"\n";
        for(int x:w){cerr<<x<<" ";}cerr<<"\n"; exit(1);
    }
    int q=6-pc(a[n]),forbid=0,must=0;
    for(int j=0;j<12;j++){
        if(deg[j]>=4)forbid|=1<<j;
        if(deg[j]+(10-n)==4)must|=1<<j;
    }
    for(int i=0;i<n;i++)if((a[n]>>i)&1)forbid|=w[i];
    for(int R:(n?row[q]:starts[q])){
        if((R&forbid)||((R&must)!=must))continue;
        if(pred[n]>=0 && R<w[pred[n]])continue;
        bool ok=true;
        for(int i=0;i<n;i++){
            int z=pc(R&w[i]);
            // Three deleted vertices chosen in one row, including
            // as many common neighbors as possible, are independent.
            if(z && q+pc(w[i])-min(z,3)<7){ok=false;break;}
        }
        if(!ok)continue;
        w[n]=R;
        for(int i=0;i<n&&ok;i++)for(int j=0;j<i;j++)
            if(!test((1<<n)|(1<<i)|(1<<j))){ok=false;prunes[3]++;break;}
        if(!ok)continue;
        for(int i=0;i<n&&ok;i++)for(int j=0;j<i&&ok;j++)for(int k=0;k<j;k++)
            if(!test((1<<n)|(1<<i)|(1<<j)|(1<<k))){ok=false;prunes[4]++;break;}
        if(!ok)continue;
        for(int t=R;t;t&=t-1)deg[__builtin_ctz(t)]++;
        dfs(n+1);
        for(int t=R;t;t&=t-1)deg[__builtin_ctz(t)]--;
    }
}
void add(int *g,int i,int j){g[i]|=1<<j;g[j]|=1<<i;}
int edges(int *g,int S){int c=0;for(int t=S;t;t&=t-1)c+=pc(g[__builtin_ctz(t)]&S);return c/2;}
void cycles(vector<int> B){
    fill(b,b+12,0);
    int start=0;
    for(int l:B){for(int i=0;i<l;i++)add(b,start+i,start+(i+1)%l);start+=l;}
    for(auto &v:row)v.clear();
    for(auto &v:starts)v.clear();
    for(auto &v:opt)v.clear();
    for(int s=0;s<4096;s++){
        int c=pc(s);eb[s]=edges(b,s);opt[c].push_back(s);
        if(!eb[s]&&4<=c&&c<=6){
            row[c].push_back(s);
            // Only the first row is normalized. Rotate and reflect each cycle.
            int off=0,norm=0;
            for(int l:B){
                int val=(s>>off)&((1<<l)-1),best=val;
                for(int r=0;r<l;r++)for(int sign:{-1,1}){
                    int cur=0;
                    for(int i=0;i<l;i++)if(val>>i&1)cur|=1<<((l+r+sign*i)%l);
                    best=min(cur,best);
                }
                norm|=best<<off;off+=l;
            }
            if(norm==s)starts[c].push_back(s);
        }
    }
    for(auto &v:opt)sort(v.begin(),v.end(),[](int x,int y){return eb[x]<eb[y];});
}
void run(vector<int> B,int C,vector<int> P){
    fill(a,a+10,0);fill(pred,pred+10,-1);
    int v=0;
    if(C){for(int i=0;i<C;i++)add(a,i,(i+1)%C);v=C;}
    // Put degree-two vertices of paths first. Equal components can be
    // ordered by their first row; the order puts no constraint on ties.
    int next=0;for(int len:P)next+=min(2,len);
    next=10-next;
    int prior=-1,last=-1;
    for(int len:P){
        int first=len>=3?v:next;
        if(len==last)pred[first]=prior;
        last=len;prior=first;
        if(len>=3){
            add(a,next++,v);
            for(int i=0;i<len-3;i++){add(a,v,v+1);v++;}
            add(a,v++,next++);
        }else if(len==2){add(a,next,next+1);next+=2;}
        else next++;
    }
    assert(next==10&&edges(a,1023)==6);
    for(int i=0;i<1024;i++)ea[i]=edges(a,i);
    fill(nodes,nodes+11,0);fill(prunes,prunes+11,0);leaves=0;
    stringstream ss;
    for(int x:B)ss<<x<<".";
    ss<<","<<C<<",";for(int x:P)ss<<x;
    pat=ss.str();
    dfs(0);
    cout<<pat<<","<<accumulate(nodes,nodes+11,0LL)<<","<<leaves<<","<<prunes[3]<<","<<prunes[4]<<",0"<<endl;
}
int main(int argc,char**argv){
    vector<vector<int>> patterns={{12},{8,4},{7,5},{6,6},{4,4,4}};
    for(int j=0;j<5;j++){
        if(argc>1&&j!=atoi(argv[1]))continue;
        auto B=patterns[j];cycles(B);
        // Exactly four paths counting singletons, at most one cycle.
        for(int c:{0,4,5,6})for(int p=1;p<=7;p++)for(int q=1;q<=p;q++)
        for(int r=1;r<=q;r++)for(int s=1;s<=r;s++)if(c+p+q+r+s==10)run(B,c,{p,q,r,s});
    }
}
