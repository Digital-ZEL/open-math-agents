// Independent transitions by listing paths from each live vertex.
// Keys consist of two counts and the full edge list, with live vertices first.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using Mask=uint64_t;
constexpr int Max=63;
Mask one(int i){return Mask{1}<<i;}
int low(Mask a){return __builtin_ctzll(a);}
int sizeOf(Mask a){return __builtin_popcountll(a);}
int width=6;
struct Position{
    Mask row[Max]{};
    int n,r;
    Mask blocked[10]{}, together[10][9]{};
    explicit Position(const string &s):n(s[0]),r(s[1]){
        for(size_t k=2;k<s.size();k+=2){
            int i=s[k],j=s[k+1];
            row[i]|=one(j);row[j]|=one(i);
        }
    }
    void explore(int start,int v,Mask seen,int length){
        if(v<r && v>start){
            if(length==2||length==3||(width>=5 && length==7)||(width>=6 && length==15)){
                blocked[start]|=one(v);
                blocked[v]|=one(start);
            }
            if(length==2||(width>=5 && length==6)||(width>=6 && length==14)){
                // r denotes a new pivot. It never lies on an old path.
                Mask choices=((one(r)-1)&~seen)|one(r);
                while(choices){
                    together[low(choices)][start]|=one(v);
                    choices&=choices-1;
                }
            }
        }
        if(length==(width<=4 ? 3 : width==5 ? 7 : 15))return;
        Mask rest=row[v]&~seen;
        while(rest){
            int u=low(rest);rest&=rest-1;
            explore(start,u,seen|one(u),length+1);
        }
    }
    string encode(int total,Mask live)const{
        uint64_t a[Max],b[Max];
        int perm[Max],rank[Max];
        for(int i=0;i<total;i++){
            perm[i]=i;
            a[i]=1+sizeOf(row[i])+100*!!(live&one(i));
        }
        for(int j=0;j<8;j++){
            for(int i=0;i<total;i++){
                uint64_t val=a[i]*1610612741;
                for(Mask m=row[i];m;m&=m-1){
                    auto x=a[low(m)];
                    val+=(x+17)*(x^0x9e3779b97f4a7c15ULL);
                }
                b[i]=val;
            }
            copy(b,b+total,a);
        }
        sort(perm,perm+total,[&](int i,int j){
            if(bool(live&one(i))!=bool(live&one(j)))return bool(live&one(i));
            if(a[i]!=a[j])return a[i]<a[j];
            return i<j;
        });
        for(int i=0;i<total;i++)rank[perm[i]]=i;
        string out;out.reserve(4*total);
        out.push_back(total);out.push_back(sizeOf(live));
        for(int i=0;i<total;i++){
            Mask bigger=0;
            for(Mask m=row[perm[i]];m;m&=m-1){
                int j=rank[low(m)];
                if(j>i)bigger|=one(j);
            }
            while(bigger){
                out.push_back(i);out.push_back(low(bigger));bigger&=bigger-1;
            }
        }
        return out;
    }
    template<class Emit>void run(Emit emit){
        for(int i=0;i+1<r;i++)explore(i,i,one(i),0);
        for(int i=0;i<=r;i++){
            int x=i==r?n:i;
            Mask left=(one(r)-1)&~one(i);
            Mask available=left&~blocked[i];
            int used=n+(i==r);
            for(Mask sub=available;;sub=(sub-1)&available){
                Mask s=sub;
                while(s && !(together[i][low(s)]&sub))s&=s-1;
                if(!s){
                    for(int f=width-sizeOf(left);f>=0;--f){
                        if(sizeOf(row[x])+sizeOf(sub)+f<3)break;
                        Mask fresh=one(used+f)-one(used);
                        if(!(left|fresh)){cerr<<"completion\n";exit(2);}
                        Mask extra=sub|fresh;
                        row[x]^=extra;
                        for(Mask m=extra;m;m&=m-1)row[low(m)]^=one(x);
                        emit(encode(used+f,left|fresh));
                        for(Mask m=extra;m;m&=m-1)row[low(m)]^=one(x);
                        row[x]^=extra;
                    }
                }
                if(!sub)break;
            }
        }
    }
};
int main(int argc,char**argv){
    if(argc>1)width=atoi(argv[1]);
    if(width<3||width>8)return 1;
    constexpr int bins=256;
    vector<vector<string>> layer(bins);
    layer[0].push_back(string(2,0));
    for(int depth=0;;depth++){
        size_t count=0;
        string least;
        for(auto &v:layer){
            count+=v.size();
            if(v.size() && (least.empty()||v.front()<least))least=v.front();
        }
        if(count==0){cout<<"exhausted"<<endl;return 0;}
        cout<<depth<<" "<<count;
        for(unsigned char c:least)cout<<" "<<int(c);
        cout<<endl;
        if(depth+width+1>=Max)return 3;
        vector<vector<string>> work(bins*omp_get_max_threads());
        #pragma omp parallel for schedule(dynamic,1)
        for(int i=0;i<bins;i++){
            int start=bins*omp_get_thread_num();
            for(auto &key:layer[i]){
                Position pos(key);
                pos.run([&](string s){
                    work[start+hash<string>{}(s)%bins].push_back(move(s));
                });
            }
            vector<string>().swap(layer[i]);
        }
        #pragma omp parallel for schedule(dynamic,1)
        for(int i=0;i<bins;i++){
            auto &v=layer[i];
            for(size_t k=i;k<work.size();k+=bins)
                for(auto &s:work[k])v.push_back(move(s));
            sort(v.begin(),v.end());
            v.erase(unique(v.begin(),v.end()),v.end());
        }
    }
}
