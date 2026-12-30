// Prefix traversal for order 26, residual minima 38 and 39.
// The output includes counters for every row depth. The last field is
// reserved for timing and is discarded on input by the replay.
// Only cores admitting exact load profiles produce a count line.
#include <algorithm>
#include <vector>
#include <iostream>
#include <array>
#include <stdexcept>
#include <ctime>
#include <string>
using namespace std;
int bit(int i) { return 1 << i; }
int pc(int v) { return __builtin_popcount(unsigned(v)); }
int fst(int v) { return __builtin_ctz(unsigned(v)); }
int n = 10, all = 1023, m, e, id;
int z[10], deg[10], same[10], cost[1024], lower[1024], upper[1024], cap[1024], alpha[1024],
    sa[1024];
long long stat[30];
bool readcore(string g) {
    int raw[10] = {}, seq[10], j0 = 0;
    if (g.size() != 9 || g[0] != 'I')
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
                    best = score, seq[i] = j;
            }
        used |= bit(seq[i]);
        inv[seq[i]] = i;
    }
    for (int i = 0; i < n; i++) {
        z[i] = 0;
        for (int s = raw[seq[i]]; s; s &= s - 1)
            z[i] |= bit(inv[fst(s)]);
        deg[i] = pc(z[i]);
        if (deg[i] > 6)
            return false;
        same[i] = -1;
        for (int j = 0; j < i; j++) {
            if ((z[i] & bit(j)) && (z[i] & z[j]))
                throw logic_error("triangle");
            if (((z[i] ^ z[j]) & ~(bit(i) | bit(j))) == 0)
                same[i] = j;
        }
    }
    for (int u = 1; u <= all; u++) {
        int t = u & (u - 1), i = fst(u), s = pc(u);
        cost[u] = cost[t] + pc(z[i] & t);
        cap[u] = cap[t] + 8 - deg[i];
        alpha[u] = max(alpha[t], 1 + alpha[t & ~z[i]]);
        int floors[18] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 17, 20, 25, 30, 34};
        int lo = max(s, floors[7 + s] - cost[u]);
        if (s == 4)
            lo = max(lo, 9 - cost[u]);
        // Cheapest owners with x, optionally including y.
        for (int h = 0; h < 2; h++) {
            int k = 12 - s - h;
            if (k > 7)
                continue;
            int req = max(0, 14 - cost[u] - h * (k + 1));
            lo = max(lo, req + (7 - k) * ((req + k - 1) / k));
        }
        if (2 * lo > cap[u])
            return false;
        lower[u] = lo;
    }
    e = cost[all];
    if (m - e < lower[all] || e < m - 31)
        return false;
    for (int t = 0; t <= all; t++) {
        upper[t] = min(cap[t] - lower[t], m - e - lower[all ^ t]);
        if (upper[t] < lower[t])
            return false;
    }
    return true;
}
vector<int> opts[64][8];
int small[64][128];
void init() {
    for (int eq = 0; eq < 64; eq++)
        for (int t = 0; t < 128; t++) {
            int x = t;
            while (int pairs = (~x) & (x >> 1) & eq)
                x ^= pairs | (pairs << 1);
            small[eq][t] = x;
            if (x == t)
                opts[eq][pc(t)].push_back(t);
        }
}
using code = unsigned;
vector<code> profiles;
int a[10], A[10], split[10], cols[11][7], blocked[1024];
void gena(int i, code w) {
    if (i == n) {
        if (sa[all] == m - e)
            profiles.push_back(w);
        return;
    }
    int done = bit(i) - 1;
    int mx = min(7, m - 30) - deg[i], mn = 1;
    if (same[i] >= 0)
        mn = a[same[i]];
    for (int t = z[i] & done; t; t &= t - 1)
        mx = min(mx, 7 - a[fst(t)]);
    for (int sub = 0; sub <= done; sub++) {
        int u = sub | bit(i);
        mn = max(mn, lower[u] - sa[sub]);
        mx = min(mx, upper[u] - sa[sub]);
        if (mn > mx)
            return;
    }
    for (int x = mn; x <= mx; x++) {
        a[i] = x;
        for (int sub = 0; sub <= done; sub++)
            sa[bit(i) | sub] = sa[sub] + x;
        gena(i + 1, w * 8 + x);
    }
}
int minsize;
int T[17], D[17], U[17], order[17], mx[18];

