// Induction over the number of shifts, checking a finite tree at each order.
// See README.md for the two independent bounds used in the search.
#include <algorithm>
#include <array>
#include <fstream>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
using namespace std;
struct Audit {
    int m, k, d[18]{}, low[18]{};
    bool used[1024]{};
    uint64_t nodes=0, fingerprint=0;
    ostream& ledger;
    Audit(int sz,ostream& out):m(sz),ledger(out) {}

    // Adjoin the cheapest currently unused labels to reach k originals.
    int completion(int sum,int i) const {
        for(int x=0, left=k-i; left; x++) {
            if(!used[x]) {sum+=x; --left;}
        }
        return sum-k*(k-1)/2;
    }
    // An original at x >= k costs at least 2*x-2*k+1 half-units.
    // A mate below k contributes the cost of one of the missing originals.
    bool search(int i,int budget,int half_left,int sum,int slack) {
        ++nodes;
        if(i==m) return completion(sum,i)<=budget;
        int l=d[i], first=max(0,k-l-(half_left+1)/2), last=k-1+(half_left+1)/2;
        if(i && l==d[i-1]) last=min(last,low[i-1]-1);
        for(int x=last; x>=first; --x) {
            int y=x+l;
            if(y>=1024) throw logic_error("endpoint range");
            if(used[x]||used[y]) continue;
            int cost=max(0,2*x-2*k+1)+max(0,2*k-1-2*y);
            if(cost>half_left) continue;
            // A pair endpoint below k-m displaces a single. An endpoint
            // above k+m-1 displaces a label of the full occupied set.
            int e=max(0,x-(k+m-1))+max(0,y-(k+m-1))
                 +max(0,k-m-x)+max(0,k-m-y);
            if(e>slack)continue;
            low[i]=x;
            used[x]=used[y]=true;
            bool ok=search(i+1,budget,half_left-cost,sum+x,slack-e);
            used[x]=used[y]=false;
            if(ok) return true;
        }
        return false;
    }
    // Confirm the small-side witness independently of the recursion.
    void witness(int value) const {
        array<bool,1024> occupied{};
        int sum=0;
        for(int i=0;i<m;++i) {
            int x=low[i], y=x+d[i];
            if(x<0||d[i]<=0||y>=1024||occupied[x]||occupied[y]) throw logic_error("overlap");
            occupied[x]=occupied[y]=true;
            sum+=x;
        }
        if(sum!=m*(m-1)/2+value) throw logic_error("sum");
    }

    int target;
    int strictMax[20]{}, cutMax[20]{};
    uint64_t skips=0;
    uint64_t levels[20]{}, counts[20]{}, strict[20]{};
    int tallest[20]{}, mx[20]{};
    void step(int depth,int bound,int total,int g,int limit,const int* old) {
        int first=depth?d[depth-1]:1;
        for(int len=first;len<=limit;++len) {
            int r=depth+1;
            d[depth]=len;
            ++levels[r];
            mx[r]=max(mx[r],len);
            int newg=gcd(g,len),newt=total+len;
            int residue=r%newg;
            int cut=max(bound,(r*r+residue*(newg-residue)-newt+1)/2);
            int v=cut;
            k=m=r;
            bool add = v==bound;
            if(add) {
                for(int i=0;i<depth;i++) {
                    if(old[i]+1==len||old[i]+1+d[i]==len) add=false;
                    low[i]=old[i]+1;
                }
                low[depth]=0;
            }
            if(add)++skips;
            if(!add) {
                while(!search(0,v,2*v,0,2*v+newt-r*r)) {
                    if(++v>r*(r-1)/2) throw logic_error("upper");
                }
            }
            witness(v);
            if(v>bound){ ++strict[r]; strictMax[r]=max(strictMax[r],len); }
            if(r==target) {
                fingerprint=fingerprint*1000003+v+1;
                if(v>cut) {
                    ++counts[r];cutMax[r]=max(cutMax[r],len);
                    ledger<<m<<" "<<v;
                    for(int i=0;i<m;++i) ledger<<" "<<d[i];
                    ledger<<"\n";
                    k=5*m-4;
                    if(search(0,v-1,2*(v-1),0,2*(v-1)+newt-r*r)) {
                        cout<<"COUNTEREXAMPLE "<<v<<" lengths";
                        for(int i=0;i<m;++i) cout<<" "<<d[i];
                        cout<<" low";
                        for(int i=0;i<m;++i) cout<<" "<<low[i];
                        cout<<endl;
                        throw logic_error("decrease");
                    }
                }
            } else {
                int top=0;
                for(int i=0;i<r;++i) top=max(top,low[i]+d[i]);
                tallest[r]=max(top,tallest[r]);
                int saved[18];copy(low,low+r,saved);step(r,v,newt,newg,top+target-r,saved);
            }
        }
    }
    void calc() {
        target=m;
        // At the empty prefix all first lengths >= target are immediate.
        step(0,0,0,0,target-1,nullptr);
        cout<<"target "<<target<<" states "<<nodes<<" skips "<<skips<<" fingerprint "<<fingerprint<<endl;
        for(int j=1;j<=target;++j) cout<<j<<" "<<levels[j]<<" "<<counts[j]<<" "<<strict[j]<<" "<<mx[j]<<" "<<tallest[j]<<" "<<strictMax[j]<<" "<<cutMax[j]<<endl;
    }
};
int main(int argc,char** argv) {
    if(argc!=3) return 2;
    int n=stoi(argv[1]);
    if(n<2 || n>10) return 2;
    ofstream ledger;
    ledger.exceptions(ios::failbit|ios::badbit);
    ledger.open(argv[2]);
    for(int i=2;i<=n;++i) Audit(i,ledger).calc();
    ledger.close();
}
