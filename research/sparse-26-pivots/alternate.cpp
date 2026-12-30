// Independent multiset enumeration. Force a column through an uncovered pair
// before filling any remaining slots. No last-support or degree-sorted traversal.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
struct Demand {
    int mask;
    vector<int> supports;
};
int row[16], cap[16], uses[16], blocked[65536];
vector<int> pool;
vector<Demand> demands;
array<int, 9> selected;
long long seen, leaves;
int sizeOf(int x) { return __builtin_popcount(unsigned(x)); }
void visit(int depth, int deficit, int start, int next) {
    if (deficit > 8 * (9 - depth))
        return;
    while (next < int(demands.size())) {
        int p = demands[next].mask, j = 0;
        while (j < depth && (selected[j] & p) != p)
            ++j;
        if (j == depth)
            break;
        ++next;
    }
    bool force = next < int(demands.size());
    if (depth == 9) {
        if (force)
            return;
        for (int x : uses)
            if (!x)
                return;
        // A four-set of vertices with row weights summing to at least 14 passes.
        for (int i = 0; i < 13; i++)
            for (int j = i + 1; j < 14; j++)
                for (int k = j + 1; k < 15; k++)
                    for (int l = k + 1; l < 16; l++) {
                        int w = uses[i] + uses[j] + uses[k] + uses[l];
                        if (w >= 14)
                            continue;
                        int t = (1 << j) | (1 << k) | (1 << l);
                        if (w + sizeOf(row[i] & t) + sizeOf(row[j] & (t ^ (1 << j))) +
                                ((row[k] >> l) & 1) <
                            14)
                            return;
                    }
        ++leaves;
        auto sorted = selected;
        sort(sorted.begin(), sorted.end(),
             [](int x, int y) { return sizeOf(x) == sizeOf(y) ? x < y : sizeOf(x) > sizeOf(y); });
        for (int v : row)
            cout << v << ' ';
        for (int j = 0; j < 9; j++)
            cout << sorted[j] << (j == 8 ? '\n' : ' ');
        return;
    }
    // During the forced phase, each branch owns solutions for which its chosen
    // column is the first still available support used by the multiset.
    const vector<int> &options = force ? demands[next].supports : pool;
    for (int k = force ? 0 : start; k < int(options.size()); k++) {
        int col = options[k];
        if (blocked[col])
            continue;
        if (sizeOf(col) + 8 * (8 - depth) >= deficit) {
            bool ok = true;
            int gain = 0;
            for (int t = col; t; t &= t - 1) {
                int i = __builtin_ctz(unsigned(t));
                if (uses[i] >= cap[i]) {
                    ok = false;
                    break;
                }
                gain += uses[i] < 4;
            }
            if (ok && gain + 8 * (8 - depth) >= deficit) {
                selected[depth] = col;
                for (int t = col; t; t &= t - 1)
                    ++uses[__builtin_ctz(unsigned(t))];
                visit(depth + 1, deficit - gain, force ? 0 : k, next + int(force));
                for (int t = col; t; t &= t - 1)
                    --uses[__builtin_ctz(unsigned(t))];
            }
        }
        if (force)
            blocked[col] = depth + 1;
    }
    if (force)
        for (int col : options)
            if (blocked[col] == depth + 1)
                blocked[col] = 0;
}
int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    while (cin >> row[0]) {
        for (int i = 1; i < 16; i++)
            cin >> row[i];
        int n;
        if (!(cin >> n) || n < 1 || n > 65535)
            throw logic_error("invalid pool size");
        pool.resize(n);
        for (int &x : pool)
            if (!(cin >> x) || x <= 0 || x > 65535)
                throw logic_error("invalid mask");
        reverse(pool.begin(), pool.end());
        demands.clear();
        for (int i = 0; i < 16; i++) {
            cap[i] = 9 - sizeOf(row[i]);
            for (int j = i + 1; j < 16; j++)
                if (!((row[i] >> j) & 1) && !(row[i] & row[j])) {
                    Demand need{(1 << i) | (1 << j), {}};
                    for (int c : pool)
                        if ((c & need.mask) == need.mask)
                            need.supports.push_back(c);
                    if (need.supports.empty())
                        throw logic_error("uncovered pair");
                    demands.push_back(move(need));
                }
        }
        sort(demands.begin(), demands.end(), [](const Demand &a, const Demand &b) {
            return a.supports.size() < b.supports.size();
        });
        ++seen;
        visit(0, 56, 0, 0);
    }
    if (!cin.eof() || !cout.flush())
        throw runtime_error("I/O");
    cerr << seen << " " << leaves << "\n";
}
