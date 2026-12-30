#include <algorithm>
#include <climits>
#include <iomanip>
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
int d;
bool regular;
int na, nb, n, all, am, bm, ka, kb, m, e;
int z[10], deg[10], a[10], b[10], A[10], B[10], same[10], closed[10], needs[10];
int cost[1024], cap[1024], sa[1024], sb[1024], lowA[1024], lowB[1024], upA[1024];
int orderZ[10];
long long steps[16], stats[16];
int small[128][256], splitA[10], splitB[10], F[11][8], G[11][8];
vector<int> pool[9][128][9];
bool mixed;
// The cheapest 12-s owners on one side must supply target edges.
int minsum(int s, int size, int h, int target) {
    if (target <= 0)
        return 0;
    if (s < h)
        return 0;
    int take = size + h - s;
    if (take <= 0)
        return 999;
    return ((target - 1) / take) * size + (size - take) + 1 + (target - 1) % take;
}
// eq marks consecutive owners still interchangeable after earlier rows.
// The least mask within each block puts its ones at the low end.
void init() {
    for (int side = 7; side <= 8; side++)
        for (int eq = 0; eq < bit(side - 1); eq++)
            for (int t = 0; t < bit(side); t++) {
                int x = t;
                while (int pairs = (~x) & (x >> 1) & eq)
                    x ^= pairs | (pairs << 1);
                small[eq][t] = x;
                if (x == t)
                    pool[side][eq][pc(t)].push_back(t);
            }
}
bool readcore(string g) {
    int raw[10] = {}, j0 = 0;
    for (unsigned char c : g)
        if (c < 63 || c > 126)
            throw invalid_argument("graph6 alphabet");
    if (g.size() != 1 + size_t((n * (n - 1) / 2 + 5) / 6) || g[0] != 63 + n)
        throw logic_error("bad graph6");
    for (int i = 0; i < n; i++)
        for (int j = 0; j < i; j++, j0++)
            if (((g[1 + j0 / 6] - 63) >> (5 - j0 % 6)) & 1)
                raw[i] |= bit(j), raw[j] |= bit(i);
    int used = 0, inv[10];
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
        lowA[u] = max(s, minsum(s, na, ka, 14 - cost[u]));
        lowB[u] = max(s, minsum(s, nb, kb, 14 - cost[u]));
        int floors[18] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 17, 20, 25, 30, 34};
        lowA[u] = max(lowA[u], floors[na + s] - cost[u]);
        lowB[u] = max(lowB[u], floors[nb + s] - cost[u]);
        if (s == ka - 1)
            lowA[u] = max(lowA[u], 17 - d - cost[u]);
        if (s == kb - 1)
            lowB[u] = max(lowB[u], 17 - d - cost[u]);
        if (lowA[u] + lowB[u] > cap[u])
            return false;
    }
    e = cost[all];
    if (regular && e < 8)
        return false;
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
using profile_t = unsigned long long;
vector<profile_t> profiles;
int alpha[1024];
int blockedA[11][8], blockedB[11][8], hitsA[11][8], hitsB[11][8];
// Incremental upper bound on each owner's attainable final degree.
bool side_check(int i, int m, int *f, int blocked[11][8], int hits[11][8], int size, int other,
                int budget, int maxdegree) {
    int left = all ^ (bit(i + 1) - 1);
    int deficit = 0;
    for (int j = 0; j < size; j++) {
        int seen = (m >> j) & 1;
        int t = blocked[i + 1][j] = blocked[i][j] | (seen ? z[i] : 0);
        int h = hits[i + 1][j] = hits[i][j] + seen;
        int u = pc(f[j]);
        int need = maxdegree - 1 - other + u - h;
        deficit += max(0, need - alpha[left & ~t]);
        if (deficit > budget)
            return false;
        if (h > maxdegree - 1)
            return false;
    }
    return true;
}
bool more(int i, int x, int y) {
    int h = regular ? 0 : (mixed ? 15 : 13);
    if (!side_check(i, x, F[i + 1], blockedA, hitsA, na, nb, h, d))
        return false;
    if (!side_check(i, y, G[i + 1], blockedB, hitsB, nb, na, mixed ? 2 : h, d - mixed))
        return false;
    return true;
}

