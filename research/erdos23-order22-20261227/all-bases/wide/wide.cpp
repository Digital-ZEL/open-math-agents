// Fast separation test. Success requires a strict integer weighted bound on every admissible label.
// Inputs are exactly graph6 rows. A failed heuristic is retained, never discarded.
#define main originalMain
#include "cuts.cpp"
#undef main
#include "audit.hpp"
long long leaves=0;
struct FreeSearch : Search{
  void init(const string &g){
    n=g[0]-63;a=21-n;
    assert((a==8||a==7) && int(g.size())==1+(n*(n-1)/2+5)/6);
    adj.assign(n,0);m=0;
    int p=0;
    for(int y=0;y<n;y++)for(int x=0;x<y;x++,p++)
      if((g[1+p/6]-63)>>(5-p%6)&1)adj[y]|=1<<x,adj[x]|=1<<y,++m;
    for(int e:adj)deg.push_back(sizeOf(e));
  }
  int score[16384],cover[16384],masks[16384];int count;
  void enumerate(){
    count=1;masks[0]=cover[0]=score[0]=0;
    int full=(1<<n)-1;
    for(int i=0;i<n;i++){
      int end=count;
      for(int l=0;l<end;l++)if(!(masks[l]&adj[i])){
        int t=masks[l]|(1<<i);int u=cover[l]|adj[i];
        score[count]=score[l]+deg[i];masks[count]=t;cover[count]=u;count++;
        if((t|u)==full)J.push_back(t);
      }
    }
  }
  int pass(const string& g,bool quick){
    if(J.empty())throw runtime_error("no maximal sets");
    for(int l=1;l<count;l++)if(score[l]>m-18 && (!quick || (masks[l]|cover[l])==((1<<n)-1))){
      int s=masks[l],base=18-m+score[l];
      if(base<=a)continue;
      bool ok=true;
      for(int j:J)if(base<=a*min(sizeOf(j&s),1+sizeOf(j&~s))){ok=false;break;}
      if(ok){leaves+=Audit(g,{{to_string(s),1}}).leaves;return 1;}
    }
    rows.reserve(count);
    for(int l=1;l<count;l++)if(score[l]>m-18 && (!quick || (masks[l]|cover[l])==((1<<n)-1))){
      int s=masks[l],base=18-m+score[l];
      vi val;val.reserve(J.size());bool good=false;
      for(int j:J){
        val.push_back(base-a*min(sizeOf(j&s),1+sizeOf(j&~s)));
        if(val.back()>0)good=true;
      }
      if(good)rows.push_back({to_string(s),move(val)});
    }
    auto result=solve();
    if(result.empty())return -1;
    leaves+=Audit(g,result).leaves;return int(result.size());
  }
};
#ifdef NDEBUG
#error Enable assertions
#endif
int main(int argc,char**argv){
  ios::sync_with_stdio(false);cin.tie(nullptr);
  string g;ll cnt=0,fail=0,terms=0;array<ll,1000>hist{};
  ll total=0,low=0,base=0,extra=0,upper=0; int edges[50]={},high[50]={};
  while(cin>>g){
    int n=g[0]-63;
    assert((n==13||n==14) && int(g.size())==1+(n*(n-1)/2+5)/6);
    int deg[14]={};int m=0;
    for(int j=1,k=0;j<n;j++) for(int i=0;i<j;i++,k++)
      if((g[1+k/6]-63)&(32>>(k%6))) {deg[i]++;deg[j]++;m++;}
    assert(m<=49);total++;edges[m]++;
    if(m<18){low++;continue;}
    if(*max_element(deg,deg+n)<21-n){
      if(m<=27)base++;
      else if(n==14 && m==28) extra++;
      else upper++;
      continue;
    }
    high[m]++;
    FreeSearch s;s.init(g);s.enumerate();
    int r=s.pass(g,true); if(r<0){s.rows.clear();r=s.pass(g,false);}
    if(r<0){fail++;cout<<g<<"\n";}else{assert(r<1000);hist[r]++;terms+=r;}
    if(++cnt%250000==0)cerr<<cnt<<" processed, "<<fail<<" unresolved\n";
  }
  assert(total==low+base+extra+upper+cnt);
  cerr<<"split "<<total<<" "<<low<<" "<<base<<" "<<extra<<" "<<upper<<" "<<cnt<<"\n";
  for(int i=0;i<50;i++)cerr<<"edge "<<i<<" "<<edges[i]<<" "<<high[i]<<"\n";
  for(int i=0;i<1000;i++)if(hist[i])cerr<<i<<" "<<hist[i]<<"\n";
  cerr<<"leaves "<<leaves<<"\n";cerr<<"summary "<<cnt<<" "<<fail<<" "<<terms<<"\n";
  return 0;
}
