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
using Code = unsigned __int128;
int n, m, e, degree, left, right, full, target;
int edge[10], room[10], lower[2][1024], capacity[1024], card[1024];
int load[2][10], total[2][1024];
vector<Code> expected;
int pop(int t) { return __builtin_popcount(unsigned(t)); }
void decode(const string &g) {
    n = g.at(0) - 63;
    full = (1 << n) - 1;
    degree = 10;
    left = 17 - n;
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
    int floors[] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 19, 22, 27, 32, 36};
    int k = 13 - s;
    for (int sum = s; sum <= s * size; sum++) {
        if (size + s == 12 && sum + inside < 9)
            continue;
        if (sum + inside < floors[size + s])
            continue;
        auto best = [&](int t) { return t * (sum / size) + max(0, sum % size - (size - t)); };
        if (k <= size && inside + best(k) < 16)
            continue;
        if (k - 1 <= size && inside + best(k - 1) + k < 16)
            continue;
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
void choose(int side, int i, int deficit, int num) {
    int prefix = (1 << i) - 1, tail = full - prefix;
    int sum = total[side][prefix];
    if (side == 0) {
        if (sum + lower[0][tail] > target || sum + capacity[tail] - lower[1][tail] < target)
            return;
    } else {
        if (sum + capacity[tail] - total[0][tail] < (n == 9 ? 36 : m) - e)
            return;
        if (n == 9 && (num > 9 || deficit + 2 * m > 98 || sum + lower[1][tail] > 44))
            return;
    }
    if (i == n) {
        if (!side) {
            choose(1, 0, 0, 0);
            return;
        }
        if (n == 9 && target > sum + min(8, 9 - num))
            return;
        Code v = 0;
        for (int j = 0; j < n; j++)
            v = (v << 8) | ((load[0][j] - 1) << 4) | (load[1][j] - 1);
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
        if (side && n == 9 && (edge[i] & (1 << j)) && load[0][j] + load[1][j] == room[j])
            maximum = min(maximum, room[i] - load[0][i] - 1);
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
        } else if (n == 9)
            maximum = min(maximum, 44 - lower[1][other] - total[1][part]);
        if (minimum > maximum)
            return;
    }
    for (int val = minimum; val <= maximum; val++) {
        load[side][i] = val;
        for (int part = 0; part <= prefix; part++)
            total[side][part + (1 << i)] = total[side][part] + val;
        int slack = side ? room[i] - load[0][i] - val : 0;
        choose(side, i + 1, deficit + max(0, slack - 1), num + (slack == 0));
    }
}
} // namespace check
int main(int argc, char **argv) {
    if (argc != 5)
        return 1;
    n = stoi(argv[1]);
    m = stoi(argv[2]);
    int lo = stoi(argv[3]), hi = stoi(argv[4]);
    if ((n != 8 && n != 9) || m < 32 || m > (n == 8 ? 40 : 44) || lo < 0 || lo >= hi ||
        hi > (n == 8 ? 410 : 1897))
        return 1;
    mixed = n == 9;
    d = 10;
    na = 17 - n;
    nb = 9;
    all = bit(n) - 1;
    string line;
    for (int i = 0; i < hi; i++) {
        if (!(cin >> line))
            return 1;
        if (i < lo)
            continue;
        check::decode(line);
        if (check::n != n)
            throw logic_error("order");
        check::prepare();
        check::m = m;
        check::target = m - check::e;
        auto &wanted = check::expected;
        wanted.clear();
        check::choose(0, 0, 0, 0);
        profiles.clear();
        fill(lowA, lowA + 1024, 0);
        fill(lowB, lowB + 1024, 0);
        if (readcore(line) && bounds())
            gena(0, 0);
        sort(wanted.begin(), wanted.end());
        sort(profiles.begin(), profiles.end());
        if (wanted != profiles) {
            cerr << "Disagreement " << n << " " << i << " " << m << " " << wanted.size() << " "
                 << profiles.size() << endl;
            return 1;
        }
        cout << "C " << i << " " << wanted.size() << "\n";
    }
    return cout.flush() ? 0 : 1;
}
