// Necessary intersections of cross-neighborhoods in a most balanced maximum cut.
#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
int n, s, m, all, a[16], deg[16], w[16], x, p;
int pc(int x) { return __builtin_popcount(x); }
int fst(int x) { return __builtin_ctz(x); }
int k[16], lo[16], hi[16], ord[16], L[16][16];
vector<pair<int, int>> fs[2];
long long calls, leaves, stats[20];
int lower[16][16];
bool collect;
string current;
// For P = N_S(x), every choice of 12-p vertices of F must cost at least 12.
// The charges are k[i] = |P intersect N_S(i)|. Only test sets with fewer
// than twelve internal edges.
int mincost(int *h) {
    for (auto [mask, fee] : fs[p - 4]) {
        int cost = fee;
        for (int z = mask; z && cost < 12; z &= z - 1)
            cost += h[fst(z)];
        if (cost < 12)
            return cost;
    }
    return 12;
}
bool dfs(int j) {
    ++calls;
    if (j == n) {
        leaves++;
        if (mincost(k) < 12)
            return false;
        if (!collect)
            return true;
        for (int i = 0; i < n; i++)
            lower[x][i] = min(lower[x][i], k[i]);
        return false; // keep searching when recording the coordinate minima
    }
    int i = ord[j];
    int l = lo[i], u = hi[i];
    for (int z = a[i]; z; z &= z - 1) {
        int t = fst(z);
        if (k[t] >= 0) {
            l = max(l, L[i][t] - k[t]);
            u = min(u, p - k[t]);
        }
    }
    if (l > u)
        return false;
    for (int v = u; v >= l; --v) {
        k[i] = v;
        if (dfs(j + 1))
            return true;
    }
    k[i] = -1;
    return false;
}
// On edges ij of F the two S-neighborhoods are disjoint both inside P
// and in its complement. Enforce both inequalities against assigned entries.
bool check(int X, int P) {
    x = X;
    p = P;
    for (int i = 0; i < n; ++i) {
        k[i] = -1;
        lo[i] = max(0, w[i] - s + p);
        hi[i] = min(p, 8 - deg[i]);
        if (i == x)
            lo[i] = hi[i] = p;
        else if (a[x] >> i & 1)
            hi[i] = 0;
        for (int j = 0; j < n; ++j)
            L[i][j] = w[i] + w[j] - s + p;
    }
    int mask = 0;
    for (int j = 0; j < n; ++j) {
        int best = -1, b = -1;
        for (int i = 0; i < n; ++i)
            if (!(mask >> i & 1)) {
                int sc = pc(mask & a[i]) * 10 + deg[i] + (i == x ? 100 : 0);
                if (sc > best)
                    best = sc, b = i;
            }
        ord[j] = b;
        mask |= 1 << b;
    }
    return dfs(0);
}
int edge[32768];
bool go() {
    int e = 22 - m;
    for (int i = 0; i < n; ++i) {
        w[i] = max(deg[i] + 1, (s == 11 ? 12 : s == 10 ? 7 : 2) - e);
    }
    collect = false;
    bool five = false;
    for (int i = 0; i < n; ++i)
        if (deg[i] == 3) {
            if (check(i, 5))
                five = true;
            else if (w[i] > 4 || !check(i, 4))
                return false;
        }
    stats[1]++;
    if (n == 15)
        throw logic_error("unresolved 15-side");
    if (n == 13) {
        cout << current << "\n";
        // All cubic rows have size five. Each coordinate is minimized separately.
        collect = true;
        for (int i = 0; i < n; i++)
            if (deg[i] == 3) {
                fill(lower[i], lower[i] + n, 6);
                check(i, 5);
                if (lower[i][i] != 5)
                    throw logic_error("empty profile");
            }
        for (int i = 0; i < n; i++)
            if (deg[i] == 3)
                for (int j = 0; j < i; j++)
                    if (deg[j] == 3 && (a[i] >> j & 1))
                        for (int z = 0; z < n; z++)
                            if (lower[i][z] + lower[j][z] > 8 - deg[z])
                                return false;
        throw logic_error("unresolved 13-side");
    }
    if (five)
        throw logic_error("possible cubic row of size five");
    // Any two nonadjacent cubic vertices with S then cost at most e+8.
    if (e < 4) {
        for (int i = 0; i < n; i++)
            for (int j = 0; j < i; j++)
                if (deg[i] == 3 && deg[j] == 3 && !(a[i] >> j & 1))
                    return false;
        throw logic_error("no independent cubic pair");
    }
    return true;
}
int main(int argc, char **argv) {
    string g;
    if (argc != 2)
        return 2;
    n = stoi(argv[1]);
    if (n < 13 || n > 15)
        return 2;
    s = 24 - n;
    all = (1 << n) - 1;

    while (cin >> g) {
        if (g.size() != size_t(1 + (n * (n - 1) / 2 + 5) / 6) || g[0] != 63 + n)
            throw logic_error("graph6 size");
        int l = 0;
        fill(a, a + 16, 0);
        m = 0;
        for (int i = 0; i < n; i++)
            for (int j = 0; j < i; j++, l++)
                if (((g[1 + l / 6] - 63) >> (5 - l % 6)) & 1) {
                    a[i] |= 1 << j;
                    a[j] |= 1 << i;
                    m++;
                }
        for (int i = 0; i < n; i++)
            deg[i] = pc(a[i]);
        if (*max_element(deg, deg + n) > 3 || m < (n - 13) * 3 + 15 ||
            m > min(22, (n == 13   ? 15
                         : n == 14 ? 20
                                   : 22)))
            throw logic_error("input range");
        ++stats[0];
        for (auto &f : fs)
            f.clear();
        for (int i = 1; i <= all; i++) {
            edge[i] = edge[i & (i - 1)] + pc(a[fst(i)] & i);
            if ((pc(i) == 7 || pc(i) == 8) && edge[i] < 12)
                fs[8 - pc(i)].emplace_back(i, edge[i]);
        }
        for (auto &fees : fs)
            stable_sort(fees.begin(), fees.end(),
                        [](auto i, auto j) { return i.second < j.second; });
        current = g;
        if (go()) {
            cout << g << "\n";
            ++stats[2];
        }
    }
    if (!cin.eof() || !stats[0])
        throw logic_error("input");
    cerr << "side " << n << " generated " << stats[0] << " profiles " << stats[1] << " for_columns "
         << stats[2] << " calls " << calls << " leaves " << leaves << endl;
}
