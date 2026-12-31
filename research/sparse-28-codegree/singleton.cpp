#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
inline int pc(int m) { return __builtin_popcount(m); }
inline int first(int m) { return __builtin_ctz(m); }
inline int bit(int j) { return 1 << j; }
int sq(int n) { return n * n; }
const int n = 11, full = 2047;
using Row = array<int, n>;
using Side = array<int, 7>;
Row g, a, b, d, tw, mx, ord;
int edges[2048], cap[2048], low[2048], load[2048], limit[2048], alpha[2048], O, q, P, id;
vector<int> supports;
long long ct[16];
struct Part {
    int h[7];
    int sum = 0;
    bool ok[8][22] = {};
};
vector<Part> parts[25];
void makeparts(int k, Part z, int p) {
    if (k == 7) {
        if (p < 19 || p > 24 || z.h[6] > p - 16)
            return;
        for (int t = 0; t < 128; t++) {
            int m = 0;
            for (int j = 0; j < 7; j++)
                if (t >> j & 1)
                    m += z.h[j] - 1;
            for (int v = 0; v <= 18; v++)
                if (m + v >= 16 && m + v <= 18)
                    z.ok[pc(t)][v] = true;
        }
        parts[p].push_back(z);
        return;
    }
    for (int v = k ? z.h[k - 1] : 1; v <= 7 && p + (7 - k) * v <= 24; v++) {
        z.h[k] = v;
        z.sum += sq(v - 3);
        makeparts(k + 1, z, p + v);
        z.sum -= sq(v - 3);
    }
}
int need(int s, int c) {
    int minload = 0;
    for (int z = 0; z <= 1; z++) {
        int k = 13 - s - z, t = 16 - c - z * k;
        if (k > 7 || t <= 0)
            continue;
        minload = max(minload, t + (7 - k) * ((t + k - 1) / k));
    }
    return minload;
}
bool setup(const Row &raw) {
    Row r = raw;
    for (int i = 5; i < 11; i++)
        for (int j = 0; j < 5; j++)
            if (raw[i] >> j & 1)
                r[j] |= bit(i);
    int used = 0;
    O = 0;
    g = {};
    for (int i = 0; i < n; i++) {
        int best = -1;
        for (int j = 0; j < n; j++)
            if (!(used & bit(j))) {
                int score = 10 * pc(r[j] & used) + pc(r[j]);
                if (score > best)
                    best = score, ord[i] = j;
            }
        int v = ord[i];
        used |= bit(v);
        if (v >= 5)
            O |= bit(i);
        for (int j = 0; j < i; j++)
            if (r[v] >> ord[j] & 1)
                g[i] |= bit(j), g[j] |= bit(i);
    }
    supports.clear();
    supports.push_back(0);
    for (int i = 0; i < n; i++) {
        d[i] = 8 - pc(g[i]) - (O >> i & 1);
        tw[i] = -1;
        for (int j = 0; j < i; j++)
            if (g[i] == g[j] && ((O >> i & 1) == (O >> j & 1)))
                tw[i] = j;
    }
    for (int u = 1; u <= full; u++) {
        int t = u & (u - 1), v = first(u);
        edges[u] = edges[t] + pc(g[v] & u);
        cap[u] = cap[t] + d[v];
        low[u] = max(pc(u & ~O), need(pc(u), edges[u]));
        if (u == O)
            low[u] = max(low[u], 16);
        if (2 * low[u] > cap[u])
            return false;
        alpha[u] = max(alpha[t], 1 + alpha[t & ~g[v]]);
        if (!edges[u] && pc(u) <= 6)
            supports.push_back(u);
    }
    P = 8 + edges[full];
    q = 49 - P;
    assert(P >= 19 && P <= 24 && 2 * q == cap[full]);
    low[O] = max(low[O], cap[O] - 18);
    for (int i = 0; i < n; i++)
        mx[i] = min(6, 1 + alpha[full & ~(g[i] | bit(i))]);
    for (int u = 0; u <= full; u++)
        limit[u] = min(cap[u] - low[u], q - low[full ^ u]);
    return true;
}
void search();
void profiles(int i, int va, int vb) {
    if (i == n) {
        ct[1]++;
        assert(load[full] == q);
        int xa = 7 + load[O], xb = 7 + cap[O] - load[O];
        int cyca = xa - 7, cycb = xb - 7;
        assert(cyca >= 16 && cyca <= 18 && cycb >= 16 && cycb <= 18);
        // At x, the z term contributes four and w on T is a+O. At z use b+O and h on A.
        int ma = va + 4 + 109 - cyca, mb = vb + 4 + 109 - cycb;
        bool passA = false, passB = false;
        for (auto &p : parts[P]) {
            if (ma + p.sum >= 112 && ma + p.sum <= 126)
                passA = true;
            if (mb + p.sum >= 112 && mb + p.sum <= 126)
                passB = true;
        }
        if (!passA || !passB)
            return;
        ct[2]++;
        search();
        return;
    }
    int isO = O >> i & 1;
    int lo = 1 - isO, hi = d[i] - lo;
    if (tw[i] >= 0)
        lo = max(lo, a[tw[i]]);
    for (int t = g[i] & (bit(i) - 1); t; t &= t - 1) {
        int j = first(t);
        lo = max(lo, d[i] + b[j] - 7);
        hi = min(hi, 7 - a[j]);
    }
    for (int t = 0; t < bit(i); t++) {
        int u = t + bit(i);
        lo = max({lo, low[u] - load[t], q - cap[full ^ u] + low[full ^ u] - load[t]});
        hi = min(hi, limit[u] - load[t]);
        if (lo > hi)
            return;
    }
    for (int v = lo; v <= hi; v++) {
        if (v != 0 && v != d[i] && max(v, d[i] - v) > mx[i])
            continue;
        a[i] = v;
        b[i] = d[i] - v;
        for (int t = 0; t < bit(i); t++)
            load[t + bit(i)] = load[t] + v;
        profiles(i + 1, va + sq(v + isO - 3), vb + sq(b[i] + isO - 3));
    }
}

