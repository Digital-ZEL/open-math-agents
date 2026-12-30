// Cross-check the shared screen using direct subset enumeration.
#define CHECK_SCREEN
#include "screen.cpp"
#include <array>
#include <set>
#include <sstream>
int main() {
    string line;
    int done = 0;
    set<array<int, 16>> seen;
    int count = 0, spread_checks = 0;
    while (getline(cin, line)) {
        istringstream in(line);
        array<int, 16> key{};
        for (int &x : key)
            in >> x;
        if (!seen.insert(key).second)
            continue;
        M = 33;
        fill(bydegree, bydegree + 8, 0);
        for (int i = 0; i < 16; ++i) {
            a[i] = key[i];
            d[i] = pc(a[i]);
            bydegree[d[i]] |= bit(i);
        }
        int maxima = 0, live = 0, possible = 0;
        vector<int> cols, del;
        for (int m = 1; m <= ALL; ++m) {
            int s = pc(m);
            if (s == 5 && edges(ALL ^ m) < 13)
                del.push_back(m);
            if (edges(m))
                continue;
            maxima = max(maxima, s);
            if (s == 7)
                live |= m;
            int reached = m;
            for (int q = m; q; q &= q - 1)
                reached |= a[first(q)];
            if (reached == ALL && s <= 8)
                cols.push_back(m);
        }
        for (n = 13; n <= 15; n++) {
            ++epoch;
            if (supports() != (maxima >= 8 || pc(live) >= 14))
                throw logic_error("support");
            ++spread_checks;
        }
        pool.clear();
        maximal(ALL, 0, 0);
        pool.erase(remove_if(pool.begin(), pool.end(),
                             [](int c) { return !deletions(5, M + pc(c) - 13, c); }),
                   pool.end());
        sort(pool.begin(), pool.end());
        vector<int> ref;
        for (int c : cols) {
            bool ok = true;
            for (int m : del)
                if (edges(ALL ^ m) + 1 + pc(c & ~m) < 14) {
                    ok = false;
                    break;
                }
            if (ok)
                ref.push_back(c);
        }
        if (pool != ref)
            throw logic_error("pool");
        if (!spread() || !mandatory())
            throw logic_error("terminal screening");
        for (int j = 0; j < 9; j++) {
            int c;
            in >> c;
            if (!binary_search(ref.begin(), ref.end(), c))
                throw logic_error("membership");
            possible++;
        }
        if (possible != 9)
            throw logic_error("column count");
        count += ref.size();
        ++done;
    }
    cout << done << " distinct residuals, " << count << " admissible columns, " << spread_checks
         << " independent-set union comparisons. All matched.\n";
    return done != 3087;
}
