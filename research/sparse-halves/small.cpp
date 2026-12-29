// Independent residual-graph enumeration for even orders through 20.
#include <algorithm>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
int n, d, k, b, t, r, all, m, required;
ofstream certificates;
string code;
int adj[15], upper[15], lowerBound[15], weights[15], col[10];
vector<int> subsets, choices;
vector<pair<int, int>> constraints;
long long graphs = 0, retained = 0, leaves = 0;
int pc(int x) { return __builtin_popcount(unsigned(x)); }
int first(int x) { return __builtin_ctz(unsigned(x)); }
int edges(int mask) {
    int total = 0;
    for (int x = mask; x; x &= x - 1)
        total += pc(adj[first(x)] & (x & (x - 1)));
    return total;
}
void decode(const string &code) {
    if (int(code.size()) != 1 + (t * (t - 1) / 2 + 5) / 6 || code[0] != 63 + t)
        throw logic_error("graph6");
    fill(adj, adj + t, 0);
    int pos = 0;
    for (int i = 0; i < t; i++)
        for (int j = 0; j < i; j++, pos++)
            if ((code[1 + pos / 6] - 63) >> (5 - pos % 6) & 1) {
                adj[i] |= 1 << j;
                adj[j] |= 1 << i;
            }
    m = edges(all);
    for (int i = 0; i < t; i++) {
        upper[i] = d - pc(adj[i]);
        lowerBound[i] = 1;
    }
}
// Include an eligible vertex or omit it, retaining all maximal independent sets.
void list_columns(int eligible, int chosen, int seen) {
    if (!eligible) {
        if (seen == all && pc(chosen) <= d - 1)
            choices.push_back(chosen);
        return;
    }
    int i = first(eligible), bit = 1 << i;
    list_columns(eligible - bit, chosen, seen);
    list_columns((eligible - bit) & ~adj[i], chosen | bit, seen | adj[i] | bit);
}
bool screen() {
    int denom = r * (t - 1);
    required = max(t, (b * t * (t - 1) - m * r * (r - 1) + denom - 1) / denom);
    if (min(t * d - 2 * m, d * (d - 1)) < required)
        return false;
    constraints.clear();
    for (int s : subsets) {
        int slack = edges(s) - b;
        for (int x = s; x; x &= x - 1)
            slack += upper[first(x)];
        if (slack < 0 || edges(all ^ s) < b)
            return false;
        for (int x = s; x; x &= x - 1) {
            int i = first(x);
            lowerBound[i] = max(lowerBound[i], upper[i] - slack);
        }
        constraints.emplace_back(s, slack);
    }
    required = max(required, accumulate(lowerBound, lowerBound + t, 0));
    if (required > d * (d - 1))
        return false;
    sort(constraints.begin(), constraints.end(),
         [](auto a, auto b) { return a.second < b.second; });
    choices.clear();
    list_columns(all, 0, 0);
    sort(choices.begin(), choices.end(),
         [](int x, int y) { return pc(x) != pc(y) ? pc(x) > pc(y) : x < y; });
    return !choices.empty() && pc(choices.front()) * d >= required;
}
bool half() {
    // Test both completions for every residual subset.
    for (int s = 0; s <= all; s++) {
        int take = k - pc(s);
        if (take < 0 || take > d + 1)
            continue;
        int e = edges(s);
        if (e >= b)
            continue;
        int fees[17];
        for (int i = 0; i < d; i++)
            fees[i] = pc(col[i] & s);
        sort(fees, fees + d);
        for (int v = 0; v <= 1; v++)
            if (take - v >= 0 && take - v <= d) {
                int cost = e + v * (take - v);
                for (int i = 0; i < take - v; i++)
                    cost += fees[i];
                if (cost < b) {
                    certificates << code;
                    for (int i = 0; i < d; ++i)
                        certificates << " " << col[i];
                    certificates << " " << s << " " << v << "\n";
                    return true;
                }
            }
    }
    return false;
}
bool search(int j, int start, int sum) {
    if (j == d) {
        ++leaves;
        return !half();
    }
    int remaining = d - j - 1;
    for (int p = start; p < int(choices.size()); p++) {
        int c = choices[p], size = pc(c);
        if (sum + (remaining + 1) * size < required)
            break;
        int loss[15], i = 0, maximum = 0;
        for (; i < t; i++) {
            int w = weights[i] + ((c >> i) & 1);
            if (w > upper[i] || w + remaining < lowerBound[i])
                break;
            loss[i] = max(0, upper[i] - w - remaining);
            maximum += upper[i] - loss[i];
        }
        if (i < t || maximum < required)
            continue;
        bool ok = true;
        if (remaining <= 2)
            for (auto [s, slack] : constraints) {
                for (int x = s; x; x &= x - 1)
                    slack -= loss[first(x)];
                if (slack < 0) {
                    ok = false;
                    break;
                }
            }
        if (!ok)
            continue;
        col[j] = c;
        for (int x = c; x; x &= x - 1)
            weights[first(x)]++;
        if (search(j + 1, p, sum + size))
            return true;
        for (int x = c; x; x &= x - 1)
            weights[first(x)]--;
    }
    return false;
}
int main(int argc, char **argv) {
    if (argc != 4)
        return 2;
    n = stoi(argv[1]);
    d = stoi(argv[2]);
    k = n / 2;
    b = n * n / 50 + 1;
    t = n - 1 - d;
    r = k - d;
    if (n < 4 || n > 20 || n % 2 || d < 1 || d >= k || t > 14 || t < 2)
        return 2;
    all = (1 << t) - 1;
    for (int s = 1; s <= all; s++)
        if (pc(s) == r)
            subsets.push_back(s);
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    certificates.exceptions(ios::failbit | ios::badbit);
    certificates.open(argv[3]);
    while (cin >> code) {
        ++graphs;
        decode(code);
        if (!screen())
            continue;
        ++retained;
        if (search(0, 0, 0)) {
            cerr << "Unresolved " << code << endl;
            return 1;
        }
    }
    certificates.close();
    if (!cin.eof() || !graphs)
        throw logic_error("input");
    cout << n << " " << d << " " << t << " " << graphs << " " << retained << " " << leaves << " 0"
         << endl;
}
