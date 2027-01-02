#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using M=__uint128_t;
M bit(int x){return M(1)<<x;}
int first(M a){return uint64_t(a)?countr_zero(uint64_t(a)):64+countr_zero(uint64_t(a>>64));}
int sizeM(M a){return popcount(uint64_t(a))+popcount(uint64_t(a>>64));}
void need(bool b,const char* m){if(!b){cerr<<m<<endl;exit(4);}}
int getb(ifstream& f){int c=f.get();need(c>=0,"early EOF");return c;}
string readn(ifstream& f,int n){string s(n,0);need(bool(f.read(s.data(),n)),"short row");return s;}
struct Stats{long long free=0,forced=0,kept[4]{},odd[4]{},even[4]{},paths=0;
 void add(const Stats& s){free+=s.free;forced+=s.forced;paths+=s.paths;
 for(int i=0;i<4;i++){kept[i]+=s.kept[i];odd[i]+=s.odd[i];even[i]+=s.even[i];}}
};
struct State{
 M e[74]{},ban[74]{},front=0;
 int force=-1,n=0,k=0,L[8]{},rank[74]{};
 unsigned blocked[2][8]{};
 unsigned char stack[33];
 void decode(const string& key,int step){
   for(unsigned char t:key){
     if(t<2){need(n<74,"bound");if(t){need(k<7,"width");rank[n]=k;L[k++]=n;front|=bit(n);}n++;}
     else{int j=t>=130?t-130:t-4,i=n-1;need(j>=0&&j<i,"token");
       M* r=t>=130?ban:e;r[i]|=bit(j);r[j]|=bit(i);}
   }
   L[k]=n;need(n-k==step&&(!step||k),"stage");
   for(int x=0;x<n;x++)if(front&bit(x))need(e[x]&&sizeM(e[x])<=3&&!(e[x]&front)&&!(ban[x]&~front),"live");
   else need(sizeM(e[x])==3&&!ban[x],"processed");
 }
 void record(const unsigned char* p,int len,Stats& s){
    int x=p[0],y=p[len];
    need(x<n&&y<n&&(bit(x)&front)&&(bit(y)&front),"endpoints");
    int off=len%2?1:2;
    need(len+off==4||len+off==8||len+off==16||len+off==32,"length");
    M used=bit(x);
    for(int j=1;j<=len;j++){
      int v=p[j];need(v<n&&!(bit(v)&used)&&(e[p[j-1]]&bit(v)),"bad path");
      if(j<len&&force<0)need(!(bit(v)&front),"live interior");
      used|=bit(v);
    }
    int i=rank[x],j=rank[y];blocked[off-1][i]|=1u<<j;blocked[off-1][j]|=1u<<i;s.paths++;
 }
#ifndef VERIFY
 bool findPath(int a,int b,M used,int d,int lim,int off){
    stack[d]=a;
    if(a==b)return d+off==4||d+off==8||d+off==16||d+off==32;
    if(d+off>=lim)return false;
    for(M m=e[a]&~used;m;m&=m-1)if(findPath(first(m),b,used|bit(a),d+1,lim,off))return true;
    return false;
 }
 bool find(int i,int j,int off,int limit,string& out,Stats& stats){
    if(!findPath(L[i],L[j],force<0?front&~bit(L[j]):0,0,limit,off))return false;
    int len=1;while(stack[len]!=L[j])len++;
    record(stack,len,stats);
    out.push_back(char(len));out.append((const char*)stack,len+1);return true;
 }
#endif
 void audit(const string& cmds,string& proof,Stats& st){
   for(int i=0;i<k;i++)if(sizeM(e[L[i]])>=2){force=i;break;}
   if(force<0)st.free++;else st.forced++;
#ifdef REUSE
   if(force<0){
      for(size_t pos=0;pos<proof.size();){
        int len=(unsigned char)proof[pos++];
        need(len>=2&&len<=31&&pos+len+1<=proof.size(),"short record");
        record((const unsigned char*)proof.data()+pos,len,st);pos+=len+1;
      }
   }else need(proof.empty(),"unexpected old record");
#endif
#ifdef VERIFY
   for(size_t pos=0;pos<proof.size();){
     int len=(unsigned char)proof[pos++];
     need(len>=2&&len<=31&&pos+len+1<=proof.size(),"path record");
     record((const unsigned char*)proof.data()+pos,len,st);pos+=len+1;
   }
#endif
   bool listed[8][128]{};
   for(size_t r=0;r<cmds.size();r+=4){
     int x=(unsigned char)cmds[r],b=(unsigned char)cmds[r+1],skip=(unsigned char)cmds[r+2],fresh=(unsigned char)cmds[r+3];
     need(x==n||(x<n&&(front&bit(x))),"pivot");
     int i=x==n?k:rank[x];
     int needDegree=i==k?3:3-sizeM(e[x]);
     need((force<0||i==force)&&b<(1<<k)&&!listed[i][b]&&fresh+popcount(unsigned(b))==needDegree&&skip==(force>=0?0:((i==k||!b)?k:i)),"descriptor");
     listed[i][b]=true;
   }
   for(int i=0;i<=k;i++){
     if(force>=0&&i!=force)continue;
     bool unseen=i==k;
     int choices=0;
     for(int j=0;j<k;j++)if(unseen||((force>=0?i!=j:i<j)&&sizeM(e[L[j]])<3&&!(ban[L[i]]&bit(L[j]))))choices|=1<<j;
     for(int b=0;b<(1<<k);b++){
       int fresh=(unseen?3:3-sizeM(e[L[i]]))-popcount(unsigned(b));
       if((b&~choices)||fresh<0||k-(!unseen)+fresh>7){need(!listed[i][b],"ineligible");continue;}
       int t=force>=0?3:unseen?2:(b?1:0);
       if(listed[i][b]){st.kept[t]++;continue;}
       int reason=0;
       if(!unseen&&(blocked[0][i]&b))reason=1;
       for(int j=0;j<k&&!reason;j++)if((b>>j&1)&&(blocked[1][j]&b))reason=2;
#ifndef VERIFY
       for(int cap:{16,32}){
         if(reason)break;
         if(!unseen)for(int j=0;j<k&&!reason;j++)if((b>>j&1)&&find(i,j,1,cap,proof,st))reason=1;
         for(int j=0;j<k&&!reason;j++)if(b>>j&1)for(int l=j+1;l<k&&!reason;l++)
           if((b>>l&1)&&find(j,l,2,cap,proof,st))reason=2;
       }
#endif
       need(reason,"unjustified omission");
       (reason==1?st.odd:st.even)[t]++;
     }
   }
 }
};
int main(int argc,char** argv){
 Stats st;
 int last=argc>1?stoi(argv[1]):60;
 for(int step=0;step<last;step++){
   string id=to_string(step);
   ifstream l("link64/certificate/L"+id,ios::binary),m("raw64/commands/M"+id,ios::binary);
   int w,h,k;need((l>>w>>h>>k)&&w==7&&h==step&&k>0&&k<1800000&&l.get()==10,"header");
   vector<string> keys(k),moves(k),proof(k);
#if defined(VERIFY) || defined(REUSE)
   ifstream in("free64/data/P"+id,ios::binary);
#endif
   for(int i=0;i<k;i++){
     int len=getb(l)*256;len+=getb(l);keys[i]=readn(l,len);
     moves[i]=readn(m,4*getb(m));
#if defined(VERIFY) || defined(REUSE)
     int sz=getb(in)*256;sz+=getb(in);proof[i]=readn(in,sz);
#endif
   }
   need(l.get()==EOF&&m.get()==EOF,"trailing input");
#if defined(VERIFY) || defined(REUSE)
   need(in.get()==EOF,"trailing witness");
#endif
   if(argc>2&&step==0&&string(argv[2])=="omit")moves[0].clear();
   if(argc>2&&step==1&&string(argv[2])=="path"){
     for(auto& p:proof)if(!p.empty()){p[2]=p[1];break;}
   }
   #pragma omp parallel num_threads(6)
   {
     Stats s;
     #pragma omp for schedule(dynamic,128)
     for(int i=0;i<k;i++){State a;a.decode(keys[i],step);a.audit(moves[i],proof[i],s);}
     #pragma omp critical
     st.add(s);
   }
#ifndef VERIFY
   ofstream out("free64/data/T"+id,ios::binary);
   for(auto& p:proof){need(p.size()<65536,"overflow");out.put(p.size()/256);out.put(p.size()%256);out<<p;}
   out.close();need(bool(out),"write");need(!rename(("free64/data/T"+id).c_str(),("free64/data/P"+id).c_str()),"rename");
#endif
   cout<<step<<" "<<st.free<<" "<<st.forced<<" "<<st.paths;
   for(int j=0;j<4;j++)cout<<" "<<st.kept[j]<<" "<<st.odd[j]+st.even[j];
   cout<<endl;
 }
}
