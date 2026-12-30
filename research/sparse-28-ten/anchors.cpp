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

int na, nb, n, all, am, bm, m, e;
int z[10], deg[10], a[10], b[10], A[10], B[10], same[10], closed[10], needs[10];
int cost[1024], cap[1024], sa[1024], sb[1024], lowA[1024], lowB[1024], upA[1024];
int orderZ[10];
long long steps[16], stats[16];
int small[256][512], splitA[10], splitB[10], F[11][9], G[11][9];
vector<int> pool[10][256][10];
bool mixed;
// Lower bound from the cheapest size+h-s owners.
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
    for (int side = 8; side <= 9; side++)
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
        int floors[20] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 19, 22, 27, 32, 36, 42};
        auto bound = [&](int size) {
            int h = 13 - size;
            int v = max(s, floors[size + s] - cost[u]);
            if (s == h - 1)
                v = max(v, 9 - cost[u]);
            v = max(v, minsum(s, size, h, 16 - cost[u]));
            v = max(v, minsum(s, size, h - 1, 16 - cost[u] - (13 - s)));
            return v;
        };
        lowA[u] = bound(na);
        lowB[u] = bound(nb);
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
using profile_t = unsigned __int128;
vector<profile_t> profiles;
int alpha[1024];
int blockedA[11][9], blockedB[11][9], hitsA[11][9], hitsB[11][9];
// Incremental upper bound on each owner's attainable final degree.
bool side_check(int i, int m, int *f, int blocked[11][9], int hits[11][9], int size, int other,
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
    // In the mixed case we use the deficit bound only on B.
    int h = mixed ? 72 : 19;
    if (!side_check(i, x, F[i + 1], blockedA, hitsA, na, nb, h, d))
        return false;
    if (!side_check(i, y, G[i + 1], blockedB, hitsB, nb, na, mixed ? 8 : h, d - mixed))
        return false;
    return true;
}

