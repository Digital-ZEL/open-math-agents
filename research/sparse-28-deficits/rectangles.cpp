#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

int pc(int m) { return __builtin_popcount(unsigned(m)); }
int bit(int i) { return 1 << i; }
int fst(int m) { return __builtin_ctz(unsigned(m)); }
// A is the side retained after deleting x and N(x), B after deleting y and N(y).
// Thus x sees B and y, y sees A and x.
constexpr int d = 8, na = 7, nb = 7, n = 12, all = 4095, am = 127, bm = 127;
int m, deltaA, deltaB;
int e;
int z[12], deg[12], a[12], b[12], A[12], B[12], same[12], closed[12], needs[12];
int cost[4096], cap[4096], sa[4096], lowA[4096], lowB[4096], upA[4096];
int orderZ[12];
long long steps[16], stats[16];
int F[13][7], G[13][7];
vector<int> pool[64][8];

// For k cheapest fees to sum to t, every other fee costs at least ceil(t/k).
int lower(int s, int c) {
    if (s < 6 || c >= 16)
        return s;
    int k = 13 - s, t = 16 - c;
    return max(s, t + (7 - k) * ((t + k - 1) / k));
}
// eq marks consecutive owners still interchangeable after earlier rows.
// The least mask within each block puts its ones at the low end.
void init() {
    constexpr int side = 7;
    for (int eq = 0; eq < bit(side - 1); eq++)
        for (int t = 0; t < bit(side); t++) {
            int x = t;
            while (int pairs = (~x) & (x >> 1) & eq)
                x ^= pairs | (pairs << 1);

            if (x == t)
                pool[eq][pc(t)].push_back(t);
        }
}
bool readcore(string g) {
    int raw[12] = {}, j0 = 0;
    for (unsigned char c : g)
        if (c < 63 || c > 126)
            throw invalid_argument("graph6 alphabet");
    if (g.size() != 1 + size_t((n * (n - 1) / 2 + 5) / 6) || g[0] != 63 + n)
        throw logic_error("bad graph6");
    for (int i = 0; i < n; i++)
        for (int j = 0; j < i; j++, j0++)
            if (((g[1 + j0 / 6] - 63) >> (5 - j0 % 6)) & 1)
                raw[i] |= bit(j), raw[j] |= bit(i);
    int used = 0, inv[12];
    for (int i = 0; i < n; i++) {
        int best = -1;
        for (int j = 0; j < n; j++)
            if (!(used & bit(j))) {
                int score = 10 * pc(used & raw[j]) + pc(raw[j]);
                if (score > best)
                    best = score, orderZ[i] = j;
            }
        used |= bit(orderZ[i]);
        inv[orderZ[i]] = i;
    }
    for (int i = 0; i < n; i++) {
        z[i] = 0;
        for (int s = raw[orderZ[i]]; s; s &= s - 1)
            z[i] |= bit(inv[fst(s)]);
        deg[i] = pc(z[i]);
        if (deg[i] > d - 2)
            return false;
        same[i] = -1;
        needs[i] = 0;
        closed[i] = 0;
        for (int j = 0; j < i; j++) {
            if (z[i] & bit(j)) {
                if (z[i] & z[j])
                    throw logic_error("triangle");
            } else if (!(z[i] & z[j]))
                needs[i] |= bit(j);
            if (((z[i] ^ z[j]) & ~(bit(i) | bit(j))) == 0)
                same[i] = j;
        }
        for (int j = 0; j <= i; j++)
            if (z[j] < bit(i + 1))
                closed[i] |= bit(j);
    }
    for (int u = 1; u <= all; u++) {
        int t = u & (u - 1), i = fst(u), s = pc(u);
        cost[u] = cost[t] + pc(z[i] & t);
        cap[u] = cap[t] + d - deg[i];
        lowA[u] = lowB[u] = lower(s, cost[u]);
        if (lowA[u] + lowB[u] > cap[u])
            return false;
    }
    e = cost[all];

    return true;
}
bool bounds() {
    if (m - e < lowA[all])
        return false;
    for (int u = 0; u <= all; u++) {
        int c = all ^ u;
        upA[u] = min(cap[u] - lowB[u], m - e - lowA[c]);

        lowA[u] = max(lowA[u], m - e - cap[c] + lowB[c]);
        if (upA[u] < lowA[u])
            return false;
    }
    return true;
}
int alpha[4096];
int possA[8192], possB[8192];
int phi[4096], tot[4096], largest[4096], occ[4096];
int test(int *a, int *b, int *res, int delta) {
    for (int u = 1; u <= all; u++) {
        int t = u & (u - 1), i = fst(u), s = pc(u), k = 13 - s;
        tot[u] = tot[t] + a[i];
        largest[u] = max(largest[t], b[i]);
        phi[u] = 99;
        if (s >= 7) {
            int target = max(0, 16 - cost[u]);
            phi[u] = tot[u] - target - (s - 7) * ((target + k - 1) / k);
        }
        if (!cost[u]) {
            occ[u] = 0;
        }
    }
    for (int j = 1; j <= all; j *= 2)
        for (int u = 0; u <= all; u += 2 * j)
            for (int k = u; k < u + j; k++)
                phi[k] = min(phi[k], phi[k + j]);
    int mx = 0, hit[12] = {}, support[12] = {};
    for (int u = 1; u <= all; u++)
        if (!cost[u]) {
            if (phi[u] < pc(u)) {
                occ[u] = 1;
                continue;
            }
            bool good = true;
            for (int v = u; v; v &= v - 1)
                if (occ[u ^ (v & -v)]) {
                    good = false;
                    break;
                }
            if (!good) {
                occ[u] = 1;
                continue;
            }
            if (pc(u) + delta < largest[u] || pc(u) > 7)
                continue;
            mx = max(mx, pc(u));

            for (int j = 0; j <= n; j++) {
                int id = bit(j) + (u & (bit(j) - 1));
                res[id] = max(res[id], pc(u));
            }
            for (int v = u; v; v &= v - 1) {
                hit[fst(v)]++;
                support[fst(v)] = max(support[fst(v)], pc(u));
            }
        }
    if (7 * mx < 49 - e - delta)
        return 1;
    for (int i = 0; i < n; i++)
        if (!hit[i] || a[i] * support[i] + (7 - a[i]) * mx < 49 - e - delta)
            return 2;
    return 0;
}

