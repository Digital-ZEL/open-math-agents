// Check the graph6 list by extending every smaller graph in every possible way.
// All rejections as duplicates require an explicit adjacency-preserving bijection.
#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>
using namespace std;
using Graph = array<int, 12>;
int size_of(int x) { return __builtin_popcount(unsigned(x)); }
using Key = array<unsigned long long, 12>;
Key colors(const Graph &g, int n) {
    Key labels{};
    for (int i = 0; i < n; ++i) {
        labels[i] = size_of(g[i]);
        for (int j = 0; j < n; ++j)
            if (g[i] >> j & 1)
                labels[i] += 1ULL << (4 * size_of(g[j]));
    }
    return labels;
}
bool same(const Graph &a, const Graph &b, int n) {
    Key s = colors(a, n), t = colors(b, n);
    int order[12], candidates[12] = {};
    for (int i = 0; i < n; i++) {
        order[i] = i;
        for (int j = 0; j < n; j++)
            if (s[i] == t[j])
                candidates[i] |= 1 << j;
    }
    for (int i = 1; i < n; i++)
        for (int j = i; j > 0 && size_of(candidates[order[j - 1]]) > size_of(candidates[order[j]]);
             j--)
            swap(order[j - 1], order[j]);
    int image[12];
    auto match = [&](auto &&self, int i, int used) -> bool {
        if (i == n)
            return true;
        int u = order[i], required = 0;
        for (int j = 0; j < i; j++)
            if (a[u] >> order[j] & 1)
                required |= 1 << image[order[j]];
        for (int m = candidates[u] & ~used; m; m &= m - 1) {
            int v = __builtin_ctz(unsigned(m));
            if ((b[v] & used) != required)
                continue;
            image[u] = v;
            if (self(self, i + 1, used | (1 << v)))
                return true;
        }
        return false;
    };
    return match(match, 0, 0);
}
struct Catalogue {
    map<Key, vector<Graph>> buckets;
    int count = 0;
    bool insert(const Graph &g, int n) {
        Key k = colors(g, n);
        sort(k.begin(), k.end());
        auto &bucket = buckets[k];
        for (auto &h : bucket)
            if (same(g, h, n))
                return false;
        bucket.push_back(g);
        count++;
        return true;
    }
};
int main() {
    Catalogue old;
    old.insert({}, 0);
    for (int n = 1; n <= 12; n++) {
        Catalogue next;
        if (n == 12) {
            string line;
            while (cin >> line) {
                if (line.size() != 12 || line[0] != 'K' ||
                    line.find_first_not_of(
                        "?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~") !=
                        string::npos)
                    throw runtime_error("graph6");
                Graph g{};
                int c = 0;
                for (int j = 1; j < 12; j++)
                    for (int i = 0; i < j; i++) {
                        if ((line[1 + c / 6] - 63) >> (5 - c % 6) & 1) {
                            if (g[i] & g[j])
                                throw runtime_error("triangle");
                            g[i] |= 1 << j;
                            g[j] |= 1 << i;
                        }
                        c++;
                    }
                int sum = 0;
                for (int m : g) {
                    if (size_of(m) > 4)
                        throw runtime_error("degree");
                    sum += size_of(m);
                }
                if (sum < 30 || sum > 34)
                    throw runtime_error("edges");
                if (!next.insert(g, 12))
                    throw runtime_error("duplicate");
            }
        }
        int total = 0;
        for (auto &bucket : old.buckets)
            for (auto &g : bucket.second) {
                for (int mask = 0; mask < (1 << (n - 1)); mask++) {
                    if (size_of(mask) > 4)
                        continue;
                    Graph h = g;
                    h[n - 1] = mask;
                    bool ok = true;
                    for (int i = 0; i < n - 1; i++)
                        if (mask >> i & 1) {
                            if ((mask & g[i]) || size_of(g[i]) == 4) {
                                ok = false;
                                break;
                            }
                            h[i] |= 1 << (n - 1);
                        }
                    if (!ok)
                        continue;
                    if (n == 12) {
                        int sum = 0;
                        for (int m : h)
                            sum += size_of(m);
                        if (sum < 30 || sum > 34)
                            continue;
                        // New vertex may be taken to have minimum degree.
                        bool smallest = true;
                        for (int m : h)
                            if (size_of(m) < size_of(mask))
                                smallest = false;
                        if (!smallest)
                            continue;
                    }
                    total++;
                    if (next.insert(h, n) && n == 12)
                        throw runtime_error("missing extension");
                }
            }
        cout << n << " " << total << " " << next.count << endl;
        old = move(next);
    }
    if (!cout.flush())
        return 1;
}
