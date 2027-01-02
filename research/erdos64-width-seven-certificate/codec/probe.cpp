#include <cassert>
#include <random>
int saved[126];
#define UNIT
#include "instrumented.cpp"
long long cases=0;
void check(const State& s){
 auto b=s.pack();
 State h(b);
 assert(h.n==s.n);
 Bits used=0;
 for(int i=0;i<s.n;i++){
   assert(saved[i]>=0&&saved[i]<s.n&&!(used&at(saved[i])));
   used|=at(saved[i]);
 }
 std::string want;
 for(int i=0;i<s.n;i++){
   int u=saved[i];
   want.push_back(s.status(u));
   assert(h.status(i)==s.status(u));
   Bits edges=0,bans=0;
   for(int j=0;j<s.n;j++){
     if(s.edge[u]&at(saved[j])){
       edges|=at(j);
       if(j<i)want.push_back(4+j);
     }
   }
   for(int j=0;j<s.n;j++){
     if(s.ban[u]&at(saved[j])){
       bans|=at(j);
       if(j<i)want.push_back(130+j);
     }
   }
   assert(h.edge[i]==edges&&h.ban[i]==bans);
 }
 assert(want==b);
 cases++;
}
void visit(State& s,int i,int j){
 if(i>=s.n){
   for(s.front=0;s.front<at(s.n);s.front++)check(s);
   return;
 }
 if(j==i){visit(s,i+1,0);return;}
 visit(s,i,j+1);
 for(auto row:{s.edge,s.ban}){
   row[i]|=at(j);row[j]|=at(i);
   visit(s,i,j+1);
   row[i]^=at(j);row[j]^=at(i);
 }
}
int main(){
 for(int n=0;n<=5;n++){
   State s;s.n=n;visit(s,1,0);
 }
 std::cout<<"small "<<cases<<std::endl;
 std::mt19937_64 rng(640126);
 for(int n=6;n<=126;n++)for(int k=0;k<32;k++){
   State s;s.n=n;
   for(int i=0;i<n;i++){
     if(rng()%2)s.front|=at(i);
     for(int j=0;j<i;j++){
       auto x=k<2?k+1:rng()%4;
       if(x==1||x==3){s.edge[i]|=at(j);s.edge[j]|=at(i);}
       if(x==2||x==3){s.ban[i]|=at(j);s.ban[j]|=at(i);}
     }
   }
   check(s);
 }
 std::cout<<"total "<<cases<<std::endl;
}
