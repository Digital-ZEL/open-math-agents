// A separate traversal. Enumerate right loads, then right masks
// first. Recompute forbidden pairs from the current column supports.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <tuple>
#include <vector>
using namespace std;
using Bits = array<int, 12>;
using Side = array<int, 7>;
int countbits(int v) { return __builtin_popcount(unsigned(v)); }
int first(int v) { return __builtin_ctz(unsigned(v)); }

struct Search {
    int D[2], Q[2], missing;
    long long accepted = 0;
    int index, q = 0, demand[12] = {}, bound[4096] = {}, total[4096] = {}, mate[12] = {},
               largest[12] = {};
    int room[2][8192] = {}, sum[4096] = {}, need[12] = {};
    Bits graph = {}, a = {}, b = {}, sizeB = {}, sizeA = {};
    int alpha[4096] = {}, cost[4096] = {};
    vector<int> independent, checks;
    long long feasible = 0;
    void project();

    long long visits = 0, leaves = 0, profiles = 0;
    bool setup(const string &text) {
        if (text.size() != 12 || text.at(0) != 75)
            throw runtime_error("wrong input");
        string binary;
        for (int i = 1; i < 12; ++i) {
            int v = text[i] - 63;
            if (v < 0 || v > 63)
                throw runtime_error("symbol");
            for (int j = 5; j >= 0; j--)
                binary.push_back('0' + ((v >> j) & 1));
        }
        Bits raw = {}, order = {};
        int k = 0;
        for (int j = 1; j <= 11; ++j)
            for (int i = 0; i < j; ++i)
                if (binary[k++] == '1') {
                    raw[i] += 1 << j;
                    raw[j] += 1 << i;
                }
        int seen = 0;
        for (int i = 0; i < 12; i++) {
            tuple<int, int, int> best(-1, -1, 0);
            for (int j = 0; j < 12; j++)
                if (!(seen >> j & 1))
                    best = max(best, make_tuple(countbits(seen & raw[j]), countbits(raw[j]), -j));
            order[i] = -get<2>(best);
            seen += 1 << order[i];
            for (int j = 0; j < i; j++)
                if (raw[order[i]] >> order[j] & 1) {
                    graph[j] |= 1 << i;
                    graph[i] |= 1 << j;
                }
        }
        int edges = 0;
        for (int i = 0; i < 12; i++) {
            demand[i] = 8 - countbits(graph[i]);
            if (demand[i] < 2)
                return false;
            mate[i] = -1;
            for (int j = 0; j < i; ++j) {
                if (graph[i] >> j & 1)
                    edges++;
                else if (!(graph[i] & graph[j]))
                    need[i] |= 1 << j;
                if ((graph[i] | (1 << j) | (1 << i)) == (graph[j] | (1 << j) | (1 << i)))
                    mate[i] = j;
            }
        }
        missing = 49 - edges;
        Q[0] = missing - D[0];
        Q[1] = missing - D[1];
        q = Q[1];
        for (int u = 1; u < 4096; u++) {
            int j = first(u), r = u - (1 << j);
            total[u] = total[r] + demand[j];
            cost[u] = cost[r] + countbits(graph[j] & r);
            int n = countbits(u);
            int fees = n;
            // For a specified total, balance the seven fees to maximize
            // the sum of the k smallest.
            int k = 13 - n;
            while (k <= 7 && fees * 2 <= total[u] &&
                   k * (fees / 7) + max(0, k + fees % 7 - 7) + cost[u] < 16)
                fees++;
            if (2 * fees > total[u])
                return false;
            bound[u] = fees;
        }
        for (int u = 1; u < 4096; u++) {
            int r = u & (u - 1);
            alpha[u] = max(alpha[r], 1 + alpha[r & ~graph[first(u)]]);
            if (!cost[u]) {
                if (countbits(u) <= 7)
                    independent.push_back(u);
                for (int t = u; t; t &= t - 1)
                    largest[first(t)] = max(largest[first(t)], countbits(u));
            }
            if (countbits(u) >= 7 && cost[u] < 16)
                checks.push_back(u);
        }
        return true;
    }
    void build(int i) {
        if (i == 12) {
            profiles++;
            project();
            return;
        }
        int lo = max(1, demand[i] - largest[i] - D[1]), hi = min(demand[i] - 1, largest[i] + D[0]);
        for (int j = 0; j < i; j++)
            if (graph[i] >> j & 1) {
                hi = min(hi, 7 - sizeB[j]);
                lo = max(lo, demand[i] + demand[j] - 7 - sizeB[j]);
            }
        if (mate[i] >= 0)
            hi = min(hi, sizeB[mate[i]]);
        for (int s = (1 << i) - 1; s >= 0; s--) {
            int u = s + (1 << i), other = 4095 - u;
            lo = max({lo, bound[u] - sum[s], q - total[other] + bound[other] - sum[s]});
            hi = min({hi, total[u] - bound[u] - sum[s], q - bound[other] - sum[s]});
            if (lo > hi)
                return;
        }
        for (int k = hi; k >= lo; k--) {
            sizeA[i] = demand[i] - k;
            sizeB[i] = k;
            for (int s = 0; s < (1 << i); s++)
                sum[s + (1 << i)] = sum[s] + k;
            build(i + 1);
        }
    }
    // Remove one column, then balance the remaining six.
    bool supports(int side, const Bits &sizes, const Bits &opposite) {
        vector<pair<int, int>> tests;
        for (int u : checks) {
            int available = side ? sum[u] : total[u] - sum[u], k = 13 - countbits(u);
            int cap = alpha[u];
            while (cap >= 0) {
                int left = available - cap;
                if (left >= 0 && k * (left / 6) + max(0, k + left % 6 - 6) + cost[u] >= 16)
                    break;
                cap--;
            }
            if (cap < alpha[u])
                tests.emplace_back(u, cap);
        }
        int *limit = room[side];
        fill(limit, limit + 8192, -1);
        for (int i = 0; i <= 12; i++)
            limit[1 << i] = 0;
        Bits best = {};
        for (int t : independent) {
            int n = countbits(t);
            bool ok = true;
            for (int v = t; v; v &= v - 1)
                if (opposite[first(v)] > n + D[side]) {
                    ok = false;
                    break;
                }
            if (!ok)
                continue;
            for (auto [u, cap] : tests)
                if (countbits(u & t) > cap) {
                    ok = false;
                    break;
                }
            if (!ok)
                continue;
            for (int i = 0; i <= 12; i++) {
                int p = (1 << i) + (t % (1 << i));
                limit[p] = max(limit[p], n);
            }
            for (int v = t; v; v &= v - 1)
                best[first(v)] = max(best[first(v)], n);
        }
        for (int i = 0; i < 12; i++)
            if (!best[i] || sizes[i] * best[i] + (7 - sizes[i]) * limit[1] < Q[side])
                return false;
        return true;
    }
    static int ties(const Side &s) {
        int t = 0;
        for (int j = 1; j < 7; j++)
            if (s[j] == s[j - 1])
                t |= 1 << (j - 1);
        return t;
    }
    static Side insert(Side s, int mask, int i) {
        for (; mask; mask &= mask - 1)
            s[first(mask)] |= 1 << i;
        return s;
    }
    bool check(int side, int level, const Side &cols, const Bits &other) {
        int used = 0, capacity = 0, extra = D[side];
        for (int j = 0; j < 7; j++) {
            int support = cols[j], forbid = 0;
            for (int k = support; k; k &= k - 1)
                forbid |= other[first(k)];
            int possible = room[side][(1 << level) + support];
            capacity += possible;
            extra -= max(0, countbits(forbid) - possible);
            if (possible < 0 || extra < 0)
                return false;
            used += countbits(forbid);
            // If an unlinked row cannot find a common neighbor across the sides,
            // at least one of its core neighbors must be present or still unassigned.
            for (int t = ((1 << level) - 1) ^ support; t; t &= t - 1) {
                int i = first(t);
                if (!(other[i] & ~forbid) && !(graph[i] & support) && !(graph[i] >> level))
                    return false;
            }
        }
        return used <= missing && capacity >= Q[side];
    }
    void finish(const Side &left, const Side &right) {
        int adj[28] = {};
        auto edge = [&](int i, int j) {
            adj[i] |= 1 << j;
            adj[j] |= 1 << i;
        };
        edge(26, 27);
        for (int j = 0; j < 7; j++) {
            edge(26, 19 + j);
            edge(27, 12 + j);
            for (int k = 0; k < 7; k++)
                if (!(left[j] & right[k]))
                    edge(12 + j, 19 + k);
            for (int i = 0; i < 12; i++) {
                if (left[j] >> i & 1)
                    edge(i, 12 + j);
                if (right[j] >> i & 1)
                    edge(i, 19 + j);
            }
        }
        for (int i = 0; i < 12; i++)
            adj[i] |= graph[i];
        for (int i = 0; i < 28; i++) {
            if (countbits(adj[i]) > 8 || ((i < 12 || i > 25) && countbits(adj[i]) != 8))
                return;
            for (int j = 0; j < i; j++)
                if (bool(adj[i] & adj[j]) == bool((adj[i] >> j) & 1))
                    return;
        }
        int degrees = 0;
        for (int row : adj)
            degrees += countbits(row);
        if (degrees != 222)
            return;
        leaves++;
        cout << "T " << index;
        for (int v : adj)
            cout << " " << v;
        cout << "\n";
        for (int i = 0; i < 28; i++)
            if (countbits(adj[i]) == 8)
                for (int j = 0; j < i; j++)
                    if ((adj[i] >> j & 1) && countbits(adj[j]) == 8) {
                        int cut = 0;
                        for (int k = 0; k < 28; k++)
                            if (k != i && (adj[j] >> k & 1))
                                cut += countbits(adj[k] & (adj[i] ^ (1 << j)));
                        if (cut < 16)
                            return;
                    }
        accepted++;
        cout << "R " << index;
        for (int v : adj)
            cout << " " << v;
        cout << "\n";
    }
    void visit(int i, const Side &left, const Side &right);
};
vector<int> options[64][8];
void Search::visit(int i, const Side &left, const Side &right) {
    visits++;
    if (i == 12) {
        finish(left, right);
        return;
    }
    int za = 0, zb = 0;
    for (int j = 0; j < i; j++)
        if (graph[i] >> j & 1) {
            za |= a[j];
            zb |= b[j];
        }
    int ta = ties(left), tb = ties(right);
    {
        int r = sizeB[i], l = sizeA[i];
        if (countbits(zb) + r > 7 || countbits(za) + l > 7)
            return;
        for (int y : options[tb][r])
            if (!(y & zb)) {
                b[i] = y;
                Side right2 = insert(right, y, i);
                for (int x : options[ta][l])
                    if (!(x & za)) {
                        bool covered = true;
                        for (int t = need[i]; t; t &= t - 1) {
                            int j = first(t);
                            if (!(x & a[j]) && !(y & b[j])) {
                                covered = false;
                                break;
                            }
                        }
                        if (!covered)
                            continue;
                        a[i] = x;
                        Side left2 = insert(left, x, i);
                        if (check(1, i + 1, right2, a) && check(0, i + 1, left2, b))
                            visit(i + 1, left2, right2);
                    }
            }
    }
}
void Search::project() {
    if (!supports(1, sizeB, sizeA) || !supports(0, sizeA, sizeB))
        return;
    feasible++;
    visit(0, {}, {});
}
int main(int argc, char **argv) {
    if (argc != 2 || (string(argv[1]) != "1" && string(argv[1]) != "2"))
        throw invalid_argument("expected 1 or 2");
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    for (int t = 0; t < 64; t++)
        for (int m = 127; m >= 0; m--) {
            bool ok = true;
            for (int j = 0; j < 6; j++)
                if ((t >> j & 1) && ((m >> j & 3) == 2))
                    ok = false;
            if (ok)
                options[t][countbits(m)].push_back(m);
        }
    string line;
    int i = 0;
    while (cin >> line) {
        Search job;
        job.D[0] = stoi(argv[1]);
        job.D[1] = 2 - job.D[0];
        job.index = i++;
        if (!job.setup(line)) {
            cout << "X " << job.index << "\n";
            continue;
        }
        job.build(0);
        cout << "C " << job.index << " " << job.profiles << " " << job.feasible << " " << job.leaves
             << " " << job.visits << " " << job.accepted << "\n";
    }
    if (!cin.eof() || !cout.flush())
        throw runtime_error("stream");
}
