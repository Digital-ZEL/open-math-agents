// Independent optimum audit. Fix vertex 21, enumerate every subset of 0..20.
#include <cassert>
#include <iostream>
#include <algorithm>
#include <array>
#include <vector>
using namespace std;
#ifdef NDEBUG
#error Assertions required
#endif
int main(){
    int answer,records=0;
    vector<int> loss(1<<21);
    array<int,18> histogram{};
    while(cin>>answer){
        unsigned adj[22];int degree[22],sum=0;
        for(int j=0;j<22;j++){
            cin>>adj[j];assert(cin && adj[j]<(1u<<22) && !(adj[j]>>j&1));
            degree[j]=__builtin_popcount(adj[j]);sum+=degree[j];
            for(int i=0;i<j;i++)assert((adj[i]>>j&1)==(adj[j]>>i&1));
        }
        int best=loss[0]=sum/2;
        for(unsigned s=1;s<1u<<21;s++){
            int j=__builtin_ctz(s);
            loss[s]=loss[s&(s-1)]-degree[j]+2*__builtin_popcount(adj[j]&s);
            best=min(best,loss[s]);
        }
        assert(0<=best && best<=17 && best==answer);
        histogram[best]++;records++;
    }
    assert(records==744);
    cout<<records<<" records, "<<(1LL<<21)*records<<" cuts"<<endl;
    for(int i=0;i<18;i++)if(histogram[i])cout<<i<<" "<<histogram[i]<<endl;
}
