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
int n, m, e, degree, left, right, full, target;
int edge[10], room[10], lower[2][1024], capacity[1024], card[1024];
int load[2][10], total[2][1024];
vector<Code> expected;
int pop(int t) { return __builtin_popcount(unsigned(t)); }
void decode(const string &g) {
    n = g.at(0) - 63;
    full = (1 << n) - 1;
    degree = n == 10 ? 8 : 9;
    left = 17 - n - (n != 10);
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
        if (sum + capacity[tail] - total[0][tail] < (n == 9 ? 34 : m) - e)
            return;
        if (n == 9 && (num > 7 || deficit + 2 * m > 76 || sum + lower[1][tail] > 36))
            return;
    }
    if (i == n) {
        if (!side) {
            choose(1, 0, 0, 0);
            return;
        }
        if (n == 9 && m + 61 - e - sum + num > 63)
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
            maximum = min(maximum, 36 - lower[1][other] - total[1][part]);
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
map<pair<int, int>, int> retained;
void screen() {
    int L[1024] = {};
    for (int t = 1; t <= full; t++) {
        int q = pop(t), sum = 0;
        L[t] = lower[0][t];
        for (int j = 0; j < n; j++)
            if (t & (1 << j))
                sum += L[t - (1 << j)];
        if (q > 1)
            L[t] = max(L[t], (sum + q - 2) / (q - 1));
        for (int part = (t - 1) & t; part; part = (part - 1) & t)
            L[t] = max(L[t], L[part] + L[t - part]);
        if (2 * L[t] > capacity[t])
            return;
    }
    for (int r = 36; r <= 39; r++)
        if (L[full] <= r - e && r - e <= 31)
            retained[{r, e}]++;
}
} // namespace check
int main() {
    for (n = 8; n <= 10; n++) {
        ifstream input("core" + to_string(n) + ".txt");
        regular = n == 10;
        mixed = n == 9;
        d = regular ? 8 : 9;
        na = regular ? 7 : 16 - n;
        nb = d - 1;
        all = bit(n) - 1;
        ka = 12 - na;
        kb = 12 - nb;
        string line;
        int index = 0;
        long long counts[41] = {};
        while (input >> line) {
            check::decode(line);
            check::prepare();
            if (check::n != n)
                throw logic_error("order");
            if (regular)
                check::screen();
            for (m = regular ? 40 : 34; m <= (regular ? 40 : 36); m++) {
                check::m = m;
                check::target = m - check::e;
                auto &wanted = check::expected;
                wanted.clear();
                if (!regular || check::e >= 8)
                    check::choose(0, 0, 0, 0);
                profiles.clear();
                fill(lowA, lowA + 1024, 0);
                fill(lowB, lowB + 1024, 0);
                if (readcore(line) && bounds())
                    gena(0, 0);
                sort(wanted.begin(), wanted.end());
                sort(profiles.begin(), profiles.end());
                if (wanted != profiles) {
                    cerr << "Disagreement " << n << " " << index << " " << m << " "
                         << wanted.size() << " " << profiles.size() << endl;
                    return 1;
                }
                counts[m] += wanted.size();
            }
            index++;
        }
        if (index != (n == 8 ? 410 : n == 9 ? 1897 : 12172))
            throw logic_error("incomplete stream");
        for (int j = 34; j <= 40; j++)
            if (counts[j])
                cout << n << " " << j << " " << counts[j] << endl;
    }
    for (auto item : check::retained)
        cout << "core " << item.first.first << " " << item.first.second << " " << item.second
             << endl;
}
