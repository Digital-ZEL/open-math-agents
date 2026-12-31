// Model test for the two-pole rule in Routing, Section 3.
// In each of the 2^21 marked graphs on six vertices, the marked vertices
// have edges to all members of a separate target clique of size >= 7.
// Compute all cycles and closures without using the proof's construction.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int n=6, all=(1<<n)-1;
int pop(int &s){int i=__builtin_ctz(s);s&=s-1;return i;}
int bit(int i){return 1<<i;}
int cnt(int a){return __builtin_popcount(a);}
int adj[n],nbr[1<<n],out[1<<n],marks;
vector<int> cycles[n][n];
void extend(int a,int b,int end,int used){
    if(end!=b && (adj[end]&bit(a)))cycles[a][b].push_back(used);
    int todo=adj[end]&~used;
    while(todo){int j=pop(todo);extend(a,b,j,used|bit(j));}
}
int main(){
    uint64_t graphs=0,edges=0,tests=0,without=0,violations=0;
    for(int g=0;g<(1<<(n*(n-1)/2));g++){
        fill(adj,adj+n,0);
        int k=0;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
            cycles[i][j].clear();
            if((g>>k++)&1){adj[i]|=bit(j);adj[j]|=bit(i);}
        }
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
            if(adj[i]&bit(j))extend(i,j,j,bit(i)|bit(j));
        for(int s=1;s<=all;s++)nbr[s]=nbr[s&(s-1)]|adj[__builtin_ctz(s)];
        for(marks=1;marks<=all;marks++){
            // out[s] is exactly the surviving ordinary part missing
            // from the target component after deleting s.
            auto separated=[](int s){
                int seen=marks&~s;
                while(true){int more=nbr[seen]&~(seen|s);if(!more)break;seen|=more;}
                return all&~(seen|s);
            };
            if(separated(0))continue;
            bool bicon=true;
            for(int i=0;i<n;i++)if(separated(bit(i))){bicon=false;break;}
            if(!bicon)continue;
            graphs++;
            for(int s=0;s<=all;s++)out[s]=separated(s);
            for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){
                auto &C=cycles[a][b];if(C.empty())continue;
                edges++;
                int ends=bit(a)|bit(b);
                bool allowed=true;
                for(int s=1;s<=all;s++)if(cnt(s)==2 && out[s] && ((ends&out[s]) || ends==s)){
                    allowed=false;break;
                }
                if(allowed)tests++;
                // Check every inclusion-minimal closure, including ties.
                for(int c:C){
                    int region=c|out[c];
                    bool minimal=true;
                    for(int d:C)if(!(d&~region) && cnt(d|out[d])<cnt(region)){minimal=false;break;}
                    if(!minimal)continue;
                    int live=c&(marks|nbr[all&~region]);
                    bool ok=(live&ends)==ends && cnt(live)>=3;
                    if(!ok){
                        if(allowed)++violations;else ++without;
                    }
                }
            }
        }
    }
    cout<<"biconnected models "<<graphs<<", edges on ordinary cycles "<<edges
        <<", passing cut rule "<<tests<<", failures under rule "<<violations
        <<", failed checks without rule "<<without<<"\n";
    assert(violations==0 && without>0 && tests>0);
}
