// Search over the full vertices' supports with two marked endpoints.
// Input is a checked deficit word supplied by cases.py. See README.md.
#include <algorithm>
#include <utility>

#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using ll = long long;
using V = vector<int>;
int pc(int t) { return __builtin_popcount((unsigned)t); }
int idx(int t) { return __builtin_ctz((unsigned)t); }
int bit(int j) { return 1 << j; }
int floorB, f, p, t0, G, dd, low, total, P, Q, W, na, nb, n, nx, w1, w2, s[28];
int wt[4096], charge[14];
int D(int z) { return wt[z]; }
int def(int j) { return charge[j]; }
ll cnt[32];
struct Part {
    V masks;
    int extra = 0;

    int freq[14] = {};
};
vector<Part> wing(int own, int other, int cap) {
    V options;
    for (int a = 1; a <= G; a++)
        if (!(a & other) && low <= D(a) && D(a) <= cap && pc(a) < 9)
            options.push_back(a);
    vector<Part> out;
    // Minimize over all orders of the unmarked supports. Give the smallest
    // labels in each weight class to the points in the earliest row.
    V cur;
#ifdef AUDIT
    // Independently minimize over every permutation of equally weighted
    // points, sorting the rows numerically for each such relabeling.
    V points;
    for (int t = own; t; t &= t - 1)
        points.push_back(idx(t));
    vector<V> maps;
    V perm = points;
    do {
        bool ok = true;
        for (size_t i = 0; i < perm.size(); i++)
            if (def(perm[i]) != def(points[i]))
                ok = false;
        if (!ok)
            continue;
        V image(G + 1);
        for (int m : options) {
            image[m] = m & W;
            for (size_t i = 0; i < perm.size(); i++)
                if (m & bit(points[i]))
                    image[m] |= bit(perm[i]);
        }
        maps.push_back(move(image));
    } while (next_permutation(perm.begin(), perm.end()));
#endif
    auto go = [&](auto &&self, int start, int remain) -> void {
        if (remain < 0)
            return;
        if (int(cur.size()) == 8 - pc(other)) {
#ifdef AUDIT
            V tmp(cur.size());
            for (const auto &image : maps) {
                for (size_t i = 0; i < tmp.size(); i++)
                    tmp[i] = image[cur[i]];
                sort(tmp.begin(), tmp.end());
                if (tmp < cur)
                    return;
            }
#else
            V tmp = cur;
            do {
                int at[14], len = 0;
                for (int t = own; t; t &= t - 1)
                    at[len++] = idx(t);
                auto cmp = [&](int x, int y) {
                    if (def(x) != def(y))
                        return def(x) < def(y);
                    for (int m : tmp)
                        if (((m >> x) ^ (m >> y)) & 1)
                            return (m & bit(x)) != 0;
                    return false;
                };
                for (int i = 1; i < len; i++)
                    for (int j = i; j && cmp(at[j], at[j - 1]); j--)
                        swap(at[j], at[j - 1]);
                bool less = false;
                for (int i = 0; i < int(tmp.size()); i++) {
                    int a = tmp[i] & W;
                    for (int j = 0; j < len; j++)
                        if (tmp[i] & bit(at[j]))
                            a |= bit(j + idx(own));
                    if (a != cur[i]) {
                        less = a < cur[i];
                        break;
                    }
                }
                if (less)
                    return;
            } while (next_permutation(tmp.begin(), tmp.end()));
#endif
            Part u;
            u.masks = {own};
            u.masks.insert(u.masks.end(), cur.begin(), cur.end());
            for (int m : u.masks) {
                u.extra += D(m) - low;
                for (int j = m; j; j &= j - 1) {
                    u.freq[idx(j)]++;
                }
            }
            out.push_back(u);
            return;
        }
        for (int i = start; i < int(options.size()); i++) {
            int m = options[i];
            cur.push_back(m);
            self(self, i, remain - D(m) + low);
            cur.pop_back();
        }
    };
    go(go, 0, total - D(own) - D(other) + 2 * low - 2 * floorB);
    return out;
}
int initial[4096], baseN, remP[14], demand[28], toWing[4096], choice[4096];
int freeGraph, limb;
int colLower[14];
bool pairBound(int rem) {
    int a = 0, cross = 0, peak[2] = {}, runner[2] = {};
    for (int i = 0; i < n; i++) {
        if (i == 0 || i == na)
            continue;
        int val = pc(s[i] & (i < na ? P : Q));
        a += val;
        int b = 0;
        for (int j = 0; j < n; j++)
            if (j != 0 && j != na && !(s[i] & s[j]))
                b++;
        cross += b;
        val += b;
        int k = i >= na;
        runner[k] = max(runner[k], min(peak[k], val));
        peak[k] = max(peak[k], val);
    }
    for (int v = P | Q; v; v &= v - 1) {
        int i = idx(v), val = 8 - (def(i) - 1) - remP[i] - 1;
        int k = !(Q & bit(i));
        runner[k] = max(runner[k], min(peak[k], val));
        peak[k] = max(peak[k], val);
    }
    int C0 = a + cross / 2;
    limb = max({22, 16 + peak[0] + runner[0], 16 + peak[1] + runner[1]}) - C0;
    limb = max(limb, 0);
    return rem >= 2 * limb;
}
ll calls[11];
void finishD(int start, int *d, int *remain) {
    int i = start;
    while (i < f && !remain[i])
        i++;
    if (i == f) {
        ++cnt[14];
        for (int x = 0; x < 28; x++)
            for (int y = 0; y < x; y++)
                if (bool(d[x] & d[y]) == bool(d[x] & bit(y)))
                    return;
        ++cnt[15];
        cout << "R " << t0 << " " << w1 << " " << w2 << " " << dd;
        for (int j = 0; j < 28; j++)
            cout << " " << d[j];
        cout << "\n";
        return;
    }
    int m = 0;
    for (int j = i + 1; j < f; j++)
        if (remain[j] && !(d[i] & d[j]))
            m |= bit(j);
    if (pc(m) < remain[i])
        return;
    for (int x = m; x; x = (x - 1) & m)
        if (pc(x) == remain[i]) {
            bool ok = true;
            for (int t = x; t; t &= t - 1)
                if (d[idx(t)] & x)
                    ok = false;
            if (!ok)
                continue;
            d[i] |= x;
            for (int t = x; t; t &= t - 1) {
                int j = idx(t);
                d[j] |= bit(i);
                --remain[j];
            }
            finishD(i + 1, d, remain);
            for (int t = x; t; t &= t - 1) {
                int j = idx(t);
                d[j] ^= bit(i);
                ++remain[j];
            }
            d[i] ^= x;
        }
}
void output_all() {
    int g[28] = {};
    for (int i = 0; i < p; i++) {
        g[i + f] = s[i];
        for (int x = s[i]; x; x &= x - 1)
            g[idx(x)] |= bit(i + f);
        for (int j = 0; j < p; j++)
            if (!(s[i] & s[j]))
                g[i + f] |= bit(j + f);
        if (pc(g[i + f]) != 9)
            abort();
    }
    finishD(0, g, remP);
}

