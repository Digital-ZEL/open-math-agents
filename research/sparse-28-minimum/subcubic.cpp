// All triangle-free subcubic graphs on n vertices with 3n-26 edges.
// Rebuild by removing a vertex of degree three. Graphs with none are
// disjoint unions of paths and cycles. Every rejection as a duplicate
// requires an explicit adjacency-preserving bijection.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Graph = array<int, 17>;
using Color = array<uint64_t, 17>;
int pc(int x) { return __builtin_popcount(unsigned(x)); }
int bit(int i) { return 1 << i; }
int first(int x) { return __builtin_ctz(unsigned(x)); }
uint64_t mix(uint64_t x) {
    x ^= x >> 30;
    x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27;
    x *= 0x94d049bb133111ebULL;
    return x ^ (x >> 31);
}
struct Entry {
    Graph g;
    Color color;
};
Color colors(const Graph &g, int n) {
    Color a{};
    for (int i = 0; i < n; i++)
        a[i] = pc(g[i]);
    for (int k = 0; k < 5; k++) {
        Color b{};
        for (int i = 0; i < n; i++) {
            uint64_t h = mix(a[i] + 123);
            for (int t = g[i]; t; t &= t - 1)
                h += mix(a[first(t)] + 21);
            b[i] = h;
        }
        a = b;
    }
    return a;
}
bool same(const Entry &a, const Entry &b, int n) {
    int order[17], allowed[17] = {}, image[17], placed = 0;
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++)
            if (a.color[i] == b.color[j])
                allowed[i] |= bit(j);
        if (!allowed[i])
            return false;
    }
    for (int k = 0; k < n; k++) {
        int best = -1, at = -1;
        for (int i = 0; i < n; i++)
            if (!(placed & bit(i))) {
                int score = 20 * pc(placed & a.g[i]) + 17 - pc(allowed[i]);
                if (score > best)
                    best = score, at = i;
            }
        order[k] = at;
        placed |= bit(at);
    }
    auto walk = [&](auto &&self, int i, int used, int seen) -> bool {
        if (i == n)
            return true;
        int x = order[i], adj = 0;
        for (int t = a.g[x] & seen; t; t &= t - 1)
            adj |= bit(image[first(t)]);
        for (int t = allowed[x] & ~used; t; t &= t - 1) {
            int y = first(t);
            if ((b.g[y] & used) != adj)
                continue;
            image[x] = y;
            if (self(self, i + 1, used | bit(y), seen | bit(x)))
                return true;
        }
        return false;
    };
    return walk(walk, 0, 0, 0);
}
struct Catalogue {
    int n;
    vector<Entry> items;
    unordered_map<uint64_t, vector<int>> index;
    long long attempts = 0;
    explicit Catalogue(int n) : n(n) {}
    int find(const Graph &g, bool insert) {
        ++attempts;
        Entry a{g, colors(g, n)};
        uint64_t k = 0;
        for (int i = 0; i < n; i++)
            k += mix(a.color[i]);
        auto &bucket = index[k];
        for (int j : bucket)
            if (same(a, items[j], n))
                return j;
        if (!insert)
            throw runtime_error("unknown graph");
        int j = int(items.size());
        bucket.push_back(j);
        items.push_back(a);
        return j;
    }
    void pieces(Graph g, int pos, int need, int mincode) {
        if (pos == n) {
            if (!need)
                find(g, true);
            return;
        }
        if (need < 0 || need > n - pos)
            return;
        for (int code = mincode; code <= 2 * (n - pos) + 1; code++) {
            int m = code / 2, cycle = code % 2;
            if (cycle && m < 4)
                continue;
            Graph h = g;
            for (int i = 0; i < m - 1 + cycle; i++) {
                int u = pos + i, v = pos + (i + 1) % m;
                h[u] |= bit(v);
                h[v] |= bit(u);
            }
            pieces(h, pos + m, need - (m - 1 + cycle), code);
        }
    }
    void extend(const Graph &g) {
        int allowed = 0;
        for (int i = 0; i < n - 1; i++)
            if (pc(g[i]) < 3)
                allowed |= bit(i);
        for (int x = allowed; x; x &= x - 1) {
            int i = first(x);
            for (int y = (x & (x - 1)) & ~g[i]; y; y &= y - 1) {
                int j = first(y);
                for (int z = (y & (y - 1)) & ~g[j]; z; z &= z - 1) {
                    int k = first(z);
                    Graph h = g;
                    h[n - 1] = bit(i) | bit(j) | bit(k);
                    for (int v : {i, j, k})
                        h[v] |= bit(n - 1);
                    find(h, true);
                }
            }
        }
    }
};
bool valid(const Graph &g, int n) {
    int twice = 0;
    for (int i = 0; i < n; i++) {
        if ((g[i] & bit(i)) || g[i] >> n || pc(g[i]) > 3)
            return false;
        twice += pc(g[i]);
        for (int t = g[i]; t; t &= t - 1) {
            int j = first(t);
            if (!(g[j] & bit(i)) || (g[j] & g[i]))
                return false;
        }
    }
    return twice == 2 * (3 * n - 26);
}
string encode(const Graph &g, int n) {
    string s(1 + (n * (n - 1) / 2 + 5) / 6, 63);
    s[0] += n;
    int k = 0;
    for (int j = 0; j < n; j++)
        for (int i = 0; i < j; i++, k++)
            if (g[j] & bit(i))
                s[1 + k / 6] += bit(5 - k % 6);
    return s;
}
Graph decode(string s, int n) {
    if (int(s.size()) != 1 + (n * (n - 1) / 2 + 5) / 6 || s[0] != 63 + n)
        throw runtime_error("graph6 size");
    Graph g{};
    int k = 0;
    for (int j = 0; j < n; j++)
        for (int i = 0; i < j; i++, k++)
            if ((s[1 + k / 6] - 63) & bit(5 - k % 6))
                g[i] |= bit(j), g[j] |= bit(i);
    if (!valid(g, n) || encode(g, n) != s)
        throw runtime_error("invalid graph6");
    return g;
}
int main(int argc, char **argv) {
    if (argc != 2)
        return 1;
    string mode = argv[1];
    bool compare = mode == "compare";
    if (!compare && mode != "generate")
        return 1;
    Catalogue old(8);
    for (int n = 9; n <= 17; n++) {
        Catalogue current(n);
        if (n <= 13)
            current.pieces({}, 0, 3 * n - 26, 2);
        for (const auto &item : old.items)
            current.extend(item.g);
        int count = 0;
        vector<bool> expected(current.items.size(), false);
        for (size_t i = 0; i < current.items.size(); i++) {
            auto &g = current.items[i].g;
            if (!valid(g, n))
                throw runtime_error("construction");
            if (n < 16 || any_of(g.begin(), g.begin() + n, [](int x) { return pc(x) < 2; }))
                continue;
            expected[i] = true;
            count++;
            if (!compare)
                cout << encode(g, n) << '\n';
        }
        cerr << n << ' ' << current.attempts << ' ' << current.items.size() << ' ' << count << endl;
        if (compare)
            for (int i = 0; i < count; i++) {
                string s;
                if (!(cin >> s))
                    throw runtime_error("truncated");
                int j = current.find(decode(s, n), false);
                if (!expected[j])
                    throw runtime_error("duplicate or unwanted");
                expected[j] = false;
            }
        old = move(current);
    }
    string extra;
    if (compare && (cin >> extra))
        return 1;
    return !cout.flush();
}