int maxmiss;
// Accumulate cross pairs already forbidden by a common neighbor.
// The h or h+1 most deficient vertices must pass the two half tests.
bool update(int *f, int *g, int u, int v, int size, int other) {
    int ct[10] = {}, total = 0;
    for (int j = 0; j < size; j++) {
        g[j] = f[j] | ((u >> j & 1) ? v : 0);
        int s = pc(g[j]);
        ct[s]++;
        total += s;
    }
    if (total > maxmiss)
        return false;
    int sum = 0, num = 0, h = 13 - other;
    for (int i = other; i >= 0; i--) {
        int k = min(ct[i], h + 1 - num);
        if (num < h && k + num >= h && sum + (h - num) * i > (other + 1) * h - 16)
            return false;
        sum += k * i;
        num += k;
        if (num == h + 1)
            return sum <= other * (h + 1) - 16;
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
    for (int i = n; i < 26; i++)
        if (pc(g[i]) > (mixed && i >= p ? 9 : d))
            return;
    stats[4]++;
    int E = 0;
    for (int i = 0; i < 28; i++)
        E += pc(g[i]);
    E /= 2;
    for (int i = 0; i < 28; i++)
        if (pc(g[i]) == d) {
            int used = 0;
            for (int t = g[i]; t; t &= t - 1) {
                int k = pc(g[fst(t)]);
                if (mixed && k == 10)
                    return;
                used += k;
            }
            if (used < (mixed ? 82 : 81) || E - used < (mixed ? m : 32))
                return;
        }
    if (mixed)
        for (int j = p; j < 26; j++)
            if (pc(g[j]) == 9) {
                int left = (bit(28) - 1) ^ (g[26] | g[j]);
                int twice = 0;
                for (int t = left; t; t &= t - 1)
                    twice += pc(g[fst(t)] & left);
                if (twice > 2 * e)
                    return;
            }
    stats[5]++;
    for (int v = 0; v < 28; v++)
        if (pc(g[v]) == 10) {
            int t[17], w[17], h = 0;
            for (int i = 0; i < 28; i++)
                if (v != i && !(g[v] & bit(i))) {
                    t[h] = i;
                    w[h++] = pc(g[v] & g[i]);
                }
            for (int i = 0; i < h; i++)
                for (int j = 0; j < i; j++)
                    for (int k = 0; k < j; k++)
                        for (int l = 0; l < k; l++) {
                            int cost = w[i] + w[j] + w[k] + w[l];
                            if (cost >= 16)
                                continue;
                            int r = bit(t[i]) | bit(t[j]) | bit(t[k]) | bit(t[l]);
                            if (2 * cost + pc(r & g[t[i]]) + pc(r & g[t[j]]) + pc(r & g[t[k]]) +
                                    pc(r & g[t[l]]) <
                                32)
                                return;
                        }
        }
    stats[6]++;
    // Records that survive all full-neighborhood tests need explicit witnesses.
    int subset = 0;
    auto find = [&](auto &&visit, int available, int chosen, int left, int cost) -> bool {
        if (left == 0) {
            subset = chosen;
            return true;
        }
        while (pc(available) >= left) {
            int v = fst(available);
            available ^= bit(v);
            int value = cost + pc(chosen & g[v]);
            if (value < 16 && visit(visit, available, chosen | bit(v), left - 1, value))
                return true;
        }
        return false;
    };
    for (int v = 0; v < 28 && !subset; v++) {
        int h = g[v];
        if (pc(h) >= 7)
            find(find, (bit(28) - 1) ^ h, h, 14 - pc(h), 0);
    }
    if (!subset)
        find(find, bit(28) - 1, 0, 14, 0);
    if (!subset)
        throw logic_error("No sparse half");
    cout << "T " << n << " " << m << " " << id << " " << hex << setfill('0');
    for (int j = 0; j < n; j++)
        cout << setw(3) << A[j] << setw(3) << B[j];
    cout << " " << subset << dec << "\n";
}

// When the first i+1 rows are fixed, select those rows, one endpoint
// and as many of the cheapest owners on one side as will fit.
bool fees(int i, int *masks, int size) {
    const int k = 12 - i;
    if (k >= size)
        return true;
    int total = cost[bit(i + 1) - 1], freq[10] = {};
    for (int j = 0; j <= i; j++)
        total += pc(masks[j]);
    if (total >= 16 + (size - k) * (i + 1))
        return true;
    for (int j = 0; j < size; j++) {
        int h = 0;
        for (int r = 0; r <= i; r++)
            h += (masks[r] >> j) & 1;
        freq[h]++;
    }
    int drop = size - k;
    for (int j = i + 1; j > 0 && drop; j--) {
        int h = min(freq[j], drop);
        total -= h * j;
        drop -= h;
    }
    return total >= 16;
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
    int shift = 8 * (n - 1 - i);
    for (int l = from, r; l < to; l = r) {
        unsigned num = (profiles[l] >> shift) & 255;
        r = l + 1;
        if (r < to && ((profiles[r] >> shift) & 255) == num) {
            profile_t next = ((profiles[l] >> shift) + 1) << shift;
            r = lower_bound(profiles.begin() + r, profiles.begin() + to, next) - profiles.begin();
        }
        a[i] = num / 16 + 1;
        b[i] = num % 16 + 1;
        maxmiss = mixed ? 44 : 19 + m - e;
        if (pc(ma) + a[i] > na || pc(mb) + b[i] > nb)
            continue;
        // The opposite mask can be screened before trying any first mask.
        int choices[128], nc = 0;
        for (int y : pool[nb][lb][b[i]])
            if (!(y & mb)) {
                B[i] = y;
                if (i < 4 || fees(i, B, nb))
                    choices[nc++] = y;
            }
        if (!nc)
            continue;
        int mustA = 0;
        if (closed[i] & bit(i)) {
            // At least one cross edge to an owner in the new B mask must remain possible.
            for (int t = am ^ ma; t; t &= t - 1)
                if (!(bm & ~(F[i][fst(t)] | mb)))
                    mustA |= t & -t;
            if (pc(mustA) > a[i])
                continue;
        }
        for (int x : pool[na][la][a[i]])
            if (!(x & ma) && !(mustA & ~x)) {
                A[i] = x;
                if (i >= 4 && !fees(i, A, na))
                    continue;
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

    if (mixed && (full > 9 || deficit > 98 - 2 * m))
        return;
    if (mixed && w + lowB[all ^ done] > 44)
        return;
    if (i == n) {
        stats[2]++;
        if (mixed && 64 - w > 64 + min(8, 9 - full) - (m - e))
            return;
        stats[3]++;
        profile_t code = 0;
        for (int j = 0; j < n; j++)
            code = code * 256 + ((a[j] - 1) * 16 + b[j] - 1);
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

    for (int j = mx; j >= mn; j--) {
        b[i] = j;
        if (mixed && j + a[i] + deg[i] == 10) {
            bool bad = false;
            for (int t = z[i] & done; t; t &= t - 1) {
                int k = fst(t);
                if (a[k] + b[k] + deg[k] == 10)
                    bad = true;
            }
            if (bad)
                continue;
        }
        for (int sub = 0; sub <= done; sub++)
            sb[bit(i) | sub] = sb[sub] + j;
        int h = deg[i] + a[i] + j;
        genb(i + 1, w + j, full + (h == 10), deficit + max(0, 9 - h));
    }
}
void gena(int i, int w) {
    if (i == n) {
        if (w != m - e)
            throw logic_error("residual total");
        stats[1]++;
        minB = mixed ? 36 : m;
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
    if ((n != 8 && n != 9) || m < 32 || m > (n == 8 ? 40 : 44) || lo < 0 || lo >= hi ||
        hi > (n == 8 ? 410 : 1897))
        return 1;
    d = 10;
    na = 17 - n;
    nb = d - 1;
    mixed = n == 9;
    all = bit(n) - 1;
    am = bit(na) - 1;
    bm = bit(nb) - 1;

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
            cout << "C " << no - 1 << " 0 0 0 0 0 0 0 0 0 0\n";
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
        cout << "C " << no - 1 << " " << e;
        for (int i = 0; i <= 6; i++)
            cout << " " << stats[i];
        long long total = 0;
        for (int i = 0; i <= n; i++)
            total += steps[i];
        cout << " " << total << " " << steps[n] << endl;
    }
    if (no < hi || !cout.flush())
        throw runtime_error("incomplete stream");
    return 0;
}