void endStage(int k, int slack) {
    cnt[11]++;
    if (k != p)
        abort();
    int cost = 0, twice = 0;
    for (int i = 0; i < f; i++)
        cost += def(i) * remP[i], twice += remP[i];
    if (cost != slack || twice % 2)
        abort();
    if (twice / 2 < limb)
        return;
    ++cnt[12];
    for (int j = 0; j < f; j++) {
        int adj = 0;
        for (int i = 0; i < k; i++)
            if (s[i] & bit(j))
                adj |= s[i];
        if (pc(G & ~(adj | bit(j))) < remP[j])
            return;
    }
    ++cnt[13];
    output_all();
}
int canUse[16][4096];

void solve(int k, int *items, int size, int slack, int links) {
    const int l = k - n, r = p - k;
    ++calls[l];
    if (!r) {
        endStage(k, slack);
        return;
    }
    int zero = 0, ones = 0, force = 0, block = 0;
    for (int j = 0; j < k; j++) {
        if (!demand[j])
            zero |= bit(j);
        if (demand[j] == r)
            ones |= bit(j);
    }
    // A pair already sharing a full neighbor is unavailable inside D.
    // At a row with no remaining full neighbors, each missing point
    // needs a common neighbor among current full rows or in D.
    int banned[12] = {};
    for (int i = 0; i < k; i++)
        for (int t = s[i]; t; t &= t - 1)
            banned[idx(t)] |= s[i];
    for (int done = zero; done; done &= done - 1) {
        int a = s[idx(done)], covered = a;
        for (int j = 0; j < k; j++)
            if (!(s[j] & a))
                covered |= s[j];
        for (int t = G & ~covered; t; t &= t - 1) {
            int v = idx(t);
            if (!remP[v] || !(a & ~banned[v]))
                return;
        }
    }
    int fixed = 0, lim[14];
    for (int j = 0; j < f; j++) {
        int h = r;
        for (int i = 0; i < k; i++)
            if (s[i] & bit(j))
                h = min(h, r - demand[i]);
        lim[j] = max(0, remP[j] - h);
        if (lim[j] > pc(G & ~(banned[j] | bit(j))))
            return;
        fixed += lim[j] * def(j);
        if (!remP[j])
            block |= bit(j);
    }
    if (fixed > slack)
        return;
    for (int j = 0; j < f; j++)
        if ((remP[j] + 1 - r) * def(j) + fixed - lim[j] * def(j) > slack)
            force |= bit(j);
    if (slack < 2 * limb)
        return;
    int *ok = canUse[l], h = 0, counts[28] = {}, maxreach = -1;
    for (int i = 0; i < size; i++) {
        int m = items[i];
        if ((m & block) || (force & ~m))
            continue;
        int ext = D(m) - low;
        if (ext > slack - max(fixed, 2 * limb))
            continue;
        int c = toWing[m];
        for (int j = n; j < k; j++)
            if (!(s[j] & m))
                c |= bit(j);
        if ((c & zero) || (ones & ~c))
            continue;
        int d0 = 9 - pc(m) - pc(c);
        if (d0 < 0 || d0 >= r)
            continue;
        int need = fixed;
        for (int t = m; t; t &= t - 1) {
            int j = idx(t);
            need += def(j) * max(0, remP[j] + d0 - r - lim[j]);
        }
        if (need + ext > slack)
            continue;
        if (pc(c) > links)
            continue;
        for (int t = c; t; t &= t - 1)
            counts[idx(t)]++;
        ok[h++] = m;
        maxreach = max(maxreach, pc(c));
    }
    if (!h || r * maxreach < links)
        return;
    int best = h, at = -1;
    bool missing = false;
    for (int j = 0; j < k; j++)
        if (demand[j] && demand[j] < r) {
            if (!counts[j] || counts[j] == h)
                return;
            if (counts[j] < best) {
                at = j;
                best = counts[j];
                missing = false;
            }
            if (h - counts[j] < best) {
                at = j;
                best = h - counts[j];
                missing = true;
            }
        }

    // Try each member of the chosen mandatory group in reverse order.
    // Repetitions are allowed. Remove each tried member before the next branch.
    int len = h;
    for (int i = h - 1; i >= 0; i--) {
        int m = ok[i];
        if (at >= 0 && bool(m & s[at]) != missing)
            continue;
        int load = D(m) - low, c = toWing[m];
        for (int j = n; j < k; j++)
            if (!(s[j] & m))
                c |= bit(j);
        s[k] = m;
        for (int t = m; t; t &= t - 1)
            --remP[idx(t)];
        for (int t = c; t; t &= t - 1)
            --demand[idx(t)];
        demand[k] = 9 - pc(m) - pc(c);
        solve(k + 1, ok, len, slack - load, links - pc(c) + demand[k]);
        for (int t = m; t; t &= t - 1)
            ++remP[idx(t)];
        for (int t = c; t; t &= t - 1)
            ++demand[idx(t)];
        ok[i] = ok[--len];
    }
}

