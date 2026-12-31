#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
int ones(int m) { return __builtin_popcount((unsigned)m); }
int idx(int m) { return __builtin_ctz((unsigned)m); }
int bit(int i) { return 1 << i; }
int inner[6], inc[6], mask[22], deg[22], remaining[6];
long long profiles, degree, roots, nodes, leaves;
using Side = array<int, 22>;
void solve(Side possible, Side must, int level) {
    ++nodes;
    while (true) {
        auto before = possible, prior = must;
        for (int i = 0; i < 22; i++) {
            if (ones(possible[i]) < deg[i] || ones(must[i]) > deg[i] || (must[i] & ~possible[i]))
                return;
            if (ones(possible[i]) == deg[i]) {
                must[i] = possible[i];
                for (int t = must[i]; t; t &= t - 1)
                    must[idx(t)] |= bit(i);
            }
            if (ones(must[i]) == deg[i]) {
                for (int t = possible[i] & ~must[i]; t; t &= t - 1)
                    possible[idx(t)] &= ~bit(i);
                possible[i] = must[i];
            }
            for (int t = must[i]; t; t &= t - 1)
                possible[idx(t)] &= ~must[i];
        }
        for (int i = 0; i < 22; i++) {
            for (int j = 0; j < i; j++)
                if (!(mask[i] & mask[j])) {
                    if (!(possible[i] & possible[j])) {
                        must[i] |= bit(j);
                        must[j] |= bit(i);
                    }
                    if (ones(possible[i] | possible[j]) < deg[i] + deg[j]) {
                        possible[i] &= ~bit(j);
                        possible[j] &= ~bit(i);
                    }
                }
            for (int c = 0; c < 6; c++)
                if (!(mask[i] & (bit(c) | inner[c]))) {
                    int w = possible[i] & inc[c];
                    if (!w)
                        return;
                    if (!(w & (w - 1))) {
                        must[i] |= w;
                        must[idx(w)] |= bit(i);
                    }
                }
        }
        if (before == possible && prior == must)
            break;
    }
    if (!level)
        ++roots;
    int best = 999, at = -1;
    for (int i = 0; i < 22; i++)
        if (possible[i] != must[i]) {
            int len = ones(possible[i] ^ must[i]), left = deg[i] - ones(must[i]);
            int score = min(left, len - left) * 30 + len;
            if (score < best)
                at = i, best = score;
        }
    if (at < 0) {
        ++leaves;
        if (leaves < 3) {
            cerr << "G";
            for (int m : mask)
                cerr << " " << m;
            for (int m : must)
                cerr << " " << m;
            cerr << "\n";
        }
        return;
    }
    int i = at, j = idx(possible[i] ^ must[i]);
    Side included = must;
    included[i] |= bit(j);
    included[j] |= bit(i);
    solve(possible, included, level + 1);
    possible[i] &= ~bit(j);
    possible[j] &= ~bit(i);
    solve(possible, must, level + 1);
}
void generate(int i, int j, int n) {
    if (i == 6) {
        if (n != 22)
            throw logic_error("incidences");
        ++profiles;
        Side allowed = {};
        for (int u = 0; u < 22; u++) {
            deg[u] = 9 - ones(mask[u]);
            for (int v = 0; v < 22; v++)
                if (u != v && !(mask[u] & mask[v]))
                    allowed[u] |= bit(v);
            if (ones(allowed[u]) < deg[u])
                return;
        }
        ++degree;
        fill(inc, inc + 6, 0);
        for (int v = 0; v < 22; v++)
            for (int c = 0; c < 6; c++)
                if (mask[v] & bit(c))
                    inc[c] |= bit(v);
        solve(allowed, {}, 0);
        return;
    }
    if (!remaining[i]) {
        generate(i + 1, i + 2, n);
        return;
    }
    for (int v = j; v < 6; v++)
        if (remaining[v] && !(inner[i] & bit(v))) {
            mask[n] = bit(i) + bit(v);
            --remaining[i];
            --remaining[v];
            generate(i, v, n + 1);
            ++remaining[i];
            ++remaining[v];
        }
}
int main() {
    int id, w, b;
    while (cin >> id >> w >> b) {
        fill(inner, inner + 6, 0);
        for (int j = 0; j < b; j++) {
            int e;
            cin >> e;
            for (int k = 0; k < 6; k++)
                if (e & bit(k))
                    inner[k] |= e ^ bit(k);
        }
        int n;
        cin >> n;
        for (int j = 0; j < n; j++)
            cin >> mask[j];
        for (int i = 0; i < 6; i++)
            for (int j = 0; j < i; j++)
                if (!(inner[i] & bit(j)) && !(inner[i] & inner[j])) {
                    int p = bit(i) + bit(j);
                    bool covered = false;
                    for (int r = 0; r < n; r++)
                        if ((mask[r] & p) == p)
                            covered = true;
                    if (!covered)
                        mask[n++] = p;
                }
        bool ok = true;
        for (int i = 0; i < 6; i++) {
            remaining[i] = 8 - ones(inner[i]);
            for (int j = 0; j < n; j++)
                remaining[i] -= bool(mask[j] & bit(i));
            if (remaining[i] < 0)
                ok = false;
        }
        profiles = degree = roots = nodes = leaves = 0;
        if (ok)
            generate(0, 1, n);
        cout << id << " " << w << " " << profiles << " " << degree << " " << roots << " " << nodes << " "
             << leaves << endl;
    }
}
