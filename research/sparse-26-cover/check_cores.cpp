// Compute the revised two-case core list with balanced fees and all ordered splits.
// Reuse the independent checker's decoder. The greedy order does not affect totals.
#define main independent_program
#include "independent.cpp"
#undef main
#include <map>
#include <fstream>
int main() {
    m = 38;
    ifstream src("core10.txt");
    map<pair<int, int>, int> counts;
    string line;
    for (int i = 0; i < 12172; i++) {
        if (!(src >> line))
            throw runtime_error("missing core");
        m = 39;
        bool feasible = decode(line);
        if (!feasible) {
            m = 38;
            feasible = decode(line);
        }
        if (!feasible)
            continue;
        int bound[1024] = {};
        for (int u = 1; u <= Z; u++) {
            int total = 0, k = count1(u);
            bound[u] = need[u];
            if (k > 1) {
                for (int j = 0; j < 10; j++)
                    if (u & unit(j))
                        total += bound[u - unit(j)];
                bound[u] = max(bound[u], (total + k - 2) / (k - 1));
            }
            for (int t = (u - 1) & u; t; t = (t - 1) & u)
                bound[u] = max(bound[u], bound[t] + bound[u - t]);
            if (2 * bound[u] > room[u]) {
                feasible = false;
                break;
            }
        }
        if (!feasible)
            continue;
        int e = inside[Z];
        for (int r : {38, 39})
            if (r - e <= 31 && bound[Z] <= r - e) {
                counts[{r, e}]++;
                cout << i << " " << r << " " << e << " " << bound[Z] << "\n";
            }
    }
    if (src >> line)
        throw runtime_error("extra graphs");
    for (auto entry : counts)
        cerr << entry.first.first << " " << entry.first.second << " " << entry.second << "\n";
    if (!cout.flush())
        throw runtime_error("output failed");
    return 0;
}
