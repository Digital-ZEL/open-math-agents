// Second attachment search. Reuse the core reader, load lists and terminal check.
// Generate B first. Use block counts, sorted cross degrees and column supports.
#include <array>
#include <functional>
#define attach_rows primary_search
#define main primary_main
#include "anchors.cpp"
#undef main
#undef attach_rows
namespace reverse_search {
using Masks = array<int, 8>;
struct Side {
    int width;
    vector<int> options[128][9];
    int canonical[128][256] = {};
    int ties[10];
    Masks columns[11] = {};
    void build(int count) {
        width = count;
        for (int eq = 0; eq < (1 << (width - 1)); eq++)
            for (int mask = (1 << width) - 1; mask >= 0; mask--) {
                int start = 0, least = 0;
                for (int j = 0; j < width; j++)
                    if (!(eq & (1 << j))) {
                        int block = (1 << (j + 1)) - (1 << start);
                        least |= ((1 << pc(block & mask)) - 1) << start;
                        start = j + 1;
                    }
                canonical[eq][mask] = least;
                if (mask == least)
                    options[eq][pc(mask)].push_back(mask);
            }
    }
    int put(int i, int mask) {
        int next = 0;
        for (int j = 0; j < width; j++) {
            columns[i + 1][j] = columns[i][j] | (((mask >> j) & 1) << i);
            if (j && columns[i + 1][j] == columns[i + 1][j - 1])
                next |= 1 << (j - 1);
        }
        return next;
    }
} leftSide, rightSide;

// Induced cross graph still possible after assigning through row i.
bool test(int i, Side &side, Side &opposite, int *rows, int *oppositeRows, int *missing) {
    int scores[8] = {}, h = 12 - opposite.width;
    int total = 0;
    for (int j = 0; j < side.width; j++) {
        int support = side.columns[i + 1][j], forbidden = 0;
        for (int t = support; t; t &= t - 1)
            forbidden |= oppositeRows[fst(t)];
        missing[j] = forbidden;
        total += pc(forbidden);
        scores[j] = opposite.width - pc(forbidden);
    }
    if (total > (regular ? 40 - e : mixed ? 38 : 13 + m - e))
        return false;
    // Count the h and h+1 smallest scores by partial selection.
    for (int k = 0; k <= h; k++) {
        int j = k;
        for (int t = k + 1; t < side.width; t++)
            if (scores[t] < scores[j])
                j = t;
        swap(scores[k], scores[j]);
    }
    int sum = 0;
    for (int k = 0; k < h; k++)
        sum += scores[k];
    if (sum + h < 14 || sum + scores[h] < 14)
        return false;
    for (int j = 0; j <= i; j++)
        if (!(z[j] >> (i + 1))) {
            int absent = ((1 << side.width) - 1) ^ rows[j];
            for (int t = absent; t; t &= t - 1) {
                int k = fst(t);
                if (!(z[j] & side.columns[i + 1][k]) && !(oppositeRows[j] & ~missing[k]))
                    return false;
            }
        }
    return true;
}
void visit(int i, int la, int lb, int lo, int hi) {
    steps[i]++;
    if (i == n) {
        complete();
        return;
    }
    leftSide.ties[i] = la;
    rightSide.ties[i] = lb;
    int ma = 0, mb = 0;
    for (int j = 0; j < i; j++)
        if (z[i] & (1 << j))
            ma |= A[j], mb |= B[j];
    int bits = 6 * (n - 1 - i);
    for (int l = lo, r; l < hi; l = r) {
        auto key = profiles[l] >> bits;
        auto end = ((key + 1) << bits) - 1;
        r = upper_bound(profiles.begin() + l + 1, profiles.begin() + hi, end) - profiles.begin();
        a[i] = 1 + ((key >> 3) & 7);
        b[i] = 1 + (key & 7);
        if (a[i] > na - pc(ma) || b[i] > nb - pc(mb))
            continue;
        for (int y : rightSide.options[lb][b[i]]) {
            if (y & mb)
                continue;
            B[i] = y;
            int rb = rightSide.put(i, y);
            int demand = 0;
            if (!(z[i] >> (i + 1))) {
                demand = am ^ ma;
                for (int t = y; t; t &= t - 1)
                    demand &= G[i][fst(t)];
                if (pc(demand) > a[i])
                    continue;
            }
            for (int x : leftSide.options[la][a[i]]) {
                if ((x & ma) || (demand & ~x))
                    continue;
                bool ok = true;
                for (int j = 0; j < i && ok; j++) {
                    if ((z[i] & (1 << j)) == 0 && !(z[i] & z[j]) && !(A[j] & x) && !(B[j] & y))
                        ok = false;
                    if (((z[i] ^ z[j]) & ~((1 << i) | (1 << j))) == 0 && a[j] == a[i] &&
                        b[j] == b[i]) {
                        int u = leftSide.canonical[leftSide.ties[j]][x];
                        int v = rightSide.canonical[rightSide.ties[j]][y];
                        if (256 * u + v < 256 * A[j] + B[j])
                            ok = false;
                    }
                }
                if (!ok)
                    continue;
                A[i] = x;
                int ra = leftSide.put(i, x);
                if (!test(i, rightSide, leftSide, B, A, G[i + 1]))
                    continue;
                if (!test(i, leftSide, rightSide, A, B, F[i + 1]))
                    continue;
                // Independent support capacities from the unprocessed vertices.
                int loss = 0;
                if (mixed || regular) {
                    for (int k = 0; k < nb; k++) {
                        int freeRows = all ^ ((1 << (i + 1)) - 1);
                        int col = rightSide.columns[i + 1][k];
                        for (int t = col; t; t &= t - 1)
                            freeRows &= ~z[fst(t)];
                        loss += max(0, pc(G[i + 1][k]) - pc(col) - alpha[freeRows]);
                    }
                    if (loss > (regular ? 0 : 2))
                        continue;
                }
                visit(i + 1, ra, rb, l, r);
            }
        }
    }
}
} // namespace reverse_search
int main(int argc, char **argv) {
    if (argc != 5)
        return 1;
    n = stoi(argv[1]);
    m = stoi(argv[2]);
    int lo = stoi(argv[3]), hi = stoi(argv[4]);
    if (!((n == 10 && m == 40) || ((n == 8 || n == 9) && 34 <= m && m <= 36)) || lo < 0 ||
        lo >= hi)
        return 1;
    regular = n == 10;
    d = regular ? 8 : 9;
    na = regular ? 7 : 16 - n;
    nb = d - 1;
    mixed = n == 9;
    all = (1 << n) - 1;
    am = (1 << na) - 1;
    bm = (1 << nb) - 1;
    ka = 12 - na;
    kb = 12 - nb;
    reverse_search::leftSide.build(na);
    reverse_search::rightSide.build(nb);
    for (id = 0; id < hi; id++) {
        string code;
        if (!(cin >> code))
            return 1;
        if (id < lo)
            continue;
        fill(stats, stats + 16, 0);
        fill(steps, steps + 16, 0);
        fill(lowA, lowA + 1024, 0);
        fill(lowB, lowB + 1024, 0);
        if (readcore(code) && bounds()) {
            stats[0]++;
            for (int mask = 1; mask <= all; mask++) {
                int j = fst(mask);
                alpha[mask] = max(alpha[mask ^ (1 << j)], 1 + alpha[mask & ~((1 << j) | z[j])]);
            }
            profiles.clear();
            gena(0, 0);
            sort(profiles.begin(), profiles.end());
            if (profiles.size() > INT_MAX)
                throw overflow_error("profile index");
            if (!profiles.empty())
                reverse_search::visit(0, am / 2, bm / 2, 0, int(profiles.size()));
        }
        cout << "C " << id;
        for (int j = 0; j <= 6; j++)
            cout << " " << stats[j];
        long long total = 0;
        for (int j = 0; j <= n; j++)
            total += steps[j];
        cout << " " << total << " " << steps[n] << '\n';
    }
    if (!cout.flush())
        return 1;
}