int hitsA[13][9], hitsB[13][9];
// Incremental upper bound on each owner's attainable final degree.
bool possible(int i, int mask, int *f, int col[13][9], int *res, int delta) {
    int cap = 0, need = 0;
    for (int j = 0; j < 7; j++) {
        int u = col[i + 1][j] = col[i][j] | (((mask >> j) & 1) << i);
        int k = res[bit(i + 1) + u];
        if (k < 0 || (need += max(0, pc(f[j]) - k)) > delta)
            return false;
        cap += k;
    }
    return cap >= 49 - e - delta;
}
bool more(int i, int x, int y) {
    return possible(i, x, F[i + 1], hitsA, possA, deltaA) &&
           possible(i, y, G[i + 1], hitsB, possB, deltaB);
}
// Accumulate the pairs forbidden by the new rectangle.
bool update(int *f, int *g, int u, int v) {
    int missing = 0;
    for (int j = 0; j < 7; j++) {
        g[j] = f[j] | ((u >> j & 1) ? v : 0);
        missing += pc(g[j]);
    }
    return missing <= 49 - e;
}
// Once all core neighbors of a row are known, each uncovered
// nonedge to an owner must have a possible common neighbor opposite.
bool fine(int i, int *L, int *R, int *f, int full) {
    for (int t = closed[i]; t; t &= t - 1) {
        int j = fst(t), covered = L[j];
        for (int s = z[j]; s; s &= s - 1)
            covered |= L[fst(s)];
        for (int s = full ^ covered; s; s &= s - 1)
            if (!(R[j] & ~f[fst(s)]))
                return false;
    }
    return true;
}
// Vertices in Z, A, B, x, y in that order.
int id;
void complete() {
    int g[28] = {};
    int p = n + na;
    for (int i = 0; i < n; i++)
        g[i] = z[i] | (A[i] << n) | (B[i] << p);
    for (int j = 0; j < na; j++)
        g[n + j] = bit(27) | ((bm ^ F[n][j]) << p);
    for (int j = 0; j < nb; j++)
        g[p + j] = bit(26) | ((am ^ G[n][j]) << n);
    for (int i = 0; i < n; i++) {
        for (int t = A[i]; t; t &= t - 1)
            g[n + fst(t)] |= bit(i);
        for (int t = B[i]; t; t &= t - 1)
            g[p + fst(t)] |= bit(i);
    }
    g[26] = bit(27) | (bm << p);
    g[27] = bit(26) | (am << n);
    for (int i = 0; i < 28; i++)
        if (pc(g[i]) > 8 || ((i < 12 || i >= 26) && pc(g[i]) != 8))
            return;
    int links = 0;
    for (int j = 12; j < 19; j++)
        links += pc(g[j] & (127 << 19));
    if (links != e)
        return;
    stats[4]++;
    cout << "T " << id;
    for (int v : g)
        cout << " " << v;
    cout << "\n";
    for (int i = 0; i < 28; i++)
        if (pc(g[i]) == 8)
            for (int t = g[i] & (bit(i) - 1); t; t &= t - 1) {
                int j = fst(t);
                if (pc(g[j]) != 8)
                    continue;
                int c = 0;
                for (int w = g[i] ^ bit(j); w; w &= w - 1)
                    c += pc(g[fst(w)] & g[j]) - 1;
                if (c < 16)
                    return;
            }
    stats[6]++;
    cout << "R " << id;
    for (int v : g)
        cout << " " << v;
    cout << "\n";
}

