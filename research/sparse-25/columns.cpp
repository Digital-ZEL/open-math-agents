// Complete the surviving 10 by 14 cuts by assigning one independent column per vertex in S.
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
constexpr int n = 14, s = 10, all = (1 << n) - 1;
int a[16], deg[16], b[16], ds[16], cnt[16], lo[16], hi[16], cubic, cols[16], idx[16], sat[16384],
    sz[16384], edge[16384];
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
    if (*max_element(d, d + N) > (N == s ? 4 : 3) || accumulate(d, d + N, 0) != (N == s ? 8 : 36))
        throw logic_error("graph range");
}
// Final degree-six rule and coverage of nonedges within F.
void done() {
    stats[5]++;
    for (int i = 0; i < n; i++)
        if (cnt[i] + deg[i] == 6) {
            for (int z = a[i]; z; z &= z - 1) {
                int t = fst(z);
                if (cnt[t] + deg[t] != 8)
                    return;
            }
            for (int j = 0; j < s; j++)
                if ((cols[j] >> i & 1) && ds[j] + pc(cols[j]) != 8)
                    return;
        }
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
void rec(int j, int assigned) {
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
    for (int c : pool[r]) {
        if (c < prev)
            continue;
        int d = sz[c] + r;
        bool ok = true;
        int reach = sat[c];
        for (int ii = 0; ii < j; ii++) {
            int u = idx[ii];
            if (b[v] >> u & 1) {
                if (c & cols[u] || (d == 6 && sz[cols[u]] + ds[u] < 8) ||
                    (d < 8 && sz[cols[u]] + ds[u] == 6)) {
                    ok = false;
                    break;
                }
                reach |= cols[u];
                // Once all S-neighbors of u have columns, its nonedges into F
                // must already have a two-edge path.
                int rr = sat[cols[u]] | c;
                if (!(b[u] & ~(assigned | (1 << v)))) {
                    for (int z = b[u] & assigned; z; z &= z - 1)
                        rr |= cols[fst(z)];
                    if (rr != all) {
                        ok = false;
                        break;
                    }
                }
            } else {
                if (!(b[v] & b[u]) && !(c & cols[u])) {
                    ok = false;
                    break;
                }
                if (r + ds[u] >= 1 && pc(c & cols[u] & cubic) >= 4) {
                    ok = false;
                    break;
                }
            }
        }
        if (!ok || (!(b[v] & ~assigned) && reach != all))
            continue;
        int left = s - 1 - j;
        for (int i = 0; i < n; i++) {
            int t = cnt[i] + (c >> i & 1);
            if (t > hi[i] || t + left < lo[i]) {
                ok = false;
                break;
            }
        }
        if (!ok)
            continue;
        cols[v] = c;
        for (int z = c; z; z &= z - 1)
            cnt[fst(z)]++;
        rec(j + 1, assigned | (1 << v));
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
                int q = pc(mask & b[i]) * 5000 + (ds[i] ? 0 : 1000) - int(pool[ds[i]].size());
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
        lo[i] = max(6 - deg[i], 4);
        hi[i] = deg[i] == 3 ? 4 : 8 - deg[i];
        if (deg[i] == 3)
            cubic |= 1 << i;
    }
    for (int i = 0; i < n; i++)
        for (int z = a[i]; z; z &= z - 1)
            if (hi[fst(z)] + deg[fst(z)] < 8)
                lo[i] = max(lo[i], 7 - deg[i]);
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
        for (int r = 0; r <= 4; r++) {
            int d = r + sz[mask];
            if (d < 6 || d > 8 || sz[mask] < r)
                continue;
            if (r == 0 && sat[mask] != all)
                continue;
            if (d == 6 && (mask & cubic))
                continue;
            if (r >= 2 && pc(mask & cubic) >= 3)
                continue;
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
    if (!in.eof() || sm.size() != 9)
        throw logic_error("small sides");
    while (cin >> F) {
        stats[0]++;
        init();
        if (pool[0].empty())
            continue; // A graph with ten vertices and four edges has isolates.
        stats[1]++;
        for (auto &sg : sm)
            pairtest(sg);
    }
    if (!cin.eof() || !stats[0])
        throw logic_error("large sides");
    cerr << "large " << stats[0] << " isolate_possible " << stats[1] << " pairs_started "
         << stats[3] << " assigned " << stats[5] << " terminal " << stats[6] << "\ndepths";
    for (int i = 0; i <= s; i++)
        cerr << " " << calls[i];
    cerr << endl;
}
