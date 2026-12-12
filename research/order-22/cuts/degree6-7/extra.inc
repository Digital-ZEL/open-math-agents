 int cost(U s){
   int val=e;FOR(t,s)val-=pc[a[ix(t)]&~s];
   for(int h=0;h<d;h++){U j=J[chosen[h]];int k=pc[j&s];val+=min(k,1+pc[j]-k);}
   return val;
 }
 bool more(){
   for(int i=0;i<L;i++)if(cost(F^cand[i])<=17)return true;
   for(int i=0;i<L;i++)for(int j=0;j<n;j++)if(cost(cand[i]^(1<<j))<=17)return true;
   for(int i=1;i<F;i++)if(cost(i)<=17)return true;
   return false;
 }
