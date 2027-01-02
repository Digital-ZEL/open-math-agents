#define UNIT
#include "wide.cpp"
#include <algorithm>
#include <array>
#include <random>
#include <set>
using namespace std;
long calls,children;
void edge(State& s,int i,int j){s.edge[i]|=at(j);s.edge[j]|=at(i);}
void test(State s,int v,int lo,int hi,Bits defer,int w){
 calls++;
 int n=s.n;
 bool unseen=v==n;
 vector<int> r;
 for(int i=0;i<n;i++)if(i!=v&&s.status(i))r.push_back(i);
 set<Bits> got;
 auto save=[&](const State& h){
   Bits sub=h.edge[v]&s.front;
   if(!got.insert(sub).second)exit(4);
   int fresh=3-sizeOf(s.edge[v])-sizeOf(sub);
   State a=s;
   a.n=n+unseen+fresh;
   a.front=0;
   for(int i=0;i<N;i++)a.ban[i]=0;
   for(int i:r){
     a.front|=at(i);
     if(sub&at(i))edge(a,i,v);
     for(int j:r)if(i!=j&&((s.ban[i]&at(j))||(defer&(at(i)|at(j)))))a.ban[i]|=at(j);
   }
   for(int i=n+unseen;i<a.n;i++){edge(a,v,i);a.front|=at(i);}
   if(h.n!=a.n||h.front!=a.front||!equal(h.ban,h.ban+N,a.ban)||!equal(h.edge,h.edge+N,a.edge))exit(5);
   children++;
 };
 Search(s,w).pivot(v,lo,hi,defer,save);
 set<Bits> want;
 for(int bits=0;bits<(1<<r.size());bits++){
   int f=3-sizeOf(s.edge[v])-popcount(unsigned(bits));
   if(f<lo||f>hi||int(r.size())+f>w)continue;
   Bits targets=0;
   for(int i=0;i<int(r.size());i++)if(bits>>i&1)targets|=at(r[i]);
   if(!unseen&&(targets&(s.ban[v]|defer)))continue;
   want.insert(targets);
 }
 if(want!=got){cerr<<"subset disagreement at call "<<calls<<endl;exit(3);}
}
int main(){
 mt19937 rng(164);
 for(int rep=0;rep<5;rep++)for(int k=0;k<=7;k++){
   State s;s.n=122;
   array<int,7> labels={0,1,62,63,64,65,121};
   shuffle(labels.begin(),labels.end(),rng);
   sort(labels.begin(),labels.begin()+k);
   for(int i=0;i<k;i++){s.front|=at(labels[i]);edge(s,labels[i],10+i);}
   for(int ban=0;ban<(1<<k);ban++){
     State a=s;
     for(int i=0;i<k;i++)for(int j=0;j<i;j++)if(ban>>j&1){
       a.ban[labels[i]]|=at(labels[j]);a.ban[labels[j]]|=at(labels[i]);
     }
     for(int w=max(3,k);w<=7;w++){
       test(a,a.n,0,3,a.front,w);
       Bits defer=0;
       for(int i=0;i<k;i++){
         int v=labels[i];
         test(a,v,0,1,defer,w);
         test(a,v,2,2,a.front^at(v),w);
         State b=a;edge(b,v,22);
         test(b,v,0,1,0,w);
         edge(b,v,23);test(b,v,0,1,0,w);
         defer|=at(v);
       }
     }
   }
 }
 cout<<calls<<" pivots "<<children<<" children"<<endl;
}
