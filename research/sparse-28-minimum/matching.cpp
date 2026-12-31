// Five disjoint pairs of full vertices. Enumerate ordered support rows
// after sorting the two sides, the rows, and the point histories.
#include <algorithm>
#include <cstdlib>

#include <iostream>

using namespace std;
using ll = long long;
int pc(int x) { return __builtin_popcount(unsigned(x)); }
int bit(int i) { return 1 << i; }
int first(int x) { return __builtin_ctz(unsigned(x)); }
const int N = 18, G = (1 << N) - 1;
int mask[10], rest[5], can[6][18], miss[6][18], twins[6], forced[6];
ll nodes[6], tested[6], passed[6], done[6];
void leaf() {
    cout << "V";
    for (int m : mask)
        cout << " " << m;
    cout << " " << forced[5] << '\n';
}
// Masks use the least bit for the first point. Signs 0,1,2 denote left, right, omitted.
bool check(int k, int a, int b, int w) {
    int j = k - 1;
    for (int i = 0; i < 2 * j; i++)
        if (!(a & mask[i]) || !(b & mask[i]))
            return false;
    ++tested[k];
    int low = forced[j];
    for (int i = 0; i < 18; i++) {
        int n = can[k][i] = can[j][i] & ~(bit(i) & a ? a : bit(i) & b ? b : 0);
        int z = miss[k][i] = miss[j][i] + bool(w & bit(i));
        if (pc(n) < 3 + z) {
            if (z || pc(n) < 2)
                return false;
            low |= bit(i);
        }
    }
    if (pc(low) > 2)
        return false;
    for (int s = low; s; s &= s - 1) {
        int i = first(s);
        if (miss[k][i] || !(can[k][i] & ~low) || (low & ~(can[k][i] | bit(i))))
            return false;
    }
    forced[k] = low;
    ++passed[k];
    mask[2 * j] = a;
    mask[2 * j + 1] = b;
    rest[j] = w;
    for (int i = 0; i < k; i++) {
        int z = rest[i], u = first(z), v = first(z & (z - 1));
        int maxC = 26 - miss[k][u] - miss[k][v] + bool(can[k][u] & bit(v));
        if (maxC < 22)
            return false;
        for (int side = 0; side < 2; side++) {
            int A = mask[2 * i + side], B = mask[2 * i + 1 - side];
            int p = 0, q = 0, sum = 0;
            for (int h = A; h; h &= h - 1) {
                int r = first(h), v = pc(can[k][r] & B);
                sum += v;
                q = max(q, min(p, v));
                p = max(p, v);
            }
            if (sum - p - q < 16)
                return false;
        }
        for (int h = z; h; h &= h - 1) {
            int r = first(h);
            if (!(can[k][r] & mask[2 * i]) || !(can[k][r] & mask[2 * i + 1]))
                return false;
        }
    }
    return true;
}
bool lex(int x, int y, int a, int b) {
    int change = (x ^ a) | (y ^ b);
    if (!change)
        return true;
    int v = change & -change;
    return (x & v) || (!(a & v) && (y & v));
}
bool initialOK(int k, int w, int side) {
    // Earlier omissions increase the minimum degree. A zero in the new
    // coordinate forces a neighbor on each side of that coordinate.
    int low = forced[k];
    for (int t = side; t; t &= t - 1) {
        int j = first(t);
        int d = pc(can[k][j] & ~side);
        if (d < 3 + miss[k][j]) {
            if (miss[k][j] || d < 2)
                return false;
            low |= bit(j);
        }
    }
    for (int t = w; t; t &= t - 1)
        if (pc(can[k][first(t)]) < 4 + miss[k][first(t)])
            return false;
    return pc(low) <= 2;
}

void next(int k);
void gen(int k, int left, int a, int b, int w) {
    int x = 8 - pc(a), y = 8 - pc(b), z = 2 - pc(w);
    if (!left) {
        ++nodes[k + 1];
        if (k && (!lex(mask[2 * k - 2], mask[2 * k - 1], a, b) || !lex(a, b, b, a)))
            return;
        if (!check(k + 1, a, b, w))
            return;
        ++done[k + 1];
        if (k == 4) {
            leaf();
            return;
        }
        twins[k + 1] = twins[k] & ~(a ^ (a >> 1)) & ~(b ^ (b >> 1));
        next(k + 1);
        return;
    }
    if (k >= 2) {
        if (!lex(a, b, b, a))
            return;
        if (!initialOK(k, w, a) || !initialOK(k, w, b))
            return;
        // A missing intersection must remain possible.
        for (int i = 0; i < 2 * k; i++) {
            int need = (!(a & mask[i])) + (!(b & mask[i]));
            if (pc(left & mask[i]) < need)
                return;
        }
    }
    int start = first(left);
    int end = min(18, first((~twins[k]) & left) + 1);
    int n = end - start;
    int block = (bit(n) - 1) << start;
    int more = left ^ block;
    for (int u = max(0, n - y - z); u <= min(n, x); u++) {
        int here = (bit(u) - 1) << start;
        for (int v = max(0, n - u - z); v <= min(y, n - u); v++) {
            int there = (bit(v) - 1) << (start + u);
            gen(k, more, a | here, b | there, w | (block ^ here ^ there));
        }
    }
}
void next(int k) { gen(k, G, 0, 0, 0); }
int main() {
    for (int i = 0; i < 18; i++)
        can[0][i] = G ^ bit(i);
    twins[0] = bit(17) - 1;
    next(0);
    for (int j = 1; j <= 5; j++)
        cout << "C " << j << " " << nodes[j] << " " << tested[j] << " " << passed[j] << " "
             << done[j] << endl;
    return !cout.flush();
}
