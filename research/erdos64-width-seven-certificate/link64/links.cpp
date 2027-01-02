#define UNIT
#ifdef WRITE_LINKS
#include "producer.cpp"
#else
#include "../seven/moves.cpp"
#endif
#include <cstdlib>
using namespace std;
[[noreturn]] void fail(const char* why){cerr<<why<<endl;exit(7);}
void require(bool ok,const char* why){if(!ok)fail(why);}
using Layer=vector<string>;
Layer readLayer(int step){
 if(step==60)return {};
 ifstream f("L"+to_string(step),ios::binary);
 int w,i,count;
 require((f>>w>>i>>count)&&w==7&&step==i&&count>0&&count<=1750000&&f.get()==10,"header");
 Layer rows;
 while(count--){
   int hi=f.get(),lo=f.get();
   require(hi>=0&&lo>=0&&hi<=2,"length");
   string key(hi*256+lo,0);
   require(bool(f.read(key.data(),key.size())),"truncated key");
   int n=0,last=0;
   for(unsigned char c:key){
     if(c<2){n++;last=1;}
     else{
       int j=c>=130?c-130:c-4;
       require(c>last&&j>=0&&j<n-1,"bad row token");
       last=c;
     }
   }
   require(n>=step&&n<=step+7&&(!step||n>step)&&n+4<=N,"vertex count");
   require(rows.empty()||rows.back()<key,"unordered keys");
   rows.push_back(move(key));
 }
 require(f.get()==EOF,"trailing bytes");
 if(!step)require(rows.size()==1&&rows[0].empty(),"root");
 return rows;
}
void put(string& buf,unsigned x){for(int i=0;i<4;i++)buf.push_back(char(x>>(8*i)));}
unsigned get(const string& buf,size_t& pos){
 require(pos+4<=buf.size(),"short record");
 unsigned x=0;
 for(int j=0;j<4;j++)x|=unsigned((unsigned char)buf[pos++])<<(8*j);
 return x;
}
string raw(const State& h){
 string s;
 s.push_back(char(h.n));
 auto add=[&](Bits b){for(int d=0;d<(h.n+7)/8;d++)s.push_back(char(b>>(8*d)));};
 add(h.front);
 for(int i=0;i<h.n;i++){add(h.edge[i]);add(h.ban[i]);}
 return s;
}
// The reader receives the complete permutation as data. It never calls pack.
void validate(const State& h,const string& key,const string& buf,size_t& pos){
 require(pos+h.n<=buf.size(),"short permutation");
 int id[N],inv[N];
 Bits used=0;
 for(int i=0;i<h.n;i++){
   unsigned u=(unsigned char)buf[pos++];
   require(u<unsigned(h.n)&&!(used&at(u)),"invalid permutation");
   used|=at(u);id[i]=u;inv[u]=i;
 }
 size_t cursor=0;
 auto expect=[&](int c){require(cursor<key.size()&&(unsigned char)key[cursor++]==c,"wrong child key");};
 for(int i=0;i<h.n;i++){
   int u=id[i];
   expect((h.front>>u)&1);
   auto emit=[&](Bits m,int offset){
     Bits earlier=0;
     for(;m;m&=m-1){
       int v=first(m);
       require(v<h.n,"range");
       if(inv[v]<i)earlier|=at(inv[v]);
     }
     for(;earlier;earlier&=earlier-1)expect(offset+first(earlier));
   };
   emit(h.edge[u],4);emit(h.ban[u],130);
 }
 require(cursor==key.size(),"key length");
}
int main(int argc,char** argv){
 int stop=argc==2?stoi(argv[1]):60;
 auto current=readLayer(0);
 long total=0,links=0;
 for(int step=0;step<stop;step++){
   auto next=readLayer(step+1);
   string path="W"+to_string(step);
   vector<string> blocks(current.size());
#ifndef WRITE_LINKS
   ifstream in(path,ios::binary);
   for(auto& b:blocks){
     string head(4,0);size_t p=0;
     require(bool(in.read(head.data(),4)),"missing parent");
     unsigned len=get(head,p);require(len<100000,"oversize");
     b.resize(len);require(bool(in.read(b.data(),len)),"short block");
   }
   require(in.get()==EOF,"extra records");
#endif
   vector<unsigned char> reached(next.size());
   long count=0;
   #pragma omp parallel for schedule(dynamic,128) num_threads(6) reduction(+:count)
   for(size_t i=0;i<current.size();i++){
     State s(current[i]);
     require(s.n-sizeOf(s.front)==step&&sizeOf(s.front)<=7,"width");
     for(int u=0;u<s.n;u++){
       int deg=sizeOf(s.edge[u]);
       require(deg<=3&&!(s.ban[u]&~s.front),"degree or bans");
       if(s.status(u))require(deg&&!(s.edge[u]&s.front),"frontier");
       else require(deg==3&&!s.ban[u],"processed");
     }
     vector<pair<string,State>> children;
     Search{s,7}.advance([&](const State& h){
        require(h.front&&h.n<=N,"completion or overflow");
        children.emplace_back(raw(h),h);
     });
     vector<size_t> order;
     for(size_t j=0;j<children.size();j++)order.push_back(j);
     sort(order.begin(),order.end(),[&](size_t a,size_t b){return children[a].first<children[b].first;});
     string& b=blocks[i];size_t p=0;
     for(auto j:order){
       auto& h=children[j].second;
#ifdef WRITE_LINKS
       string perm;
       auto key=h.pack(&perm);
       auto it=lower_bound(next.begin(),next.end(),key);
       require(it!=next.end()&&*it==key,"absent successor");
       put(b,it-next.begin());b+=perm;
#endif
       unsigned k=get(b,p);require(k<next.size(),"index");
       validate(h,next[k],b,p);
       #pragma omp atomic write
       reached[k]=1;
       count++;
     }
     require(p==b.size(),"extra link");
   }
   require(find(reached.begin(),reached.end(),0)==reached.end(),"unreached key");
#ifdef WRITE_LINKS
   ofstream out(path,ios::binary);
   for(auto& b:blocks){string a;put(a,b.size());out<<a<<b;}
   out.close();require(bool(out),"write");
#endif
   total+=current.size();links+=count;
   cout<<step<<' '<<current.size()<<' '<<count<<' '<<next.size()<<endl;
   current.swap(next);
 }
 cout<<"checked "<<total<<" "<<links<<endl;
}