struct Domain {
    int lim[4096], best[11], cost[2048], freq[8];
    vector<int> can;
    bool check(const Row &own, const Row &other, int side) {
        int base = 0;
        for (int i = 0; i < n; i++)
            base += sq(own[i] + (O >> i & 1) - 3);
        base += 113 - (side ? cap[O] - load[O] : load[O]);
        bool ok[8][19] = {};
        int hs = 0;
        for (auto &p : parts[P])
            if (112 <= base + p.sum && base + p.sum <= 126) {
                for (int k = 1; k <= min(7, P - 16); k++)
                    for (int r = 0; r <= 18; r++)
                        ok[k][r] |= p.ok[k][r];
            }
        int opp = 113 - (side ? load[O] : cap[O] - load[O]);
        for (int i = 0; i < n; i++)
            opp += sq(other[i] + (O >> i & 1) - 3);
        for (auto &p : parts[P])
            if (112 <= opp + p.sum && opp + p.sum <= 126) {
                for (int k : p.h)
                    hs |= bit(k);
            }
        vector<pair<int, int>> tests;
        for (int u = 1; u <= full; u++) {
            int s = pc(u);
            if (s < 6)
                continue;
            int l = side ? cap[u] - load[u] : load[u], c = edges[u];
            int maxhit = alpha[u];
            for (int z = 0; z < 2; z++) {
                int k = 13 - z - s, t = 16 - c - k * z;
                if (k <= 6 && t > 0)
                    maxhit = min(maxhit, l - t - (6 - k) * ((t + k - 1) / k));
            }
            if (maxhit < alpha[u])
                tests.emplace_back(u, maxhit);
        }
        fill(lim, lim + 4096, -1);
        fill(best, best + 11, -1);
        fill(freq, freq + 8, 0);
        can.clear();
        for (int u : supports) {
            int h = 7 - pc(u);
            if (!(hs & bit(h)))
                continue;
            int term = (side ? cap[u] - load[u] : load[u]) - pc(u & ~O);
            if (term > 18 || term < 0 || !ok[h][term])
                continue;
            bool good = true;
            for (int t = u; t; t &= t - 1)
                if (other[first(t)] > pc(u)) {
                    good = false;
                    break;
                }
            if (!good)
                continue;
            for (auto [v, k] : tests)
                if (pc(u & v) > k) {
                    good = false;
                    break;
                }
            if (!good)
                continue;
            can.push_back(u);
            freq[h]++;
            cost[u] = term;
            for (int t = u; t; t &= t - 1)
                best[first(t)] = max(best[first(t)], pc(u));
            for (int k = 0; k <= 11; k++) {
                int &r = lim[bit(k) + (u & (bit(k) - 1))];
                r = max(r, pc(u));
            }
        }
        if (7 * lim[1] < q)
            return false;
        for (int i = 0; i < n; i++)
            if (own[i] && (best[i] < 0 || own[i] * best[i] + (7 - own[i]) * lim[1] < q))
                return false;
        for (auto &p : parts[P])
            if (112 <= opp + p.sum && opp + p.sum <= 126) {
                bool good = true;
                for (int k : p.h)
                    if (!freq[k])
                        good = false;
                if (good)
                    return true;
            }
        return false;
    }
} L, R;
void attach();
void search() {
    if (!L.check(a, b, 0))
        return;
    ct[3]++;
    if (!R.check(b, a, 1))
        return;
    ct[4]++;
    ct[5] += L.can.size() + R.can.size();
    attach();
}

