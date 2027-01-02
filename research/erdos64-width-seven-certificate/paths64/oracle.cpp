#define UNIT
#include "wide.cpp"
#include <cassert>
#include <random>
using namespace std;
long long graphs,checks,hits;
void verify(bool actual,bool expected,int n,int a,int b,int k){
 if(actual!=expected){cerr<<"mismatch "<<n<<" "<<a<<" "<<b<<" "<<k<<endl;exit(3);}
 ++checks;hits+=actual;
}
void listpaths(const State& s,int a,Bits used,int d,Bits* ends){
 if(d)ends[d]|=at(a);
 if(d==31)return;
 for(int x=0;x<s.n;x++)if((s.edge[a]&at(x))&&!(used&at(x)))
   listpaths(s,x,used|at(x),d+1,ends);
}
void test(State &s,bool small){
 graphs++;
 Bits all=at(s.n)-1;
 s.front=all;
 Search r(s,7);
 for(int a=0;a<s.n;a++){
   Bits other=all^at(a);
   for(Bits pool=other;;pool=(pool-1)&other){
     Bits ends[32]={};
     listpaths(s,a,all^pool,0,ends);
     Bits odd=ends[3]|ends[7]|ends[15],even=ends[2]|ends[6]|ends[14];
     for(Bits want:{other,other&Bits(0x5555555555555555ULL)}){
       verify(r.shortReach(a,pool,15,want)==(odd&want),true,s.n,a,-1,15);
       verify(r.shortReach(a,pool,14,want)==(even&want),true,s.n,a,-1,14);
     }
     if(pool==other){
       verify(r.shortOdd(a)==odd,true,s.n,a,-1,0);
       verify(r.shortOdd(a)==odd,true,s.n,a,-1,0);
     }
     for(Bits m=pool;m;m&=m-1){
       int b=first(m);
       if(small){
         for(int k=1;k<=s.n;k++)
           verify(s.exact(a,b,k,pool^at(b)),ends[k]&at(b),s.n,a,b,k);
       }else for(int k:{30,31})
         verify(s.exact(a,b,k,pool^at(b)),ends[k]&at(b),s.n,a,b,k);
       if(pool==other){
         verify(r.longOdd(a,b),ends[31]&at(b),s.n,a,b,31);
         verify(r.longOdd(b,a),ends[31]&at(b),s.n,b,a,31);
       }
     }
     if(!small||!pool)break;
   }
 }
}
void toggle(State& s,int i,int j){s.edge[i]^=at(j);s.edge[j]^=at(i);}
void gen(State& s,int i,int j){
 if(i==s.n){test(s,true);return;}
 if(i==j){gen(s,i+1,0);return;}
 gen(s,i,j+1);
 if(sizeOf(s.edge[i])<3&&sizeOf(s.edge[j])<3){
   toggle(s,i,j);gen(s,i,j+1);toggle(s,i,j);
 }
}
int main(){
 for(int n=2;n<=6;n++){State s;s.n=n;gen(s,1,0);}
 cout<<"small "<<graphs<<" "<<checks<<endl;
 mt19937 rng(6431);
 for(int n:{31,32,33,64,65,126})for(int rep=0;rep<24;rep++){
   State s;s.n=n;vector<int> p;
   for(int i=0;i<n;i++)p.push_back(i);
   shuffle(p.begin(),p.end(),rng);
   for(int i=1;i<n;i++)toggle(s,p[i-1],p[i]);
   for(int i=0;i<rep%5;i++){
     int a=p[2*i],b=p[n-1-2*i];toggle(s,a,b);
   }
   test(s,false);
 }
 cout<<"total "<<graphs<<" "<<checks<<endl;
}