int maxmiss;
// Accumulate cross pairs already forbidden by a common neighbor.
// The h or h+1 most deficient vertices must pass the two half tests.
bool update(int *f, int *g, int u, int v, int size, int other) {
    int ct[9] = {}, total = 0;
    for (int j = 0; j < size; j++) {
        g[j] = f[j] | ((u >> j & 1) ? v : 0);
        int s = pc(g[j]);
        ct[s]++;
        total += s;
    }
    if (total > maxmiss)
        return false;
    int sum = 0, num = 0, h = 12 - other;
    for (int i = other; i >= 0; i--) {
        int k = min(ct[i], h + 1 - num);
        if (num < h && k + num >= h && sum + (h - num) * i > (other + 1) * h - 14)
            return false;
        sum += k * i;
        num += k;
        if (num == h + 1)
            return sum <= other * (h + 1) - 14;
    }
    return true;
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
// Within an equal-load twin class keep a lexicographically least labeling.
bool firstrow(int i, int x, int y) {
    for (int j = same[i]; j >= 0 && a[j] == a[i] && b[j] == b[i]; j = same[j]) {
        int r = small[splitA[j]][x] - A[j];
        if (r < 0 || (r == 0 && small[splitB[j]][y] < B[j]))
            return false;
    }
    return true;
}
// Vertices in Z, A, B, x, y in that order.
int id;
void complete() {
    int g[26] = {};
    int p = n + na;
    for (int i = 0; i < n; i++)
        g[i] = z[i] | (A[i] << n) | (B[i] << p);
    for (int j = 0; j < na; j++)
        g[n + j] = bit(25) | ((bm ^ F[n][j]) << p);
    for (int j = 0; j < nb; j++)
        g[p + j] = bit(24) | ((am ^ G[n][j]) << n);
    for (int i = 0; i < n; i++) {
        for (int t = A[i]; t; t &= t - 1)
            g[n + fst(t)] |= bit(i);
        for (int t = B[i]; t; t &= t - 1)
            g[p + fst(t)] |= bit(i);
    }
    g[24] = bit(25) | (bm << p);
    g[25] = bit(24) | (am << n);
    for (int i = n; i < 24; i++)
        if ((regular && pc(g[i]) != 8) || pc(g[i]) > (mixed && i >= p ? 8 : d))
            return;
    stats[4]++;
    if (mixed)
        for (int i = 0; i < 26; i++)
            if (pc(g[i]) == 9)
                for (int t = g[i]; t; t &= t - 1)
                    if (pc(g[fst(t)]) == 9)
                        return;
    stats[5]++;
    for (int i = 0; i < 26; i++)
        if (pc(g[i]) == d) {
            int used = 0;
            for (int t = g[i]; t; t &= t - 1)
                used += pc(g[fst(t)]);
            if (used < (regular ? 64 : mixed ? 70 : 68))
                return;
        }
    stats[6]++;
    // Seek a half containing the entire neighborhood of one full vertex.
    for (int v = 0; v < 26; v++)
        if (pc(g[v]) == d) {
            int t[17], h = 0;
            for (int u = 0; u < 26; u++)
                if (u != v && !(g[v] & bit(u)))
                    t[h++] = u;
            int w[17];
            for (int i = 0; i < h; i++)
                w[i] = pc(g[v] & g[t[i]]);
            for (int i = 0; i < h; i++)
                for (int j = 0; j < i; j++)
                    for (int k = 0; k < j; k++)
                        for (int l = 0; l < k; l++) {
                            int c = w[i] + w[j] + w[k] + w[l];
                            if (c >= 14)
                                continue;
                            int u = bit(t[j]) | bit(t[k]) | bit(t[l]);
                            c += pc(g[t[i]] & u) + pc(g[t[j]] & (u ^ bit(t[j]))) +
                                 pc(g[t[k]] & bit(t[l]));
                            if (c < 14) {
                                int half = g[v] | bit(t[i]) | u;
                                if (regular) {
                                    int r = 0;
                                    while (r < l && c + w[r] + pc(g[t[r]] & half & ~g[v]) >= 14)
                                        ++r;
                                    if (r == l)
                                        continue;
                                    half |= bit(t[r]);
                                }
                                cout << "T " << n << " " << m << " " << id << " " << hex
                                     << setfill('0');
                                for (int j = 0; j < n; j++)
                                    cout << setw(2) << A[j] << setw(2) << B[j];
                                cout << " " << half << dec << '\n';
                                return;
                            }
                        }
        }
    throw logic_error("No neighborhood witness. Stop the proof.");
}

// Profiles with a common assigned prefix occupy one contiguous interval.
void attach_rows(int i, int la, int lb, int from, int to) {
    steps[i]++;
    if (i == n) {
        complete();
        return;
    }
    splitA[i] = la;
    splitB[i] = lb;
    int ma = 0, mb = 0;
    for (int t = z[i] & (bit(i) - 1); t; t &= t - 1)
        ma |= A[fst(t)], mb |= B[fst(t)];
    int shift = 6 * (n - 1 - i);
    for (int l = from, r; l < to; l = r) {
        unsigned num = (profiles[l] >> shift) & 63;
        r = l + 1;
        if (r < to && ((profiles[r] >> shift) & 63) == num) {
            profile_t next = ((profiles[l] >> shift) + 1) << shift;
            r = lower_bound(profiles.begin() + r, profiles.begin() + to, next) - profiles.begin();
        }
        a[i] = num / 8 + 1;
        b[i] = num % 8 + 1;
        maxmiss = regular ? 40 - e : mixed ? 38 : 13 + m - e;
        if (pc(ma) + a[i] > na || pc(mb) + b[i] > nb)
            continue;
        for (int x : pool[na][la][a[i]])
            if (!(x & ma)) {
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
                for (int y : pool[nb][lb][b[i]])
                    if (!(y & mb) && !(req & ~y)) {
                        if (!firstrow(i, x, y))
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
                        if (!update(F[i], F[i + 1], x, y, na, nb) ||
                            !update(G[i], G[i + 1], y, x, nb, na))
                            continue;
                        if (!fine(i, A, B, F[i + 1], am) || !fine(i, B, A, G[i + 1], bm))
                            continue;
                        if (!more(i, x, y))
                            continue;
                        attach_rows(i + 1, la & ~(x ^ (x >> 1)), lb & ~(y ^ (y >> 1)), l, r);
                    }
            }
    }
}
int minB;
// Enumerate load vectors before assigning labeled neighborhoods.
void genb(int i, int w, int full, int deficit) {

    int done = bit(i) - 1;
    if (w + e + cap[all] - cap[done] - (m - e - sa[done]) < minB)
        return;

    if (mixed && (full > 7 || deficit > 8 - 2 * (m - 34)))
        return;
    if (mixed && w + lowB[all ^ done] > 36)
        return;
    if (i == n) {
        stats[2]++;
        // At most 7-full additional full vertices may lie in A.
        if (mixed && 56 + 7 - full < m + 61 - w - e)
            return;
        stats[3]++;
        profile_t code = 0;
        for (int j = 0; j < n; j++)
            code = code * 64 + ((a[j] - 1) * 8 + b[j] - 1);
        profiles.push_back(code);
        return;
    }
    int mx = cap[bit(i)] - a[i], mn = 1;
    if (same[i] >= 0 && a[same[i]] == a[i])
        mn = b[same[i]];
    for (int t = z[i] & done; t; t &= t - 1)
        mx = min(mx, nb - b[fst(t)]);
    for (int sub = 0; sub <= done; sub++) {
        int u = sub | bit(i);
        mn = max(mn, lowB[u] - sb[sub]);
        if (mn > mx)
            return;
    }
    if (regular)
        mn = max(mn, d - deg[i] - a[i]);
    for (int j = mx; j >= mn; j--) {
        b[i] = j;
        if (mixed && j + a[i] + deg[i] == 9) {
            bool bad = false;
            for (int t = z[i] & done; t; t &= t - 1) {
                int k = fst(t);
                if (a[k] + b[k] + deg[k] == 9)
                    bad = true;
            }
            if (bad)
                continue;
        }
        for (int sub = 0; sub <= done; sub++)
            sb[bit(i) | sub] = sb[sub] + j;
        int h = deg[i] + a[i] + j;
        genb(i + 1, w + j, full + (h == 9), deficit + max(0, 8 - h));
    }
}
void gena(int i, int w) {
    if (i == n) {
        if (w != m - e)
            throw logic_error("residual total");
        stats[1]++;
        minB = mixed ? 34 : m;
        genb(0, 0, 0, 0);
        return;
    }
    int done = bit(i) - 1;
    int mx = min(na, d - 1 - deg[i]), mn = 1;
    if (same[i] >= 0)
        mn = a[same[i]];
    for (int t = z[i] & done; t; t &= t - 1)
        mx = min(mx, na - a[fst(t)]);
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
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    if (argc != 5)
        return 1;
    n = stoi(argv[1]);
    m = stoi(argv[2]);
    int lo = stoi(argv[3]), hi = stoi(argv[4]);
    if (!((n == 10 && m == 40) || ((n == 8 || n == 9) && 34 <= m && m <= 36)) || lo < 0 ||
        lo >= hi)
        throw invalid_argument("expected n=8,9 with m=34..36 or n=10 with m=40 and 0<=lo<hi");
    regular = n == 10;
    d = regular ? 8 : 9;
    na = regular ? 7 : 16 - n;
    nb = d - 1;
    mixed = n == 9;
    all = bit(n) - 1;
    am = bit(na) - 1;
    bm = bit(nb) - 1;
    ka = 12 - na;
    kb = 12 - nb;
    init();
    string g;
    int no = 0;
    while (cin >> g) {
        if (no++ < lo)
            continue;
        if (no > hi)
            break;
        fill(steps, steps + 16, 0);
        fill(stats, stats + 16, 0);
        fill(lowA, lowA + 1024, 0);
        fill(lowB, lowB + 1024, 0);
        if (!readcore(g) || !bounds()) {
            cout << "C " << no - 1 << " 0 0 0 0 0 0 0 0 0\n";
            continue;
        }
        stats[0]++;
        id = no - 1;
        profiles.clear();
        for (int t = 1; t <= all; t++) {
            int v = fst(t);
            alpha[t] = max(alpha[t ^ bit(v)], 1 + alpha[t & ~(z[v] | bit(v))]);
        }
        gena(0, 0);
        sort(profiles.begin(), profiles.end());
        if (profiles.size() > INT_MAX)
            throw overflow_error("profile index");
        if (!profiles.empty())
            attach_rows(0, am >> 1, bm >> 1, 0, int(profiles.size()));
        cout << "C " << no - 1;
        for (int i = 0; i <= 6; i++)
            cout << " " << stats[i];
        long long total = 0;
        for (int i = 0; i <= n; i++)
            total += steps[i];
        cout << " " << total << " " << steps[n] << "\n";
    }
    if (no < hi || !cout.flush())
        throw runtime_error("incomplete stream");
    return 0;
}
