// Extend weighted light rows by rows of weight four. A bounded projection.
#include <algorithm>
#include <iostream>
#include <string>
#include <vector>

using namespace std;
int sizeOf(int x) {
    return __builtin_popcount(unsigned(x));
}
int first(int x) {
    return __builtin_ctz(unsigned(x));
}
int n, N, w[13], g[13], edge[4096], wt[4096], cost[4096], room[4096];
int seen, passing, mine;
int bound[6] = {0, 0, 0, 6, 11, 16};
vector<int> tight, hit;
bool valid() {
    ++seen;
    // Two ones must be adjacent for W <= 63.
    if (w[0] == 1 && w[1] == 1 && !(g[0] & 2))
        return false;
    int full = (1 << n) - 1;
    int capacity[13];
    tight.clear();
    hit.clear();
    for (int i = 0; i < n; i++)
        capacity[i] = 9 - w[i] - sizeOf(g[i]);
    for (int s = 1; s <= full; s++) {
        int i = first(s), rest = s & (s - 1);
        room[s] = room[rest] + capacity[i];
        if (sizeOf(s) == 3 && cost[s] == 7)
            tight.push_back(s);
        if ((sizeOf(s) == 3 && cost[s] == 6) || (sizeOf(s) == 4 && cost[s] == 11))
            hit.push_back(s);
    }
    // Each weight-four row must meet every tight four-set
    // and every triple of cost six.
    vector<int> masks;
    for (int t = 0; t <= full; t++)
        if (!edge[t] && sizeOf(t) <= 5) {
            bool ok = true;
            for (int s : hit)
                if (!(s & t)) {
                    ok = false;
                    break;
                }
            if (ok)
                masks.push_back(t);
        }
    if (masks.empty())
        return false;
    for (int s = 1; s <= full; s++) {
        if (room[s] >= N * min(5, sizeOf(s)))
            continue;
        int low = 5;
        for (int m : masks)
            low = min(low, sizeOf(m & s));
        if (N * low > room[s])
            return false;
        if (low == 0 && room[s] < N) {

            for (int u : tight) {
                // A miss on a tight triple forces a clique with any earlier miss.
                int a = 2;
                for (int v = full ^ u; v; v &= v - 1) {
                    int i = first(v);
                    if (w[i] + sizeOf(g[i] & u) == 4)
                        --a;
                }
                bool need = true;
                for (int m : masks)
                    if ((m & u) && !(m & s)) {
                        need = false;
                        break;
                    }
                if (need && N - a > room[s])
                    return false;
            }
        }
    }
    ++passing;
    mine = min(mine, edge[full]);
    return true;
}
void build(int i) {
    if (i == n) {
        valid();
        return;
    }
    // Add a vertex with every independent earlier neighborhood.
    for (int t = 0; t < (1 << i); t++) {
        if (edge[t] || sizeOf(t) > 4)
            continue;
        bool ok = true;
        for (int m = t; m; m &= m - 1)
            if (sizeOf(g[first(m)]) == 4)
                ok = false;
        if (!ok)
            continue;
        for (int r = 0; r < (1 << i); r++) {
            int s = (1 << i) + r;
            edge[s] = edge[r] + sizeOf(t & r);
            cost[s] = wt[s] + edge[s];
            if (sizeOf(s) <= 5 && cost[s] < bound[sizeOf(s)]) {
                ok = false;
                break;
            }
        }
        if (!ok)
            continue;
        g[i] = t;
        for (int m = t; m; m &= m - 1)
            g[first(m)] |= 1 << i;
        build(i + 1);
        for (int m = t; m; m &= m - 1)
            g[first(m)] ^= 1 << i;
    }
}
int main() {
    string line;
    while (cin >> line) {
        if (line.find_first_not_of("123+567") != string::npos)
            return 1;
        n = int(line.substr(0, line.find('+')).size());
        int h = line.size() == unsigned(n) ? 0 : int(line.size()) - n - 1;
        N = 18 - n - h;
        if (n < 3 || n > 12 || N < 1)
            return 1;
        for (int i = 0; i < n; i++)
            w[i] = line[i] - '0';
        for (int t = 1; t < (1 << n); t++)
            wt[t] = wt[t & (t - 1)] + w[first(t)];
        seen = passing = 0;
        mine = 99;
        build(0);
        cout << line << " " << seen << " " << passing << " " << mine << endl;
    }
}
