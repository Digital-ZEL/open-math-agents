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
int bydegree[8];
vector<int> pool;
// Bron-Kerbosch on the complement. Branch on the pivot itself or a nonneighbor there.
void maximal(int p, int x, int b) {
    if (!p) {
        if (x)
            return;
        int s = pc(b);
        if (s > 8 || s < 2)
            return;
        // Sum the largest five degrees using degree masks.
        int top = 0, take = min(s, 5);
        for (int i = 7; i > 0 && take; i--) {
            int add = min(take, pc(b & bydegree[i]));
            top += i * add;
            take -= add;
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

// At least 61 incidences without an eight. Any row shared by
// all largest columns consumes one capacity unit per such column.
bool spread() {
    int common = ALL, live = 0;
    for (int c : pool) {
        int s = pc(c);
        if (s == 8)
            return true;
        if (s == 7) {
            common &= c;
            live |= c;
        }
    }
    if (pc(live) < 14)
        return false;
    return !(common & (bydegree[3] | bydegree[4] | bydegree[5] | bydegree[6] | bydegree[7]));
}
bool mandatory() {
    int cnt = 0, inc = 0;
    int used[16] = {};
    int needs[16] = {};
    for (int i = 0; i < 16; i++) {
        int reached = a[i] | bit(i);
        for (int t = a[i]; t; t &= t - 1)
            reached |= a[first(t)];
        needs[i] = ALL & ~reached;
    }
    int once[16] = {}, twice[16] = {};
    for (int c : pool) {
        for (int t = c; t; t &= t - 1) {
            int i = first(t);
            twice[i] |= once[i] & c;
            once[i] |= c;
        }
    }
    for (int i = 0; i < 16; i++) {
        if (needs[i] & ~once[i])
            return false;
        needs[i] &= ~twice[i];
    }
    int maxcol = 7;
    for (int c : pool) {
        maxcol = max(maxcol, pc(c));
        for (int t = c; t; t &= t - 1)
            if (needs[first(t)] & c) {
                inc += pc(c);
                if (++cnt > 9)
                    return false;
                for (int v = c; v; v &= v - 1) {
                    int j = first(v);
                    if (++used[j] + d[j] > 9)
                        return false;
                }
                break;
            }
    }
    return inc + (9 - cnt) * maxcol >= (maxcol == 8 ? 59 : 61);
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
    if (extend_size != 5 && extend_size != 55 && !deletions(4, M - 14, 0))
        return;
    ++stats[3];
    fill(bydegree, bydegree + 8, 0);
    for (int i = 0; i < 16; i++)
        bydegree[d[i]] |= bit(i);
    pool.clear();
    maximal(ALL, 0, 0);
    if (!spread() || !coverage())
        return;
    ++stats[4];
    pool.erase(
        remove_if(pool.begin(), pool.end(), [](int c) { return !deletions(5, M + pc(c) - 13, c); }),
        pool.end());
    if (!spread() || !mandatory())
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

// Store the independence number and the union of all maximum independent
// sets in the low bits. The core does not change as attachments vary.
constexpr int UNIT = 1 << 16;
int stamp[UNIT], memo[UNIT], epoch;
int alpha_core(int p) {
    if (!p)
        return 0;
    if (stamp[p] == epoch)
        return memo[p];
    int v = first(p);
    int t = p & (p - 1);
    int x = alpha_core(t), y = (alpha_core(t & ~a[v]) + UNIT) | bit(v);
    stamp[p] = epoch;
    return memo[p] = ((x ^ y) < UNIT ? (x | y) : max(x, y));
}
bool supports() {
    int core = bit(n) - 1;
    int available = 0;
    for (int m = 0; m < (1 << (16 - n)); m++) {
        int top = m << n, p = core;
        bool valid = true;
        for (int q = top; q; q &= q - 1) {
            int v = first(q);
            if (a[v] & top) {
                valid = false;
                break;
            }
            p &= ~a[v];
        }
        if (!valid || pc(p) + pc(m) < 7)
            continue;
        int val = alpha_core(p) + UNIT * pc(m);
        if (val >= 8 * UNIT)
            return true;
        if (val >= 7 * UNIT)
            available |= (val & core) | top;
    }
    return pc(available) >= 14;
}
void check() {
    ++stats[6];
    if (!supports())
        return;
    screen();
}
// Among independent maximum-cardinality sets of high vertices choose one with
// maximum sum of degrees within that high set. Test all one-vertex exchanges.
bool allowed(int extras, int b, int c, int e, int r) {
    int k = pc(extras);
    if (k > (r == 3 ? 5 : 3))
        return false;
    if (pc(extras & b) > r || pc(extras & c) > r || pc(extras & e) > r)
        return false;
    if (r == 2 && (pc(extras & ~b) > 1 || pc(extras & ~c) > 1))
        return false;
    if (!k)
        return true;
    for (int t = extras; t; t &= t - 1) {
        int i = first(t), u = bit(i);
        int degree = pc(extras & a[i]) + !!(u & b) + !!(u & c) + !!(u & e);
        if (degree > r)
            return false;
        if (!(u & (b | c | e)))
            return false;
        if (!(u & (b | c)) && degree > pc(extras & e))
            return false;
        if (!(u & (c | e)) && degree > pc(extras & b))
            return false;
        if (!(u & (b | e)) && degree > pc(extras & c))
            return false;
    }
    return true;
}
void mixed(int r) {
    // The last vertex may see earlier insertions.
    int top = 0;
    for (int i = 0; i < 15; i++)
        if (d[i] == 5)
            top |= bit(i);
    choices.clear();
    independent(r, bit(15) - 1, 0);
    for (int c : choices) {
        if (r == 6 && pc(c & top) > 1)
            continue;
        add(15, c);
        check();
        undo(15);
    }
}
void process() {
    ++epoch;
    int h = 0, z = 0, y = 0;
    for (int i = 0; i < n; i++) {
        d[i] = pc(a[i]);
        if (d[i] == 4)
            h |= bit(i);
        if (d[i] == 3)
            z |= bit(i);
        if (d[i] == 2)
            y |= bit(i);
    }
    if ((extend_size == 57 || extend_size == 66) && (pc(h) > 2 || (pc(h) == 2 && !edges(h))))
        return;
    ++stats[1];
    int r = extend_size;
    while (r >= 10)
        r /= 10;
    choices.clear();
    independent(r, bit(n) - 1, 0);
    vector<int> masks = choices;
    for (size_t i = 0; i < masks.size(); i++) {
        int b = masks[i];
        if ((extend_size == 5 || extend_size == 56 || extend_size == 57) && pc(b & h) > 1)
            continue;
        if (extend_size == 55 && pc(b & h) > 2)
            continue;
        if (extend_size == 555 && pc(b & h) > 3)
            continue;
        add(n, b);
        if (n == 15)
            check();
        else if (extend_size == 56 || extend_size == 57 || extend_size == 67)
            mixed(extend_size % 10);
        else
            for (size_t j = 0; j <= i; j++) {
                int c = masks[j];
                if (r == 5 && (b & c & h))
                    continue;
                if (extend_size == 55 && !allowed(((b | c) & h) | (b & c & z), b, c, 0, 2))
                    continue;
                if (extend_size == 555 &&
                    (pc((b & h) | (b & c & z)) > 3 || pc((c & h) | (b & c & z)) > 3))
                    continue;
                add(n + 1, c);
                if (n == 14)
                    check();
                else if (extend_size == 556)
                    mixed(6);
                else
                    for (size_t k = 0; k <= j; k++) {
                        int e = masks[k];
                        if ((e & h & (b | c)) || (e & b & c & z))
                            continue;
                        int extras = (h & (b | c | e)) | (z & ((b & c) | (b & e) | (c & e))) |
                                     (y & b & c & e);
                        if (!allowed(extras, b, c, e, 3))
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
#ifndef CHECK_SCREEN
int main(int argc, char **argv) {
    if (argc != 4)
        throw invalid_argument("order, final edges, degree of added vertices");
    n = stoi(argv[1]);
    M = stoi(argv[2]);
    extend_size = stoi(argv[3]);
    int core_edges = 33;
    for (int q = extend_size; q; q /= 10)
        core_edges -= q % 10;
    if (M != 33 || !((n == 13 && (extend_size == 555 || extend_size == 556)) ||
                     (n == 14 && (extend_size == 55 || extend_size == 56 || extend_size == 57 ||
                                  extend_size == 66 || extend_size == 67)) ||
                     (n == 15 && extend_size >= 5 && extend_size <= 7)))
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
        if (edges(bit(n) - 1) != core_edges)
            throw logic_error("edge count");
        process();
    }
    if (!cin.eof() || !cout.flush())
        throw runtime_error("I/O");
    cerr << stats[0] << " " << stats[1] << " " << stats[6] << " ";
    for (int i = 2; i < 6; i++)
        cerr << stats[i] << (i == 5 ? '\n' : ' ');
}
#endif
