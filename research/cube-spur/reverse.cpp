// Backward cover check, independent of the sparse induction.
// Read the same seed metadata and (start, cycle cutoff, half-side cutoff) rows.
#include <iostream>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include <stdexcept>
#include <algorithm>
using namespace std;
using I=int64_t;
struct Entry { int c,b,r0,parity; };
vector<Entry> table;
unordered_map<I,bool> memo;
I t,nodes=0;
void check(bool yes){if(!yes)throw runtime_error("invalid input or terminal test");}
bool cover(I n);
bool last(I n,I w,I z){
    if(w>n)return false;
    I endpoint=z/w;
    for(auto [c,b,r0,parity]:table){
        I num=endpoint+1-2*b;
        if(num<0)continue;
        I r=num/(24+c);
        if(r<r0||w*r>n||(parity!=-1&&r%2!=parity))continue;
        I start=(c*r+1)/2+b;
        if(start<1||start>3*r)continue;
        I u=n-r*w;
        if(t+12*u!=start*w-w/2)continue;
        if(cover(u))return true;
    }
    return false;
}
bool cover(I n){
    if(!n)return true;
    if(3*n<t)return false;
    auto f=memo.find(n);
    if(f!=memo.end())return f->second;
    nodes++;
    I z=24*n+2*t-1;
    for(I w=1;w*w<=z;w+=2){
        if(z%w)continue;
        if(last(n,w,z)||last(n,z/w,z))return memo[n]=true;
    }
    return memo[n]=false;
}
int main(){
    int count;
    check(bool(cin>>count)&&count>0&&count<=1000);
    for(int i=0;i<count;i++){
        int c,l,h,r,p;
        check(bool(cin>>c>>l>>h>>r>>p)&&0<=c&&c<=6&&-100<=l&&l<=h&&h<=100&&r>=1&&r<=1000&&p>=-1&&p<=1);
        for(int b=l;b<=h;b++)table.push_back({c,b,r,p});
    }
    check(bool(cin>>count)&&count>=1);
    while(count--){
        I a,k;
        check(bool(cin>>t>>a>>k)&&7<=t&&t<=100000&&4<=a&&a<=400000000&&3<=k&&k<=50000);
        nodes=0;memo.clear();
        bool prev=k>3 && cover((k-1)*(k-1));
        bool here=cover(k*k);
        bool cycleprev=a>4 && cover(a-1);
        bool cyclehere=cover(a);
        cout<<t<<" "<<a<<" "<<k<<" "<<prev<<" "<<here<<" "<<cycleprev<<" "<<cyclehere<<" "<<nodes<<"\n"<<flush;
        check(!prev&&here&&!cycleprev&&cyclehere);
    }
    cin>>ws;check(cin.eof());
}
