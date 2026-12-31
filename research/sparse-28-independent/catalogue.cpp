#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
int N, M, H, deg[16], g[16], allow[16], leftd[16], chooseN[16][16];
long long sequences, starts, nodes, leaves;
int pop(int u) {
    return __builtin_popcount((unsigned)u);
}
int id(int u) {
    return __builtin_ctz((unsigned)u);
}
int bit(int i) {
    return 1 << i;
}

// A hash only selects a bucket. Every duplicate must pass exact isomorphism.
using Marks = array<uint64_t, 15>;
using Graph = array<int, 15>;
struct Item {
    Graph adj;
    Marks mark;
};
unordered_map<uint64_t, vector<Item>> buckets;
long long large, kept;
uint64_t stir(uint64_t a) {
    a ^= a >> 27;
    a *= 0x9e3779b97f4a7c15ULL;
    return a ^ (a >> 31);
}
bool large_set(int avail, int k) {
    if (!k)
        return true;
    while (pop(avail) >= k) {
        int u = id(avail);
        avail ^= bit(u);
        if (large_set(avail & ~g[u], k - 1))
            return true;
    }
    return false;
}
bool same(const Marks &m, const Item &b) {
    int order[15], candidates[15] = {}, image[15];
    for (int u = 0; u < N; u++) {
        int pos = u;
        for (int v = 0; v < N; v++)
            if (m[u] == b.mark[v])
                candidates[u] |= bit(v);
        if (!candidates[u])
            return false;
        while (pos && pop(candidates[order[pos - 1]]) > pop(candidates[u])) {
            order[pos] = order[pos - 1];
            pos--;
        }
        order[pos] = u;
    }
    auto map_one = [&](auto &&self, int k, int used) -> bool {
        if (k == N)
            return true;
        int u = order[k], required = 0;
        for (int v = 0; v < k; v++)
            if (g[u] & bit(order[v]))
                required |= bit(image[order[v]]);
        for (int z = candidates[u] & ~used; z; z &= z - 1) {
            int to = id(z);
            if ((b.adj[to] & used) != required)
                continue;
            image[u] = to;
            if (self(self, k + 1, used | bit(to)))
                return true;
        }
        return false;
    };
    return map_one(map_one, 0, 0);
}
void record() {
    ++leaves;
    if (!large_set(bit(N) - 1, (M == 21 || M == 28) ? 7 : 8))
        return;
    ++large;
    Marks m{};
    for (int u = 0; u < N; u++)
        m[u] = deg[u];
    for (int k = 0; k < 3; k++) {
        Marks next{};
        for (int u = 0; u < N; u++) {
            uint64_t total = stir(m[u]) * 43;
            for (int z = g[u]; z; z &= z - 1)
                total += stir(m[id(z)]);
            next[u] = total;
        }
        m = next;
    }
    uint64_t key = 0;
    for (int u = 0; u < N; u++)
        key += stir(m[u]);
    auto &bag = buckets[key];
    for (auto &b : bag)
        if (same(m, b))
            return;
    Item item{};
    item.mark = m;
    copy(g, g + N, item.adj.begin());
    bag.push_back(item);
    ++kept;
    // graph6, upper triangle in column order, with zero padding
    string line(1, char(N + 63));
    int word = 0, r = 0;
    for (int v = 1; v < N; v++)
        for (int u = 0; u < v; u++) {
            word = word * 2 + ((g[v] >> u) & 1);
            if (++r == 6) {
                line.push_back(char(63 + word));
                word = r = 0;
            }
        }
    if (r)
        line.push_back(char(63 + (word << (6 - r))));
    cout << line << '\n';
}
void solve(int active) {
    ++nodes;
    if (!active) {
        record();
        return;
    }
    int at = -1, opts = 0, best = 10000000;
    for (int z = active; z; z &= z - 1) {
        int u = id(z), av = 0;
        for (int s = allow[u] & active; s; s &= s - 1) {
            int v = id(s);
            if (!(g[u] & g[v]))
                av |= bit(v);
        }
        int count = pop(av);
        if (count < leftd[u])
            return;
        int score = chooseN[count][leftd[u]] * 32 + 16 - leftd[u];
        if (score < best)
            at = u, best = score, opts = av;
    }
    int u = at;
    auto branch = [&](auto &&self, int todo, int k, int take) -> void {
        if (k == 0) {
            int rem = active ^ bit(u);
            g[u] |= take;
            for (int s = take; s; s &= s - 1) {
                int v = id(s);
                g[v] |= bit(u);
                if (!--leftd[v])
                    rem ^= bit(v);
            }
            solve(rem);
            for (int s = take; s; s &= s - 1) {
                int v = id(s);
                g[v] ^= bit(u);
                ++leftd[v];
            }
            g[u] ^= take;
            return;
        }
        int prev = 0;
        while (pop(todo) >= k) {
            int v = id(todo);
            todo ^= bit(v);
            bool prior = false;
            for (int s = prev; s; s &= s - 1) {
                int b = id(s);
                if (deg[b] == deg[v] && g[b] == g[v]) {
                    prior = true;
                    break;
                }
            }
            if (!prior)
                self(self, todo, k - 1, take | bit(v));
            prev |= bit(v);
        }
    };
    branch(branch, opts, leftd[u], 0);
}
void fillD(int i, int val, int sum) {
    if (i != N) {
        for (int v = val; v <= 9 && v * (N - i) <= sum; v++) {
            if (v + 9 * (N - i - 1) < sum)
                continue;
            deg[i] = v;
            fillD(i + 1, v, sum - v);
        }
        return;
    }
    ++sequences;
    int active = 0;
    for (int a = 0; a < N; a++) {
        if (deg[a])
            active |= bit(a);
        leftd[a] = deg[a];
        allow[a] = 0;
        for (int b = 0; b < N; b++)
            if (a != b && deg[a] + deg[b] >= H && deg[b])
                allow[a] |= bit(b);
        if (pop(allow[a]) < deg[a])
            return;
    }
    for (int a = 0; a < N; a++) {
        int need = 0, cap = 0;
        for (int b = 0; b <= a; b++)
            need += deg[b];
        for (int b = 0; b < N; b++)
            cap += min(deg[b], pop(allow[b] & (bit(a + 1) - 1)));
        if (need > cap)
            return;
    }
    ++starts;
    solve(active);
}
int main(int argc, char **argv) {
    for (int i = 0; i <= 15; i++) {
        chooseN[i][0] = 1;
        for (int h = 1; h <= i; h++)
            chooseN[i][h] = chooseN[i - 1][h - 1] + chooseN[i - 1][h];
    }
    if (argc != 3)
        throw invalid_argument("expected order and edge count");
    N = stoi(argv[1]);
    M = stoi(argv[2]);
    H = M >= 28 ? 8 : 7;
    if (!((N == 13 && M == 21) || (N == 14 && (M == 22 || M == 23 || M == 28)) || (N == 15 && M == 30)))
        throw invalid_argument("unknown case");
    fillD(0, 0, 2 * M);
    cout.flush();
    if (!cout)
        throw runtime_error("output error");
    cerr << N << " " << M << " " << sequences << " " << starts << " " << nodes << " " << leaves << " "
         << large << " " << kept << endl;
}