bool violate(int at, int left, int mask, int budget) {
    if (!left)
        return budget < 0;
    for (int i = at; i <= 17 - left; i++) {
        if (mx[i + left] - mx[i] <= budget)
            return false;
        int v = order[i], val = U[v] - pc(T[v] & mask);
        if (left == 1) {
            if (val > budget)
                return true;
        } else if (violate(i + 1, left - 1, mask | bit(v), budget - val))
            return true;
    }
    return false;
}
bool deletion(int bonus, int size, int limit) {
    int bucket[9] = {};
    for (int j = 0; j < 17; j++) {
        U[j] = D[j] + ((bonus >> j) & 1);
        bucket[U[j]] |= bit(j);
    }
    int pos = 0;
    for (int k = 8; k >= 0; k--)
        for (int t = bucket[k]; t; t &= t - 1) {
            order[pos] = fst(t);
            mx[pos + 1] = mx[pos] + k;
            pos++;
        }
    return violate(0, size, 0, limit);
}
constexpr int LEFT = 127 << 10, ALL = 131071;
int candidates[1024], sz, needs[17];
vector<int> independent;
// Empty support is legal when the core has at least twelve edges.
void setup() {
    independent.clear();
    for (int u = 0; u <= 1023; u++)
        if (!cost[u] && pc(u) >= minsize && pc(u) <= 7)
            independent.push_back(u);
}
bool cover() {
    int seen[17] = {};
    for (int j = 0; j < sz; j++) {
        int c = candidates[j];
        for (int t = c; t; t &= t - 1)
            seen[fst(t)] |= c;
    }
    for (int i = 0; i < 17; i++)
        if (needs[i] & ~seen[i])
            return false;
    return true;
}
void check_cols() {
    sz = 0;
    int full = 0, allmask = 0;
    for (int u : independent) {
        int ban = 0;
        for (int t = u; t; t &= t - 1)
            ban |= A[fst(t)];
        int s = pc(u) + 7 - pc(ban);
        if (s > 7 || s < 2)
            continue;
        int right = ban ^ 127;
        int seen = u | blocked[u];
        for (int t = right; t; t &= t - 1)
            seen |= cols[10][fst(t)];
        if (seen != 1023)
            continue;
        int c = u | (right << 10);
        if (s >= 6) {
            int sum = 0, mind = 10;
            for (int t = c; t; t &= t - 1) {
                int d = D[fst(t)];
                sum += d;
                mind = min(mind, d);
            }
            if (s == 7) {
                if (sum < m - e || sum - mind > m - 12)
                    continue;
                full++;
            } else if (sum > m - 13)
                continue;
        }
        candidates[sz++] = c;
        allmask |= c;
    }
    if (!full || (allmask & 1023) != 1023)
        return;
    stat[15]++;
    for (int i = 0; i < 17; i++) {
        int hit = T[i] | bit(i);
        for (int t = T[i]; t; t &= t - 1)
            hit |= T[fst(t)];
        needs[i] = ALL ^ hit;
        if (i < 10)
            needs[i] |= bit(i);
        else
            needs[i] &= 1023;
    }
    if (!cover())
        return;
    stat[16]++;
    int pos = 0;
    for (int j = 0; j < sz; j++) {
        int c = candidates[j];
        if (!deletion(c, 6, m + pc(c) - 13))
            candidates[pos++] = c;
    }
    sz = pos;
    if (!cover())
        return;
    stat[17]++;
    // A column which uniquely covers a required pair is compulsory.
    int needcol[1024] = {};
    for (int i = 0; i < 10; i++)
        for (int a = needs[i]; a; a &= a - 1) {
            int pair = bit(i) | bit(fst(a)), which = -1;
            for (int j = 0; j < sz; j++)
                if ((candidates[j] & pair) == pair) {
                    if (which != -1) {
                        which = -2;
                        break;
                    }
                    which = j;
                }
            if (which == -1)
                throw logic_error("coverage");
            if (which >= 0)
                needcol[which] = 1;
        }
    int cost = 0, slots = 0, used[17] = {};
    for (int j = 0; j < sz; j++)
        if (needcol[j]) {
            int c = candidates[j];
            slots++;
            cost += 7 - pc(c);
            if (slots > 7 || cost > 5)
                return;
            for (int t = c; t; t &= t - 1) {
                int i = fst(t);
                if (++used[i] + D[i] + (i >= 10) > 8)
                    return;
            }
        }
    stat[18]++;
    cout << "T " << m << " " << id;
    for (int t : T)
        cout << " " << t;
    cout << " " << sz;
    for (int j = 0; j < sz; j++)
        cout << " " << candidates[j];
    cout << "\n";
}

