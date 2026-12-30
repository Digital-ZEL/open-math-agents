#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
constexpr int ALL = (1 << 16) - 1;
int a[16], d[16], n, M, extend_size;
long long stats[7];
int bit(int i) { return 1 << i; }
int pc(int m) { return __builtin_popcount(unsigned(m)); }
int first(int m) { return __builtin_ctz(unsigned(m)); }
int edges(int m) {
    int z = 0;
    while (m) {
        int i = first(m);
        m &= m - 1;
        z += pc(a[i] & m);
    }
    return z;
}
vector<int> pool;
// Bron-Kerbosch on the complement. Branch on the pivot itself or a nonneighbor there.
void maximal(int p, int x, int b) {
    if (!p) {
        if (x)
            return;
        int s = pc(b);
        if (s > 8 || s < 2)
            return;
        int top = 0, take = min(s, 5);
        for (int i = M - 25; i > 0 && take; i--) {
            int cnt = 0;
            for (int m = b; m; m &= m - 1)
                cnt += d[first(m)] == i;
            top += i * min(cnt, take);
            take -= min(cnt, take);
        }
        const int base[] = {34, 29, 24, 19, 16, 13, 12, 11, 10};
        if (top <= M - base[s])
            pool.push_back(b);
        return;
    }
    int k = first(p | x);
    for (int m = p & (a[k] | bit(k)); m; m &= m - 1) {
        int i = first(m);
        p ^= bit(i);
        maximal(p & ~a[i], x & ~a[i], b | bit(i));
        x |= bit(i);
    }
}
bool coverage() {
    if (none_of(pool.begin(), pool.end(), [](int m) { return pc(m) >= 7; }))
        return false;
    for (int i = 0; i < 16; i++) {
        int covered = a[i] | bit(i);
        for (int m = a[i]; m; m &= m - 1)
            covered |= a[first(m)];
        for (int c : pool)
            if (c & bit(i))
                covered |= c;
        if (covered != ALL)
            return false;
    }
    return true;
}
// Direct tests of the 12-sets with the pivot and the 11-sets with a column owner too.

int order[16], charge[16];
bool choose(int start, int count, int limit, int chosen) {
    for (int j = start; j <= 16 - count; j++) {
        int v = order[j];
        if (charge[v] * count <= limit)
            return true;
        int next = limit - charge[v] + pc(a[v] & chosen);
        if (count == 1) {
            if (next < 0)
                return false;
        } else if (!choose(j + 1, count - 1, next, chosen | bit(v)))
            return false;
    }
    return true;
}
bool deletions(int count, int limit, int bonus) {
    int m = 0;
    for (int i = 0; i < 16; i++)
        charge[i] = d[i] + ((bonus >> i) & 1);
    for (int i = 0; i < 16; i++) {
        int j = m++;
        while (j && charge[order[j - 1]] < charge[i]) {
            order[j] = order[j - 1];
            --j;
        }
        order[j] = i;
    }
    return choose(0, count, limit, 0);
}
void screen() {
    ++stats[2];
    if (!deletions(4, M - 14, 0))
        return;
    ++stats[3];
    pool.clear();
    maximal(ALL, 0, 0);
    if (!coverage())
        return;
    ++stats[4];
    pool.erase(
        remove_if(pool.begin(), pool.end(), [](int c) { return !deletions(5, M + pc(c) - 13, c); }),
        pool.end());
    if (!coverage())
        return;
    ++stats[5];
    for (int m : a)
        cout << m << ' ';
    sort(pool.begin(), pool.end());
    cout << pool.size();
    for (int m : pool)
        cout << ' ' << m;
    cout << '\n';
}
void add(int v, int mask) {
    a[v] = mask;
    d[v] = pc(mask);
    for (int t = mask; t; t &= t - 1) {
        int i = first(t);
        a[i] |= bit(v);
        ++d[i];
    }
}
void undo(int v) {
    for (int t = a[v]; t; t &= t - 1) {
        int i = first(t);
        a[i] ^= bit(v);
        --d[i];
    }
    a[v] = d[v] = 0;
}
vector<int> choices;
void independent(int left, int p, int used) {
    if (!left) {
        choices.push_back(used);
        return;
    }
    while (pc(p) >= left) {
        int i = first(p);
        p &= p - 1;
        independent(left - 1, p & ~a[i], used | bit(i));
    }
}

