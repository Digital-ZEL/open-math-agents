// Optional affine label search. Use search_labels.py to generate inputs.
// Each edge consumes both endpoints once and the sum twice, out of a
// total allowance of two per affine value. Track connected path lengths
// to force one C22, one C15 and 3*B copies of C4. The local search
// prioritizes closing four-cycles and retains selected edges between runs.
#include <bits/stdc++.h>
using namespace std;
constexpr int NN=350;
int N,B,v[NN],p[5],cnt,adj[NN][2],degz[NN],cl[NN],md,od,na;
struct Edge{int i,j,k;};
struct Mark{Edge e;int f,delta;};
Mark cur[NN];
Edge best[NN],opt[NN];
vector<Edge> edge[NN];
mt19937 rnd(34);
int dd,cyc,longs,score,oscore;int sums[NN][NN];
bool ok(Edge e){return degz[e.i]<2&&degz[e.j]<2&&!degz[e.k];}
bool add(Edge e){
 int i=e.i,j=e.j,k=e.k,a=i,b=j,l=1,m=1;
 if(degz[i]){
  a=adj[i][0];int la=i;l++;
  while(degz[a]==2){int x=adj[a][adj[a][0]==la];la=a;a=x;l++;}
 }
 int flag=0,delta=0;
 if(a==j){
  flag=l==22?2:l==15?1:l==4?4:0;
  if(!flag||(flag<4?(cyc&flag):(cyc/4>=3*B)))return false;
 }else{
  if(degz[j]){
   b=adj[j][0];int lb=j;m++;
   while(degz[b]==2){int x=adj[b][adj[b][0]==lb];lb=b;b=x;m++;}
  }
  if(l+m>((cyc&2)?((cyc&1)?4:15):22))return false;
  delta=(l+m>4?l+m:0)-(l>4?l:0)-(m>4?m:0);
  if(longs+delta>37)return false;
  if(l+m==22||(l+m==15&&(cyc&2))||(l+m==4&&longs>=34)){int z=sums[a][b];if(z<0||z==k||degz[z])return false;}
 }
 adj[i][degz[i]++]=j;adj[j][degz[j]++]=i;degz[k]=2;adj[k][0]=-1;
 cur[dd++]={e,flag,delta};cyc+=flag;longs+=delta;
 return true;
}
void pop(){
 auto [e,flag,delta]=cur[--dd];
 degz[e.i]--;degz[e.j]--;degz[e.k]=0;cyc-=flag;longs-=delta;
}
void show(){
 printf("FOUND ");for(int x:p)printf("%d ",x);printf("\n");
 bool seen[NN]={};
 for(int i=0;i<N;i++){
  if(degz[i]!=2||seen[i]||adj[i][0]<0)continue;
  int z=i,last=-1;
  do{
   seen[z]=1;printf("%d ",v[z]);
   int y=adj[z][adj[z][0]==last];last=z;z=y;
  }while(z!=i);
  printf("\n");
 }
 fflush(stdout);exit(0);
}
void rec(){
 int sc=dd*2+cyc/4; if(sc>score||(sc==score&&rnd()%10==0)){score=sc;
  md=dd;for(int i=0;i<md;i++)best[i]=cur[i].e;
 }
 if(dd==N/2){assert(cyc==3+12*B);show();}
 if(--cnt<0)return;
 int n=1e9,idx=-1;
 for(int r=0;r<na;r++){
  int i=cl[r];if(degz[i]==2)continue;
  int a=0,b=0;
  for(auto e:edge[i]){
   if(ok(e)){
    if(e.k==i)b++;else a++;
    if(a+b>=max(n,2))break;
   }
  }
  int options=b+(a>=(2-degz[i])?a:0);
  if(options==0)return;
  if(options<n){n=options;idx=i;if(n==1)break;}
 }
 if(cyc/4<3*B){
  for(auto e:edge[idx])if(ok(e)&&add(e)){
   if(cur[dd-1].f==4){rec();pop();if(cnt<0)return;continue;}
   if(!cur[dd-1].f&&cur[dd-1].delta==0){
    int a=e.i,b=e.j;
    if(degz[a]==2)a=adj[a][0];
    if(degz[b]==2)b=adj[b][0];
    if((a!=e.i||b!=e.j)&&a!=b&&degz[a]==1&&degz[b]==1){
     int t=sums[a][b];
     if(t>=0&&!degz[t]&&add({a,b,t})){
      rec();pop();if(cnt<0){pop();return;}
     }
     if(a==e.i||b==e.j){
      for(auto ee:edge[a])if(ee.k!=a&&ok(ee)){
       int x=ee.i+ee.j-a;
       int z=sums[b][x];
       if(degz[x]||z<0||degz[z]||z==ee.k)continue;
       if(add(ee)){if(add({b,x,z})){rec();pop();}pop();if(cnt<0){pop();return;}}
      }
     }
    }
   }
   pop();
  }
 }
 for(auto e:edge[idx])if(ok(e)&&add(e)){
  rec();pop();if(cnt<0)return;
 }
}
vector<Edge> all[NN];
void setup(){
 memset(sums,-1,sizeof sums);for(int i=0;i<N;i++)all[i].clear();
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
  int k=lower_bound(v,v+N,v[i]+v[j])-v;
  if(k<N&&v[k]==v[i]+v[j])sums[j][i]=sums[i][j]=k; if(k<N&&v[k]==v[i]+v[j])for(int t:{i,j,k})all[t].push_back({i,j,k});
 }
}
void local(int budget,int iters){
 od=0;oscore=0;
 for(int r=0;r<iters;r++){
  while(dd)pop();
  if(r>0&&rnd()%200!=0){
   Edge saved[NN];copy_n(opt,od,saved); shuffle(opt,opt+od,rnd);
   int n=max(0,od-int(4+rnd()%min(50,od+1)));
   if(rnd()%15!=0){
    int nb[NN][2],deg[NN]={};bool four[NN]={};
    for(int i=0;i<od;i++){auto e=opt[i];nb[e.i][deg[e.i]++]=e.j;nb[e.j][deg[e.j]++]=e.i;}
    for(int i=0;i<N;i++)if(deg[i]==2){
     int j=nb[i][0],k=nb[i][1];if(deg[j]==2&&deg[k]==2&&nb[j][0]+nb[j][1]==nb[k][0]+nb[k][1])four[i]=true;
    }
    int a=partition(opt,opt+od,[&](Edge e){return four[e.i];})-opt;
    int omitted=rnd()%3==0?0:rnd()%min(a+1,7);
    n=max(0,a-omitted);
    int t=min(od-a,int(rnd()%16));
    for(int i=0;i<t;i++)opt[n+i]=opt[a+i];n+=t;
   }
   for(int i=0;i<n;i++){add(opt[i]);}copy_n(saved,od,opt);
  }
  na=0;
  for(int i=0;i<N;i++){
   if(degz[i]==2)continue;
   cl[na++]=i;edge[i].clear();
   for(auto e:all[i])if(ok(e))edge[i].push_back(e);
   shuffle(edge[i].begin(),edge[i].end(),rnd);
  }
  sort(cl,cl+na,[](int a,int b){return edge[a].size()<edge[b].size();});
  score=-1;md=0;cnt=budget;
  rec();
  if(score>=oscore||(score>=oscore-4&&rnd()%50==0)){oscore=score;od=md;copy_n(best,od,opt);}
 }
 while(dd)pop();
}
int main(int argc,char**argv){
 if(argc!=5)return 2;
 B=atoi(argv[1]);if(B<0||B>9)return 2;
 N=74+24*B;
 int budget=atoi(argv[2]),iters=atoi(argv[3]);rnd.seed(atoi(argv[4]));
 vector<array<int,NN+5>> jobs;
 array<int,NN+5> row{};
 while(cin>>row[0]){for(int i=1;i<N+5;i++)if(!(cin>>row[i]))return 2;
  for(int i=5;i<N+5;i++)if(row[i]<1||row[i]>12999||(i>5&&row[i]<=row[i-1]))return 2;
  jobs.push_back(row);}
 shuffle(jobs.begin(),jobs.end(),rnd);
 for(auto r:jobs){
  copy_n(r.begin(),5,p);copy_n(r.begin()+5,N,v);
  setup();local(budget,iters);
  printf("%d %d %d %d %d %d\n",od,p[0],p[1],p[2],p[3],p[4]);fflush(stdout);
 }
}
