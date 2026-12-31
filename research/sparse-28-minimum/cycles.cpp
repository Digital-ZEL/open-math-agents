// Assign independent supports to a fixed graph on the full vertices.
// The stream contains all labeled catalogue representatives at the given order.
#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
int pc(int x) { return __builtin_popcount((unsigned)x); }
int first(int x) { return __builtin_ctz((unsigned)x); }
int bit(int i) { return 1 << i; }
using V = vector<int>;
int f, p, G, tag, base, dd, g[28], owners[28], demand[28], mask[28], groups[28], fillfreq[28],
    twin[28], minq;
V pool[11];
int freeof[1 << 18];
long long nodes[28], runs[5], records;
void check() {
    runs[4]++;
    for (int i = 0; i < f; i++) {
        int reach = g[i] | bit(i);
        for (int t = g[i]; t; t &= t - 1)
            reach |= g[first(t)];
        for (int j = 0; j < p; j++)
            if (mask[j] & bit(i))
                reach |= mask[j];
        if (reach != G)
            return;
    }
    ++records;
    cout << "R " << base << " " << tag << " " << dd;
    for (int i = 0; i < p; i++)
        cout << " " << mask[i];
    cout << "\n";
}
void assign(int i, int must, int skip) {
    ++nodes[i];
    if (i == p) {
        check();
        return;
    }
    int dis = 0;
    for (int t = owners[i] & (bit(i) - 1); t; t &= t - 1)
        dis |= mask[first(t)];
    if ((dis & must) || f - pc(dis) < demand[i])
        return;
    for (int m : pool[demand[i]]) {
        if (m & (dis | skip) || (must & ~m))
            continue;
        if (twin[i] >= 0 && m < mask[twin[i]])
            continue;
        // Orient the detached edge toward the unique double deficit.
        if (f == 17 && (i < 3 || i == 9) && !(m & dd))
            continue;
        bool good = true;
        for (int j = 0; j < i; j++)
            if (!(owners[i] & bit(j)) && !(mask[j] & m))
                good = false;
        if (!good)
            continue;
        mask[i] = m;
        // Check each full row as soon as all its full neighbors are assigned.
        for (int j = 0; j <= i; j++)
            if ((owners[j] >> i) == 1 || (j == i && !(owners[j] >> i))) {
                int u = freeof[mask[j]];
                for (int t = owners[j]; t; t &= t - 1)
                    u &= ~mask[first(t)];
                if (u) {
                    good = false;
                    break;
                }
            }
        if (!good)
            continue;
        int left = 0, forced = 0;
        for (int k = 0; k < f; k++) {
            int count = fillfreq[k] - ((m >> k) & 1);
            int possible = groups[i + 1];
            if (count > possible) {
                good = false;
                break;
            }
            if (!count)
                left |= bit(k);
            if (count > groups[i + 2])
                forced |= bit(k);
        }
        if (!good)
            continue;
        for (int t = m; t; t &= t - 1)
            fillfreq[first(t)]--;
        assign(i + 1, forced, left);
        for (int t = m; t; t &= t - 1)
            fillfreq[first(t)]++;
    }
}
void independent(int rem, int used, int size, int cover) {
    if (size >= minq) {
        pool[size].push_back(used);
        freeof[used] = G & ~(cover | used);
    }
    if (size >= 8)
        return;
    while (rem && pc(rem) + size >= minq) {
        int v = first(rem);
        rem &= rem - 1;
        independent(rem & ~g[v], used | bit(v), size + 1, cover | g[v]);
    }
}
void add(int x, int y) {
    owners[x] |= bit(y);
    owners[y] |= bit(x);
}
void test(V cycle) {
    fill(owners, owners + p, 0);
    fill(twin, twin + p, -1);
    if (cycle.empty()) {
        for (int i = 0; i < 3; i++) {
            add(i, 3 + 2 * i);
            add(i, 4 + 2 * i);
            if (i)
                twin[i] = i - 1;
            twin[4 + 2 * i] = 3 + 2 * i;
        }
        add(9, 10);
    } else {
        int pos = 0;
        for (int r : cycle) {
            for (int j = 0; j < r; j++) {
                add(pos + j, pos + (j + 1) % r);
                if (j)
                    twin[pos + j] = pos;
            }
            pos += r;
        }
    }
    for (int i = 0; i < p; i++)
        demand[i] = 9 - pc(owners[i]);
    for (int i = 0; i <= p + 1; i++)
        groups[i] = 0;
    for (int s = 0; s < bit(p); s++) {
        bool ok = true;
        for (int t = s; t; t &= t - 1)
            if (owners[first(t)] & s)
                ok = false;
        if (ok)
            for (int i = 0; i <= p; i++)
                groups[i] = max(groups[i], pc(s >> i));
    }
}
void run(string line) {
    if (int(line.size()) != 1 + (f * (f - 1) / 2 + 5) / 6 || line[0] != 63 + f)
        abort();
    fill(g, g + f, 0);
    int q = 0;
    for (int i = 0; i < f; i++)
        for (int j = 0; j < i; j++, q++)
            if ((line[1 + q / 6] - 63) >> (5 - q % 6) & 1)
                g[i] |= bit(j), g[j] |= bit(i);
    for (auto &x : pool)
        x.clear();
    independent(G, 0, 0, 0);
    ++runs[0];
    if (pool[7].empty() || (f == 17 && pool[8].empty()))
        return;
    runs[1]++;
    int all = 0;
    for (int k = 7; k <= 8; k++)
        for (int m : pool[k])
            all |= m;
    if (all != G)
        return;
    runs[2]++;
    for (int i = 0; i < f; i++)
        fillfreq[i] = 8 - pc(g[i]);
    if (f == 16) {
        // An independent six-set in a union of even cycles meets every edge.
        int forced = 0;
        for (int i = 0; i < f; i++)
            if (fillfreq[i] == 6)
                forced |= bit(i);
        bool yes = false;
        for (int x : pool[7])
            for (int y : pool[7])
                if (!(x & y) && !(forced & ~(x | y)))
                    yes = true;
        if (!yes)
            return;
        runs[3]++;
        dd = 0;
        assign(0, 0, 0);
    } else
        for (int i = 0; i < f; i++)
            if (pc(g[i]) == 3) {
                dd = bit(i);
                --fillfreq[i];
                assign(0, 0, 0);
                ++fillfreq[i];
            }
}
int main(int argc, char **argv) {
    if (argc != 2)
        return 1;
    tag = stoi(argv[1]);
    if ((tag < 0 || tag > 3) && tag != 17)
        return 1;
    f = tag == 17 ? 17 : 16;
    p = 28 - f;
    G = bit(f) - 1;
    minq = 7;
    V c;
    if (tag == 0)
        c = {12};
    if (tag == 1)
        c = {8, 4};
    if (tag == 2)
        c = {6, 6};
    if (tag == 3)
        c = {4, 4, 4};
    test(c);
    string x;
    while (cin >> x) {
        run(x);
        base++;
    }
    cout << "C " << tag;
    for (auto v : runs)
        cout << " " << v;
    cout << " " << records;
    for (int i = 0; i <= p; i++)
        cout << " " << nodes[i];
    cout << endl;
    return !cout.flush();
}
