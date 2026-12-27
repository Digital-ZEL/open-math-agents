// Independent order-four geometry pass. No row or column orbit reduction.
// Enumerate unordered multisets of four planes, then restore all layer permutations.
#include <array>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Bits=uint64_t;
constexpr int full=65535;
int countbits(Bits x) {return __builtin_popcountll(x);}
array<Bits,48> lines;
vector<int> available[9];
int singleton[65536],size_of[65536];
long long labeled[27]={},sorted_masks[27]={};
int best[27]={};
void check(int size,const array<int,4>& layers) {
    Bits mask=0,seen=0;
    for(int i=0;i<4;i++)mask|=Bits(layers[i])<<(16*i);
    for(auto line:lines){
        Bits hit=line&mask;
        auto k=countbits(hit);
        if(k!=1&&k!=2)return;
        if(k==1){
            if(seen&hit)return;
            seen|=hit;
        }
    }
    // Bits seen in precisely one and precisely two visible pairs.
    Bits once=0,twice=0;
    int pairs=0;
    for(auto line:lines) {
        Bits vv=line&seen;
        if(countbits(vv)!=2)continue;
        pairs++;
        assert(!(vv&twice));
        twice|=vv&once;
        once^=vv;
    }
    int q=countbits(twice),p=countbits(once);
    assert(2*q+p==2*pairs && pairs>=240-9*size);
    // Each degree-two cell precedes each degree-one cell when minimizing the sum.
    int cost=q*(q-1)+q*p+p*(p-1)/2;
    int cap=(pairs*(95-pairs)/2-cost)/pairs;
    best[size]=max(best[size],cap);
    int factor=24,run=1;
    for(int i=1;i<4;i++){
        run=layers[i]==layers[i-1]?run+1:1;
        factor/=run;
    }
    labeled[size]+=factor;
    sorted_masks[size]++;
}
void enumerate(int s,int third) {
    int fourth=s-12-third;
    for(int a:available[6]) for(int b:available[6]) {
        if(b<a)continue;
        int u=a|b,v=a&b;
        for(int c:available[third]) {
            if((third==6&&c<b)||(v&c))continue;
            int occupied=u|c;
            int single=occupied^(v|(u&c));
            int forced=(singleton[a]|singleton[b]|singleton[c])&single;
            int need=(full^occupied)|forced;
            int rest=single^forced;
            int r=fourth-countbits(need);
            if(r<0||r>countbits(rest))continue;
            int subset=rest;
            while(true){
                if(countbits(subset)==r) {
                    int d=need|subset;
                    if((third!=fourth||d>=c)&&size_of[d]==fourth)
                        check(s,{a,b,c,d});
                }
                if(!subset)break;
                subset=(subset-1)&rest;
            }
        }
    }
}
int main(){
    for(int x=0;x<4;x++)for(int y=0;y<4;y++)for(int z=0;z<4;z++) {
        Bits b=Bits(1)<<(16*x+4*y+z);
        for(int j:{4*y+z,16+4*x+z,32+4*x+y})lines[j]|=b;
    }
    for(int p=0;p<=full;p++) {
        bool ok=true;
        for(int i=0;i<4;i++)for(int a:{(15<<(4*i))&p,(0x1111<<i)&p}){
            if(countbits(a)==1){
                if(singleton[p]&a)ok=false;
                singleton[p]|=a;
            }else if(countbits(a)!=2)ok=false;
        }
        if(ok) {
            int sz=countbits(p);
            assert(sz>=6&&sz<=8);
            size_of[p]=sz;
            available[sz].push_back(p);
        }
    }
    assert(available[6].size()==576&&available[7].size()==720&&available[8].size()==90);
    enumerate(25,6);
    enumerate(26,6);
    enumerate(26,7);
    for(int s:{25,26})cout<<"support "<<s<<", sorted layers "<<sorted_masks[s]<<", labeled masks "<<labeled[s]<<", largest permitted start "<<best[s]<<endl;
    return best[25]==25&&best[26]==38?0:1;
}
