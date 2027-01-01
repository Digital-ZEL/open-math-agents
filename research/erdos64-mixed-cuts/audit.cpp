// Recompute contributions on the interior graph. A crossing edge is
// represented by its interior endpoint, possibly repeated.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using Adj=vector<vector<int>>;
using Mask=unsigned long long;
set<Mask> spectra;
long pairsSeen=0, casesSeen=0;
void paths(const Adj& g,int x,int y,vector<bool>& used,int length,Mask& out){
    if(x==y){out|=1ULL<<length;return;}
    used[x]=true;
    for(int z:g[x])if(!used[z])paths(g,z,y,used,length+1,out);
    used[x]=false;
}
bool usable(Mask mask){
    auto has=[&](int i){return (mask>>i)&1;};
    bool h=true;
    for(int i:{3,4,9,10,11,12,13,14})if(!has(i))h=false;
    if(h)return true;
    for(int i=3;i<=15;i++){
        int j=i;
        while(j<=2*i && has(j))j++;
        if(j>2*i)return true;
    }
    return false;
}
void verify(const Adj& g,vector<int> ends){
    int n=ends.size();
    int size=g.size();
    if(size<(n==3?4:12))return;
    casesSeen++;
    vector<bool> good(n),used(size);
    for(int i=0;i<n;i++)for(int j=0;j<i;j++){
        Mask m=0;
        paths(g,ends[i],ends[j],used,1,m);
        assert(m);
        pairsSeen++;
        spectra.insert(m);
        if(usable(m))good[i]=good[j]=true;
    }
    assert(count(good.begin(),good.end(),true)==n);
}
int main(){
    string line;
    while(getline(cin,line)){
        if(line.empty() || line[0]!='K')continue;
        istringstream s(line.substr(1));
        vector<int> label,ports;
        Adj g;
        for(int v;s>>v;){
            if(v<2){
                label.push_back(v?-1:int(g.size()));
                if(!v)g.emplace_back();
            }else{
                int i=label.back(),j=label.at(v-2);
                if(i<0 || j<0){assert(max(i,j)>=0);ports.push_back(max(i,j));}
                else{g[i].push_back(j);g[j].push_back(i);}
            }
        }
        assert(ports.size()==3 || ports.size()==4);
        verify(g,ports);
        if(ports.size()==3)for(int i=0;i<int(g.size());i++){
            ports.push_back(i);verify(g,ports);ports.pop_back();
        }
    }
    assert(casesSeen==11941 && pairsSeen==71544);
    for(auto x:spectra)cout<<x<<'\n';
}
