// A separate traversal. Enumerate right loads in a trie, then right masks
// first. Recompute forbidden pairs from the current column supports.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <tuple>
#include <vector>
using namespace std;
#ifdef TEN_DEFICITS
constexpr int loss = 10;
#else
constexpr int loss = 8;
#endif
#ifdef TEN_DEFICITS
bool permitted(int key) {
    if (loss == 10)
        return key == 80 || key == 81 || key == 82;
    return key == 53 || key == 44 || key == 52;
}
#endif
constexpr int base = 45 - loss / 2; // residual at a full vertex of weight zero

using Bits = array<int, 10>;
using Side = array<int, 8>;
int countbits(int v) {
    return __builtin_popcount(unsigned(v));
}
int first(int v) {
    return __builtin_ctz(unsigned(v));
}
struct Node {
    int next[36] = {};
};
struct Search {
    int leftBudget, rightBudget, missing, outside;
    int original[10] = {}, drop[10] = {}, largestFee[9] = {};
    int poor[11] = {};
    int index, q = 0, demand[10] = {}, bound[1024] = {}, total[1024] = {}, mate[10] = {}, largest[10] = {};
    int room[11][1024] = {}, sum[1024] = {}, need[10] = {};
    Bits graph = {}, a = {}, b = {}, sizeB = {};
    vector<Node> trie;
    long long visits = 0, leaves = 0, profiles = 0;
    bool setup(const string &text) {
        if (text.size() != 9 || text.at(0) != 73)
            throw runtime_error("wrong input");
        string binary;
        for (int i = 1; i < 9; ++i) {
            int v = text[i] - 63;
            if (v < 0 || v > 63)
                throw runtime_error("symbol");
            for (int j = 5; j >= 0; j--)
                binary.push_back('0' + ((v >> j) & 1));
        }
        Bits raw = {}, order = {};
        int k = 0;
        for (int j = 1; j <= 9; ++j)
            for (int i = 0; i < j; ++i)
                if (binary[k++] == '1') {
                    raw[i] += 1 << j;
                    raw[j] += 1 << i;
                }
        int seen = 0;
        for (int i = 0; i < 10; i++) {
            tuple<int, int, int> best(-1, -1, 0);
            for (int j = 0; j < 10; j++)
                if (!(seen >> j & 1)) {
                    int rank = countbits(seen & raw[j]);
                    if (i > 0 && countbits(raw[order[0]]) > 4 && ((raw[j] >> order[0]) & 1) == 0)
                        rank += 10;
                    best = max(best, make_tuple(rank, countbits(raw[j]), -j));
                }
            order[i] = -get<2>(best);
            seen += 1 << order[i];
            for (int j = 0; j < i; j++)
                if (raw[order[i]] >> order[j] & 1) {
                    graph[j] |= 1 << i;
                    graph[i] |= 1 << j;
                }
        }
        int edges = 0;
        for (int i = 0; i < 10; i++) {
            demand[i] = 9 - countbits(graph[i]);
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
        if (edges < 48 - base - outside)
            return false;
        missing = base + leftBudget + rightBudget - edges;
        // At most 32 missing in any six columns. If j columns require
        // at least h missing each, level the remainder to minimize the
        // six largest. If h is below the average, level all eight.
        for (int j = 1; j <= 8; j++) {
            for (int h = 0; h <= 8; h++) {
                if (j * h > missing)
                    break;
                int r = missing, high = 0;
                for (int k = 0; k < 8; k++) {
                    int val = (r + 7 - k) / (8 - k);
                    if (k < j)
                        val = max(val, h);
                    if (k < 6)
                        high += val;
                    r -= val;
                }
                if (high <= 32)
                    largestFee[j] = h;
            }
        }
        q = missing - rightBudget;
        for (int u = 1; u < 1024; u++) {
            int twice = 0;
            for (int j = 0; j < 10; j++)
                if (u >> j & 1) {
                    twice += countbits(u & graph[j]);
                    total[u] += demand[j];
                }
            int n = countbits(u);
            if (twice == 0) {
                for (int j = 0; j < 10; j++)
                    if (u >> j & 1)
                        largest[j] = max(largest[j], n);
                // Largest independent superset with exactly the indicated prefix.
                for (int level = 0; level <= 10; level++) {
                    int &r = room[level][u & ((1 << level) - 1)];
                    r = max(r, n);
                }
            }
            int fees = n, take = 13 - n;
            // For a fixed total, the sum of the cheapest fees is maximized by balancing.
            if (take <= 8) {
                while (fees * 2 <= total[u] &&
                       twice / 2 + take * (fees / 8) + max(0, take + fees % 8 - 8) < 16)
                    fees++;
            }
            if (2 * fees > total[u])
                return false;
            bound[u] = fees;
        }
        if (8 * room[0][0] < q)
            return false;
        trie.emplace_back();
        copy(demand, demand + 10, original);
        if (outside == 0)
            place(-1, -1);
        if (outside == 1)
            for (int i = 0; i < 10; i++)
                place(i, -1);
        if (outside == 2)
            for (int i = 0; i < 10; i++)
                for (int j = i; j < 10; j++)
                    place(i, j);
        if (outside == 3)
            for (int i = 0; i < 10; i++)
                for (int j = i; j < 10; j++)
                    for (int k = j; k < 10; k++)
                        place(i, j, k);
        return profiles > 0;
    }
    void place(int u, int v, int w = -1) {
        for (int i = 0; i < 10; i++) {
            drop[i] = (u == i) + (v == i) + (w == i);
            if (drop[i] > leftBudget || (mate[i] >= 0 && drop[i] < drop[mate[i]]))
                return;
            demand[i] = original[i] - drop[i];
            if (demand[i] < 2)
                return;
        }
        for (int s = 1; s < 1024; s++) {
            total[s] = total[s & (s - 1)] + demand[first(s)];
            if (total[s] < 2 * bound[s])
                return;
        }
        build(0, 0);
    }
    bool build(int i, int node) {
        if (i == 10) {
            if (leftBudget == rightBudget) {
                // Exchanging sides reverses the load order inside each block
                // of transposition-equivalent rows having the same deficit.
                int mateIndex[10];
                for (int j = 0; j < 10; j++) {
                    int block[10], size = 0;
                    for (int h = j; h >= 0 && drop[h] == drop[j]; h = mate[h])
                        block[size++] = h;
                    for (int h = 0; h < size; h++)
                        mateIndex[block[h]] = block[size - 1 - h];
                }
                for (int j = 0; j < 10; j++) {
                    int other = sizeB[mateIndex[j]], left = demand[j] - sizeB[j];
                    if (left > other)
                        return false;
                    if (left < other)
                        break;
                }
            }
            profiles++;
            return true;
        }
        int lo = 1, hi = demand[i] - 1;
        // Compute the largest independent set containing row i.
        int cap = largest[i];
        hi = min(hi, cap + leftBudget);
        lo = max(lo, demand[i] - cap - rightBudget);
        for (int j = 0; j < i; j++)
            if (graph[i] >> j & 1) {
                hi = min(hi, 8 - sizeB[j]);
                lo = max(lo, demand[i] + demand[j] - sizeB[j] - 8);
            }
        if (mate[i] >= 0 && drop[i] == drop[mate[i]])
            hi = min(hi, sizeB[mate[i]]);
        for (int s = (1 << i) - 1; s >= 0; s--) {
            int u = s + (1 << i), rem = 1023 - u;
            lo = max({lo, bound[u] - sum[s], q - total[rem] + bound[rem] - sum[s]});
            hi = min({hi, total[u] - bound[u] - sum[s], q - bound[rem] - sum[s]});
            if (lo > hi)
                return false;
        }
        bool found = false;
        for (int r = hi; r >= lo; r--) {
            int l = demand[i] - r;
            if (l > largestFee[r] || r > largestFee[l])
                continue;
            if (max(0, l - cap) * r > rightBudget || max(0, r - cap) * l > leftBudget)
                continue;
            if (drop[i] > rightBudget && l > leftBudget)
                continue;
            sizeB[i] = r;
            for (int s = 0; s < (1 << i); s++)
                sum[s + (1 << i)] = sum[s] + r;
            int code = 9 * drop[i] + r;
            int child = trie[node].next[code];
            bool fresh = child == 0;
            if (fresh) {
                child = int(trie.size());
                trie.emplace_back();
            }
            if (build(i + 1, child)) {
                trie[node].next[code] = child;
                found = true;
            } else if (fresh)
                trie.pop_back();
        }
        return found;
    }
    static int ties(const Side &s) {
        int t = 0;
        for (int j = 1; j < 8; j++)
            if (s[j] == s[j - 1])
                t |= 1 << (j - 1);
        return t;
    }
    static Side insert(Side s, int mask, int i) {
        for (; mask; mask &= mask - 1)
            s[first(mask)] |= 1 << i;
        return s;
    }
    bool check(int level, const Side &cols, const Bits &other, int budget) {
        // Mark A columns hit by a row with deficit greater than k.
        bool budgetSide =
            budget == leftBudget && leftBudget > rightBudget;
        int used = 0, small = 9, second = 9;
        for (int j = 0; j < 8; j++) {
            int support = cols[j], forbid = 0;
            for (int k = support; k; k &= k - 1)
                forbid |= other[first(k)];
            int owed = budgetSide && (support & poor[level]);
            budget -= max(owed, countbits(forbid) - room[level][support]);
            if (budget < 0)
                return false;
            int m = max(countbits(forbid), countbits(support) + owed);
            if (m > largestFee[1])
                return false;
            second = min(second, max(small, m));
            small = min(small, m);
            used += m;
            // If an unlinked row cannot find a common neighbor across the sides,
            // at least one of its core neighbors must be present or still unassigned.
            for (int t = ((1 << level) - 1) ^ support; t; t &= t - 1) {
                int i = first(t);
                if (!(other[i] & ~forbid) && !(graph[i] & support) && !(graph[i] >> level))
                    return false;
            }
        }
        return used <= missing && used - small - second <= 32;
    }
    void finish(const Side &left, const Side &right) {
        int adj[28] = {};
        auto edge = [&](int i, int j) {
            adj[i] |= 1 << j;
            adj[j] |= 1 << i;
        };
        edge(26, 27);
        for (int j = 0; j < 8; j++) {
            edge(26, 18 + j);
            edge(27, 10 + j);
            for (int k = 0; k < 8; k++)
                if (!(left[j] & right[k]))
                    edge(10 + j, 18 + k);
            for (int i = 0; i < 10; i++) {
                if (left[j] >> i & 1)
                    edge(i, 10 + j);
                if (right[j] >> i & 1)
                    edge(i, 18 + j);
            }
        }
        for (int i = 0; i < 10; i++)
            adj[i] |= graph[i];
        for (int i = 0; i < 28; i++) {
            if (countbits(adj[i]) > 9 || (i > 25 && countbits(adj[i]) != 9))
                return;
            for (int j = 0; j < i; j++)
                if (bool(adj[i] & adj[j]) == bool((adj[i] >> j) & 1))
                    return;
        }
        for (int i = 0; i < 28; i++)
            if (countbits(adj[i]) == 9) {
                int score = 0;
                for (int v = 0; v < 28; v++)
                    if ((adj[i] >> v) & 1)
                        score += 9 - countbits(adj[v]);
                if (score > leftBudget + rightBudget ||
                    ((adj[27] >> i & 1) && score > rightBudget))
                    return;
            }
        int links = 0;
        for (int j = 0; j < 8; j++)
            links += countbits(adj[10 + j] & (255 << 18));
        if (64 - links != missing)
            return;
        for (int x = 0; x < 28; x++)
            if (countbits(adj[x]) == 9)
                for (int y = 0; y < 28; y++)
                    if ((adj[x] >> y & 1) && countbits(adj[y]) == 9) {
                        Side fee = {};
                        int n = 0;
                        for (int j = 0; j < 28; j++)
                            if (j != x && (adj[y] >> j & 1))
                                fee[n++] = countbits(adj[j] & adj[x]) - 1;
                        sort(fee.begin(), fee.end());
                        if (fee[0] + fee[1] + fee[2] + fee[3] + fee[4] + fee[5] < 16)
                            return;
                    }
        leaves++;
        cout << "R " << index;
        for (int v : adj)
            cout << " " << v;
        cout << "\n";
    }
    void visit(int i, int node, const Side &left, const Side &right);
};
vector<int> options[128][9];
void Search::visit(int i, int node, const Side &left, const Side &right) {
    visits++;
    if (i == 10) {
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
    for (int code = 1; code < 36; code++)
        if (int next = trie[node].next[code]) {
            int r = code % 9, l = original[i] - code / 9 - r;
            if (countbits(zb) + r > 8 || countbits(za) + l > 8)
                continue;
            poor[i + 1] = poor[i] | ((code / 9 > rightBudget) << i);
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
                            if (check(i + 1, right2, a, rightBudget) && check(i + 1, left2, b, leftBudget))
                                visit(i + 1, next, left2, right2);
                        }
                }
        }
}
int main(int argc, char **argv) {
    if (argc != 4)
        return 1;
    int lo = stoi(argv[1]), hi = stoi(argv[2]);
    if (lo < 0 || hi > 12172 || lo >= hi)
        return 1;
    for (int t = 0; t < 128; t++)
        for (int m = 255; m >= 0; m--) {
            bool ok = true;
            for (int j = 0; j < 7; j++)
                if ((t >> j & 1) && ((m >> j) & 3) == 2)
                    ok = false;
            if (ok)
                options[t][countbits(m)].push_back(m);
        }
    for (int i = 0; i < hi; i++) {
        string line;
        if (!(cin >> line))
            throw runtime_error("truncated stream");
        if (i < lo)
            continue;
        Search job;
        job.index = i;
        int key = stoi(argv[3]);
#ifdef TEN_DEFICITS
        if (!permitted(key))
#else
        if (key < 30 || key > 80 || key / 10 < key % 10 || key / 10 + key % 10 < 6 ||
            key / 10 + key % 10 > 8)
#endif
            return 1;
        job.leftBudget = key / 10;
        job.rightBudget = key % 10;
        job.outside = loss - job.leftBudget - job.rightBudget;
        if (job.setup(line))
            job.visit(0, 0, {}, {});
        cout << "C " << i << " " << job.profiles << " " << job.visits << " " << job.leaves << "\n";
    }
    if (!cout.flush())
        return 1;
}
