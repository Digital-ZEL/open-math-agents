// Recheck the light layer by padding smaller graphs with isolated vertices.
#include <algorithm>
#include <array>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using Graph = array<int, 10>;
int cards(int s) {
    return __builtin_popcount(unsigned(s));
}
int bit(int i) {
    return 1 << i;
}
vector<Graph> catalogue[11];
int value[1024], degree[10], incidence[1024];
void readAll(const char *path) {
    ifstream stream(path);
    string s;
    int count = 0;
    while (stream >> s) {
        if (s.length() != 9 || s[0] != 'I')
            throw runtime_error("bad graph6 input");
        Graph g{};
        int z = 0;
        for (int j = 1; j < 10; j++)
            for (int i = 0; i < j; i++, z++)
                if (((s.at(1 + z / 6) - 63) >> (5 - z % 6)) & 1)
                    g[j] += bit(i), g[i] += bit(j);
        count++;
        vector<int> order;
        for (int i = 0; i < 10; i++)
            if (g[i])
                order.push_back(i);
        if (any_of(g.begin(), g.end(), [](int r) { return cards(r) > 4; }))
            continue;
        int start = order.size();
        for (int i = 0; i < 10; i++)
            if (!g[i])
                order.push_back(i);
        Graph a{};
        for (int i = 0; i < 10; i++)
            for (int j = 0; j < 10; j++)
                if (g[order[i]] & bit(order[j]))
                    a[i] |= bit(j);
        for (int n = start; n <= 10; n++)
            catalogue[n].push_back(a);
    }
    if (count != 12172)
        throw runtime_error("missing padded graphs");
}
bool possible(const Graph &g, const vector<int> &weights, int fours) {
    int k = weights.size(), last = bit(k) - 1;
    int supply[1024] = {};
    vector<int> compulsory, rare;
    for (int s = 1; s <= last; s++) {
        int i = __builtin_ctz((unsigned)s);
        value[s] = value[s - bit(i)] + weights[i] + cards(g[i] & s);
        int size = cards(s);
        if ((size == 5 && value[s] < 16) || (size == 4 && value[s] < 11) || (size == 3 && value[s] < 6) ||
            (size == 2 && value[s] == 2))
            return false;
        if ((size == 4 && value[s] == 11) || (size == 3 && value[s] == 6))
            compulsory.push_back(s);
        if (size == 3 && value[s] == 7)
            rare.push_back(s);
        supply[s] = supply[s - bit(i)] + 9 - weights[i] - degree[i];
    }
    vector<int> masks;
    for (int s = 0; s <= last; s++)
        if (!incidence[s] && cards(s) <= 5) {
            if (all_of(compulsory.begin(), compulsory.end(), [&](int t) { return (t & s) != 0; }))
                masks.push_back(s);
        }
    if (masks.empty())
        return false;
    for (int s = 1; s <= last; s++) {
        int minimum = 6;
        for (int m : masks)
            minimum = min(minimum, cards(s & m));
        if (minimum * fours > supply[s])
            return false;
        if (minimum || supply[s] >= fours)
            continue;
        int avoid = 0;
        for (int m : masks)
            if (!(m & s))
                avoid |= m;
        for (int t : rare)
            if (!(avoid & t)) {
                int needed = fours - 2;
                for (int i = 0; i < k; i++)
                    if (!(t & bit(i)) && value[t | bit(i)] == 11)
                        ++needed;
                if (needed > supply[s])
                    return false;
            }
    }
    return true;
}
int main(int argc, char **argv) {
    if (argc != 2)
        return 1;
    readAll(argv[1]);
    string key;
    while (cin >> key) {
        string light = key.substr(0, key.find('+'));
        int n = light.size(), fours = 18 - int(key.size()) + int(key != light);
        if (n < 3 || n > 10 || fours <= 0)
            return 1;
        int best = 99;
        long long hits = 0;
        for (const auto &g : catalogue[n]) {
            for (int i = 0; i < n; i++)
                degree[i] = cards(g[i]);
            for (int s = 1; s < bit(n); s++) {
                int i = __builtin_ctz((unsigned)s);
                incidence[s] = incidence[s ^ bit(i)] + cards(g[i] & s);
            }
            vector<int> a;
            for (char c : light)
                a.push_back(c - '0');
            sort(a.begin(), a.end());
            do {
                if (possible(g, a, fours)) {
                    ++hits;
                    best = min(best, incidence[bit(n) - 1]);
                }
            } while (next_permutation(a.begin(), a.end()));
        }
        cout << key << " " << catalogue[n].size() << " " << hits << " " << best << endl;
    }
}
