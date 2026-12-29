// Exclude k vertices of weight one and max(0,15-2k) of weight two.
// Each five-set must span at least as many edges as it has weight-one vertices.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
using namespace std;
int main(int argc, char **argv) {
    if (argc != 2)
        return 2;
    int k = stoi(argv[1]);
    if (k < 2 || k > 8)
        return 2;
    const int n = k + max(0, 15 - 2 * k), all = (1 << n) - 1;
    uint64_t graphs = 0, candidates = 0;
    string line;
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    while (cin >> line) {
        if (int(line.size()) != 1 + (n * (n - 1) / 2 + 5) / 6 || line[0] != 63 + n)
            throw logic_error("graph6");
        int adj[13]{}, pos = 0;
        for (int i = 0; i < n; ++i)
            for (int j = 0; j < i; ++j, ++pos) {
                if ((line[1 + pos / 6] - 63) >> (5 - pos % 6) & 1) {
                    adj[i] |= 1 << j;
                    adj[j] |= 1 << i;
                }
            }
        ++graphs;
        int must = 0, allowed = 0;
        for (int i = 0; i < n; ++i) {
            int d = __builtin_popcount(adj[i]);
            if (d == 5)
                must |= 1 << i;
            if (d < n - 9)
                continue;
            // An independent four-set among nonneighbors would violate a five-set.
            int outside = all ^ (1 << i) ^ adj[i];
            bool ok = true;
            for (int x = outside; x && ok; x &= x - 1) {
                int y = (x & (x - 1)) & ~adj[__builtin_ctz(x)];
                for (; y && ok; y &= y - 1) {
                    int z = (y & (y - 1)) & ~adj[__builtin_ctz(y)];
                    for (; z; z &= z - 1)
                        if ((z & (z - 1)) & ~adj[__builtin_ctz(z)]) {
                            ok = false;
                            break;
                        }
                }
            }
            if (ok)
                allowed |= 1 << i;
        }
        if ((must & ~allowed) || __builtin_popcount(must) > k || __builtin_popcount(allowed) < k)
            continue;
        int optional = allowed ^ must;
        for (int pick = optional;; pick = (pick - 1) & optional) {
            int ones = pick | must;
            if (__builtin_popcount(ones) == k) {
                ++candidates;
                bool ok = true;
                // Gosper's iteration over all masks of weight five.
                for (int s = 31; s <= all;) {
                    int cost = 0;
                    for (int t = s; t; t &= t - 1)
                        cost += __builtin_popcount(adj[__builtin_ctz(t)] & (t & (t - 1)));
                    if (cost < __builtin_popcount(ones & s)) {
                        ok = false;
                        break;
                    }
                    int b = s & -s, r = s + b;
                    s = r | (((s ^ r) >> 2) / b);
                }
                if (ok) {
                    cerr << line << " " << ones << endl;
                    return 1;
                }
            }
            if (!pick)
                break;
        }
    }
    if (!graphs || !cin.eof())
        throw logic_error("input");
    cout << k << " " << n << " " << graphs << " " << candidates << " 0" << endl;
}
