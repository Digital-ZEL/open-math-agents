#include <algorithm>
#include <iostream>
using namespace std;
int s[6],a[6],v[6],e[6];
bool fits(int *arr,int x,int y,int sign){
 if(x>y)swap(x,y);
 if(x<0||y>6||x==y)return false;
 int w=60/(y-x);
 if(sign==1)for(int i=x;i<y;i++)if(arr[i]+w>60)return false;
 for(int i=x;i<y;i++)arr[i]+=sign*w;
 return true;
}
void gen(int i){
 if(i==6){
 if(!fits(e,a[5]+a[0]-3,a[5]+a[0]+s[5]+s[0]-3,1))return;
 for(int j=0;j<6;j++){cout<<a[j]<<" "<<s[j]<<" ";}
 cout<<"\n";
 fits(e,a[5]+a[0]-3,a[5]+a[0]+s[5]+s[0]-3,-1);return;}
 for(int x=0;x<=6;x++)for(int y=0;y<=6;y++){
 if(!i && (x!=0||y==0))continue;
 if(!fits(v,x,y,1))continue;
 a[i]=x;s[i]=y-x;
 int u=i?x+a[i-1]-3:0,b=i?y+a[i-1]+s[i-1]-3:0;
 if(!i||fits(e,u,b,1)){
 gen(i+1);
 if(i)fits(e,u,b,-1);}
 fits(v,x,y,-1);
 }}
int main(){gen(0);}
