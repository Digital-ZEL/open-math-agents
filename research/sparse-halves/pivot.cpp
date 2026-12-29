#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
#ifndef PIVOT
#define PIVOT 7
#endif
constexpr int D = PIVOT, N = 21 - D, ALL = (1 << N) - 1, R = 11 - D;
static_assert(D == 7 || D == 8);
inline int count_bits(int x) { return __builtin_popcount(unsigned(x)); }
inline int first(int x) { return __builtin_ctz(unsigned(x)); }
int a[N], deg[N], cap[N], lo[N], M;
long long stats[24]{}, calls[D + 1]{};
int columns[D], weight[N];
vector<int> maximal, pool;
int alpha;
string graph6;
ofstream certificates;
bool exclude(int residual, int pivot) {
    certificates << graph6;
    for (int c : columns)
        certificates << " " << c;
    certificates << " " << residual << " " << pivot << "\n";
    return false;
}
constexpr int required = D == 7 ? 34 : 47;
// An absent edge without a common neighbor in T must be covered by a column.
// Store at most 91 such demands, ordered by their last supporting column.
using Mask = unsigned __int128;
vector<Mask> hits;
vector<int> lastSupport;
Mask demands;
int lowest(Mask x) {
    return uint64_t(x) ? __builtin_ctzll(uint64_t(x)) : 64 + __builtin_ctzll(uint64_t(x >> 64));
}
bool screen() {
    // Deleting R vertices leaves ten, which together with v need ten edges.
    // A together with the deleted vertices needs ten edges as well.
    int limit = min(M - 10, R * D - 10);
    int low = 0, ones = 0;
    for (int i = 0; i < N; i++) {
        low += cap[i] <= (D == 7 ? 2 : 3);
        ones += cap[i] == 1;
    }
    if (D == 7 && (low > 6 || (ones >= 3 && low >= 4)))
        return false;
    if (D == 8 && low > 5)
        return false;
    for (int i = N - 1; i >= 2; i--)
        for (int j = i - 1; j >= 1; j--) {
            int z = deg[i] + deg[j] - ((a[i] >> j) & 1);
            if (z > M - (D == 7 ? 16 : 13))
                return false;
            for (int k = j - 1; k >= 0; k--) {
                int t = z + deg[k] - ((a[i] >> k) & 1) - ((a[j] >> k) & 1);
                if (D == 8) {
                    if (t > limit)
                        return false;
                    continue;
                }
                if (t > M - 13)
                    return false;
                if (t + 6 <= limit)
                    continue;
                for (int l = k - 1; l >= 0; l--)
                    if (t + deg[l] - ((a[i] >> l) & 1) - ((a[j] >> l) & 1) - ((a[k] >> l) & 1) >
                        limit)
                        return false;
            }
        }
    return true;
}
void decode(const string &s) {
    if (s.size() != 1 + (N * (N - 1) / 2 + 5) / 6 || s[0] != 63 + N)
        throw logic_error("graph6 order");
    fill(a, a + N, 0);
    int k = 0;
    for (int i = 0; i < N; i++)
        for (int j = 0; j < i; j++, k++)
            if ((s[1 + k / 6] - 63) >> (5 - k % 6) & 1) {
                a[i] |= 1 << j;
                a[j] |= 1 << i;
            }
    M = 0;
    for (int i = 0; i < N; i++) {
        deg[i] = count_bits(a[i]);
        M += deg[i];
        cap[i] = D - deg[i];
        lo[i] = D == 8 ? 2 : 1;
    }
    M /= 2;
}
int internal(int bits) {
    int e = 0;
    while (bits) {
        int i = first(bits);
        bits &= bits - 1;
        e += count_bits(bits & a[i]);
    }
    return e;
}
// All R-sets must satisfy e(U)+sum w >= 10. Tighten each individual lower bound.
bool tighten() {
    for (int pass = 0; pass < 3; ++pass) {
        bool changed = false;
        for (int i = 0; i < N; i++)
            for (int j = 0; j < i; j++)
                for (int k = 0; k < j; k++) {
                    int b = (1 << i) | (1 << j) | (1 << k);
                    int z = internal(b) + cap[i] + cap[j] + cap[k] - 10;
                    for (int l = 0; l < (R == 3 ? 1 : k); l++) {
                        int slack = z;
                        int mask = b;
                        if (R == 4) {
                            slack += cap[l] + count_bits(a[l] & b);
                            mask |= 1 << l;
                        }
                        if (slack < 0)
                            return false;
                        if (slack >= D - 1)
                            continue;
                        while (mask) {
                            int t = first(mask);
                            mask &= mask - 1;
                            lo[t] = max(lo[t], cap[t] - slack);
                        }
                    }
                }
        int sum = accumulate(lo, lo + N, 0);
        if (sum > D * (D - 1))
            return false;
        for (int i = 0; i < N; i++) {
            int h = min(cap[i], D * (D - 1) - sum + lo[i]);
            for (int x = a[i]; x; x &= x - 1)
                h = min(h, D - lo[first(x)]);
            if (h < lo[i])
                return false;
            if (h < cap[i]) {
                cap[i] = h;
                changed = true;
            }
        }
        if (!changed)
            break;
    }
    return true;
}
// Bron-Kerbosch on the complement. P and X are the available and
// previously processed vertices compatible with the independent set I.
void independent(int P, int X, int I) {
    if (!P) {
        if (!X) {
            maximal.push_back(I);
            alpha = max(alpha, count_bits(I));
        }
        return;
    }
    int pivot = first(P | X);
    int choices = P & (a[pivot] | (1 << pivot));
    while (choices) {
        int i = first(choices), b = 1 << i;
        choices -= b;
        P -= b;
        independent(P & ~a[i], X & ~a[i], I | b);
        X |= b;
    }
}
bool init() {
    ++stats[0];
    if (!screen())
        return false;
    ++stats[5];
    if (!tighten())
        return false;
    ++stats[1];
    maximal.clear();
    alpha = 0;
    independent(ALL, 0, 0);
    if (alpha > 7)
        return false;
    ++stats[2];
    int low = accumulate(lo, lo + N, 0);
    int total = max(low, D == 7 ? 34 : 47);
    pool.clear();
    for (int c : maximal) {
        int s = count_bits(c);
        if (s > D - 1 || s + (D - 1) * (D - 1) < total)
            continue;
        int cost = 0;
        for (int i = 0; i < N; i++)
            cost += max(0, lo[i] - (c >> i & 1));
        if (cost > (D - 1) * (D - 1))
            continue;
        pool.push_back(c);
    }
    if (pool.empty())
        return false;
    sort(pool.begin(), pool.end(), [](int x, int y) {
        return count_bits(x) != count_bits(y) ? count_bits(x) > count_bits(y) : x < y;
    });
    if (D * count_bits(pool.front()) < total)
        return false;
    ++stats[3];
    // For each pair in T at distance >2 at least one column must contain both.
    vector<pair<int, int>> links;
    for (int i = 0; i < N; i++)
        for (int j = 0; j < i; j++) {
            if ((a[i] >> j & 1) || (a[i] & a[j]))
                continue;
            int mask = (1 << i) | (1 << j);
            int last = int(pool.size()) - 1;
            while (last >= 0 && (pool[last] & mask) != mask)
                --last;
            if (last < 0)
                return false;
            links.emplace_back(last, mask);
        }
    sort(links.begin(), links.end());
    hits.assign(pool.size(), 0);
    lastSupport.clear();
    demands = 0;
    for (auto [last, mask] : links) {
        Mask bit = Mask(1) << lastSupport.size();
        lastSupport.push_back(last);
        demands |= bit;
        for (int i = 0; i <= last; ++i)
            if ((pool[i] & mask) == mask)
                hits[i] |= bit;
    }
    ++stats[4];
    return true;
}
long long leaves[20];
bool complete() {
    ++leaves[0];
    // Maximality for nonedges of T.
    for (int i = 0; i < N; i++) {
        int linked = a[i] | (1 << i);
        for (int x = a[i]; x; x &= x - 1)
            linked |= a[first(x)];
        for (int c : columns)
            if (c >> i & 1)
                linked |= c;
        if (linked != ALL)
            return false;
    }
    ++leaves[1];
    for (int I : maximal) {
        int s = count_bits(I);
        int cost[D];
        for (int i = 0; i < D; i++)
            cost[i] = count_bits(columns[i] & I);
        sort(cost, cost + D);
        if (11 - s <= D && accumulate(cost, cost + (11 - s), 0) < 10)
            return exclude(I, 0);
        if (10 - s <= D && accumulate(cost, cost + (10 - s), 0) < s)
            return exclude(I, 1);
    }
    ++leaves[2];
    for (int mask = 1; mask <= ALL; mask++) {
        int s = count_bits(mask);
        if (s < R || s > 10)
            continue;
        int e = internal(mask);
        if (e >= 10)
            continue;
        int cost[D];
        for (int i = 0; i < D; i++)
            cost[i] = count_bits(columns[i] & mask);
        sort(cost, cost + D);
        e += accumulate(cost, cost + (10 - s), 0);
        if (e + min(10 - s, cost[10 - s]) < 10) {
            ++leaves[s];
            return exclude(mask, 10 - s <= cost[10 - s]);
        }
    }
    ++leaves[12];
    return true;
}
bool enough(const int *u) {
    // Test a subset of local inequalities on optimistic final weights.
    if (D == 8) {
        for (int i = 0; i < N; i++)
            if (u[i] <= 3)
                for (int j = 0; j < N; j++)
                    if (i != j && u[j] <= 3) {
                        int z = u[i] + u[j] + ((a[i] >> j) & 1);
                        if (z < 6)
                            return false;
                        for (int k = 0; k < N; k++)
                            if (k != i && k != j &&
                                z + u[k] + ((a[i] >> k) & 1) + ((a[j] >> k) & 1) < 10)
                                return false;
                    }
        return true;
    }
    int cheap = 0;
    for (int i = 0; i < N; i++)
        if (u[i] <= 2)
            cheap |= 1 << i;
    if (count_bits(cheap) > 6)
        return false;
    if (count_bits(cheap) < 2)
        return true;
    for (int x = cheap; x; x &= x - 1) {
        int i = first(x);
        for (int y = x & (x - 1); y; y &= y - 1) {
            int j = first(y);
            int b = (1 << i) | (1 << j);
            int z = u[i] + u[j] + ((a[i] >> j) & 1);
            for (int bits = ALL ^ b; bits; bits &= bits - 1) {
                int k = first(bits), e = z + u[k] + count_bits(a[k] & b);
                if (e < 6)
                    return false;
                if (e >= 9)
                    continue;
                for (int r = bits & (bits - 1); r; r &= r - 1) {
                    int l = first(r);
                    if (e + u[l] + count_bits(a[l] & (b | (1 << k))) < 10)
                        return false;
                }
            }
        }
    }
    return true;
}
// Vertices of A have interchangeable names. Enumerate nondecreasing
// column indices, retaining equal columns. Columns are ordered by size
// first, so s bounds every later column size.
bool assign_cols(int start, int j, int sum, Mask unhit) {
    ++calls[j];
    if (j == D)
        return !unhit && complete();
    int left = D - j;
    int end = unhit ? lastSupport[lowest(unhit)] : int(pool.size()) - 1;
    for (int i = start; i <= end; i++) {
        int c = pool[i], s = count_bits(c);
        if (sum + left * s < required)
            break;
        Mask rest = unhit & ~hits[i];
        if (rest && left == 1)
            continue;
        int k = 0, need = 0, upper[N], def = 0;
        for (; k < N; k++) {
            int w = weight[k] + (c >> k & 1);
            if (w > cap[k] || w + left - 1 < lo[k])
                break;
            upper[k] = min(cap[k], w + left - 1);
            def += max(0, (D == 7 ? 3 : 4) - upper[k]);
            need += max(0, lo[k] - w);
        }
        if (k < N || need > (left - 1) * s || def > (D == 7 ? 8 : 5))
            continue;
        if (left <= 4 && !enough(upper))
            continue;
        columns[j] = c;
        for (int x = c; x; x &= x - 1)
            ++weight[first(x)];
        bool ok = assign_cols(i, j + 1, sum + s, rest);
        for (int x = c; x; x &= x - 1)
            --weight[first(x)];
        if (ok)
            return true;
    }
    return false;
}

int main(int argc, char **argv) {
    if (argc != 2)
        return 2;
    certificates.exceptions(ios::failbit | ios::badbit);
    certificates.open(argv[1]);
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    string s;
    while (cin >> s) {
        decode(s);
        if (init()) {
            graph6 = s;
            if (assign_cols(0, 0, 0, demands)) {
                cerr << "Unresolved residual graph " << s << endl;
                for (int c : columns)
                    cerr << c << " ";
                cerr << endl;
                return 1;
            }
        }
    }
    certificates.close();
    if (!cin.eof() || !stats[0] || leaves[0] != leaves[1])
        throw logic_error("input stream");
    cout << "D " << D << " graphs " << stats[0] << " screened " << stats[5] << " tightened "
         << stats[1] << " independence " << stats[2] << " size " << stats[3] << " supported "
         << stats[4] << '\n';
    cout << "depths";
    for (auto n : calls)
        cout << " " << n;
    cout << "\ncomplete " << leaves[0] << " maximal " << leaves[1] << " independent " << leaves[2]
         << " unresolved " << leaves[12] << endl;
}
