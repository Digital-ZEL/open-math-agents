// Order 28, degree nine with eight or ten units of deficit. Adapted from the degree-ten edge search.
// Run on the specified half-open interval of the supplied graph6 catalogue.
#include <algorithm>
#include <climits>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
#ifdef TEN_DEFICITS
constexpr int loss = 10;
#else
constexpr int loss = 8;
#endif
#ifdef TEN_DEFICITS
bool permitted(int key) {
    if (loss == 10)
        return key == 80 || key == 81 || key == 82;
    return key == 53 || key == 44 || key == 52;
}
#endif
constexpr int base = 45 - loss / 2; // residual at a full vertex of weight zero

int pc(int m) {
    return __builtin_popcount(unsigned(m));
}
int bit(int i) {
    return 1 << i;
}
int fst(int m) {
    return __builtin_ctz(unsigned(m));
}
// A is the side retained after deleting x and N(x), B after deleting y and N(y).
// Thus x sees B and y, y sees A and x.
constexpr int n = 10, all = 1023, am = 255, bm = 255, na = 8, nb = 8;
int e, m, leftBudget, rightBudget, missing, outside;
int drop[10], original[10], mate[10];
int forbiddenCap[65][9];
// Choose the largest possible value at each rank of eight forbidden counts.
// The largest six sum to at most 32, or the other side and six columns suffice.
void shapes(int pos, int last, int sum, int *v) {
    if (pos == 8) {
        for (int i = 0; i < 8; i++)
            forbiddenCap[sum][i + 1] = max(forbiddenCap[sum][i + 1], v[i]);
        return;
    }
    for (int x = 0; x <= last; x++) {
        if (pos < 6 && sum + x > 32)
            break;
        v[pos] = x;
        shapes(pos + 1, x, sum + x, v);
    }
}
int z[10], deg[10], a[10], b[10], A[10], B[10], same[10], closed[10], needs[10];
int cost[1024], cap[1024], sa[1024], lowA[1024], lowB[1024], upA[1024];
int orderZ[10], marked[11];
long long visits, terminals;
int F[11][9], G[11][9];
vector<int> pool[128][9];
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
    constexpr int side = 8;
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
                if (i && pc(raw[orderZ[0]]) >= 5 && !(raw[j] & bit(orderZ[0])))
                    score += 100;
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
        if (deg[i] > 7)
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
        cap[u] = cap[t] + 9 - deg[i];
        lowA[u] = lowB[u] = max(s, minsum(s, 8, 5, 16 - cost[u]));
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
using profile_t = unsigned long long;
vector<profile_t> profiles;
int alpha[1024];
// At the end, forbidden pairs minus row hits equal the column deficit.
// The support can only grow by an independent set of eligible future rows.
int blockedA[11][8], blockedB[11][8], hitsA[11][8], hitsB[11][8];
bool extend(int i, int mask, int opposite, int forbidden[11][9], int blocked[11][8], int hits[11][8],
            int budget) {
    int left = all ^ (bit(i + 1) - 1), total = 0, first = 9, second = 9, maximum = 0;
    for (int j = 0; j < 8; j++) {
        bool use = (mask >> j) & 1;
        int ban = blocked[i + 1][j] = blocked[i][j] | (use ? z[i] : 0);
        int h = hits[i + 1][j] = hits[i][j] + use;
        int avoid = forbidden[i + 1][j] = forbidden[i][j] | (use ? opposite : 0);
        int miss = pc(avoid);
        int floor = forbidden == F && (marked[i + 1] & bit(j));
        budget -= max(floor, miss - h - alpha[left & ~ban]);
        if (budget < 0 || h > 8)
            return false;
        int forced = max(h + floor, miss);
        maximum = max(maximum, forced);
        if (forced < first) {
            second = first;
            first = forced;
        } else
            second = min(second, forced);
        total += forced;
    }
    return total <= missing && total - first - second <= 32 && maximum <= forbiddenCap[missing][1];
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
        if (pc(g[i]) > 9 || (i > 25 && pc(g[i]) != 9))
            return;
    int total = 0;
    for (int mask : g)
        total += pc(mask);
    if (total != 252 - loss)
        return;
    for (int i = 0; i < 28; i++)
        if (pc(g[i]) == 9) {
            int w = 0;
            for (int j = g[i]; j; j &= j - 1)
                w += 9 - pc(g[fst(j)]);
            if (w > leftBudget + rightBudget || (g[27] & bit(i) && w > rightBudget))
                return;
        }
    // Eight vertices on one side and six on the other, at any full edge.
    for (int i = 0; i < 28; i++)
        if (pc(g[i]) == 9)
            for (int t = g[i]; t; t &= t - 1) {
                int j = fst(t);
                if (pc(g[j]) != 9)
                    continue;
                int u = g[i] ^ bit(j), v = g[j] ^ bit(i);
                int sum = 0, p = 0, q = 0;
                for (int k = v; k; k &= k - 1) {
                    int fee = pc(g[fst(k)] & u);
                    sum += fee;
                    if (fee > p) {
                        q = p;
                        p = fee;
                    } else
                        q = max(q, fee);
                }
                if (sum - p - q <= 15)
                    return;
            }
    terminals++;
    cout << "R " << id;
    for (int i = 0; i < 28; i++)
        cout << " " << g[i];
    cout << "\n";
}