void complete() {
    stat[12]++;
    int *c = cols[10];
    for (int i = 0; i < 10; i++) {
        T[i] = z[i] | (A[i] << 10);
        D[i] = pc(T[i]);
    }
    for (int i = 0; i < 7; i++) {
        T[i + 10] = c[i];
        D[i + 10] = pc(c[i]);
    }
    if (deletion(0, 5, m - 14))
        return;
    stat[13]++;
    if (deletion(LEFT, 6, m - 6))
        return;
    stat[14]++;
    check_cols();
}
// Each interval consists of all profiles with one common prefix.
void rows(int i, int eq, int lo, int hi) {
    stat[i]++;
    if (i == 10) {
        complete();
        return;
    }
    int forbidden = 0;
    for (int t = z[i] & (bit(i) - 1); t; t &= t - 1)
        forbidden |= A[fst(t)];
    split[i] = eq;
    int shift = 3 * (9 - i);
    for (int l = lo, r; l < hi; l = r) {
        int val = (profiles[l] >> shift) & 7;
        r = l + 1;
        if (r < hi && int((profiles[r] >> shift) & 7) == val)
            r = lower_bound(profiles.begin() + r, profiles.begin() + hi,
                            ((profiles[l] >> shift) + 1) << shift) -
                profiles.begin();
        a[i] = val;
        if (pc(forbidden) + val > 7)
            continue;
        for (int x : opts[eq][val])
            if (!(x & forbidden)) {
                bool ok = true;
                for (int j = same[i]; j >= 0 && a[j] == val; j = same[j])
                    if (small[split[j]][x] < A[j])
                        ok = false;
                if (!ok)
                    continue;
                A[i] = x;
                int sum = 0, maxsum = 0;
                int left = all ^ (bit(i + 1) - 1);
                for (int j = 0; j < 7; j++) {
                    int u = cols[i + 1][j] = cols[i][j] | (((x >> j) & 1) << i);
                    int s = pc(u), q = min(min(7, m - 30), s + alpha[left & ~blocked[u]]);
                    if (q < minsize || s > min(7, m - 30)) {
                        ok = false;
                        break;
                    }
                    sum += max(s, minsize);
                    maxsum += q;
                }
                if (!ok || sum > m - e || maxsum < m - e)
                    continue;
                rows(i + 1, eq & ~(x ^ (x >> 1)), l, r);
            }
    }
}
int main(int argc, char **argv) {
    if (argc != 4)
        return 1;
    init();
    m = stoi(argv[1]);
    int lo = stoi(argv[2]), hi = stoi(argv[3]);
    if ((m != 38 && m != 39) || lo < 0 || hi > 12172 || hi <= lo)
        throw invalid_argument("m start stop");
    string g;
    for (id = 0; id < hi; id++) {
        if (!(cin >> g))
            throw runtime_error("missing core");
        if (id < lo || !readcore(g))
            continue;
        fill(stat, stat + 30, 0);
        profiles.clear();
        gena(0, 0);
        if (profiles.empty())
            continue;
        for (int u = 1; u <= all; u++)
            blocked[u] = blocked[u & (u - 1)] | z[fst(u)];
        minsize = max(0, 12 - e);
        setup();
        rows(0, 63, 0, profiles.size());
        cout << id << " " << e << " " << profiles.size();
        for (long long s : stat)
            cout << " " << s;
        cout << " " << 0 << endl;
    }
    if (!cout.flush())
        throw runtime_error("output failed");
    return 0;
}
