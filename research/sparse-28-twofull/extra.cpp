#include <algorithm>
#include <array>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
int pc(int x) {
    return __builtin_popcount((unsigned)x);
}
int bit(int x) {
    return 1 << x;
}
int first(int x) {
    return __builtin_ctz((unsigned)x);
}
struct Col {
    int size, cap, four, five, six, seven;
    bool operator<(const Col &b) const {
        return make_tuple(-size, cap, -four, -five, -six, -seven) <
               make_tuple(-b.size, b.cap, -b.four, -b.five, -b.six, -b.seven);
    }
};
using Word = array<Col, 9>;
int n, hits[9];
using Layer = array<array<int, 4>, 9>;
map<Word, vector<Layer>> words;
const vector<Layer> *actual;
int budget[9][9], used[9][9], remaining[4][9], support[18], orderL[18];
long long completions = 0, maximal = 0, enough = 0;
int best = 0, after = 0;
long long split = 0, covered3 = 0, found = 0;
vector<int> subsets[4];
void complete() {
    ++completions;
    int score = 0;
    bool cover = true;
    for (int i = 0; i < 18; i++) {
        int can = 0, r = support[i];
        for (int j = 0; j < 18; j++)
            if (!(support[i] & support[j]))
                can++, r |= support[j];
        score += min(can, 9 - pc(support[i]));
        if (r != 511)
            cover = false;
    }
    best = max(best, score);
    if (cover) {
        maximal++;
        after = max(after, score);
        if (score >= 80) {
            ++enough;
            if (n != 11 || orderL[11] != 3 || orderL[15] != 3 || orderL[16] != 1)
                return;
            // The eight fours must be split between the two ones.
            int pair = support[16] | support[17];
            int da = 0, db = 0;
            for (int i = 0; i < 8; i++) {
                if ((support[i] & pair) == pair)
                    return;
                da += !(support[i] & support[16]);
                db += !(support[i] & support[17]);
            }
            if (da < 4 || db < 4)
                return;
            ++split;
            int U = 0;
            for (int i = 0; i < 11; i++)
                for (int j = 0; j < i; j++)
                    U += !(support[i] & support[j]);
            int val[5], nt = 0;
            for (int i = 11; i < 16; i++)
                if (!(support[i] & pair)) {
                    int contact = pair | support[i], deg = 0;
                    for (int j = 8; j < 11; j++)
                        if (!(support[i] & support[j])) {
                            contact |= support[j];
                            ++deg;
                        }
                    if (contact == 511)
                        val[nt++] = deg;
                }
            if (nt < 3)
                return;
            ++covered3;
            sort(val, val + nt);
            if (val[nt - 3] + val[nt - 2] + U < 16)
                return;
            if (!found) {
                for (int i : support)
                    cerr << i << " ";
                cerr << endl;
            }
            ++found;
        }
    }
}
// Complete light rows by assigning supports in nondecreasing mask order per weight.
void add(int i, int prior) {
    if (i == 18) {
        complete();
        return;
    }
    int v = orderL[i];
    int forbid = 0, need = 0, open = 1;
    while (i + open < 18 && orderL[i + open] == v)
        open++;
    for (int u = 0; u < 9; u++) {
        if (!remaining[v][u])
            forbid |= bit(u);
        if (remaining[v][u] == open)
            need |= bit(u);
    }
    for (int cand : subsets[v]) {
        if (cand < prior || (cand & forbid) || (need & ~cand))
            continue;
        bool ok = true;
        for (int a = cand; a; a &= a - 1)
            for (int b = a & (a - 1); b; b &= b - 1)
                if (used[first(a)][first(b)] >= budget[first(a)][first(b)])
                    ok = false;
        if (!ok)
            continue;
        for (int a = cand; a; a &= a - 1) {
            remaining[v][first(a)]--;
            for (int b = a & (a - 1); b; b &= b - 1)
                used[first(a)][first(b)]++;
        }
        support[i] = cand;
        add(i + 1, i < 17 && orderL[i + 1] == v ? cand : 0);
        for (int a = cand; a; a &= a - 1) {
            remaining[v][first(a)]++;
            for (int b = a & (a - 1); b; b &= b - 1)
                used[first(a)][first(b)]--;
        }
    }
}
// High column words with the same counts and caps share one search.
// Recover every original type multiset before adding low weights.
void restore() {
    for (int i = 0; i < n; i++) {
        support[i] = 0;
        for (int j = 0; j < 9; j++)
            if (hits[j] & bit(i))
                support[i] |= bit(j);
    }
    for (int i = 0; i < 9; i++)
        for (int j = i + 1; j < 9; j++)
            used[i][j] = pc(hits[i] & hits[j]);
    for (auto &orig : *actual) {

        for (int i = 0; i < 9; i++) {
            for (int j = i + 1; j < 9; j++)
                budget[i][j] = min(orig[i][0], orig[j][0]);
            for (int j = 1; j <= 3; j++)
                remaining[j][i] = orig[i][j];
        }
        add(n, 0);
    }
}

int k, goal, wgt[19], levels[10];
long long pass[10], mult;
int group[19];
vector<int> picks[16][16];