// Profiles with a common assigned prefix occupy one contiguous interval.
void attach_rows(int i, int la, int lb, int from, int to) {
    visits++;
    if (i == n) {
        complete();
        return;
    }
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

        if (pc(ma) + a[i] > na || pc(mb) + b[i] > nb)
            continue;
        int choices[70], nc = 0;
        for (int y : pool[lb][b[i]])
            if (!(y & mb))
                choices[nc++] = y;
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
        for (int x : pool[la][a[i]])
            if (!(x & ma) && !(mustA & ~x)) {
                // A row losing more than k forces every A column it hits to be deficient.
                marked[i + 1] = marked[i] | (a[i] + b[i] + original[i] + rightBudget < 9 ? x : 0);
                if (pc(marked[i + 1]) > leftBudget)
                    continue;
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
                    if (!extend(i, x, y, F, blockedA, hitsA, leftBudget) ||
                        !extend(i, y, x, G, blockedB, hitsB, rightBudget))
                        continue;
                    if (!fine(i, A, B, F[i + 1], am) || !fine(i, B, A, G[i + 1], bm))
                        continue;
                    attach_rows(i + 1, la & ~(x ^ (x >> 1)), lb & ~(y ^ (y >> 1)), l, r);
                }
            }
    }
}
// For a row i, every opposite column meeting i has to be large
// enough to forbid all a[i] cross pairs. Similarly for b[i].
int maxt[10];
void gena(int i, int w) {
    if (i == n) {
        if (w != m - e)
            throw logic_error("residual total");
        profile_t code = 0;
        for (int j = 0; j < n; j++) {
            int other = 9 - deg[j] - a[j];
            code = code * 64 + ((a[j] - 1) * 8 + other - 1);
        }
        // For equal budgets we may exchange sides. Compare the sorted
        // loads after restoring the prescribed order within each twin class.
        if (leftBudget == rightBudget) {
            int reversed[10];
            for (int j = 0; j < n; j++) {
                reversed[j] = 9 - deg[j] - a[j];
                int k = j;
                while (same[k] >= 0 && reversed[k] < reversed[same[k]]) {
                    swap(reversed[k], reversed[same[k]]);
                    k = same[k];
                }
            }
            if (lexicographical_compare(reversed, reversed + n, a, a + n))
                return;
        }
        profiles.push_back(code);
        return;
    }
    int done = bit(i) - 1;
    int mx = min(maxt[i] + rightBudget, 8 - deg[i]), mn = max(1, 9 - deg[i] - maxt[i] - leftBudget);
    if (same[i] >= 0)
        mn = max(mn, a[same[i]]);
    for (int t = z[i] & done; t; t &= t - 1) {
        int j = fst(t);
        mx = min(mx, 8 - a[j]);
        mn = max(mn, 10 - deg[i] - deg[j] - a[j]);
    }
    for (int sub = 0; sub <= done; sub++) {
        int u = sub | bit(i);
        mn = max(mn, lowA[u] - sa[sub]);
        mx = min(mx, upA[u] - sa[sub]);
        if (mn > mx)
            return;
    }
    for (int x = mn; x <= mx; x++) {
        int y = 9 - deg[i] - x;
        if (x > forbiddenCap[missing][y] || y > forbiddenCap[missing][x])
            continue;
        if ((x - maxt[i]) * y > rightBudget || (y - maxt[i]) * x > leftBudget)
            continue;
        if (drop[i] > rightBudget && x > leftBudget)
            continue;
        a[i] = x;
        for (int sub = 0; sub <= done; sub++)
            sa[bit(i) | sub] = sa[sub] + x;
        gena(i + 1, w + x);
    }
}
// Rows exchangeable in the core are sorted first by deficit and then by left load.
void placements(int i, int rem) {
    if (i == n) {
        if (rem)
            return;
        for (int j = 0; j < n; j++) {
            deg[j] = original[j] + drop[j];
            same[j] = mate[j];
            if (same[j] >= 0 && drop[same[j]] != drop[j])
                same[j] = -1;
        }
        for (int u = 1; u <= all; u++) {
            int v = fst(u);
            cap[u] = cap[u & (u - 1)] + 9 - deg[v];
            lowA[u] = lowB[u];
            if (2 * lowA[u] > cap[u])
                return;
        }
        if (bounds())
            gena(0, 0);
        return;
    }
    int low = mate[i] < 0 ? 0 : drop[mate[i]];
    for (int h = low; h <= min({rem, leftBudget, 7 - original[i]}); h++) {
        drop[i] = h;
        placements(i + 1, rem - h);
    }
}
int main(int argc, char **argv) {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    if (argc != 4)
        return 1;
    int lo = stoi(argv[1]), hi = stoi(argv[2]);
    if (lo < 0 || lo >= hi || hi > 12172)
        return 1;
    int key = stoi(argv[3]);
#ifdef TEN_DEFICITS
    if (!permitted(key))
#else
    if (key < 30 || key > 80 || key / 10 < key % 10 || key / 10 + key % 10 < 6 ||
        key / 10 + key % 10 > 8)
#endif
        return 1;
    leftBudget = key / 10;
    rightBudget = key % 10;
    outside = loss - leftBudget - rightBudget;
    m = base + rightBudget;
    int shape[8];
    shapes(0, 8, 0, shape);
    init();
    string g;
    int no = 0;
    while (cin >> g) {
        if (no++ < lo)
            continue;
        if (no > hi)
            break;
        visits = terminals = 0;
        fill(lowA, lowA + 1024, 0);
        fill(lowB, lowB + 1024, 0);
        if (!readcore(g) || e < 48 - base - outside) {
            cout << "C " << no - 1 << " 0 0 0\n";
            continue;
        }
        missing = base + loss - outside - e;
        id = no - 1;
        profiles.clear();
        for (int t = 1; t <= all; t++) {
            int v = fst(t);
            alpha[t] = max(alpha[t ^ bit(v)], 1 + alpha[t & ~(z[v] | bit(v))]);
        }
        for (int j = 0; j < n; j++)
            maxt[j] = min(8, 1 + alpha[all ^ (z[j] | bit(j))]);
        copy(deg, deg + n, original);
        copy(same, same + n, mate);
        if (alpha[all] * 8 >= base + leftBudget - e)
            placements(0, outside);
        sort(profiles.begin(), profiles.end());
        if (profiles.size() > INT_MAX)
            throw overflow_error("profile index");
        if (!profiles.empty())
            attach_rows(0, am >> 1, bm >> 1, 0, int(profiles.size()));
        cout << "C " << id << " " << profiles.size() << " " << visits << " " << terminals << "\n";
    }
    if (no < hi || !cout.flush())
        throw runtime_error("incomplete stream");
    return 0;
}
