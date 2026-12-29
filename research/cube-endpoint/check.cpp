// Check exported cube rows. Compile with assertions enabled.
#include <cstdlib>
#include <vector>
#include <iostream>
#include <cassert>
using namespace std;
struct Row{int v[6][2];};
struct Data{int f,mv;vector<Row> rows;};
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int count;cin>>count;vector<Data> data(count);
 for(auto &d:data){
    cin>>d.f>>d.mv;d.rows.resize(d.f+d.mv);
    for(auto&r:d.rows)for(auto&v:r.v)cin>>v[0]>>v[1];
 }
 int n,a,id,q,w,t;
 long long arrays=0,lines=0;
 vector<int> s;vector<unsigned char> seen;
 int pos[6][3]={{1,0,0},{1,1,0},{0,1,0},{0,1,1},{0,0,1},{1,0,1}};
 int pieces; while(cin>>n>>a>>t>>pieces){
    assert(n>=6 && n<=210 && n%2==0 && pieces>0 && (a==t || a==1-3*n*n-t));
    int k=n/2,B=n*n;
    s.assign(3*B,0);seen.assign(3*B,0);
    int row=0; for(int p=0;p<pieces;++p){
    if (!(cin>>id>>q>>w)) return 2; assert(w>0); int shift=12*row;
    auto&d=data.at(id);
    int m=(q-d.f)/d.mv;
    assert(m>=0&&m*d.mv+d.f==q&&w%2==1);

    for(int r=0;r<d.f+d.mv;++r){
      auto &v=d.rows[r].v;
      for(int l=0;l<(r<d.f?1:m);++l)for(int z=0;z<w;++z){
        int x=row/k,y=row%k,h=(x+y)%k;
        row++;
        for(int j=0;j<6;++j){
          int i1=2*x+pos[j][0],i2=2*y+pos[j][1],i3=2*h+pos[j][2];
          int offset=j%2?(z+w/2)%w:z;
          int value=(a==t?1:-1)*(t+offset+shift+w*(v[j][0]*m+v[j][1]+(j%3==2?-2:1)*l));
          assert(value && i1<n && abs(value)<1000000);
          s[i1*n+i2]+=value;
          s[B+i2*n+i3]+=value;
          s[2*B+i3*n+i1]+=value;
        }
      }
    }
    }
    assert(row==k*k);
    for(int val:s){int index=val-a;assert(index>=0&&index<3*B&&!seen[index]);seen[index]=1;}
    arrays++;lines+=3*B;

 }
 assert(cin.eof() && arrays==243682 && lines==17277134736LL);
 cout<<arrays<<" "<<lines<<endl;
}
