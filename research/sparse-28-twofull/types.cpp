#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using Counts = array<int, 10>;
struct Type {
    Counts mult;
    int len, cap, sum;
};
Counts countOf{}, rest{};
vector<Type> bank;
int n = 0;
long long words, local, passed;
int balanced[20][150];
int pick[9];
// Write a column in sorted order. Test its cheapest entries as they arrive.
void types(int last, int len, int sum, Counts &c) {
    if (len >= 3 && len <= 6 && sum < (len == 3 ? 6 : len == 4 ? 11 : len == 5 ? 16 : 22))
        return;
    int cap = len;
    if (len == 7)
        cap = min(cap, sum - 23);
    if (len == 8) {
        cap = min(cap, sum - 23 - last + 1);
        // Two other columns cost at most sum-24 together.
        while (cap >= 0 && cap + 7 * min(cap, sum - 24 - cap) < sum - 8)
            cap--;
    }
    if (len >= 7 && cap >= 0)
        bank.push_back({c, len, cap, sum});
    if (len < 8)
        for (int i = last; i <= 9; i++)
            if (c[i] < countOf[i]) {
                c[i]++;
                types(i, len + 1, sum + i, c);
                c[i]--;
            }
}
void evaluate() {
    ++words;
    int small = 0, bound[9][9] = {};
    for (int i = 0; i < 9; i++) {
        auto &t = bank[pick[i]];
        int room = 0;
        if (t.len < 7)
            small++;
        for (int j = 0; j < 9; j++)
            if (j != i) {
                auto &u = bank[pick[j]];
                int can = 0;
                for (int h = 1; h <= 9; h++)
                    can += min(t.mult[h], u.mult[h]);
                bound[i][j] = min({can, t.cap, u.cap});
                room += bound[i][j];
            }
        // Each occurrence of weight v has v-1 other columns.
        if (room < t.sum - t.len)
            return;
    }
    ++local;
    // Every subfamily of long columns. Include all columns as well.
    for (int mask = (1 << (9 - small)) - 1; mask >= 0; mask--) {
        if (!mask && !small)
            break;
        int chosen = mask ? mask : 511;
        if (__builtin_popcount((unsigned)chosen) < 2)
            continue;
        int top = 0;
        Counts uses{};
        for (int r = chosen; r; r &= r - 1) {
            int i = __builtin_ctz((unsigned)r);
            auto &t = bank[pick[i]];
            for (int h = 1; h <= 9; h++)
                uses[h] += t.mult[h];
            for (int j = r & (r - 1); j; j &= j - 1)
                top += bound[i][__builtin_ctz((unsigned)j)];
        }
        for (int h = 1; h <= 9; h++)
            top -= balanced[countOf[h]][uses[h]];
        if (top < 0)
            return;
    }
    ++passed;
    for (int i = 0; i < 9; i++) {
        auto &t = bank[pick[i]];
        cout << t.cap;
        for (int j = 1; j <= 9; j++)
            cout << t.mult[j];
        cout << (i == 8 ? '\n' : ' ');
    }
}
void choose(int at, int idx, int left) {

    if (at == 9) {
        if (!left)
            evaluate();
        return;
    }
    for (int i = idx; i < int(bank.size()); i++) {
        auto &t = bank[i];
        if (t.len * (9 - at) < left)
            return;
        if (left < (9 - at) * 7 || t.len > left - (8 - at) * 7)
            continue;
        bool ok = true;
        for (int j = 1; j <= 9; j++)
            if (t.mult[j] > rest[j] || rest[j] - t.mult[j] > (8 - at) * countOf[j]) {
                ok = false;
                break;
            }
        if (!ok)
            continue;
        pick[at] = i;
        for (int j = 1; j <= 9; j++)
            rest[j] -= t.mult[j];
        choose(at + 1, i, left - t.len);
        for (int j = 1; j <= 9; j++)
            rest[j] += t.mult[j];
    }
}
int main(int argc, char **argv) {
    if (argc != 2)
        return 1;
    string line = argv[1];
    if (line.size() > 18 || line.find_first_not_of("123+5678") != string::npos)
        return 1;
    for (char c : line)
        if (c != '+')
            countOf[c - '0']++, n++;
    countOf[4] = 18 - n;
    int W = 0;
    for (int j = 1; j <= 9; j++)
        W += rest[j] = j * countOf[j];
    for (int i = 1; i <= 18; i++)
        for (int q = 0; q < 150; q++)
            balanced[i][q] = i * (q / i) * (q / i - 1) / 2 + (q % i) * (q / i);
    Counts c{};
    types(1, 0, 0, c);
    sort(bank.begin(), bank.end(),
         [](auto &a, auto &b) { return a.len != b.len ? a.len > b.len : a.mult < b.mult; });
    choose(0, 0, W);
    cerr << line << " " << bank.size() << " " << words << " " << local << " " << passed << endl;
}
