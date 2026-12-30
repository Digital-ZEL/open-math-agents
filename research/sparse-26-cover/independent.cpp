// Stand-alone check. No profile intervals, no independence-number bounds on
// partial columns. Maximal independent sets are complement cliques.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
constexpr int Z = 1023, V = 131071, Y = V - Z;
int count1(int v) { return __builtin_popcount(unsigned(v)); }
int unit(int i) { return 1 << i; }
int low(int v) { return __builtin_ctz(unsigned(v)); }
int m, q, minimum;
int g[17], d[17], need[1024], room[1024], inside[1024], weight[10], sumw[1024];
long long tally[7];
bool twins(int i, int j) {
    int off = Z - unit(i) - unit(j);
    return (g[i] & off) == (g[j] & off);
}
// Highest possible sum of the k cheapest fees when total is fixed.
int cheap(int total, int k) { return k * (total / 7) + max(0, total % 7 - (7 - k)); }
bool decode(string text) {
    if (text.size() != 9 || text[0] != 'I')
        throw invalid_argument("bad order");
    int a[10] = {}, at = 0, chosen[10], used = 0;
    for (int j = 1; j < 10; j++)
        for (int i = 0; i < j; i++, at++) {
            int digit = text.at(at / 6 + 1) - 63;
            if (digit < 0 || digit > 63)
                throw invalid_argument("graph6");
            if (digit & (32 >> (at % 6)))
                a[i] += unit(j), a[j] += unit(i);
        }
    for (int i = 0; i < 10; i++) {
        array<int, 3> best = {-1, -1, 0};
        for (int j = 0; j < 10; j++)
            if (!(unit(j) & used))
                best = max(best, array<int, 3>{count1(a[j] & used), count1(a[j]), -j});
        chosen[i] = -best[2];
        used += unit(chosen[i]);
    }
    for (int i = 0; i < 10; i++) {
        g[i] = 0;
        for (int j = 0; j < 10; j++)
            if (a[chosen[i]] & unit(chosen[j]))
                g[i] += unit(j);
        d[i] = count1(g[i]);
        if (d[i] > 6)
            return false;
    }
    int floor[] = {0, 0, 0, 0, 9, 14, 17, 20, 25, 30, 34};
    for (int mask = 1; mask <= Z; mask++) {
        int twice = 0, c = 0, s = count1(mask);
        for (int i = 0; i < 10; i++)
            if (unit(i) & mask)
                c += 8 - d[i], twice += count1(g[i] & mask);
        int h = inside[mask] = twice / 2;
        room[mask] = c;
        int t = s;
        while (2 * t <= c && (h + t < floor[s] || (s >= 5 && h + cheap(t, 12 - s) < 14) ||
                              (s >= 4 && h + cheap(t, 11 - s) + 12 - s < 14)))
            ++t;
        if (2 * t > c)
            return false;
        need[mask] = t;
    }
    q = m - inside[Z];
    minimum = 12 - inside[Z];
    return need[Z] <= q && q <= 31;
}
int row[10], support[11][7], graph[17], degrees[17];
// Sort the columns by their prefixes. For a later equal-load twin,
// count its hits in each prefix block to test the earlier row.
vector<int> masks[8][64];
int compress(int mask, int cuts) {
    int answer = 0;
    for (int first = 0, last; first < 7; first = last) {
        last = first + 1;
        while (last < 7 && !(cuts & unit(last - 1)))
            ++last;
        int block = unit(last) - unit(first);
        answer |= (unit(count1(mask & block)) - 1) << first;
    }
    return answer;
}
int cuts_before[10], equal_twin[10];
int by_value[9];
// Remove vertices one at a time in nonincreasing initial value.
// Requiring the next r values all to be at most k gives a coarse bound.
bool exceeds(int k, int bucket, int selected, int r, int target) {
    while (r > 0) {
        while (!bucket && k > 0)
            bucket = by_value[--k];
        if (r * k <= target || !bucket)
            return false;
        int v = low(bucket);
        bucket -= unit(v);
        int rest = target - k + count1(graph[v] & selected);
        if (r == 1) {
            if (rest < 0)
                return true;
        } else if (exceeds(k, bucket, selected | unit(v), r - 1, rest))
            return true;
    }
    return false;
}
bool bad(int bonus, int r) {
    fill(by_value, by_value + 9, 0);
    for (int i = 0; i < 17; i++)
        by_value[degrees[i] + int((unit(i) & bonus) != 0)] |= unit(i);
    return exceeds(8, by_value[8], 0, r, m + count1(bonus) - (r == 5 ? 14 : 13));
}
vector<int> before;
int together[17];
bool big;
// Bron-Kerbosch with a pivot in the complement. The original closed
// neighborhood is the set of nonneighbors in the complement, including self.
void clique(int selected, int possible, int passed) {
    if (!possible) {
        if (passed || count1(selected & Z) < minimum)
            return;
        int s = count1(selected);
        if (s < 2 || s > 7)
            return;
        if (s >= 6) {
            int total = 0;
            for (int t = selected; t; t &= t - 1)
                total += degrees[low(t)];
            if (s == 7) {
                if (total < q)
                    return;
                for (int t = selected; t; t &= t - 1)
                    if (total - degrees[low(t)] > m - 12)
                        return;
                big = true;
            } else if (total > m - 13)
                return;
        }
        before.push_back(selected);
        for (int t = selected; t; t &= t - 1)
            together[low(t)] |= selected;
        return;
    }
    int v = low(possible | passed);
    int choices = possible & (graph[v] | unit(v));
    while (choices) {
        int i = low(choices), u = unit(i);
        possible ^= u;
        choices ^= u;
        if (count1(selected) < 7)
            clique(selected | u, possible & ~graph[i], passed & ~graph[i]);
        passed |= u;
    }
}
// Check all requirements with one endpoint in the core.
// The marked owner covers the pairs internal to its own column.
bool covered() {
    for (int i = 0; i < 10; i++) {
        int seen = together[i] | graph[i];
        for (int t = graph[i]; t; t &= t - 1)
            seen |= graph[low(t)];
        if (!(together[i] & unit(i)) || seen != V)
            return false;
    }
    return true;
}
// An alternative for the last test. Choose deleted core rows, then take
// the largest remaining fees on the independent side, with the column bonus.
bool admissible(int c) {
    int budget = m + count1(c) - 13;
    for (int u = 0; u <= Z; u++) {
        int r = 6 - count1(u);
        if (r < 0)
            continue;
        int loss = sumw[u] + count1(u & c) - inside[u];
        for (int t = u; t; t &= t - 1)
            loss += d[low(t)];
        int fees[7];
        for (int j = 0; j < 7; j++)
            fees[j] = count1(support[10][j] & ~u) + ((c >> (10 + j)) & 1);
        for (int j = 0; j < r; j++) {
            int best = j;
            for (int k = j + 1; k < 7; k++)
                if (fees[k] > fees[best])
                    best = k;
            swap(fees[j], fees[best]);
            loss += fees[j];
        }
        if (loss > budget)
            return false;
    }
    return true;
}
vector<int> supports;
// A full column must have exactly as many core vertices as neighbors
// excluded on the marked side. This quick test ignores domination.
bool possible_full() {
    for (int u : supports) {
        int seen = 0;
        for (int t = u; t; t &= t - 1)
            seen |= row[low(t)];
        if (count1(seen) != count1(u))
            continue;
        int total = 0;
        for (int t = u; t; t &= t - 1)
            total += degrees[low(t)];
        for (int t = seen; t; t &= t - 1)
            total -= degrees[10 + low(t)];
        if (total >= 0)
            return true;
    }
    return false;
}
void check() {
    tally[1]++;
    for (int i = 0; i < 7; i++) {
        graph[i + 10] = support[10][i];
        degrees[i + 10] = count1(graph[i + 10]);
    }
    if (bad(0, 5))
        return;
    tally[2]++;
    if (bad(Y, 6))
        return;
    tally[3]++;
    if (!possible_full())
        return;
    fill(together, together + 17, 0);
    before.clear();
    big = false;
    clique(0, V, 0);
    if (!big)
        return;
    for (int i = 0; i < 10; i++)
        if (!together[i])
            return;
    tally[4]++;
    if (!covered())
        return;
    tally[5]++;
    // Emit the whole penultimate layer for exact multiset comparison.
    cout << "T";
    for (int v : row)
        cout << " " << v;
    cout << "\n";
    fill(together, together + 17, 0);
    for (int c : before)
        if (admissible(c))
            for (int t = c; t; t &= t - 1)
                together[low(t)] |= c;
    if (covered())
        throw logic_error("completion required");
}
void attach(int i, int cuts) {
    if (i == 10) {
        check();
        return;
    }
    cuts_before[i] = cuts;
    int forbidden = 0;
    for (int t = g[i] & (unit(i) - 1); t; t &= t - 1)
        forbidden |= row[low(t)];
    for (int mask : masks[weight[i]][cuts]) {
        if (mask & forbidden)
            continue;
        bool good = true;
        for (int t = equal_twin[i]; t; t &= t - 1) {
            int j = low(t);
            if (compress(mask, cuts_before[j]) < row[j])
                good = false;
        }
        if (!good)
            continue;
        for (int j = 0; j < 7; j++) {
            int u = support[i + 1][j] = support[i][j] + ((mask & unit(j)) ? unit(i) : 0);
            int cnt = count1(u);
            if (cnt > m - 30 || cnt + 9 - i < minimum) {
                good = false;
                break;
            }
        }
        if (!good)
            continue;
        row[i] = mask;
        graph[i] = g[i] + (mask << 10);
        attach(i + 1, cuts | (63 & (mask ^ (mask >> 1))));
    }
}
void load(int i, int remaining) {
    if (i == 10) {
        if (remaining)
            return;
        tally[0]++;
        if (minimum < 1)
            throw logic_error("unexpected support");
        for (int j = 0; j < 10; j++) {
            degrees[j] = weight[j] + d[j];
            equal_twin[j] = 0;
            for (int k = 0; k < j; k++)
                if (twins(j, k) && weight[j] == weight[k])
                    equal_twin[j] |= unit(k);
        }
        attach(0, 0);
        return;
    }
    int prefix = unit(i) - 1, rest = Z - prefix;
    if (remaining < need[rest] || remaining > room[rest] - need[rest])
        return;
    int lower = 1, upper = m - 30 - d[i];
    for (int j = 0; j < i; j++) {
        if (twins(i, j))
            lower = max(lower, weight[j]);
        if (unit(j) & g[i])
            upper = min(upper, 7 - weight[j]);
    }
    for (int a = prefix; a >= 0; a--) {
        int u = a + unit(i), v = Z - u;
        lower = max(lower, need[u] - sumw[a]);
        upper = min(upper, room[u] - need[u] - sumw[a]);
        upper = min(upper, q - need[v] - sumw[a]);
        if (lower > upper)
            return;
    }
    for (int w = upper; w >= lower; --w) {
        weight[i] = w;
        for (int a = prefix; a >= 0; a--)
            sumw[a + unit(i)] = sumw[a] + w;
        load(i + 1, remaining - w);
    }
}
int main(int argc, char **argv) {
    if (argc != 4)
        return 1;
    m = stoi(argv[1]);
    int start = stoi(argv[2]), stop = stoi(argv[3]);
    if ((m != 36 && m != 37) || start < 0 || start >= stop || stop > 12172)
        throw invalid_argument("m start stop");
    for (int h = 0; h < 64; h++)
        for (int i = 127; i >= 0; i--)
            if (compress(i, h) == i)
                masks[count1(i)][h].push_back(i);
    for (int j = 0; j < stop; j++) {
        string text;
        if (!(cin >> text))
            throw runtime_error("missing core");
        if (j < start)
            continue;
        fill(tally, tally + 7, 0);
        if (decode(text)) {
            supports.clear();
            for (int u = 1; u <= Z; u++)
                if (inside[u] == 0 && count1(u) >= minimum && count1(u) <= 7)
                    supports.push_back(u);
            load(0, q);
        }
        cout << j;
        for (auto t : tally)
            cout << " " << t;
        cout << "\n";
    }
    if (!cout.flush())
        throw runtime_error("write failed");
    return 0;
}
