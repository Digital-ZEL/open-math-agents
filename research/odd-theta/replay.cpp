// Replay one bounded search with a specified seed. No floating point or library shuffle.
// Only the checked array is mathematical evidence.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
mt19937 g;
int rn(int a){return g()%a;}
int main(int argc,char**argv){
 if (argc != 3) return 2;
 const int n=atoi(argv[1]), last=n-1;
 if (n < 100 || n > 10000) return 2;
 g.seed(atoi(argv[2]));
 vector<int> v(n),c(n*8,1),partner(2*n);
 for(int&i:v)if(!(cin>>i) || i<0 || i>=4*n)return 2;
 for(int i=0;i<last;i++){int a;if(!(cin>>a)||a<0||a>=8*n||!c[a])return 2;c[a]=0;}
 // Fisher-Yates, two draws packed into one bounded integer where possible.
 auto uniform = [](uint32_t limit) -> uint32_t {
    const uint32_t threshold=(uint32_t(0)-limit)%limit;
    uint64_t product;
    do {product=uint64_t(g())*limit;} while (uint32_t(product)<threshold);
    return uint32_t(product>>32);
 };
 int first=2;
 if ((n-2)%2==0) {swap(v[2],v[1+uniform(2)]);first=3;}
 for (int i=first;i<last;i+=2) {
    const int u=uniform(i*(i+1));
    swap(v[i],v[1+u/(i+1)]);
    swap(v[i+1],v[1+u%(i+1)]);
 }
 auto w=[&](int i){return v[i]+v[i+1];};
 int cost=0;
 auto add=[&](int i){cost+=c[w(i)]++!=0;};
 auto del=[&](int i){cost-=--c[w(i)]!=0;};
 for(int i=0;i<last;i++)add(i);

 for(int it=0;it<36000;it++){
   if(!cost){for(int x:v)cout<<x<<" ";cout<<endl;return 0;}
   // Select an edge whose sum is repeated or not requested.
   int a=rn(last);
   while(c[w(a)]<=1)if(++a==last)a=0;
   const int i=a+(!a || (a<last-1&&rn(2)));
   int m=0,d=10000;
   int cut=cost>35?1:0;
   int start=rn(last);
   int prev=cost;
   // First consider reversing the segment between two edges.
   del(a);
   for(int u=0;u<last;u++){
     int j=start+u;if(j>=last)j-=last;
     if(abs(j-a)<=1)continue;
     int s=w(j), z1=v[a]+v[j],z2=v[a+1]+v[j+1];
     int val=cost-(c[s]>1)+(c[z1]>0)+(c[z2]>0 || z1==z2);
     if(val<d){d=val;m=0;}
     if(val==d)partner[m++]=j+n;
     if(val<prev&&cut)break;
   }
   add(a);
   // A second family of moves swaps two internal labels.
   if(d>=prev || !cut){
     del(i);del(i-1);
     for(int j=1;j<last;j++){
       if(abs(j-i)<=1)continue;
       int s=w(j),r=w(j-1);
       int vv=cost-(c[s]>1)-(c[r]>1+(s==r));
       int z1=v[i-1]+v[j],z2=v[i+1]+v[j],z3=v[j-1]+v[i],z4=v[j+1]+v[i];
       int approx=vv+(c[z1]>0)+(c[z2]>0)+(c[z3]>0)+(c[z4]>0);
       if(approx>d && z1!=s && z2!=r)continue;
       --c[s];--c[r];
       int val=vv+(c[z1]!=0)+(c[z2]!=0)+(c[z3]!=0||z3==z1||z3==z2)+(c[z4]!=0||z4==z1||z4==z2);
       ++c[s];++c[r];
       if(val<d){d=val;m=0;}
       if(val==d)partner[m++]=j;
     }
     add(i);add(i-1);
   }
   if(d<=cost||rn(9)==0){
     if(!m)return 2;
     int move=partner[rn(m)];
     if(move<n){
       int j=move;del(i);del(i-1);del(j);del(j-1);
       swap(v[i],v[j]);add(i);add(i-1);add(j);add(j-1);
     }else{
       int j=move-n; if(j<a)swap(j,a);
       del(a);del(j);reverse(v.begin()+a+1,v.begin()+j+1);add(a);add(j);
     }
     assert(cost==d);
   }
 }
 return 1;
}
