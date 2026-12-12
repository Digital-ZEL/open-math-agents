// Independent second pass. Exhaust all independent dominating sets by direct
// subset recursion. Search multisets meeting requirements, retaining repeats.
#include <bits/stdc++.h>
using namespace std;
using Set=bitset<256>;
int N,D;
int pop(int x){return __builtin_popcount(x);}
struct Finish {
 int A[15]={},m=0,full;
 vector<int> J,indep;
 int cap[15],chosen[7];
 Set at[15]; vector<Set> requiresPair;
 vector<int> base,mask;
 vector<array<unsigned char,256>> fee;
 long long calls=0;
 void enumerate(int i,int S,int dominated){
    if(i==N){
      if(dominated==full) {
        indep.push_back(S);
        if(pop(S)>=3&&pop(S)<D)J.push_back(S);
      }
      return;
    }
    enumerate(i+1,S,dominated);
    if(!(S>>i&1)) {
      if(A[i]&S)return;
      enumerate(i+1,S|(1<<i),dominated|A[i]|(1<<i));
    }
 }
 int internal(int s){
   int b=m;
   for(int i=0;i<N;i++)if((s>>i)&1)b-=pop(A[i]&~s);
   return b;
 }
 int charge(int s,int h){return min(pop(s&h),1+pop(h&~s));}
 bool addcut(int s){
   int b=internal(s);if(b>17)return false;
   mask.push_back(s);base.push_back(b);
   fee.emplace_back();
   for(int k=0;k<(int)J.size();k++)fee.back()[k]=charge(s,J[k]);
   return true;
 }
 // Given a partial assignment use the worst remaining fee on each cut.
 bool witness(int r,Set allowed){
   for(int i=0;i<(int)fee.size();i++){
     int b=base[i];for(int h=0;h<r;h++)b+=fee[i][chosen[h]];
     if(b>17)continue;
     if(r==D)return true;
     int lim=(17-b)/(D-r);bool good=true;
     for(size_t k=allowed._Find_first();k<256;k=allowed._Find_next(k))
       if(fee[i][k]>lim){good=false;break;}
     if(good)return true;
   }
   if(r<D)return false;
   for(int s=0;s<=full;s++){
     int b=internal(s); if(b>17)continue;
     for(int h=0;h<D;h++)b+=charge(s,J[chosen[h]]);
     if(b<=17){addcut(s);return true;}
   }
   return false;
 }
 bool go(int r,Set available,Set used){
   ++calls;
   Set options=available;int smallest=257;
   for(const Set &pair:requiresPair)if((pair&used).none()){
     if(r==D)return true;
     Set ok=available&pair;
     int c=ok.count();if(!c)return true;
     if(c<smallest)smallest=c,options=ok;
   }
   if(witness(r,available))return true;
   if(r==D)return false;
   for(size_t h=options._Find_first();h<256;h=options._Find_next(h)){
     chosen[r]=h;
     Set next=available;
     for(int i=0;i<N;i++)if(J[h]>>i&1)if(--cap[i]==0)next&=~at[i];
     Set nextUsed=used;nextUsed.set(h);
     if(!go(r+1,next,nextUsed))return false;
     for(int i=0;i<N;i++)if(J[h]>>i&1)cap[i]++;
     available.reset(h);
   }
   return true;
 }
 bool check(string g){
   if(g.size()!=1+(N*(N-1)/2+5)/6 || g[0]!=N+63)abort();
   full=(1<<N)-1;
   string bits;for(int i=1;i<(int)g.size();i++){if(g[i]<63||g[i]>126)abort();bits+=bitset<6>(g[i]-63).to_string();}
   int k=0;for(int j=1;j<N;j++)for(int i=0;i<j;i++)if(bits[k++]=='1'){
     if(A[i]&A[j])abort();
     A[i]|=1<<j;A[j]|=1<<i;m++;
   }
   if(m<18 || bits.find('1',k)!=string::npos)abort();
   enumerate(0,0,0);
   if(J.size()>256)abort();
   for(int i=0;i<N;i++){
     cap[i]=D-pop(A[i]);if(cap[i]<=0)abort();
     for(int j=0;j<(int)J.size();j++)if((J[j]>>i)&1)at[i].set(j);
     requiresPair.push_back(at[i]);
     for(int j=0;j<i;j++)if(!(A[i]>>j&1)&&!(A[i]&A[j]))requiresPair.push_back(at[i]&at[j]);
   }
   sort(requiresPair.begin(),requiresPair.end(),[](Set x,Set y){return x.count()<y.count();});
   sort(indep.begin(),indep.end(),[&](int i,int j){return internal(i)<internal(j);});
   for(int s:indep)addcut(s);
   for(int s:indep)addcut(s^full);
   Set available;for(int j=0;j<(int)J.size();j++)available.set(j);
   return go(0,available,{});
 }
};
int main(int argc,char**argv){
 N=stoi(argv[1]);if(N!=14&&N!=15)return 1;D=21-N;
 string g;long long rows=0,calls=0,unresolved=0,high=0;
 while(cin>>g){Finish c;if(!c.check(g)){cout<<g<<endl;unresolved++;}rows++;calls+=c.calls;high=max(high,c.calls);}
 cerr<<rows<<" graphs; "<<calls<<" nodes; max "<<high<<"; unresolved "<<unresolved<<endl;
 return unresolved?1:0;
}
