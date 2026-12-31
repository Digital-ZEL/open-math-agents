// Count profiles before identifying the two sides. No attachment search.
// Use input labels within each exchange class and constraints on at most five rows.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
#ifdef EIGHT_DEFICITS
constexpr bool eight = true;
#else
constexpr bool eight = false;
#endif
constexpr int loss = eight ? 8 : 6;
constexpr int base = 45 - loss / 2; // residual at a full vertex of weight zero

using Count = long long;
int sizeOf(int x) {
    return __builtin_popcount((unsigned)x);
}
int firstOf(int x) {
    return __builtin_ctz((unsigned)x);
}
constexpr int all = 1023;
int limits[65][9];
void fees(int next, int m, int six, array<int, 8> word) {
    if (six > 32)
        return;
    if (next == 8) {
        for (int j = 0; j < 8; j++)
            limits[m][j + 1] = max(limits[m][j + 1], word[j]);
        return;
    }
    for (int j = next ? word[next - 1] : 8; j >= 0; j--) {
        word[next] = j;
        fees(next + 1, m + j, six + (next < 6 ? j : 0), word);
    }
}
struct Rule {
    int rest, lo, hi;
};
struct Counts {
    Count total = 0, fixed = 0;
    int r, k, m, goal;
    int neighbors[10] = {}, prev[10], best[10] = {}, d[10], q[10] = {}, prior[10], mirror[10];
    int lower[1024] = {}, available[1024] = {}, minSum[1024] = {}, maxSum[1024] = {};
    int val[10], lo[10], hi[10], choices[10], prefix[1024] = {};
    vector<Rule> rules[10];
    // Largest sum of the j cheapest entries of an eight-tuple of total t.
    static int cheapest(int t, int j) { return j * (t / 8) + max(0, j - 8 + t % 8); }
    void run(string g, int code) {
        r = code / 10;
        k = code % 10;
        if (g.size() != 9 || g.front() != 'I')
            throw invalid_argument("core");
        int p = 0, e = 0;
        for (int j = 0; j < 10; j++)
            for (int i = 0; i < j; i++, p++)
                if (((g.at(1 + p / 6) - 63) & (32 >> (p % 6))) != 0) {
                    neighbors[i] += 1 << j;
                    neighbors[j] += 1 << i;
                    e++;
                }
        int z = eight ? 8 - r - k : 2;
        if (e < 48 - base - z)
            return;
        m = base + loss - z - e;
        goal = m - r;
        for (int i = 0; i < 10; i++) {
            prev[i] = -1;
            for (int j = 0; j < i; j++)
                if (((neighbors[i] ^ neighbors[j]) | ((1 << i) + (1 << j))) == ((1 << i) + (1 << j)))
                    prev[i] = j;
        }
        int alpha = 0;
        for (int s = 1; s <= all; s++) {
            int count = sizeOf(s), twice = 0;
            for (int u = s; u; u &= u - 1)
                twice += sizeOf(neighbors[firstOf(u)] & s);
            if (!twice) {
                alpha = max(alpha, count);
                for (int u = s; u; u &= u - 1)
                    best[firstOf(u)] = max(best[firstOf(u)], count);
            }
            lower[s] = count;
            if (count >= 5)
                while (2 * cheapest(lower[s], 13 - count) + twice < 32)
                    lower[s]++;
        }
        if (8 * alpha < m - k)
            return;
        if (z == 0) {
            place();
            return;
        }
        for (int i = 0; i < 10; i++)
            for (int j = (z == 2 ? i : -1); j < (z == 2 ? 10 : 0); j++) {
                for (int h = 0; h < 10; h++)
                    q[h] = (i == h) + (j == h);
                place();
            }
    }
    void place() {
        for (int i = 0; i < 10; i++) {
            int j = prev[i];
            if (j >= 0 && q[j] > q[i])
                return;
            prior[i] = (j >= 0 && q[j] == q[i]) ? j : -1;
            d[i] = 9 - sizeOf(neighbors[i]) - q[i];
            choices[i] = 0;
            for (int a = 1; a < d[i]; a++) {
                int b = d[i] - a;
                if (b > limits[m][a] || a > limits[m][b])
                    continue;
                if ((b - best[i]) * a > r || (a - best[i]) * b > k)
                    continue;
                if (q[i] > k && a > r)
                    continue;
                choices[i] |= 1 << a;
            }
            if (!choices[i])
                return;
            lo[i] = firstOf(choices[i]);
            hi[i] = 31 - __builtin_clz((unsigned)choices[i]);
        }
        // A fixed profile has symmetric multiplicities in every equal-deficit twin block.
        if (r == k) {
            for (int i = 0; i < 10; i++) {
                int before = 0, tail = i;
                for (int v = prior[i]; v >= 0; v = prior[v])
                    before++;
                for (int j = i + 1; j < 10; j++)
                    if (prior[j] == tail)
                        tail = j;
                for (int j = 0; j < before; j++)
                    tail = prior[tail];
                mirror[i] = tail;
            }
        }
        for (int s = 1; s <= all; s++) {
            int u = s & (s - 1), i = firstOf(s);
            available[s] = available[u] + d[i];
            minSum[s] = minSum[u] + lo[i];
            maxSum[s] = maxSum[u] + hi[i];
            if (available[s] < 2 * lower[s])
                return;
        }
        if (minSum[all] > goal || maxSum[all] < goal)
            return;
        for (auto &v : rules)
            v.clear();
        for (int s = 1; s <= all; s++) {
            int t = all ^ s;
            if (sizeOf(s) > 5 || (sizeOf(s) == 5 && s > t))
                continue;
            int a = max(lower[s], goal - available[t] + lower[t]);
            int b = min(available[s] - lower[s], goal - lower[t]);
            if (sizeOf(s) == 2 && (neighbors[firstOf(s)] & s)) {
                a = max(a, available[s] - 8);
                b = min(b, 8);
            }
            if (b < a || b < minSum[s] || a > maxSum[s])
                return;
            if (a > minSum[s] || b < maxSum[s]) {
                int i = 31 - __builtin_clz((unsigned)s);
                rules[i].push_back({s ^ (1 << i), a, b});
            }
        }
        visit(0, goal);
    }
    void visit(int i, int rem) {
        int unseen = 1024 - (2 << i);
        int l = max(lo[i], rem - maxSum[unseen]), h = min(hi[i], rem - minSum[unseen]);
        if (prior[i] >= 0)
            l = max(l, val[prior[i]]);
        if (l > h)
            return;
        for (auto rule : rules[i]) {
            int x = prefix[rule.rest];
            l = max(l, rule.lo - x);
            h = min(h, rule.hi - x);
            if (l > h)
                return;
        }
        for (int a = l; a <= h; a++)
            if ((choices[i] >> a) & 1) {
                val[i] = a;
                if (i == 9) {
                    ++total;
                    if (r == k) {
                        bool invariant = true;
                        for (int j = 0; j < 10; j++)
                            if (val[j] + val[mirror[j]] != d[j]) {
                                invariant = false;
                                break;
                            }
                        fixed += invariant;
                    }
                } else {
                    for (int j = 0; j < (1 << i); j++)
                        prefix[(1 << i) + j] = prefix[j] + a;
                    visit(i + 1, rem - a);
                }
            }
    }
};
int main(int argc, char **argv) {
    if (argc != 4)
        return 1;
    int lo = stoi(argv[1]), hi = stoi(argv[2]), key = stoi(argv[3]);
    if (lo < 0 || lo >= hi || hi > 12172 ||
        (eight ? (key < 30 || key > 80 || key / 10 < key % 10 || key / 10 + key % 10 < 6 ||
                  key / 10 + key % 10 > 8)
               : (key != 22 && key != 31)))
        return 1;
    fees(0, 0, 0, {});
    for (int i = 0; i < hi; i++) {
        string g;
        if (!(cin >> g))
            throw runtime_error("truncated core list");
        if (i < lo)
            continue;
        Counts job{};
        job.run(g, key);
        if ((eight ? key / 10 == key % 10 : key == 22) && (job.total - job.fixed) % 2)
            throw logic_error("odd orbit remainder");
        cout << "O " << i << " " << job.total << " " << job.fixed << " "
             << ((eight ? key / 10 == key % 10 : key == 22) ? (job.total + job.fixed) / 2 : job.total)
             << "\n";
    }
    if (!cout.flush())
        return 1;
}
