// Enumerate cross-neighborhoods for the 11 by 15 cut in the degree-seven reduction.
#include <algorithm>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
int pc(int x) { return __builtin_popcount(x); }
int fst(int x) { return __builtin_ctz(x); }
constexpr int n = 15, s = 11, all = (1 << n) - 1;
int a[16], deg[16], b[16], ds[16], cnt[16], lo[16], hi[16], cubic, cols[16], idx[16], sat[32768],
    sz[32768], edge[32768];
long long stats[20], calls[20];
vector<int> pool[5];
string F, S;
void decode(string g, int N, int *adj, int *d) {
    if (g.size() != size_t(1 + (N * (N - 1) / 2 + 5) / 6) || g[0] != 63 + N)
        throw logic_error("graph6 size");
    int l = 0;
    fill(adj, adj + N, 0);
    for (int i = 0; i < N; i++)
        for (int j = 0; j < i; j++, l++)
            if (((g[1 + l / 6] - 63) >> (5 - l % 6)) & 1) {
                adj[i] |= 1 << j;
                adj[j] |= 1 << i;
            }
    for (int i = 0; i < N; i++)
        d[i] = pc(adj[i]);
    if (*max_element(d, d + N) > 3 || accumulate(d, d + N, 0) != (N == s ? 12 : 40))
        throw logic_error("graph range");
}
// A missing edge in F must have a common neighbor in F or in a column.
void done() {
    stats[5]++;
    for (int i = 0; i < n; i++) {
        int hit = a[i] | (1 << i);
        for (int z = a[i]; z; z &= z - 1)
            hit |= a[fst(z)];
        for (int j = 0; j < s; j++)
            if (cols[j] >> i & 1)
                hit |= cols[j];
        if (hit != all)
            return;
    }
    stats[6]++;
    cout << F << " " << S;
    for (int i = 0; i < s; i++)
        cout << " " << cols[i];
    cout << '\n';
}

void rec(int j, int assigned, int slack = 5) {
    calls[j]++;
    if (j == s)
        return done();
    int v = idx[j], r = ds[v], prev = -1;
    // Vertices with equal open or equal closed neighborhoods may exchange columns.
    for (int ii = 0; ii < j; ii++) {
        int u = idx[ii];
        if ((b[u] ^ (1 << u)) == (b[v] ^ (1 << v)) || b[u] == b[v])
            prev = max(prev, cols[u]);
    }
    // Row bounds, disjointness, and last chances to cover missing cross edges.
    int must = 0, avoid = 0, covered = 0;
    for (int i = 0; i < n; i++) {
        if (cnt[i] == hi[i])
            avoid |= 1 << i;
        if (cnt[i] + s - j == lo[i])
            must |= 1 << i;
    }
    for (int z = b[v] & assigned; z; z &= z - 1) {
        int u = fst(z);
        covered |= cols[u];
        if (!(b[u] & ~(assigned | (1 << v)))) {
            int reach = sat[cols[u]];
            for (int t = b[u] & assigned; t; t &= t - 1)
                reach |= cols[fst(t)];
            must |= all ^ reach;
        }
    }
    avoid |= covered;
    if (avoid & must)
        return;
    bool last = !(b[v] & ~assigned);
    for (int c : pool[r]) {
        if (c < prev || (c & avoid) || (c & must) != must || 7 - r - sz[c] > slack)
            continue;
        if (last && (sat[c] | covered) != all)
            continue;
        bool ok = true;
        for (int z = assigned & ~b[v]; z; z &= z - 1) {
            int u = fst(z), common = c & cols[u];
            if ((!common && !(b[v] & b[u])) || (r + ds[u] >= 1 && pc(common & cubic) >= 4)) {
                ok = false;
                break;
            }
        }
        if (!ok)
            continue;
        cols[v] = c;
        for (int z = c; z; z &= z - 1)
            cnt[fst(z)]++;
        rec(j + 1, assigned | (1 << v), slack - (7 - r - sz[c]));
        for (int z = c; z; z &= z - 1)
            cnt[fst(z)]--;
    }
    return;
}
void pairtest(string sm) {
    S = sm;
    decode(S, s, b, ds);
    int mask = 0;
    for (int j = 0; j < s; j++) {
        int v = -1, best = -1000000;
        for (int i = 0; i < s; i++)
            if (!(mask >> i & 1)) {
                int q = pc(mask & b[i]) * 20000 + (ds[i] ? 10000 : 0) - int(pool[ds[i]].size());
                if (q > best)
                    best = q, v = i;
            }
        if (pool[ds[v]].empty())
            return;
        idx[j] = v;
        mask |= 1 << v;
    }
    stats[3]++;
    return rec(0, 0);
}
void init() {
    decode(F, n, a, deg);
    cubic = 0;
    for (int i = 0; i < n; i++) {
        lo[i] = 4;
        hi[i] = 7 - deg[i];
        if (deg[i] == 3)
            cubic |= 1 << i;
    }
    for (auto &p : pool)
        p.clear();
    // For each independent mask, sat is its closed neighborhood in F.
    for (int mask = 1; mask <= all; mask++) {
        int y = mask & (mask - 1), i = fst(mask);
        edge[mask] = edge[y] + pc(a[i] & mask);
        if (edge[mask])
            continue;
        sz[mask] = pc(mask);
        sat[mask] = sat[y] | a[i] | (1 << i);
        for (int r = 0; r <= 3; r++) {
            int d = r + sz[mask];
            if (d > 7 || sz[mask] < r)
                continue;
            if (r == 0 && sat[mask] != all)
                continue;
            int k = pc(mask & cubic);
            // Replace u in S by three cubic neighbors. Also test the
            // simultaneous cut flip of u and all its cubic neighbors.
            if (r >= 2 && k >= 3)
                continue;
            if (k > sz[mask] - r || (k >= 2 && k <= 4 && k == sz[mask] - r))
                continue;
            // Delete a triple from F and add u. At most 9+min(3,k)
            // internal edges and column hits combined can be lost.
            if (sz[mask] < 3 + min(3, k)) {
                bool bad = false;
                for (int i = 0; i < n && !bad; i++)
                    for (int j = 0; j < i && !bad; j++)
                        for (int l = 0; l < j; l++) {
                            int B = (1 << i) | (1 << j) | (1 << l);
                            if (20 + sz[mask] - deg[i] - deg[j] - deg[l] - pc(B & mask) +
                                    pc(a[i] & B) + pc(a[j] & B & (1 << l)) <
                                14) {
                                bad = true;
                                break;
                            }
                        }
                if (bad)
                    continue;
            }
            pool[r].push_back(mask);
        }
    }
}
int main(int argc, char **argv) {
    if (argc != 2)
        return 2;
    ifstream in(argv[1]);
    vector<string> sm;
    string g;
    while (in >> g)
        sm.push_back(g);
    if (!in.eof() || sm.size() != 34)
        throw logic_error("small sides");
    while (cin >> F) {
        stats[0]++;
        init();
        // Six edges on eleven vertices require a degree of at least two.
        if (pool[2].empty() && pool[3].empty())
            continue;
        stats[1]++;

        for (auto &sg : sm)
            pairtest(sg);
    }
    if (!cin.eof() || !stats[0])
        throw logic_error("large sides");
    cerr << "large " << stats[0] << " eligible " << stats[1] << " pairs_started " << stats[3]
         << " assigned " << stats[5] << " terminal " << stats[6] << "\ndepths";
    for (int i = 0; i <= s; i++)
        cerr << " " << calls[i];
    cerr << endl;
}
