// Both cases. Use a load trie for edges and a single-column projection for nonedges.
// Input is either a graph6 core or the five adjacency and six neighborhood masks.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
int pop(int x) { return __builtin_popcount(unsigned(x)); }
int bit(int j) { return 1 << j; }
int head(int m) { return __builtin_ctz(unsigned(m)); }
struct Node {
    int next[8] = {};
};
struct Side {
    int support[7] = {}, forbid[7] = {}, avail[7] = {};
};
vector<int> options[64][8];
struct Solver {
    int allowed[2][4096] = {};
    int n, all, owners = 0, common, q, index;
    int g[12] = {}, d[12], lower[4096] = {}, upper[4096], capacity[4096] = {}, edges[4096] = {},
        alpha[4096] = {}, load[4096] = {}, sizeA[12], twin[12], A[12], B[12], small[12], big[12],
        miss[12][12] = {};
    vector<Node> nodes;
    long long profiles = 0, visits = 0, terminals = 0, window = 0;
    bool init(string s) {
        bool regularEdge = s[0] == 'K';
        n = regularEdge ? 12 : 11;
        all = bit(n) - 1;
        common = regularEdge ? 2 : 1;
        int raw[12] = {}, order[12];
        if (regularEdge) {
            assert(s.size() == 12);
            int b = 0;
            for (int j = 1; j < 12; j++)
                for (int i = 0; i < j; i++, b++)
                    if ((s[b / 6 + 1] - 63) & bit(5 - b % 6))
                        raw[i] |= bit(j), raw[j] |= bit(i);
        } else {
            istringstream in(s);
            for (int i = 0; i < n; i++) {
                int mask;
                if (!(in >> mask) || mask < 0 || mask > 31)
                    throw runtime_error("mask syntax");
                raw[i] = mask;
                if (i >= 5)
                    for (int j = 0; j < 5; j++)
                        if (mask & bit(j))
                            raw[j] |= bit(i);
            }
        }
        int used = 0;
        for (int i = 0; i < n; i++) {
            int best = -1;
            for (int j = 0; j < n; j++)
                if (!(used & bit(j))) {
                    int score = pop(used & raw[j]) * 16 + pop(raw[j]);
                    if (score > best)
                        order[i] = j, best = score;
                }
            used |= bit(order[i]);
            if (!regularEdge && order[i] >= 5)
                owners |= bit(i);
            for (int j = 0; j < i; j++)
                if (raw[order[i]] & bit(order[j]))
                    g[i] |= bit(j), g[j] |= bit(i);
        }
        for (int i = 0; i < n; i++) {
            d[i] = 8 - pop(g[i]) - ((owners >> i) & 1);
            twin[i] = -1;
            for (int j = 0; j < i; j++) {
                if ((g[i] & bit(j)) && (g[i] & g[j]))
                    throw runtime_error("triangle");
                if (!((g[i] ^ g[j]) & ~(bit(i) | bit(j))) &&
                    ((owners >> i & 1) == (owners >> j & 1)))
                    twin[i] = j;
                if (!(g[i] & bit(j)))
                    miss[i][j] = max(0, common - pop(g[i] & g[j]) -
                                            int((owners & bit(i)) && (owners & bit(j))));
            }
        }
        for (int u = 1; u <= all; u++) {
            int v = head(u), t = u - bit(v);
            edges[u] = edges[t] + pop(g[v] & t);
            capacity[u] = capacity[t] + d[v];
            alpha[u] = max(alpha[t], 1 + alpha[t & ~g[v]]);
            int s = pop(u);
            int floor = regularEdge ? 2 * s : pop(u & ~owners);
            if (s >= 6) {
                int k = 13 - s, target = 16 - edges[u];
                if (target > 0)
                    floor = max(floor, target + (7 - k) * ((target + k - 1) / k));
            }
            if (!regularEdge && s >= 5) {
                int k = 12 - s, tg = 16 - edges[u] - k;
                if (tg > 0)
                    floor = max(floor, tg + (7 - k) * ((tg + k - 1) / k));
            }
            if (u == owners)
                floor = max({floor, 16, capacity[u] - 18});
            lower[u] = floor;
            if (2 * floor > capacity[u])
                return false;
        }
        q = (regularEdge ? 48 : 41) - edges[all];
        if (regularEdge && alpha[all] < 6)
            return false;
        for (int u = 0; u <= all; u++)
            upper[u] = min(capacity[u] - lower[u], q - lower[all ^ u]);
        for (int u = 0; u <= all; u++)
            lower[u] = max(lower[u], q - upper[all ^ u]);
        for (int i = 0; i < n; i++) {
            small[i] = regularEdge ? 2 : !(owners & bit(i));
            big[i] = min(6, 1 + alpha[all & ~(g[i] | bit(i))]);
        }
        return true;
    }
    // The singleton mode additionally projects the cheapest-fee bounds onto
    // one column and traverses each load profile separately.
    bool project(int side) {
        int val[2048] = {}, largest[2048] = {}, limit[2048];
        fill(limit, limit + 2048, 7);
        for (int u = 1; u <= all; u++) {
            int v = head(u), t = u - bit(v);
            val[u] = val[t] + (side ? d[v] - sizeA[v] : sizeA[v]);
            largest[u] = max(largest[t], side ? sizeA[v] : d[v] - sizeA[v]);
            for (int z = 0; z <= 1; z++) {
                int k = 13 - pop(u) - z, price = 16 - edges[u] - z * k;
                if (k > 6 || price <= 0)
                    continue;
                limit[u] = min(limit[u], val[u] - price - (6 - k) * ((price + k - 1) / k));
            }
        }
        for (int b = 1; b <= all; b *= 2)
            for (int j = 0; j <= all; j += 2 * b)
                for (int t = j; t < j + b; t++)
                    limit[t] = min(limit[t], limit[t + b]);
        int *can = allowed[side];
        fill(can, can + 4096, -1);
        int best[11] = {};
        for (int u = 0; u <= all; u++)
            if (!edges[u]) {
                for (int t = u; t; t &= t - 1)
                    if (limit[u ^ (t & -t)] < pop(u) - 1)
                        limit[u] = -1;
                int k = pop(u);
                if (limit[u] < k || k > 6 || largest[u] > k)
                    continue;
                // For one owner the cross degree is 7-k. The incident cycles
                // contributed by opposite cross neighbors cannot exceed the total
                // cross degree minus (7-k), nor (7-k)*(P-17).
                int h = 7 - k, c = val[u] - pop(u & ~owners), P = 49 - q;
                if (c > 18 || c + min(P - h, h * (P - 17)) < 16 || h > P - 16)
                    continue;
                for (int i = 0; i <= 11; i++) {
                    int j = bit(i) + (u & (bit(i) - 1));
                    can[j] = max(can[j], k);
                }
                for (int t = u; t; t &= t - 1)
                    best[head(t)] = max(best[head(t)], k);
            }
        if (7 * can[1] < q)
            return false;
        for (int i = 0; i < n; i++) {
            int x = side ? d[i] - sizeA[i] : sizeA[i];
            if (x && (!best[i] || x * best[i] + (7 - x) * can[1] < q))
                return false;
        }
        return true;
    }
    bool build(int i, int node) {
        if (i == n) {
            assert(load[all] == q);
            profiles++;
            if (common == 1) {
                if (project(1) && project(0))
                    walk(0, 0, 63, 63, {}, {});
                return false;
            }
            return true;
        }
        int lo = small[i], hi = d[i] - small[i];
        if (twin[i] >= 0)
            lo = max(lo, sizeA[twin[i]]);
        for (int m = g[i] & (bit(i) - 1); m; m &= m - 1) {
            int j = head(m);
            lo = max(lo, d[i] + d[j] - sizeA[j] - 7);
            hi = min(hi, 7 - sizeA[j]);
        }
        for (int t = 0; t < bit(i); t++) {
            int u = t + bit(i);
            lo = max(lo, lower[u] - load[t]);
            hi = min(hi, upper[u] - load[t]);
            if (hi < lo)
                return false;
        }
        bool any = false;
        for (int v = lo; v <= hi; v++) {
            if (v && v < d[i] && max(v, d[i] - v) > big[i])
                continue;
            sizeA[i] = v;
            for (int t = 0; t < bit(i); t++)
                load[bit(i) + t] = load[t] + v;
            if (common == 1) {
                build(i + 1, 0);
                continue;
            }
            int k = nodes.size();
            nodes.emplace_back();
            if (build(i + 1, k))
                nodes[node].next[v] = k, any = true;
            else
                nodes.pop_back();
        }
        return any;
    }
    bool add(int i, Side &s, int mask, int other, bool left) {
        int remaining = all ^ (bit(i + 1) - 1), sum = 0, used = 0, largest = 0;
        for (int t = mask; t; t &= t - 1) {
            int j = head(t);
            s.support[j] |= bit(i);
            s.avail[j] |= g[i]; // union of core neighbors of hits
            s.forbid[j] |= other;
        }
        for (int j = 0; j < 7; j++) {
            int h = pop(s.support[j]), f = pop(s.forbid[j]);
            int maxsize = min(6, h + alpha[remaining & ~s.avail[j]]);
            if (common == 1)
                maxsize = min(maxsize, allowed[!left][bit(i + 1) + s.support[j]]);
            if (h > 6 || maxsize < f)
                return false;
            sum += maxsize;
            used += f;
            largest = max(maxsize, largest);
        }
        return sum >= q && used <= q && (!left || common == 1 || largest == 6);
    }
    bool covers(int i, const Side &s, int *opposite) {
        for (int j = 0; j < 7; j++) {
            int h = s.support[j];
            for (int t = (bit(i + 1) - 1) ^ h; t; t &= t - 1) {
                int v = head(t);
                if (pop(g[v] & h) + pop(opposite[v] & ~s.forbid[j]) +
                        pop((g[v] & ~s.avail[j]) >> (i + 1)) <
                    common)
                    return false;
            }
        }
        return true;
    }
    void finish(const Side &l, const Side &r) {
        int G[28] = {};
        int x = 26, z = 27;
        auto link = [&](int i, int j) {
            G[i] |= bit(j);
            G[j] |= bit(i);
        };
        if (common == 2)
            link(x, z);
        else {
            link(x, 25);
            link(z, 25);
        }
        for (int i = 0; i < n; i++) {
            G[i] |= g[i];
            if (owners & bit(i))
                link(i, 25);
            for (int t = A[i]; t; t &= t - 1)
                link(i, n + head(t));
            for (int t = B[i]; t; t &= t - 1)
                link(i, n + 7 + head(t));
        }
        for (int j = 0; j < 7; j++) {
            link(n + j, x);
            link(n + 7 + j, z);
            for (int k = 0; k < 7; k++)
                if (!(l.support[j] & r.support[k]))
                    link(n + j, n + 7 + k);
        }
        for (int i = 0; i < 28; i++) {
            if (pop(G[i]) != 8)
                return;
            for (int j = 0; j < i; j++) {
                int w = pop(G[i] & G[j]);
                if (G[i] & bit(j)) {
                    if (w)
                        return;
                } else if (w < common)
                    return;
            }
        }
        terminals++;
        cout << "T " << index;
        for (int v : G)
            cout << " " << v;
        cout << "\n";
        for (int i = 0; i < 28; i++)
            for (int m = G[i] & (bit(i) - 1); m; m &= m - 1) {
                int j = head(m), c = 0;
                for (int t = G[j] ^ bit(i); t; t &= t - 1)
                    c += pop(G[head(t)] & (G[i] ^ bit(j)));
                if (c < 16 || c > 18)
                    return;
            }
        window++;
        cout << "R " << index;
        for (int v : G)
            cout << " " << v;
        cout << "\n";
    }
    void walk(int i, int node, int leftTies, int rightTies, const Side &l, const Side &r) {
        visits++;
        if (i == n) {
            finish(l, r);
            return;
        }
        int avoidL = 0, avoidR = 0;
        for (int t = g[i] & (bit(i) - 1); t; t &= t - 1)
            avoidL |= A[head(t)], avoidR |= B[head(t)];
        for (int a = 0; a <= 7; a++)
            if (int child = common == 1 ? (a == sizeA[i] ? 1 : 0) : nodes[node].next[a]) {
                int b = d[i] - a;
                if (a + pop(avoidL) > 7 || b + pop(avoidR) > 7)
                    continue;
                for (int u : options[leftTies][a])
                    if (!(u & avoidL)) {
                        A[i] = u;
                        for (int v : options[rightTies][b])
                            if (!(v & avoidR)) {
                                bool valid = true;
                                for (int j = 0; j < i; j++)
                                    if (miss[i][j] > 0 &&
                                        pop(A[j] & u) + pop(B[j] & v) < miss[i][j]) {
                                        valid = false;
                                        break;
                                    }
                                if (!valid)
                                    continue;
                                B[i] = v;
                                Side nl = l, nr = r;
                                if (!add(i, nl, u, v, true) || !add(i, nr, v, u, false))
                                    continue;
                                if (!covers(i, nl, B) || !covers(i, nr, A))
                                    continue;
                                walk(i + 1, child, leftTies & ~(u ^ (u >> 1)),
                                     rightTies & ~(v ^ (v >> 1)), nl, nr);
                            }
                    }
            }
    }
};
int main() {
    for (int k = 0; k < 64; k++)
        for (int mask = 0; mask < 128; mask++)
            if (!(k & ~mask & (mask >> 1)))
                options[k][pop(mask)].push_back(mask);
    string s;
    int index = 0;
    while (getline(cin, s)) {
        if (s.empty())
            throw runtime_error("empty input");
        Solver m;
        m.index = index++;
        bool ok = m.init(s);
        m.nodes.emplace_back();
        if (ok && m.build(0, 0))
            m.walk(0, 0, 63, 63, {}, {});
        cout << m.index << " " << ok << " " << m.profiles << " " << m.visits << " " << m.terminals
             << " " << m.window << "\n";
    }
    if (!cin.eof() || !cout.flush())
        throw runtime_error("stream");
}
