// Read one untrusted distribution per labelled graph. Reconstruct all maximal
// independent sets independently via inclusion/exclusion. Use only integers.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <cstdint>
#include <unordered_map>
#include <omp.h>
using namespace std;
using mask=uint32_t;
using distn=vector<pair<int,int>>;
int n,D;
struct Verify {
 int E=0;mask A[14]={},full=0;
 int u[96],v[96]; int amt=0;mask J[256];
 int calls=0;
 bool parse(const string& g){
   if((int)g.size()!=1+(n*(n-1)/2+5)/6 || g[0]!=63+n)return false;
   int i=0,j=1;
   for(size_t t=1;t<g.size();t++){
     int x=g[t]-63;if(x<0||x>63)return false;
     for(int b=5;b>=0;b--){
       if((x>>b)&1){
         if(j>=n)return false;
         A[i]|=1u<<j;A[j]|=1u<<i;
         u[E]=i;v[E++]=j;
       }
       if(++i==j)i=0,++j;
     }
   }
   for(int t=0;t<E;t++)if(A[u[t]]&A[v[t]])return false;
   full=(1u<<n)-1;
   if(n>11)for(int i=0;i<n;i++)if(__builtin_popcount(A[i])>D)return false;
   return E>=18;
 }
 void maximal(mask S,mask todo,mask skipped) {
   // skipped vertices still have to be dominated by a later choice.
   for(mask x=skipped;x;x&=x-1)if(!(A[__builtin_ctz(x)]&todo))return;
   if(!todo){if(amt>=256)abort();J[amt++]=S;return;}
   int k=31-__builtin_clz(todo);mask bit=1u<<k;todo^=bit;
   maximal(S|bit,todo&~A[k],skipped&~A[k]);
   maximal(S,todo,skipped|bit);
 }
 int cost(int s,int h){
   int fee=min(__builtin_popcount(h&s),1+__builtin_popcount(h&~s));
   int a=0;
   for(int k=0;k<E;k++)a+=((s>>u[k])&1)==((s>>v[k])&1);
   return a+D*fee;
 }
 bool byCounts(int left,int rem,vector<int>& C,const vector<vector<int>>& fees,const vector<int>& base){
   if(++calls>1000000)return false;
   if(left==amt-1){
    for(int s=0;s<(int)C.size();s++)if(base[s]+C[s]+rem*fees[left][s]<=17)return true;
    return false;
   }
   for(int t=0;t<=rem;t++){
     for(int s=0;s<(int)C.size();s++)C[s]+=t*fees[left][s];
     if(!byCounts(left+1,rem-t,C,fees,base))return false;
     for(int s=0;s<(int)C.size();s++)C[s]-=t*fees[left][s];
   }
   return true;
 }
 int check(const string& g,const distn& cuts,bool fallback){
  if(!parse(g)||cuts.empty())return -1;
  maximal(0,full,0);
  if(!amt)return -2;
  long long total=0,raw=0;
  long long val[256]={};
  for(auto [s,w]:cuts){
    if(s<0||s>(int)full||w<1||w>1000000000)return -3;
    total+=w;int c=0;
    for(int k=0;k<E;k++)c+=((s>>u[k])&1)==((s>>v[k])&1);
    raw+=c*1LL*w;
    for(int j=0;j<amt;j++){
      int fee=min(__builtin_popcount(J[j]&s),1+__builtin_popcount(J[j]&~s));
      val[j]+=1LL*w*fee;
    }
  }
  auto maximum=*max_element(val,val+amt);
  if(raw+D*maximum<18LL*total)return 0;
  if(!fallback)return -4;
  vector<vector<int>>fee(amt);vector<int>base;
  for(auto [s,w]:cuts){
   int b=cost(s,0);base.push_back(b);
   for(int j=0;j<amt;j++)fee[j].push_back((cost(s,J[j])-b)/D);
  }
  vector<int> c(base.size());
  if(byCounts(0,D,c,fee,base))return 1;
  return -5;
 }
};
int main(int argc,char** argv){
 n=atoi(argv[1]);D=21-n;
 if(n<11||n>13)return 1;
 ifstream src(argv[2]),fast(argv[3]),extra(argv[4]);if(!src||!fast||!extra)return 2;
 unordered_map<string,distn> m;
 string g;
 while(extra>>g){int sz;if(!(extra>>sz)||sz<1||sz>1000||m.count(g))return 3;
 for(int i=0;i<sz;i++){int s,w;if(!(extra>>s>>w))return 4;m[g].emplace_back(s,w);}}
 long long nrows=0,nslow=0,unresolved=0,ntypes=0,additional=0;double start=omp_get_wtime();
 string line;
 while(true){
  vector<string> graphs;
  vector<distn> cert;
  for(int b=0;b<16000&&getline(src,g);b++){
    if(!getline(fast,line)||line.substr(0,g.size())!=g)return 5;
    graphs.push_back(g);
    distn cuts;
    const char* a=line.c_str()+g.size();
    while(*a){if(*a++!=' ')return 6;int s=0;if(*a<'0'||*a>'9')return 7;while(*a>='0'&&*a<='9')s=10*s+*a++-'0';
     cuts.push_back({s,1});}
    if(cuts.empty()){
      if(!m.count(g)){cerr<<"missing "<<g<<"\n";return 8;}
      cuts=m[g];nslow++;
    }
    cert.push_back(move(cuts));
  }
  if(graphs.empty())break;
  #pragma omp parallel for num_threads(5) reduction(+:unresolved,ntypes,additional)
  for(int i=0;i<(int)graphs.size();i++){
    Verify v;int r=v.check(graphs[i],cert[i],true);
    ntypes+=v.amt;
    if(r==1)additional++;
    if(r!=0){
      if(r<0)unresolved++;
      #pragma omp critical
      cout<<graphs[i]<<" "<<r<<" "<<v.amt<<" "<<v.calls<<"\n";
    }
  }
  nrows+=graphs.size();
  if(nrows%1600000==0)cerr<<nrows<<" rows checked\n";
 }
 if(getline(fast,line)||nslow!=(long long)m.size())return 9;
 cerr<<"n="<<n<<" d="<<D<<" rows="<<nrows<<" types="<<ntypes<<" supplemental="<<nslow<<" integral="<<additional<<" unresolved="<<unresolved<<" seconds="<<omp_get_wtime()-start<<"\n";
 return unresolved||nrows==0;
}
