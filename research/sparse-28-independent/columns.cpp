// Complete independent neighborhoods by columns and find a sparse extension.
#include <algorithm>
#include <climits>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
int n, e, j, f, t, a;
int A[16], d[16], w[16], W[16], sel[16];
long long cnt[10];
int bit(int i) {
    return 1 << i;
}
int first(int m) {
    return __builtin_ctz(m);
}
int sizeM(int m) {
    return __builtin_popcount(m);
}
vector<int> lists[2];
int all;
void gen(int S, int avail) {
    if (sizeM(S) + sizeM(avail) < 7)
        return;
    if (sizeM(S) >= 7) {
        if (sizeM(S) == 7 || t) {
            int T = all ^ S;
            bool ok = true;
            for (int b = T; b; b &= b - 1) {
                int x = first(b);
                if (w[x] == j || (sizeM(S) == 8 && !(A[x] & S))) {
                    ok = false;
                    break;
                }
                for (int c = A[x] & T; c; c &= c - 1)
                    if (w[x] + w[first(c)] == j) {
                        ok = false;
                        break;
                    }
                if (!ok)
                    break;
            }
            if (ok)
                lists[sizeM(S) - 7].push_back(S);
        }
        if (sizeM(S) == 8 || !t)
            return;
    }
    while (avail) {
        int x = first(avail);
        avail &= avail - 1;
        if (w[x])
            gen(S | bit(x), avail & ~A[x]);
    }
}
int bad(int left) {
    for (int x = 0; x < n; x++) {
        if (W[x] < 0 || W[x] > left)
            return 1;
        for (int c = A[x] & ((1 << x) - 1); c; c &= c - 1)
            if (W[x] + W[first(c)] > left)
                return 1;
    }
    return 0;
}
int H[28], N;
string key;
int answer;
// H consists of the light core followed by the sorted independent columns.
// Search only 11- and 12-sets, with two or three deficient vertices to add.
bool extend(int U, int remaining, int k, int inside, int hits) {
    if (inside > 15)
        return false;
    if (k >= 11) {
        int extra = (14 - k) * hits + (k == 11 && f == 5 ? 6 : 0);
        if (f * inside + extra < 16 * f) {
            answer = U;
            return true;
        }
        if (k == 12)
            return false;
    }
    while (sizeM(remaining) + k >= 11 && remaining) {
        int x = first(remaining);
        remaining ^= bit(x);
        if (extend(U | bit(x), remaining, k + 1, inside + sizeM(H[x] & U), hits + 9 - sizeM(H[x])))
            return true;
    }
    return false;
}
void emit() {
    vector<int> masks(sel, sel + j);
    sort(masks.begin(), masks.end());
    N = n + j;
    copy(A, A + n, H);
    for (int c = 0; c < j; c++) {
        H[n + c] = masks[c];
        for (int m = masks[c]; m; m &= m - 1)
            H[first(m)] |= bit(n + c);
    }
    if (!extend(0, bit(N) - 1, 0, 0, 0))
        throw runtime_error("no extension at " + key);
    cout << key << " " << a;
    for (int mask : masks)
        cout << " " << mask;
    cout << " " << answer << "\n";
    ++cnt[17 - sizeM(answer)];
}
void rec(int k, int pos, int force = -1) {
    ++cnt[4];
    if (k == j) {
        emit();
        return;
    }
    auto &v = lists[k < t];
    if (k >= t && force < 0) {
        int best = INT_MAX;
        for (int i = 0; i < n; i++)
            if (W[i]) {
                int score = 0;
                for (int b : v)
                    if (b & bit(i))
                        ++score;
                if (score < best)
                    best = score, force = i;
            }
        if (force < 0)
            throw logic_error("missing demand");
    }
    for (int h = pos; h < (int)v.size(); h++) {
        if (force >= 0 && !(v[h] & bit(force)))
            continue;
        int S = v[h];
        for (int z = S; z; z &= z - 1)
            --W[first(z)];
        sel[k] = S;
        if (!bad(j - k - 1)) {
            if (k + 1 < t)
                rec(k + 1, h);
            else if (force >= 0 && W[force])
                rec(k + 1, h, force);
            else
                rec(k + 1, 0);
        }
        for (int z = S; z; z &= z - 1)
            ++W[first(z)];
    }
}
void go() {
    ++cnt[1];
    for (int i = 0; i < n; i++)
        W[i] = w[i] = 8 + (i == a) - d[i];
    if (bad(j))
        return;
    ++cnt[2];
    lists[0].clear();
    lists[1].clear();
    gen(0, all);
    if (!lists[0].size() || (t && !lists[1].size()))
        return;
    ++cnt[3];
    rec(0, 0);
}
int main() {
    string s;
    while (cin >> s) {
        ++cnt[0];
        key = s;
        n = s[0] - 63;
        if (n < 13 || n > 15 || int(s.size()) != 1 + (n * (n - 1) / 2 + 5) / 6)
            throw runtime_error("core format");
        e = 0;
        all = (1 << n) - 1;
        fill(A, A + n, 0);
        fill(d, d + n, 0);
        for (int z = 0, v = 1; v < n; v++)
            for (int u = 0; u < v; u++, z++)
                if ((s[1 + z / 6] - 63) >> (5 - z % 6) & 1)
                    A[u] |= 1 << v, A[v] |= 1 << u, ++d[u], ++d[v], ++e;
        j = (e >= 28 ? 8 : 9);
        f = 28 - j - n;
        t = f == 5 ? (e == 22 ? 5 : 4) : 0;
        if (e == 21 || e == 23) {
            for (a = 0; a < n; a++)
                go();
        } else {
            a = -1;
            go();
        }
    }
    cout.flush();
    if (!cout || !cin.eof())
        throw runtime_error("stream");
    cerr << cnt[0] << " " << cnt[4] << " " << cnt[5] << " " << cnt[6] << "\n";
}
