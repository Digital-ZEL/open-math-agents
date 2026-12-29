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
constexpr int D = 9, N = 14, ALL = (1 << N) - 1;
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
constexpr int required = 54;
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
    int low = 0, deficit = 0;
    for (int i = 0; i < N; i++)
        if (cap[i] < 4) {
            if ((low & ~a[i]) != 0)
                return false;
            low |= 1 << i;
            deficit += 4 - cap[i];
        }
    if (deficit > 2)
        return false;
    // Removing two leaves twelve. Removing three leaves eleven.
    int limit = min(M - 12, 15);
    for (int i = N - 1; i >= 1; i--)
        for (int j = i - 1; j >= 0; j--) {
            int z = deg[i] + deg[j] - ((a[i] >> j) & 1);
            if (z > M - 15)
                return false;
            if (z + 7 <= limit)
                continue;
            for (int k = j - 1; k >= 0; k--)
                if (z + deg[k] - ((a[i] >> k) & 1) - ((a[j] >> k) & 1) > limit)
                    return false;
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
        lo[i] = 2;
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
// All triples must satisfy e(U)+sum w >= 12. Tighten each individual lower bound.
bool tighten() {
    for (int pass = 0; pass < 3; ++pass) {
        bool changed = false;
        for (int i = 0; i < N; i++)
            for (int j = 0; j < i; j++)
                for (int k = 0; k < j; k++) {
                    int b = (1 << i) | (1 << j) | (1 << k);
                    int slack = internal(b) + cap[i] + cap[j] + cap[k] - 12;
                    if (slack < 0)
                        return false;
                    for (int mask = b; mask; mask &= mask - 1) {
                        int v = first(mask);
                        lo[v] = max(lo[v], cap[v] - slack);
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
// On a five-cycle every column meets at most two vertices. The total
// deficit from weight four is at most two in the whole residual graph.
// Thus every column meets this cycle twice and no deficit lies outside.
vector<int> cycles;
bool pentagons() {
    cycles.clear();
    int common = ALL, covered = 0;
    for (int i = 0; i < N; i++)
        for (int j = 0; j < i; j++)
            if (a[i] & a[j]) {
                int u = a[i] & ~a[j], v = a[j] & ~a[i];
                for (int x = u; x; x &= x - 1) {
                    int h = first(x), ends = a[h] & v;
                    if (!ends)
                        continue;
                    int ring = (1 << i) | (1 << j) | (1 << first(a[i] & a[j])) | (1 << h) |
                               (1 << first(ends));
                    if (count_bits(ring) != 5)
                        throw logic_error("cycle");
                    common &= ring;
                    covered |= ring;
                    if (!common)
                        return false;
                    cycles.push_back(ring);
                }
            }
    for (int i = 0; i < N; i++) {
        if (!(common >> i & 1))
            lo[i] = 4;
        if (covered >> i & 1)
            cap[i] = min(4, cap[i]);
        if (lo[i] > cap[i])
            return false;
    }
    return true;
}
bool init() {
    ++stats[0];
    if (!screen())
        return false;
    ++stats[5];
    if (!pentagons() || !tighten())
        return false;
    ++stats[1];
    maximal.clear();
    alpha = 0;
    independent(ALL, 0, 0);
    if (alpha > 8)
        return false;
    ++stats[2];
    int low = accumulate(lo, lo + N, 0);
    int total = max(low, required);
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
        bool compatible = true;
        for (int ring : cycles)
            if (count_bits(c & ring) != 2) {
                compatible = false;
                break;
            }
        if (compatible)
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
    for (int i = 0; i < N; i++) {
        int reachable = a[i] | (1 << i);
        for (int x = a[i]; x; x &= x - 1)
            reachable |= a[first(x)];
        for (int c : columns)
            if (c >> i & 1)
                reachable |= c;
        if (reachable != ALL)
            throw logic_error("missing common neighbor");
    }
    ++leaves[1];
    auto test = [](int mask) {
        int s = count_bits(mask);
        if (s < 2 || s > 12)
            return true;
        int base = internal(mask);
        if (base >= 12)
            return true;
        int fees[D];
        for (int i = 0; i < D; i++)
            fees[i] = count_bits(columns[i] & mask);
        sort(fees, fees + D);
        for (int pivot = 0; pivot <= 1; pivot++) {
            int r = 12 - s - pivot;
            if (r < 0 || r > D)
                continue;
            if (base + accumulate(fees, fees + r, 0) + pivot * r < 12)
                return exclude(mask, pivot);
        }
        return true;
    };
    for (int I : maximal)
        if (!test(I))
            return false;
    ++leaves[2];
    for (int mask = 0; mask <= ALL; mask++)
        if (!test(mask))
            return false;
    ++leaves[12];
    return true;
}
bool enough(const int *u) {
    for (int i = 0; i < N; i++)
        if (u[i] <= 3)
            for (int j = 0; j < i; j++)
                if (u[j] <= 3) {
                    int z = u[i] + u[j] + ((a[i] >> j) & 1);
                    if (z < 7)
                        return false;
                    for (int k = 0; k < N; k++)
                        if (i != k && j != k &&
                            z + u[k] + ((a[i] >> k) & 1) + ((a[j] >> k) & 1) < 12)
                            return false;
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
        int k = 0, need = 0, upper[N], def = 0, fillCost = 0;
        for (; k < N; k++) {
            int w = weight[k] + (c >> k & 1);
            if (w > cap[k] || w + left - 1 < lo[k])
                break;
            upper[k] = min(cap[k], w + left - 1);
            def += max(0, 4 - upper[k]);
            need += max(0, lo[k] - w);
            fillCost += max(0, 4 - w);
        }
        if (k < N || need > (left - 1) * s || def > 2 || fillCost > 2 + (left - 1) * s)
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
