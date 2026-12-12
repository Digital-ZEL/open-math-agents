#include "extra.inc"
 using B=uint64_t;
 B at[15]={},has[128],ok[64];
 int chosen[7],num=0,P=0,first[128],other[128];U cap[15];
 using Wide=__uint128_t;
 Wide provides[64]={};int calls=0;
 bool cuts(int depth){
  for(int i=0;i<L;i++){
   int val=b[i],worst=0;
   for(int h=0;h<depth;h++){U j=J[chosen[h]];int k=pc[j&cand[i]];val+=min(k,1+pc[j]-k);}
   if(val>17)continue;
   if(depth==d)return true;
   int lim=(17-val)/(d-depth);
   if(lim>=3)return true;
   if(lim<1)continue;
   bool safe=true;
   for(int h=0;h<M;h++){int k=pc[J[h]&cand[i]];if(min(k,1+pc[J[h]]-k)>lim){safe=false;break;}}
   if(safe)return true;
  }
  return false;
 }
 bool branch(int depth,Wide need,B avail){
  if(++calls>10000)return false;
  if(depth>=2 && cuts(depth))return true;
  if(depth==d)return need!=0||more();
  B choices=avail;
  if(need){
    int z=999;
    for(Wide w=need;w;w&=w-1){
      int p=(B)w?__builtin_ctzll((B)w):64+__builtin_ctzll((B)(w>>64));
      B c=has[p]&avail;
      if(!c)return true;
      int t=__builtin_popcountll(c);if(t<z){z=t;choices=c;if(z==1)break;}
    }
  }
  while(choices){
    int h=__builtin_ctzll(choices);choices&=choices-1;
    chosen[depth]=h;B q=avail;
    FOR(t,J[h])if(--cap[ix(t)]==0)q&=~at[ix(t)];
    if(!branch(depth+1,need&~provides[h],q))return false;
    FOR(t,J[h])++cap[ix(t)];
    avail&=~(B(1)<<h);
  }
  return true;
 }
 int exact(){
  if(M>64)return 9;
  for(int h=0;h<M;h++)FOR(t,J[h])at[ix(t)]|=B(1)<<h;
  for(int i=0;i<n;i++){
   cap[i]=d-deg[i];
   U mask=F^a[i];FOR(t,a[i])mask&=~a[ix(t)];
   mask|=1u<<i;
   FOR(t,mask&~((1u<<i)-1)){
    B x=at[i]&at[ix(t)];if(!x)return 6;
    if(P>=128)abort();
    has[P]=x;
    for(;x;x&=x-1)provides[__builtin_ctzll(x)]|=Wide(1)<<P;
    P++;
   }
  }
  return branch(0,(Wide(1)<<P)-1,~B(0)>>(64-M))?7:9;
 }
