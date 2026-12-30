// C++17. Original route cells 0..8, then outside cells 9..14.
// Copy the partial matching and pending tasks on each branch.
#include <array>
#include <vector>
#include <bitset>
#include <iostream>
#include <cassert>
#include <cstdlib>
#include <algorithm>
using namespace std;
constexpr int N=15*9;
int port(int v,int delta){return v-v%9+(v%9+delta+9)%9;}
using Set=bitset<129>;
bool hits(const Set &s){
    for(int k=4;k<=128;k*=2)if(s[k])return true;
    return false;
}
Set extend(const Set &s,const char* costs){
    Set t;
    while(*costs)t|=s<<(*costs++-'0');
    return t;
}
const vector<const char*> A={"38","47","259","269","456789"},B={"29","3678"};
bool possible(Set lengths,int cell){
    for(auto c:{"29","38","47","56"})if(!hits(extend(lengths,c)))return true;
    if(cell<8)for(auto c:(cell%2?A:B))
        if(possible(extend(lengths,c),cell+1))return true;
    return false;
}
struct Task {int v, phase;}; // 0 ordinary, 1 check A alternatives, 2 check B alternatives
// Rotations make the first contact with each outside cell port zero.
// At most four primary plus two alternative exits need outside cells.
struct State {
    array<int,N> edge;
    int last, outside=0;
    vector<Task> pending;
    State(int n):last(n){
        edge.fill(-1);
        if(n)join(0,9); // terminal entry 0. Oldest exit 0.
        pending={{0,1},{2,0},{7,0},{3,0},{6,0}};
    }
    bool chord(int v)const{return edge[v]>=0&&v/9==edge[v]/9;}
    bool join(int u,int v){
        if(edge[u]>=0||edge[v]>=0)return false;
        edge[u]=v;edge[v]=u;
        return true;
    }
    void follow(int u){
        int v=edge[u];
        if(u<9 && v>=81){
            pending.push_back({v,2});
            for(int d:{1,-1})pending.push_back({port(v,d),0});
        }
    }
};
struct Paths {
    const State &state;
    array<Set,N> dist{};
    bool used[N]={};
    void walk(int v,int n){
        if(n>=128)return;
        dist[v].set(n);
        used[v]=true;
        for(int w:{port(v,1),port(v,-1),state.edge[v]})
            if(w>=0&&!used[w])walk(w,n+1);
        used[v]=false;
    }
    Paths(const State &s,int u):state(s){walk(u,0);}
};
long long nodes,frontiers;
bool search(State s);
// Grow the original route backwards only when a pending link needs a new
// target beyond the current oldest cell. Each row lists an entry and
// zero, one or two witness chords normalized relative to exit 0.
const vector<vector<int>> first={
    {2},{3},{1,2,6},{1,3,7},{1,4,8},{1,7,2},{1,8,3},
    {4,3,7,5,1},{4,3,8,5,1}
};
const vector<vector<int>> second={{1},{2,1,5},{2,1,6}};
bool farther(const State &s,int u,const Paths &paths){
    if(s.last==0||s.last==8)return false;
    int x=9*s.last;
    for(auto &r:(s.last%2?first:second)){
        State t=s;
        int v=x+r[0];
        if(!t.join(v,x+9))continue;
        bool ok=true;
        for(unsigned k=1;k<r.size();k+=2)ok &= t.join(x+r[k],x+r[k+1]);
        if(!ok)continue;
        ++t.last;
        // The path to v uses only exposed cells. Cross one matching
        // edge, then test every possible remaining cost word.
        if(t.last>2 && !possible(paths.dist[v]<<1,t.last))continue;
        ++frontiers;
        Paths p(t,u);
        for(int w=x+10;w<x+18;w++){
            if(hits(p.dist[w]<<1))continue;
            State child=t;
            if(child.join(u,w)&&search(child))return true;
        }
        if(farther(t,u,p))return true;
    }
    return false;
}
bool search(State s){
    ++nodes;
    if(s.pending.empty())return true;
    auto [u,phase]=s.pending.back();
    s.pending.pop_back();
    // A chord at a primary exit enables the adjacent exits. If both
    // are themselves chord endpoints, enable distances four instead.
    if(phase==1){
        if(s.chord(2)||s.chord(7)||s.chord(3)||s.chord(6)){
            if(s.chord(1)&&s.chord(8)){
                for(int v:{4,5})s.pending.push_back({v,0});
            }else{
                s.pending.push_back({0,3});
                for(int v:{1,8})s.pending.push_back({v,0});
            }
        }
        return search(s);
    }
    if(phase==3){
        if(s.chord(1)&&s.chord(8))
            for(int v:{4,5})s.pending.push_back({v,0});
        return search(s);
    }
    // At B, each chorded neighbor unlocks the next port on its side.
    if(phase==2){
        for(int d:{1,-1})if(s.chord(port(u,d)))
            s.pending.push_back({port(u,2*d),0});
        return search(s);
    }
    if(s.edge[u]>=0){s.follow(u);return search(s);}
    Paths p(s,u);
    for(int v=0;v<N;v++){
        if(s.edge[v]>=0||hits(p.dist[v]<<1))continue;
        if(u/9==v/9){
            if(abs(v-u)!=4&&abs(v-u)!=5)continue;
        }else if(v/9>s.last){
            if(u>=9||v<81||v>81+9*s.outside)continue;
        }
        State child=s;
        if(v==81+9*s.outside)++child.outside;
        if(!child.join(u,v))abort();
        child.follow(u);
        if(search(child))return true;
    }
    return farther(s,u,p);
}
int main(){
    State control(1);
    control.pending={{2,0}};
    if(!search(control))return 2;
    for(int n:{0,1}){
        nodes=frontiers=0;
        if(search(State(n))){cout<<"survivor "<<n<<endl;return 1;}
        cout<<n<<" "<<nodes<<" "<<frontiers<<endl;
    }
}