void attach_rows(int i, int la, int lb) {
    steps[i]++;
    if (i == n) {
        complete();
        return;
    }

    int ma = 0, mb = 0;
    for (int t = z[i] & (bit(i) - 1); t; t &= t - 1)
        ma |= A[fst(t)], mb |= B[fst(t)];
    {

        if (pc(ma) + a[i] > na || pc(mb) + b[i] > nb)
            return;
        // The opposite mask can be screened before trying any first mask.
        int choices[128], nc = 0;
        for (int y : pool[lb][b[i]])
            if (!(y & mb)) {

                choices[nc++] = y;
            }
        if (!nc)
            return;
        int mustA = 0;
        if (closed[i] & bit(i)) {
            // At least one cross edge to an owner in the new B mask must remain possible.
            for (int t = am ^ ma; t; t &= t - 1)
                if (!(bm & ~(F[i][fst(t)] | mb)))
                    mustA |= t & -t;
            if (pc(mustA) > a[i])
                return;
        }
        for (int x : pool[la][a[i]])
            if (!(x & ma) && !(mustA & ~x)) {
                A[i] = x;

                int req = 0;
                if (closed[i] & bit(i)) {
                    req = bm ^ mb;
                    for (int t = x; t; t &= t - 1)
                        req &= F[i][fst(t)];
                    if (pc(req) > b[i])
                        continue;
                }
                int mustshare = 0;
                for (int t = needs[i]; t; t &= t - 1)
                    if (!(x & A[fst(t)]))
                        mustshare |= bit(fst(t));
                // An earlier row not adjacent to i could lose the last
                // cross edge witnessing its nonedge to a B owner.
                int banned = mb;
                for (int old = closed[i] & ~bit(i); old; old &= old - 1) {
                    int j = fst(old);
                    int covered = B[j];
                    for (int t = z[j] & ~bit(i); t; t &= t - 1)
                        covered |= B[fst(t)];
                    for (int t = bm ^ covered; t; t &= t - 1) {
                        int h = fst(t);
                        if (!(A[j] & ~(G[i][h] | x))) {
                            if (z[j] & bit(i))
                                continue;
                            banned |= bit(h);
                        }
                    }
                }
                if ((req & banned) || pc(banned) + b[i] > nb)
                    continue;
                for (int k = 0; k < nc; k++) {
                    int y = choices[k];
                    if ((y & banned) || (req & ~y))
                        continue;

                    B[i] = y;

                    bool ok = true;
                    for (int t = mustshare; t; t &= t - 1)
                        if (!(y & B[fst(t)])) {
                            ok = false;
                            break;
                        }
                    if (!ok)
                        continue;
                    if (!update(F[i], F[i + 1], x, y) || !update(G[i], G[i + 1], y, x))
                        continue;
                    if (!fine(i, A, B, F[i + 1], am) || !fine(i, B, A, G[i + 1], bm))
                        continue;
                    if (!more(i, x, y))
                        continue;
                    attach_rows(i + 1, la & ~(x ^ (x >> 1)), lb & ~(y ^ (y >> 1)));
                }
            }
    }
}
int maxt[12];
void gena(int i, int w) {
    if (i == n) {
        if (w != m - e)
            throw logic_error("residual total");
        stats[1]++;
        for (int k = 0; k < 12; k++)
            b[k] = 8 - deg[k] - a[k];
        fill(possA, possA + 8192, -1);
        fill(possB, possB + 8192, -1);
        for (int k = 0; k <= 12; k++)
            possA[bit(k)] = possB[bit(k)] = 0;
        if (test(a, b, possA, deltaA) || test(b, a, possB, deltaB))
            return;
        stats[3]++;
        attach_rows(0, 63, 63);
        return;
    }
    int done = bit(i) - 1;
    int mx = min(maxt[i] + deltaB, d - 1 - deg[i]), mn = max(1, d - deg[i] - maxt[i] - deltaA);
    if (same[i] >= 0)
        mn = max(mn, a[same[i]]);
    for (int t = z[i] & done; t; t &= t - 1) {
        int j = fst(t);
        mx = min(mx, 7 - a[j]);
        mn = max(mn, 9 - deg[i] - deg[j] - a[j]);
    }
    for (int sub = 0; sub <= done; sub++) {
        int u = sub | bit(i);
        mn = max(mn, lowA[u] - sa[sub]);
        mx = min(mx, upA[u] - sa[sub]);
        if (mn > mx)
            return;
    }
    for (int x = mn; x <= mx; x++) {
        a[i] = x;
        for (int sub = 0; sub <= done; sub++)
            sa[bit(i) | sub] = sa[sub] + x;
        gena(i + 1, w + x);
    }
}
int main(int argc, char **argv) {
    if (argc != 2 || (string(argv[1]) != "1" && string(argv[1]) != "2"))
        throw invalid_argument("expected 1 or 2");
    deltaA = stoi(argv[1]);
    deltaB = 2 - deltaA;
    m = 49 - deltaA;
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    init();
    string g;
    int no = 0;
    while (cin >> g) {
        id = no++;
        fill(steps, steps + 16, 0);
        fill(stats, stats + 16, 0);
        fill(lowA, lowA + 4096, 0);
        fill(lowB, lowB + 4096, 0);
        if (!readcore(g)) {
            cout << "X " << id << "\n";
            continue;
        }
        if (bounds()) {
            for (int t = 1; t <= all; t++) {
                int v = fst(t);
                alpha[t] = max(alpha[t ^ bit(v)], 1 + alpha[t & ~(z[v] | bit(v))]);
            }
            for (int j = 0; j < n; j++)
                maxt[j] = min(7, 1 + alpha[all ^ (z[j] | bit(j))]);
            if (alpha[all] * 7 >= max(m, 96 - m) - e)
                gena(0, 0);
        }
        long long visits = 0;
        for (int i = 0; i <= 12; i++)
            visits += steps[i];
        cout << "C " << id << " " << stats[1] << " " << stats[3] << " " << stats[4] << " " << visits
             << " " << stats[6] << "\n";
    }
    if (!cin.eof() || !cout.flush())
        throw runtime_error("stream");
    return 0;
}
