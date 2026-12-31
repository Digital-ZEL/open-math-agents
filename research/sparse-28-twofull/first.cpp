// Select types by weight multiplicities and group columns by their least entry.
// Require eight columns of size seven and one of size eight. Use independent tests of all intersection
// constraints.
#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;
using Amounts = array<int, 9>;
struct Shape {
    Amounts counts;
    int size, need, limit, minimum;
};
vector<Shape> choices;
Amounts counts{}, demand{};
bool firstOnly;
long long raw, local, kept;
int selected[9];
set<pair<int, Amounts>> dead[10];
void offer(Amounts multiplicities) {
    vector<int> v;
    for (int a = 8; a >= 1; --a)
        for (int i = 0; i < multiplicities[a]; i++)
            v.push_back(a);
    int n = v.size(), price = 0;
    for (int k = 1; k <= n; k++) {
        price += v[n - k];
        if ((k == 3 && price < 6) || (k == 4 && price < 11) || (k == 5 && price < 16) ||
            (k == 6 && price < 22))
            return;
    }
    int limit = n;
    if (n >= 7) {
        limit = -1;
        for (int h = 0; h <= n; h++) {
            // Upper bound from omitting a second column. At length eight,
            // dropping a row of largest weight can refund at most one hit.
            int remaining = price - n - h;
            if (n == 8) {
                if (remaining - (v[0] - 2) < 16)
                    continue;
                int other = price - 8 - h;
                int largestOther = (other + 6) / 7;
                if (largestOther > h || h + largestOther > price - 24)
                    continue;
            } else if (remaining < 16)
                continue;
            limit = h;
        }
    }
    if (n >= 7 && limit >= 0 && limit * 8 >= price - n)
        choices.push_back({multiplicities, n, price - n, limit, n ? v.back() : 8});
}
void shapes(int v, int left, Amounts a) {
    if (!v) {
        offer(a);
        return;
    }
    for (int u = 0; u <= min(left, counts[v]); u++) {
        a[v] = u;
        shapes(v - 1, left - u, a);
    }
}
void assess(int n) {
    ++raw;
    vector<Shape> bag;
    for (int j = 0; j < n; j++)
        bag.push_back(choices[selected[j]]);
    while (bag.size() < 9)
        bag.push_back({{}, 0, 0, 0, 8});
    int pairCap[9][9] = {}, large = 0;
    for (int i = 0; i < 9; i++) {
        int sum = 0;
        if (bag[i].size >= 7)
            large |= 1 << i;
        for (int j = 0; j < 9; j++)
            if (j != i) {
                int diff = 0;
                for (int v = 1; v < 8; v++)
                    diff += abs(bag[i].counts[v] - bag[j].counts[v]);
                int overlap = (bag[i].size + bag[j].size - diff) / 2;
                sum += pairCap[i][j] = min({bag[i].limit, bag[j].limit, overlap});
            }
        if (sum < bag[i].need)
            return;
    }
    ++local;
    for (int s = 511; s; s--) {
        if (s != 511 && (s & ~large))
            continue;
        Amounts uses{};
        int spare = 0;
        for (int i = 0; i < 9; i++)
            if ((s >> i) & 1) {
                for (int j = 0; j < i; j++)
                    if ((s >> j) & 1)
                        spare += pairCap[i][j];
                for (int v = 1; v < 8; v++)
                    uses[v] += bag[i].counts[v];
            }
        for (int v = 1; v < 8; v++)
            for (int h = 0; h < uses[v]; h++)
                spare -= h / counts[v];
        if (spare < 0)
            return;
    }
    ++kept;
    vector<string> encoding;
    for (auto &c : bag) {
        string r(1, char('0' + c.limit));
        for (int j = 1; j < 8; j++)
            r += char('0' + c.counts[j]);
        encoding.push_back(r + "00");
    }
    sort(encoding.begin(), encoding.end());
    for (int i = 0; i < 9; i++)
        cout << encoding[i] << (i == 8 ? '\n' : ' ');
}
bool place(int pos, int start, int units) {
    if (units < 7 * (9 - pos))
        return false;
    if (!units) {
        if (!firstOnly)
            assess(pos);
        return true;
    }
    if (units > 8 * (9 - pos))
        return false;
    int target = 1;
    while (target <= 8 && !demand[target])
        target++;
    if (target > 8)
        throw logic_error("degree sum");
    while (start < int(choices.size()) && choices[start].minimum < target)
        start++;
    auto key = make_pair(start, demand);
    if (firstOnly && dead[pos].count(key))
        return false;
    bool found = false;
    for (int j = start; j < int(choices.size()) && choices[j].minimum == target; j++) {
        auto &c = choices[j];
        if (c.size + 8 * (8 - pos) < units)
            continue;
        bool ok = true;
        for (int v = target; v <= 8; v++)
            if (c.counts[v] > demand[v] || demand[v] - c.counts[v] > (8 - pos) * counts[v])
                ok = false;
        if (!ok)
            continue;
        for (int v = target; v <= 8; v++)
            demand[v] -= c.counts[v];
        selected[pos] = j;
        bool good = place(pos + 1, j, units - c.size);
        for (int v = target; v <= 8; v++)
            demand[v] += c.counts[v];
        if (good)
            found = true;
        if (found && firstOnly)
            return true;
    }
    if (firstOnly && !found)
        dead[pos].insert(key);
    return found;
}
int main(int argc, char **argv) {
    if (argc != 2)
        return 1;
    string key = argv[1];
    firstOnly = key == "lists";
    do {
        if (firstOnly && !(cin >> key))
            break;
        if (key.find_first_not_of("123+5678") != string::npos || key.size() > 18)
            return 1;
        // The complete multiset stage is only used after the light test.
        // It encodes at most weight seven. The screen itself allows eight.
        if (!firstOnly && key.find('8') != string::npos)
            return 1;
        for (auto &table : dead)
            table.clear();
        choices.clear();
        counts.fill(0);
        counts[4] = 18;
        for (char c : key)
            if (c != '+')
                counts[c - '0']++, counts[4]--;
        int sum = 0;
        for (int v = 1; v <= 8; v++)
            sum += demand[v] = v * counts[v];
        shapes(8, 8, {});
        sort(choices.begin(), choices.end(), [](auto &a, auto &b) {
            return a.minimum != b.minimum ? a.minimum < b.minimum : a.size > b.size;
        });
        bool result = place(0, 0, sum);
        if (firstOnly)
            cout << key << " " << result << endl;
        else
            cerr << key << " " << choices.size() << " " << raw << " " << local << " " << kept << endl;
    } while (firstOnly);
}
