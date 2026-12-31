// Independent traversal by multiplicities of equal row histories.
#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
int weight(int x) {
    return __builtin_popcount((unsigned)x);
}
using Column = array<int, 6>; // negative U count, cap, negative counts of weights 4 to 7
using Word = array<Column, 9>;
using Light = array<array<int, 4>, 9>; // true cap, counts of weights one through three
struct Block {
    int mask, amount, value, due;
};
using State = vector<Block>;
const State *large_ptr = nullptr;
using Demand = array<int, 8>;
map<Word, vector<Light>> catalogue;
const vector<Light> *sources;
const Word *pattern;
long long covered = 0, retained = 0, passed = 0;
int max_score = 0;
long long paths[10] = {}, finished = 0;
int lower;
int cols[9][9] = {};
int capacities[9][9] = {};
Demand numbers{};
int possibilities(const State &groups, int free) {
    int result = 0;
    for (int i = 0; i < int(groups.size()); ++i) {
        auto a = groups[i];
        if (!a.mask && 2 * a.due <= free)
            result += a.amount * (a.amount - 1) / 2;
        for (int j = 0; j < i; j++) {
            auto b = groups[j];
            if (!(a.mask & b.mask) && a.due + b.due <= free)
                result += a.amount * b.amount;
        }
    }
    return result;
}
void step(const State &groups, int pos, const Light *light);
void split(const State &groups, int pos, int idx, Demand &demand, Demand &available, State &next,
           const Light *light) {
    if (idx == int(groups.size())) {
        for (int x : demand)
            if (x)
                return;
        if (!light && possibilities(next, 8 - pos) < lower)
            return;
        step(next, pos + 1, light);
        return;
    }
    Block b = groups[idx];
    available[b.value] -= b.amount;
    int lo = max(0, demand[b.value] - available[b.value]), hi = min(b.amount, demand[b.value]);
    if (b.due == 0)
        hi = 0;
    if (b.due == 9 - pos)
        lo = b.amount;
    for (int j = 0; j < pos; j++)
        if ((b.mask >> j) & 1) {
            int cap =
                light ? min((*light)[j][0], (*light)[pos][0]) : min((*pattern)[j][1], (*pattern)[pos][1]);
            hi = min(hi, cap - cols[pos][j]);
        }
    for (int take = lo; take <= hi; take++) {
        for (int j = 0; j < pos; j++)
            if ((b.mask >> j) & 1)
                cols[pos][j] += take;
        int old = next.size();
        if (take)
            next.push_back({b.mask + (1 << pos), take, b.value, b.due - 1});
        if (take < b.amount)
            next.push_back({b.mask, b.amount - take, b.value, b.due});
        demand[b.value] -= take;
        split(groups, pos, idx + 1, demand, available, next, light);
        demand[b.value] += take;
        next.resize(old);
        for (int j = 0; j < pos; j++)
            if ((b.mask >> j) & 1)
                cols[pos][j] -= take;
    }
    available[b.value] += b.amount;
}
void step(const State &groups, int pos, const Light *light) {
    if (!light)
        paths[pos] += sources->size();
    if (pos == 9) {
        for (auto b : groups)
            if (b.due)
                throw logic_error("incomplete row");
        if (light) {
            ++finished;
            const auto &large = *large_ptr;
            int degree_capacity = 0;
            auto test = [&](const Block &u) {
                int count = 0, hits = u.mask;
                for (auto source : {&groups, &large})
                    for (const Block &v : *source)
                        if ((u.mask & v.mask) == 0) {
                            count += v.amount;
                            hits |= v.mask;
                        }
                degree_capacity += u.amount * min(9 - u.value, count);
                return hits == 511;
            };
            for (auto source : {&groups, &large})
                for (auto &u : *source)
                    if (!test(u))
                        return;
            ++covered;
            max_score = max(max_score, degree_capacity);
            if (degree_capacity < 80)
                return;
            ++retained;
            int forbidden = 0;
            for (auto u : groups)
                if (u.value == 1)
                    forbidden |= u.mask;
            int total = 0;
            for (auto u : groups)
                if (u.value == 3 && !(u.mask & forbidden)) {
                    int can = forbidden | u.mask;
                    for (auto v : large)
                        if (v.value == 5 && !(u.mask & v.mask))
                            can |= v.mask;
                    if (can == 511)
                        total += u.amount;
                }
            if (total >= 3)
                ++passed;

            return;
        }
        large_ptr = &groups;
        State small;
        for (int w = 1; w < 4; w++)
            if (numbers[w])
                small.push_back({0, numbers[w], w, w});
        for (auto &original : *sources)
            step(small, 0, &original);
        return;
    }
    Demand available{}, demand{};
    for (auto &b : groups)
        available[b.value] += b.amount;
    if (light) {
        for (int v = 1; v < 4; v++)
            demand[v] = (*light)[pos][v];
    } else {
        for (int v = 4; v <= 7; v++)
            demand[v] = -(*pattern)[pos][v - 2];
    }
    State next;
    next.reserve(16);
    split(groups, pos, 0, demand, available, next, light);
}
int main(int argc, char **argv) {
    if (argc != 3)
        return 1;
    lower = stoi(argv[2]);
    string key = argv[1];
    numbers[4] = 18;
    for (char ch : key)
        if (ch != '+') {
            if (ch < '1' || ch > '7' || ch == '4')
                return 1;
            numbers[ch - '0']++;
            --numbers[4];
        }
    string s;
    while (cin >> s) {
        array<pair<Column, array<int, 4>>, 9> data{};
        Demand total{};
        for (int j = 0; j < 9; j++) {
            if (j && !(cin >> s))
                return 1;
            if (s.size() != 10 || s.find_first_not_of("012345678") != string::npos || s.substr(8) != "00")
                return 1;
            int m = 0;
            for (int v = 1; v <= 7; v++) {
                int a = s[v] - '0';
                if (a > numbers[v])
                    return 1;
                total[v] += a;
                if (v >= 4)
                    m += a;
            }
            data[j] = {{-m, min(m, s[0] - '0'), '0' - s[4], '0' - s[5], '0' - s[6], '0' - s[7]},
                       {s[0] - '0', s[1] - '0', s[2] - '0', s[3] - '0'}};
        }
        for (int v = 1; v <= 7; v++)
            if (total[v] != v * numbers[v])
                return 1;
        stable_sort(data.begin(), data.end(), [](auto a, auto b) { return a.first < b.first; });
        Word key{};
        Light layer{};
        for (int i = 0; i < 9; i++)
            key[i] = data[i].first, layer[i] = data[i].second;
        catalogue[key].push_back(layer);
    }
    State start;
    for (int v = 7; v >= 4; v--)
        if (numbers[v])
            start.push_back({0, numbers[v], v, v});
    for (auto &instance : catalogue) {
        pattern = &instance.first;
        sources = &instance.second;
        step(start, 0, nullptr);
    }
    cout << key << " " << lower << " " << catalogue.size();
    for (auto p : paths)
        cout << " " << p;
    cout << " | " << finished << " " << covered << " " << max_score << " " << retained << " " << passed
         << endl;
}
