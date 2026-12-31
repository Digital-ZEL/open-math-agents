// Optional independent filter for the output of nauty-geng -tD9.
#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <string>
using namespace std;
int adj[15];
bool independent(int need, int avail) {
    if (need == 0)
        return true;
    while (__builtin_popcount((unsigned)avail) >= need) {
        int v = 31 - __builtin_clz((unsigned)avail);
        avail -= 1 << v;
        if (independent(need - 1, avail & ~adj[v]))
            return true;
    }
    return false;
}
int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    string s;
    long long read = 0, bounds = 0, kept = 0;
    while (cin >> s) {
        ++read;
        int n = s[0] - 63;
        if (n < 13 || n > 15 || int(s.size()) != 1 + (n * (n - 1) / 2 + 5) / 6)
            throw runtime_error("format");
        fill(adj, adj + n, 0);
        int e = 0;
        for (int v = 1, p = 0; v < n; v++)
            for (int u = 0; u < v; u++, p++)
                if (((s[1 + p / 6] - 63) << (p % 6)) & 32) {
                    adj[u] |= 1 << v;
                    adj[v] |= 1 << u;
                    ++e;
                }
        int d[15];
        for (int v = 0; v < n; v++)
            d[v] = __builtin_popcount((unsigned)adj[v]);
        bool ok = true;
        for (int v = 0; v < n && ok; v++)
            for (int z = adj[v]; z; z &= z - 1) {
                if (d[v] + d[__builtin_ctz((unsigned)z)] < (e < 28 ? 7 : 8)) {
                    ok = false;
                    break;
                }
            }
        if (!ok)
            continue;
        ++bounds;
        if (!independent(e == 21 || e == 28 ? 7 : 8, (1 << n) - 1))
            continue;
        ++kept;
        cout << s << '\n';
    }
    cout.flush();
    if (!cout || !cin.eof())
        throw runtime_error("stream");
    cerr << read << " " << bounds << " " << kept << "\n";
}
