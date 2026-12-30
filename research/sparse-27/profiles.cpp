// Check the load lists before any owner masks are assigned.
// Recompute graph6, subset thresholds, symmetries and loads in a separate namespace.
// Only compare with the production implementation after generating the expected list.
#define main production_main
#include "anchors.cpp"
#undef main
#include <array>
#include <fstream>
#include <map>
#include <sstream>
namespace check {
using Code = unsigned long long;
int n, e, degree, left, right, full, target;
int edge[10], room[10], lower[2][1024], capacity[1024], card[1024];
int load[2][10], total[2][1024];
vector<Code> expected;
int pop(int t) { return __builtin_popcount(unsigned(t)); }
void decode(const string &g) {
    if (g.size() != 9 || g.at(0) != 'I')
        throw logic_error("order");
    n = 10;
    full = (1 << n) - 1;
    degree = 8;
    left = 7;
    right = degree - 1;
    int raw[10] = {}, ctr = 0;
    for (int j = 1; j < n; j++)
        for (int i = 0; i < j; i++, ctr++)
            if ((g.at(1 + ctr / 6) - 63) & (32 >> (ctr % 6)))
                raw[i] += 1 << j, raw[j] += 1 << i;
    int labels[10], used = 0;
    for (int k = 0; k < n; k++) {
        array<int, 3> best{-1, -1, 0};
        for (int i = 0; i < n; i++)
            if (!(used & (1 << i)))
                best = max(best, array<int, 3>{pop(raw[i] & used), pop(raw[i]), -i});
        labels[k] = -best[2];
        used |= 1 << labels[k];
    }
    for (int i = 0; i < n; i++) {
        edge[i] = 0;
        for (int j = 0; j < n; j++)
            if (raw[labels[i]] & (1 << labels[j]))
                edge[i] |= 1 << j;
        room[i] = degree - pop(edge[i]);
    }
}
// Maximize the sum of the smallest k entries by balancing a fixed total.
int threshold(int size, int s, int inside) {
    int floors[] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 17, 20, 25, 30, 34};
    int k = 12 - s;
    for (int sum = s; sum <= s * size; sum++) {
        if (size + s == 11 && sum + inside < 17 - degree)
            continue;
        if (sum + inside < floors[size + s])
            continue;
        if (k <= size) {
            int q = sum / size, r = sum % size;
            if (k * q + max(0, r - (size - k)) + inside < 14)
                continue;
        }
        if (k - 1 <= size) {
            int q = sum / size, r = sum % size;
            if ((k - 1) * q + max(0, r - (size - k + 1)) + inside + k < 14)
                continue;
        }
        return sum;
    }
    return 1000;
}
void prepare() {
    for (int t = 1; t <= full; t++) {
        int twice = 0, slots = 0;
        for (int j = 0; j < n; j++)
            if (t & (1 << j))
                twice += pop(edge[j] & t), slots += room[j];
        capacity[t] = slots;
        card[t] = twice / 2;
        lower[0][t] = threshold(left, pop(t), card[t]);
        lower[1][t] = threshold(right, pop(t), card[t]);
    }
    e = card[full];
}
bool twins(int i, int j) {
    return (edge[i] | (1 << j) | (1 << i)) == (edge[j] | (1 << j) | (1 << i));
}
void choose(int side, int i) {
    int prefix = (1 << i) - 1, tail = full - prefix;
    int sum = total[side][prefix];
    if (side == 0) {
        if (sum + lower[0][tail] > target || sum + capacity[tail] - lower[1][tail] < target)
            return;
    } else {
        if (sum + capacity[tail] - total[0][tail] < target)
            return;
    }
    if (i == n) {
        if (!side) {
            choose(1, 0);
            return;
        }
        if (sum > 32)
            return;
        Code v = 0;
        for (int j = 0; j < n; j++)
            v = (v << 6) | ((load[0][j] - 1) << 3) | (load[1][j] - 1);
        expected.push_back(v);
        return;
    }
    int width = side ? right : left;
    int minimum = 1, maximum = min(width, room[i] - (side ? load[0][i] : 1));
    for (int j = 0; j < i; j++) {
        if (edge[i] & (1 << j))
            maximum = min(maximum, width - load[side][j]);
        if (twins(i, j) && (!side || load[0][i] == load[0][j]))
            minimum = max(minimum, load[side][j]);
    }
    // Try both sides in increasing load order. The complementary subset has to
    // fit the still unallocated total. Neither side can use the other's minimum.
    for (int part = prefix; part >= 0; part--) {
        int set = part + (1 << i), other = full - set;
        minimum = max(minimum, lower[side][set] - total[side][part]);
        if (!side) {
            maximum = min(maximum, capacity[set] - lower[1][set] - total[0][part]);
            maximum = min(maximum, target - lower[0][other] - total[0][part]);
            minimum = max(minimum, target - capacity[other] + lower[1][other] - total[0][part]);
        }
        if (minimum > maximum)
            return;
    }
    for (int val = minimum; val <= maximum; val++) {
        load[side][i] = val;
        for (int part = 0; part <= prefix; part++)
            total[side][part + (1 << i)] = total[side][part] + val;
        choose(side, i + 1);
    }
}
} // namespace check
int main(int argc, char **argv) {
    if (argc != 3)
        return 1;
    int lo = stoi(argv[1]), hi = stoi(argv[2]);
    if (lo < 0 || hi > 12172 || lo >= hi)
        throw invalid_argument("core range");
    n = 10;
    m = 39;
    d = 8;
    na = nb = 7;
    all = bit(n) - 1;
    ka = kb = 5;
    string line;
    for (id = 0; id < hi; id++) {
        if (!(cin >> line))
            throw logic_error("missing core");
        if (id < lo)
            continue;
        check::decode(line);
        check::prepare();
        check::target = m - check::e;
        auto &wanted = check::expected;
        wanted.clear();
        if (8 <= check::e && check::e <= 11)
            check::choose(0, 0);
        profiles.clear();
        fill(stats, stats + 16, 0);
        fill(lowA, lowA + 1024, 0);
        fill(lowB, lowB + 1024, 0);
        if (readcore(line) && bounds())
            gena(0, 0);
        sort(wanted.begin(), wanted.end());
        sort(profiles.begin(), profiles.end());
        if (wanted != profiles || adjacent_find(wanted.begin(), wanted.end()) != wanted.end())
            throw logic_error("profile mismatch at " + to_string(id));
        cout << id << " " << check::e << " " << stats[1] << " " << stats[2] << " "
             << wanted.size() << "\n";
    }
    if (!cout.flush())
        throw runtime_error("output");
}