void stage(int rem, int sp) {
    if (!pairBound(rem))
        return;
    limb = max(limb, floorB);
    ++cnt[3];
    int forbid = 0, must = 0;
    for (int j = 0; j < n; j++) {
        if (!demand[j])
            forbid |= bit(j);
        if (demand[j] == nx)
            must |= bit(j);
    }
    int fixed = 0;
    for (int j = 0; j < f; j++) {
        int lim = nx;
        for (int i = 0; i < n; i++)
            if (s[i] & bit(j))
                lim = min(lim, nx - demand[i]);
        int charge = max(0, remP[j] - lim);
        fixed += charge * def(j);
        colLower[j] = charge;
    }
    if (fixed > rem)
        return;
    ++cnt[4];
    int mcount = 0, allW = 0;
    for (int k = 0; k < baseN; k++) {
        int z = initial[k];
        if (D(z) - low > rem - 2 * limb)
            continue;
        int a = 0;
        for (int j = 0; j < n; j++)
            if (!(z & s[j]))
                a |= bit(j);
        if ((a & forbid) || (must & ~a))
            continue;
        if (t0 >= 6 && (a & (bit(na) - 1)) && (a >> na))
            continue;
        int need = 9 - pc(z) - pc(a);

        if (need < 0 || need >= nx || need < freeGraph - (nx - 1) * (nx - 1) / 4)
            continue;
        int m = fixed;
        bool pass = true;
        for (int j = z; j; j &= j - 1) {
            int v = idx(j);
            if (!remP[v])
                pass = false;
            m += def(v) * max(0, remP[v] - (nx - need) - colLower[v]);
        }
        if (!pass || m > rem)
            continue;
        choice[mcount++] = z;
        toWing[z] = a;
        allW |= a;
    }
    if (!mcount || (bit(n) - 1) & ~(allW | forbid))
        return;
    ++cnt[5];
    cnt[6] += mcount;
    int mx = 0;
    for (int i = 0; i < mcount; i++)
        mx = max(mx, pc(toWing[choice[i]]));
    if (nx * mx < sp)
        return;
    ++cnt[7];
#ifdef AUDIT
    reverse(choice, choice + mcount);
#endif
    solve(n, choice, mcount, rem, sp);
}
void attempt(const Part &a, const Part &b) {
    int rem = total - a.extra - b.extra;
    if (rem < 2 * floorB)
        return;
    ++cnt[0];
    int rp = 0, rq = 0;
    for (int j = 0; j < f; j++) {
        remP[j] = 9 - def(j) - a.freq[j] - b.freq[j];
        if (remP[j] < 0)
            return;
        if (P & bit(j))
            rp += remP[j];
        if (Q & bit(j))
            rq += remP[j];
    }
    if (rp < nx || rq < nx)
        return;
    ++cnt[1];
    copy(a.masks.begin(), a.masks.end(), s);
    copy(b.masks.begin(), b.masks.end(), s + na);
    int links = 0;
    for (int i = 0; i < n; i++) {
        int h = 9 - pc(s[i]);
        for (int j = 0; j < n; j++)
            if (!(s[i] & s[j])) {
                if (D(s[i]) + D(s[j]) > w1 + w2)
                    return;
                h--;
            }
        if (h < 0 || h > nx)
            return;
        demand[i] = h;
        links += h;
    }

    ++cnt[2];
    freeGraph = (nx * (9 - low) - links - rem + 2 * floorB) / 2;
    if (freeGraph > nx * nx / 4)
        return;
    stage(rem, links);
}
void run(string key) {
    int mid = 0;
    int masks[3] = {};
    f = 0;
    dd = 0;
    for (char c : key) {
        if (c == '-') {
            mid++;
            continue;
        }
        if (mid > 2 || f >= 12 || c < '1' || c > '4')
            abort();
        charge[f] = c - '0';
        if (c > '1')
            dd |= bit(f);
        masks[mid] |= bit(f++);
    }
    G = bit(f) - 1;
    p = 28 - f;
    for (int i = 1; i <= G; i++)
        wt[i] = wt[i & (i - 1)] + charge[idx(i)];
    P = masks[0];
    Q = masks[1];
    W = masks[2];
    t0 = D(G) / 2;
    w1 = D(P);
    w2 = D(Q);
    low = t0 - 1;
    na = 9 - pc(Q);
    nb = 9 - pc(P);
    n = na + nb;
    nx = p - n;
    total = -low * p;
    for (int i = 0; i < f; i++)
        total += def(i) * (9 - def(i));
    floorB = f == 12 ? 6 : f == 11 ? 1 : 0;
    bool symmetry = key.substr(0, pc(P)) == key.substr(1 + pc(P), pc(Q));
    baseN = 0;
    for (int m = 1; m <= G; m++) {
        if (!(m & P) || !(m & Q) || D(m) < low)
            continue;
        if (D(m) <= w1 && pc(m) < 9)
            initial[baseN++] = m;
    }
    if (nx < 1 || nx > 10 || p > 20 || mid != 2 || !P || !Q || pc(P) > 8 || pc(Q) > 8 || t0 < 4 ||
        t0 > 7)
        abort();
    auto a = wing(P, Q, w1), b = wing(Q, P, w2);
    if (symmetry && a.size() != b.size())
        abort();
    for (int i = 0; i < int(a.size()); i++)
        for (int j = 0; j < int(b.size()); j++)
            if (!symmetry || i <= j)
                attempt(a[i], b[j]);
    cout << "C " << key << " " << a.size() << " " << b.size();
    for (int i : {0, 1, 2, 3, 4, 5, 7, 11, 12, 13, 14, 15})
        cout << " " << cnt[i];
    cout << " " << nx;
    for (int i = 0; i <= nx; i++)
        cout << " " << calls[i];
    cout << endl;
}
int main(int argc, char **argv) {
    if (argc != 2)
        return 1;
    run(argv[1]);
    return !cout.flush();
}
