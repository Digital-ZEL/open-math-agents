#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int n;
U row[64], live,reach[64];
U bit(int i){return U(1)<<i;}
int pop(U& s){int x=__builtin_ctzll(s);s&=s-1;return x;}
void dfs(int v,U used,int depth){
    if(depth && (live&bit(v))){reach[v]|=bit(depth-1);return;}
    for(U m=row[v]&~used;m;){int w=pop(m);dfs(w,used|bit(w),depth+1);}
}
// Bits record path lengths minus one. A legal transition offers
// either all of [a,2a] for a >= 3, or the set H.
bool legal(U r){
    constexpr U H=32280; // {3,4,9,10,11,12,13,14}
    if((r&H)==H)return true;
    for(int a=3;a<=15;a++){
        U mask=bit(2*a+1)-bit(a);
        if((r&mask)==mask)return true;
    }
    return false;
}
set<U> masks;
long tests[2]{},pairsChecked=0;
void test(){
    int ports=__builtin_popcountll(live);
    if(n-ports<(ports==3?4:12))return;
    tests[ports-3]++;
    for(U m=live;m;){
        int x=pop(m);
        fill(reach,reach+n,U(0));
        dfs(x,bit(x),0);
        bool exitFound=false;
        for(U q=live^bit(x);q;){
            int y=pop(q);
            if(!reach[y])throw runtime_error("disconnected ports");
            exitFound|=legal(reach[y]);
            if(x<y){masks.insert(reach[y]);pairsChecked++;}
        }
        if(!exitFound)throw runtime_error("no legal exit");
    }
}
int main(){
    string s;
    while(getline(cin,s))if(s.substr(0,2)=="K "){
        fill(row,row+64,U(0));live=0;n=0;istringstream in(s.substr(2));
        int x;
        while(in>>x){
            if(x<2){if(x) live|=bit(n);n++;}
            else{row[n-1]|=bit(x-2);row[x-2]|=bit(n-1);}
        }
        if(__builtin_popcountll(live)==4)test();
        else{
            assert(__builtin_popcountll(live)==3);
            test();
            live|=bit(n++);
            for(int j=0;j<n;j++)if(!(live&bit(j))){
                row[n-1]=bit(j);row[j]|=bit(n-1);test();row[j]^=bit(n-1);
            }
        }
    }
    cerr<<tests[0]<<" "<<tests[1]<<" "<<pairsChecked<<" "<<masks.size()<<endl;
    for(U r:masks)cout<<r<<endl;
}
