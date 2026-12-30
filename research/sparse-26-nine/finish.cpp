#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
int a[16], d[16], w[16], cols[9], np;
int pc(int x) { return __builtin_popcount(x); }
int fs(int x) { return __builtin_ctz(x); }
using Mask = unsigned __int128;
int first(Mask x) {
    return uint64_t(x) ? __builtin_ctzll(uint64_t(x)) : 64 + __builtin_ctzll(uint64_t(x >> 64));
}
vector<int> pool;
vector<Mask> hit;
vector<int> last;
Mask all;
long long st[24];
// A pair cannot be left uncovered once we pass its last possible column.
bool init() {
    for (int i = 0; i < 16; i++)
        d[i] = pc(a[i]);
    sort(pool.begin(), pool.end(),
         [](int x, int y) { return pc(x) != pc(y) ? pc(x) > pc(y) : x < y; });
    vector<pair<int, int>> pairs;
    for (int i = 0; i < 16; i++)
        for (int j = 0; j < i; j++)
            if (!(a[i] >> j & 1) && !(a[i] & a[j])) {
                int p = (1 << i) | (1 << j);
                int k = np - 1;
                while (k >= 0 && (pool[k] & p) != p)
                    k--;
                if (k < 0)
                    return false;
                pairs.emplace_back(k, p);
            }
    sort(pairs.begin(), pairs.end());
    hit.assign(np, 0);
    all = 0;
    last.clear();
    for (auto [k, p] : pairs) {
        Mask b = Mask(1) << last.size();
        all |= b;
        last.push_back(k);
        for (int i = 0; i <= k; i++)
            if ((pool[i] & p) == p)
                hit[i] |= b;
    }
    return true;
}
int edge(int x) {
    int z = 0;
    while (x) {
        int i = fs(x);
        x &= x - 1;
        z += pc(x & a[i]);
    }
    return z;
}
// Sorted multisets, so a column can be repeated. Check the cheapest half for
// each residual mask by taking the required number of cheapest columns.
void certify() {
    for (int mask = 1; mask <= 65535; mask++) {
        int s = pc(mask);
        if (s < 4 || s > 13)
            continue;
        int e = edge(mask);
        if (e >= 14)
            continue;
        pair<int, int> costs[9];
        for (int i = 0; i < 9; i++)
            costs[i] = {pc(cols[i] & mask), i};
        sort(costs, costs + 9);
        for (int p = 0; p <= 1; p++) {
            int need = 13 - p - s;
            if (need < 0 || need > 9)
                continue;
            int cost = e + p * need, witness = mask | (p << 25);
            for (int k = 0; k < need; k++) {
                cost += costs[k].first;
                witness |= 1 << (16 + costs[k].second);
            }
            if (cost <= 13) {
                for (int row : a)
                    cout << row << ' ';
                for (int c : cols)
                    cout << c << ' ';
                cout << witness << '\n';
                return;
            }
        }
    }
    throw logic_error("unresolved assignment");
}
void rec(int j, int start, int sum, Mask miss) {
    st[j]++;
    if (j == 9) {
        if (miss)
            throw logic_error("miss");
        for (int i = 0; i < 16; i++)
            if (!w[i])
                return;
        st[10]++;
        for (int i = 0; i < 16; i++)
            for (int k = 0; k < i; k++)
                for (int l = 0; l < k; l++)
                    for (int z = 0; z < l; z++)
                        if (w[i] + w[k] + w[l] + w[z] +
                                edge((1 << i) | (1 << k) | (1 << l) | (1 << z)) <
                            14)
                            return;
        st[11]++;
        certify();
        return;
    }
    int end = miss ? last[first(miss)] : np - 1;
    for (int x = start; x <= end; x++) {
        int c = pool[x], s = pc(c);
        if (sum + (9 - j) * s < 56)
            break;
        if (j == 8 && (miss & ~hit[x]))
            continue;
        bool ok = true;
        int fill = 0;
        for (int i = 0; i < 16; i++) {
            int t = w[i] + (c >> i & 1);
            if (t + d[i] > 9) {
                ok = false;
                break;
            }
            fill += min(4, t);
        }
        if (!ok || fill + (8 - j) * s < 56)
            continue;
        cols[j] = c;
        for (int m = c; m; m &= m - 1)
            w[fs(m)]++;
        rec(j + 1, x, sum + s, miss & ~hit[x]);
        for (int m = c; m; m &= m - 1)
            w[fs(m)]--;
    }
    return;
}
int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    while (cin >> a[0]) {
        for (int i = 1; i < 16; i++)
            cin >> a[i];
        if (!(cin >> np) || np <= 0 || np > 65535)
            throw logic_error("bad pool length");
        pool.resize(np);
        for (int &v : pool)
            if (!(cin >> v) || v <= 0 || v > 65535)
                throw logic_error("bad mask");
        if (!init())
            throw logic_error("missing pair");
        rec(0, 0, 0, all);
    }
    if (!cin.eof() || !cout.flush())
        throw runtime_error("I/O");
    for (int i = 0; i <= 11; i++)
        cerr << st[i] << (i == 11 ? '\n' : ' ');
}
