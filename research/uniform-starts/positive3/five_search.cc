// Recover order-five certificates by extending disjoint labelled paths.
// The Python checker independently verifies the resulting integer cubes.
// C++17, one thread. The start is the only argument.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>

using namespace std;
namespace {
constexpr int outputs = 75;
constexpr int X = 75, Y = 76, capacity = 77;
struct Triple { int i, j, sum; };

struct Search {
    // Types of available positions in the target interval.
    // 0 unused, 1 open endpoint, 2 completed vertex, 3 reserved output.
    int degree[capacity]{}, other[capacity]{}, length[capacity]{};
    int nbr[capacity][2]{};
    bool short_done = false, long_done = false;
    int a, long_length;
    int edges_left, vertices_left, mass_left;
    int nodes = 0, node_limit;
    vector<Triple> triples;
    mt19937 &rng;

    explicit Search(int start, mt19937 &gen) : a(start), rng(gen) {
        // For positive starts, the path through X and Y (marked with
        // offset 100) must have 19 ordinary vertices and two terminals.
        long_length = a > 0 ? 121 : 22;
        node_limit = a <= 0 ? 50000 : (a == 25 ? 2500 : 5000);
        edges_left = vertices_left = 37;
        mass_left = 25*(a+37);
        for(int i=0;i<capacity;++i) {
            other[i] = i;
            length[i] = 1;
        }
        degree[X] = degree[Y] = 3;
        if(a <= 0) degree[-a] = 3; // the unique empty line
    }

    bool start(int x=0, int y=0, int z=0, int w=0) {
        if(a > 0) {
            // Vertices 403,440 carry x,y and lose their singleton lines.
            // The old vertex 443 and the new one 400 carry w and z.
            // Reserve their six outputs and represent the short path
            // through w by a virtual X-Y edge, for connectivity only.
            degree[X] = degree[Y] = 1;
            other[X] = nbr[X][0] = Y;
            other[Y] = nbr[Y][0] = X;
            length[X] = length[Y] = 102;
            vertices_left = 34;
            edges_left = 35;
            mass_left -= x+y+z+w;
            for(int t : {z,z+x,z+y,w,w+x,w+y}) {
                int k = t-a;
                if(k<0 || k>=outputs || degree[k]) return false;
                degree[k] = 3;
            }
        }
        for(int i=0;i<outputs;++i) if(!degree[i]) {
            for(int j=i+1;j<(a>0?capacity:outputs);++j) {
                int s = i + (j<outputs ? j+a : j==X ? x : y);
                if(s<0 || s>=outputs || degree[s] || (j<outputs && degree[j])) continue;
                triples.push_back({i,j,s});
            }
        }
        if(a<=0) shuffle(triples.begin(),triples.end(),rng);
        return dfs();
    }

    bool dfs() {
        if(++nodes>node_limit) return false;
        if(edges_left==0) return short_done && long_done && !vertices_left && !mass_left;
        int free_count=0, lo=0, hi=0;
        for(int i=0;i<outputs;i++) if(!degree[i]) {
            if(free_count++<vertices_left) lo+=i+a;
        }
        if(vertices_left<0 || free_count<vertices_left) return false;
        for(int i=outputs-1,q=0;i>=0 && q<vertices_left;--i)
            if(!degree[i]) {hi+=i+a;++q;}
        if(mass_left<lo || mass_left>hi) return false;

        // Count feasible uses of each output, distinguishing a vertex
        // (must acquire two edges) from an edge sum (used exactly once).
        vector<Triple> available;
        available.reserve(triples.size());
        int by_sum[capacity]{}, by_vertex[capacity]{};
        for(auto t : triples) {
            auto [i,j,s] = t;
            if(degree[s] || degree[i]>=2 || degree[j]>=2) continue;
            if(degree[i] && other[i]==j) {
                int n = length[i];
                if(!((n==15 && !short_done) || (n==long_length && !long_done))) continue;
            } else {
                int n = length[i]+length[j];
                if(n>(long_done?15:long_length)) continue;
                if(a>0 && n<100 && n>19) continue;
            }
            available.push_back(t);
            ++by_sum[s]; ++by_vertex[i]; ++by_vertex[j];
        }
        int best=1000000, pick=-1, forced=0;
        for(int i=0;i<capacity;++i) if(degree[i]<2) {
            int score = by_sum[i]+(by_vertex[i]>=2-degree[i] ? by_vertex[i] : 0);
            if(!score) return false;
            if(score<best) {best=score; pick=i;}
            if(!by_sum[i] && !degree[i]) ++forced;
        }
        if(forced>vertices_left || pick<0) return false;
        vector<Triple> options;
        for(auto t : available)
            if(t.sum==pick || ((t.i==pick || t.j==pick) && by_vertex[pick]>=2-degree[pick]))
                options.push_back(t);
        shuffle(options.begin(),options.end(),rng);
        for(auto [i,j,s] : options) {
            int p=other[i], q=other[j], li=length[i], lj=length[j];
            bool close = (p==j);
            if(close) {
                (li==15?short_done:long_done) = true;
            } else {
                other[p]=q; other[q]=p;
                length[p]=length[q]=li+lj;
            }
            int amount=(!degree[i])*(i+a)+(!degree[j])*(j+a);
            int extra=(!degree[i])+(!degree[j]);
            vertices_left -= extra;
            mass_left -= amount;
            nbr[i][degree[i]++]=j; nbr[j][degree[j]++]=i; degree[s]=3;
            --edges_left;
            if(dfs()) return true;
            ++edges_left;
            --degree[i]; --degree[j]; degree[s]=0;
            vertices_left += extra;
            mass_left += amount;
            if(close) {
                (li==15?short_done:long_done) = false;
            } else {
                other[p]=i; other[q]=j; length[p]=li; length[q]=lj;
            }
            if(nodes>=node_limit) return false;
        }
        return false;
    }

    void output() {
        // Positive starts visit X first, so the path runs from X to Y.
        for(int i0=-1;i0<outputs;++i0) {
            int i=i0<0?X:i0;
            if(degree[i]!=2) continue;
            int prev=-1, p=i;
            while(degree[p]==2) {
                if(p<outputs) cout<<p+a<<' ';
                int j=(p==X || nbr[p][0]==prev)?1:0;
                degree[p]=4; prev=p; p=nbr[p][j];
            }
            cout<<'\n';
        }
    }
};
} // namespace

int main(int argc,char**argv) {
    if(argc!=2) return 2;
    int a=atoi(argv[1]);
    if(a< -37 || a>25 || a==0) return 2;
    mt19937 rng(a==25?3:1);
    for(int attempt=0;attempt<120;++attempt) {
        Search search(a,rng);
        if(a<0) {
            if(!search.start()) continue;
        } else {
            auto ri=[&](int lo,int hi){return uniform_int_distribution<int>(lo,hi)(rng);};
            int x=ri(1,30), y=ri(1,30);
            if(x==y) continue;
            int z=ri(a,a+74-max(x,y)), w=ri(a,a+74-max(x,y));
            if(!search.start(x,y,z,w)) continue;
            cout<<x<<' '<<y<<' '<<z<<' '<<w<<'\n';
        }
        search.output();
        return 0;
    }
    return 1;
}