using Graph = array<int, 28>;
void finish(const Side &l, const Side &r) {
    Graph G = {};
    auto link = [&](int i, int j) {
        G[i] |= bit(j);
        G[j] |= bit(i);
    };
    int x = 25, y = 26, z = 27;
    link(x, y);
    link(z, y);
    for (int i = 0; i < n; i++) {
        G[i] |= g[i];
        if (O >> i & 1)
            link(i, y);
    }
    for (int i = 0; i < 7; i++) {
        link(x, 11 + i);
        link(z, 18 + i);
        for (int j = 0; j < 7; j++)
            if (!(l[i] & r[j]))
                link(11 + i, 18 + j);
        for (int j = 0; j < n; j++) {
            if (l[i] >> j & 1)
                link(11 + i, j);
            if (r[i] >> j & 1)
                link(18 + i, j);
        }
    }
    for (int i = 0; i < 28; i++) {
        if (pc(G[i]) != 8)
            return;
        for (int j = 0; j < i; j++)
            if (bool(G[i] & G[j]) == bool(G[i] >> j & 1))
                return;
    }
    ct[8]++;
    cout << "T " << id;
    for (int x : G)
        cout << " " << x;
    cout << "\n";
    for (int i = 0; i < 28; i++) {
        for (int m = G[i] & (bit(i) - 1); m; m &= m - 1) {
            int j = first(m);
            int score = 0;
            for (int t = G[i] & ~bit(j); t; t &= t - 1)
                score += pc(G[first(t)] & G[j]) - 1;
            if (score < 16 || score > 18)
                return;
        }
    }
    ct[9]++;
    cout << "R " << id;
    for (int x : G)
        cout << " " << x;
    cout << "\n";
}
vector<int> opts[64][8];
Row A, B, closed, needpair;
inline bool check(int k, const Side &own, const Row &other, Domain &dom) {
    int possible = 0, used = 0;
    for (int j = 0; j < 7; j++) {
        int u = own[j];
        int lim = dom.lim[bit(k) + u];
        if (lim < 0)
            return false;
        int miss = 0;
        for (int t = u; t; t &= t - 1)
            miss |= other[first(t)];
        if (pc(miss) > lim)
            return false;
        possible += lim;
        used += pc(miss);
        for (int t = closed[k - 1] & ~u; t; t &= t - 1) {
            int r = first(t);
            if (!(g[r] & u) && !(other[r] & ~miss))
                return false;
        }
    }
    return possible >= q && used <= q;
}
void visit(int i, int ta, int tb, const Side &l, const Side &r) {
    ct[6]++;
    if (i == n) {
        ct[7]++;
        finish(l, r);
        return;
    }
    int blocka = 0, blockb = 0;
    for (int t = g[i] & (bit(i) - 1); t; t &= t - 1)
        blocka |= A[first(t)], blockb |= B[first(t)];
    if (pc(blocka) + a[i] > 7 || pc(blockb) + b[i] > 7)
        return;
    for (int x : opts[ta][a[i]])
        if (!(x & blocka)) {
            A[i] = x;
            Side ll = l;
            for (int t = x; t; t &= t - 1)
                ll[first(t)] |= bit(i);
            int must = 0;
            for (int t = needpair[i]; t; t &= t - 1)
                if (!(A[first(t)] & x))
                    must |= t & -t;
            for (int y : opts[tb][b[i]])
                if (!(y & blockb)) {
                    bool ok = true;
                    for (int t = must; t; t &= t - 1)
                        if (!(B[first(t)] & y)) {
                            ok = false;
                            break;
                        }
                    if (!ok)
                        continue;
                    B[i] = y;
                    if (!check(i + 1, ll, B, L))
                        continue;
                    Side rr = r;
                    for (int t = y; t; t &= t - 1)
                        rr[first(t)] |= bit(i);
                    if (!check(i + 1, rr, A, R))
                        continue;
                    visit(i + 1, ta & ~(x ^ (x >> 1)), tb & ~(y ^ (y >> 1)), ll, rr);
                }
        }
}
void attach() {
    static bool initialized = false;
    if (!initialized) {
        for (int t = 0; t < 64; t++)
            for (int m = 0; m < 128; m++)
                if (!(t & ~m & (m >> 1)))
                    opts[t][pc(m)].push_back(m);
        initialized = true;
    }
    for (int i = 0; i < n; i++) {
        closed[i] = needpair[i] = 0;
        for (int j = 0; j <= i; j++) {
            if (g[j] < bit(i + 1))
                closed[i] |= bit(j);
            if (i > j && !(g[i] >> j & 1) && !(g[i] & g[j]) && !(O >> i & 1 && O >> j & 1))
                needpair[i] |= bit(j);
        }
    }
    visit(0, 63, 63, {}, {});
}

int main() {
    makeparts(0, {}, 0);
    Row r;
    id = 0;
    while (cin >> r[0]) {
        for (int i = 1; i < n; i++)
            if (!(cin >> r[i]))
                return 1;
        fill(ct, ct + 16, 0);
        if (setup(r)) {
            ct[0]++;
            profiles(0, 0, 0);
        }
        cout << id++;
        for (int k = 0; k < 10; k++)
            cout << " " << ct[k];
        cout << "\n";
    }
    return !cin.eof() || !cout.flush();
}