int take[9][19];
int baseEq;
const Word *current;
void branch(int j, int eq);
// Bits in eq tie consecutive rows with equal weight and identical prefix.
// Each group takes an initial segment. levels stores rows by remaining demand.
void select(int j, int eq, int idx, int mask) {
    if (idx >= n) {
        for (int i = 0; i < j; i++)
            if (pc(hits[i] & mask) > min((*current)[i].cap, (*current)[j].cap))
                return;
        hits[j] = mask;
        int newlev[10] = {};
        for (int r = 0; r < 10; r++) {
            if (r == 0 && (levels[r] & mask))
                return;
            if (r > 8 - j && (levels[r] & ~mask))
                return;
            newlev[r] |= levels[r] & ~mask;
            if (r)
                newlev[r - 1] |= levels[r] & mask;
        }
        // Count pairs whose disjoint prefixes can still finish disjointly.
        int edges = 0;
        int together[19] = {};
        for (int c = 0; c <= j; c++)
            for (int t = hits[c]; t; t &= t - 1)
                together[first(t)] |= hits[c];
        for (int i = 0, bad = 0; i <= 8 - j; i++) {
            bad |= newlev[9 - j - i];
            for (int t = newlev[i]; t; t &= t - 1) {
                int h = first(t);
                edges += pc((bit(h) - 1) & ~(bad | together[h]));
            }
        }
        if (edges < goal)
            return;
        for (int i = 0; i < 10; i++)
            swap(newlev[i], levels[i]);
        branch(j + 1, eq & ~(mask ^ (mask >> 1)));
        for (int i = 0; i < 10; i++)
            swap(newlev[i], levels[i]);
        return;
    }
    int end = group[idx], wanted = take[j][idx];
    for (int m : picks[end - idx][wanted]) {
        int u = m << idx;
        if ((u & (eq << 1) & ~(u << 1)) || (u & levels[0]))
            continue;
        if ((levels[9 - j] & ((bit(end) - bit(idx))) & ~u))
            continue;
        select(j, eq, end, mask | u);
    }
}
void branch(int j, int eq) {
    pass[j] += mult;
    if (j == 9) {
        restore();
        return;
    }
    select(j, eq, 0, 0);
}
int main(int argc, char **argv) {
    if (argc != 3)
        return 1;
    string name = argv[1];
    if (name.find_first_not_of("123+5678") != string::npos || name.size() > 18)
        return 2;
    goal = stoi(argv[2]);
    string tail;
    for (char c : name)
        if (c != '+') {
            if (c < '4')
                k++;
            else
                tail += c;
        }
    n = 18 - k;
    if (n > 15 || n < 1)
        return 2;
    for (int a = 0; a <= n; a++)
        for (int x = 0; x < bit(a); x++)
            picks[a][pc(x)].push_back(x);
    string input;
    Word cols;
    for (int i = 1; i < 512; i++)
        if (pc(i) <= 3)
            subsets[pc(i)].push_back(i);
    for (int i = n; i < 18; i++)
        orderL[i] = name[17 - i] - 48;
    while (cin >> input) {
        Layer shape{};
        for (int i = 0; i < 9; i++) {
            if (i && !(cin >> input))
                return 2;
            if (input.size() != 10 || input.find_first_not_of("012345678") != string::npos)
                return 3;
            int a = input[4] - 48, b = input[5] - 48, c = input[6] - 48, d = input[7] - 48;
            if (input[8] != '0' || input[9] != '0')
                return 4;
            int count = a + b + c + d;
            for (int j = 0; j <= 3; j++)
                shape[i][j] = input[j] - 48;
            cols[i] = {count, min(count, input[0] - 48), a, b, c, d};
        }
        for (int i = 1; i < 9; i++)
            for (int j = i; j > 0 && cols[j] < cols[j - 1]; j--) {
                swap(cols[j], cols[j - 1]);
                swap(shape[j], shape[j - 1]);
            }
        words[cols].push_back(shape);
    }
    for (int i = 0; i < n; i++) {
        wgt[i] = i < n - int(tail.size()) ? 4 : tail[i - (n - tail.size())] - 48;
        levels[wgt[i]] |= bit(i);
        if (i > 0 && wgt[i] == wgt[i - 1])
            baseEq |= bit(i - 1);
    }
    for (int i = 0; i < n; i++) {
        group[i] = i + 1;
        while (group[i] < n && wgt[i] == wgt[group[i]])
            group[i]++;
    }
    for (auto &word : words) {
        current = &word.first;
        actual = &word.second;
        mult = actual->size();
        for (int j = 0; j < 9; j++) {
            auto &a = word.first[j];
            for (int i = 0; i < n; i++)
                take[j][i] = wgt[i] == 4 ? a.four : wgt[i] == 5 ? a.five : wgt[i] == 6 ? a.six : a.seven;
        }
        branch(0, baseEq);
    }
    cout << name << " " << goal << " " << words.size();
    for (auto a : pass)
        cout << " " << a;
    cout << " | " << completions << " " << best << " " << maximal << " " << after << " " << enough << " "
         << split << " " << covered3 << " " << found << endl;
}