// Is there room for an independent set of the requested size?
bool large(int p, int need) {
    if (!need)
        return true;
    while (pc(p) >= need) {
        int i = first(p);
        p &= p - 1;
        if (large(p & ~a[i], need - 1))
            return true;
    }
    return false;
}
void check() {
    ++stats[6];
    if (!large(ALL, 7))
        return;
    screen();
}
void process() {
    int h = 0, z = 0;
    for (int i = 0; i < n; i++) {
        d[i] = pc(a[i]);
        if (d[i] == 4)
            h |= bit(i);
        if (d[i] == 3)
            z |= bit(i);
    }
    if (n == 16) {
        ++stats[1];
        check();
        return;
    }
    // A 14-vertex core with 21 edges has at most two fours, adjacent if two.
    if (n == 14 && (extend_size == 56 || M == 31) && (pc(h) > 2 || (pc(h) == 2 && !edges(h))))
        return;
    // A 15-vertex core with 25 edges has five fours inducing a pentagon.
    if (n == 15 && M - extend_size == 25 && (pc(h) != 5 || edges(h) != 5))
        return;
    ++stats[1];
    int r = extend_size == 56 ? 5 : extend_size;
    choices.clear();
    independent(r, bit(n) - 1, 0);
    vector<int> masks = choices;
    for (size_t i = 0; i < masks.size(); i++) {
        int b = masks[i];
        if (n == 15 && r == 5 && pc(b & h) > 1)
            continue;
        if (M == 32 && n == 14 && r == 5 && extend_size == 5 && pc(b & h) > 2)
            continue;
        if (n == 14 && extend_size == 56 && pc(b & h) > 1)
            continue;
        add(n, b);
        if (n == 15)
            check();
        else if (extend_size == 56) {
            // Mixed case: insert a five, then a six, allowing an edge between them.
            int tall = bit(14) | (b & h);
            choices.clear();
            independent(6, bit(15) - 1, 0);
            for (int c : choices) {
                if (pc(tall & c) > 1)
                    continue;
                add(15, c);
                check();
                undo(15);
            }
        } else
            for (size_t j = 0; j <= i; j++) {
                int c = masks[j];
                if (b & c & h)
                    continue;
                // Here the degree-five vertices have independence number two.
                if (M == 32 && n == 14 && r == 5) {
                    int high = ((b | c) & h) | (b & c & z);
                    if (pc(high) > 3 || pc(high & b) > 2 || pc(high & c) > 2)
                        continue;
                    if (pc(high & ~b) > 1 || pc(high & ~c) > 1)
                        continue;
                    if (pc(high) == 3 && !edges(high))
                        continue;
                    // Choose a nonadjacent pair meeting the most high vertices with multiplicity.
                    if (high) {
                        int score = pc(b & high) + pc(c & high);
                        bool skip = false;
                        for (int t = high; t; t &= t - 1) {
                            int v = first(t), s = pc(a[v] & high) + ((b >> v) & 1) + ((c >> v) & 1);
                            if ((!(bit(v) & b) && s + pc(b & high) > score) ||
                                (!(bit(v) & c) && s + pc(c & high) > score)) {
                                skip = true;
                                break;
                            }
                        }
                        if (skip)
                            continue;
                    }
                }
                add(n + 1, c);
                if (n == 14)
                    check();
                else
                    for (size_t k = 0; k <= j; k++) {
                        int e = masks[k];
                        if (b & c & e & z)
                            continue;
                        add(15, e);
                        check();
                        undo(15);
                    }
                undo(n + 1);
            }
        undo(n);
    }
}
int main(int argc, char **argv) {
    if (argc != 4)
        throw invalid_argument("order, final edges, degree of added vertices");
    n = stoi(argv[1]);
    M = stoi(argv[2]);
    extend_size = stoi(argv[3]);
    if (!(M >= 30 && M <= 32 &&
          ((n == 16 && extend_size == 0) ||
           (n == 15 && 5 <= extend_size && extend_size <= M - 25) ||
           (n == 14 && M >= 31 && extend_size == 5) ||
           (n == 14 && M == 32 && (extend_size == 6 || extend_size == 56)) ||
           (n == 13 && M == 32 && extend_size == 5))))
        throw invalid_argument("unknown case");
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    string s;
    while (cin >> s) {
        if (s.size() != size_t(1 + (n * (n - 1) / 2 + 5) / 6) || s[0] != 63 + n ||
            any_of(s.begin(), s.end(), [](char x) { return x < 63 || x > 126; }))
            throw logic_error("graph6");
        ++stats[0];
        fill(a, a + 16, 0);
        int l = 0;
        for (int i = 0; i < n; i++)
            for (int j = 0; j < i; j++, l++)
                if (((s[1 + l / 6] - 63) >> (5 - l % 6)) & 1) {
                    a[i] |= bit(j);
                    a[j] |= bit(i);
                }
        if (edges(bit(n) - 1) != M - (extend_size == 56 ? 11 : (16 - n) * extend_size))
            throw logic_error("edge count");
        process();
    }
    if (!cin.eof() || !cout.flush())
        throw runtime_error("I/O");
    cerr << stats[0] << " " << stats[1] << " " << stats[6] << " ";
    for (int i = 2; i < 6; i++)
        cerr << stats[i] << (i == 5 ? '\n' : ' ');
}
