// Row search using two prefix trees for possible independent neighborhoods.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
struct Node {
    int child[2] = {};
    int subset = 0;
};
using State = array<int, 9>;
int n, edges, columns, large, full, empty_row;
int adj[15], degree_of[15], demand[15], order[15];
vector<Node> tree;
vector<int> choices[512][10];
long long cores, visits, found;
string line;
int pop(int b) {
    return __builtin_popcount(unsigned(b));
}
int bit(int i) {
    return 1 << i;
}
void insert(int mask, int root) {
    int p = root;
    for (int i = 0; i < n; i++) {
        int y = (mask >> order[i]) & 1;
        if (!tree[p].child[y]) {
            tree[p].child[y] = int(tree.size());
            tree.emplace_back();
        }
        p = tree[p].child[y];
    }
    tree[p].subset = mask;
}
void subsets(int at, int mask, int neighbors, int k) {
    if (k == 7)
        insert(mask, 1);
    if (k == 8) {
        if ((neighbors | mask) == full)
            insert(mask, 2);
        return;
    }
    int target = (k < 7 ? 7 : 8);
    if (target == 8 && !large)
        return;
    for (int i = at; i <= n - (target - k); i++)
        if (!(neighbors & bit(i)))
            subsets(i + 1, mask | bit(i), neighbors | adj[i], k + 1);
}
void visit(int at, const State &state) {
    ++visits;
    if (at == n) {
        State sorted{};
        for (int c = 0; c < columns; c++)
            sorted[c] = tree[state[c]].subset;
        sort(sorted.begin(), sorted.begin() + columns);
        cout << line << " " << empty_row;
        for (int c = 0; c < columns; c++)
            cout << " " << sorted[c];
        cout << "\n";
        ++found;
        return;
    }
    int must = 0, free = 0, same = 0;
    for (int c = 0; c < columns; c++) {
        auto &node = tree[state[c]];
        if (c && state[c] == state[c - 1])
            same |= bit(c);
        if (!node.child[0]) {
            if (!node.child[1])
                return;
            must |= bit(c);
        } else if (node.child[1])
            free |= bit(c);
    }
    int k = demand[order[at]] - pop(must);
    if (k < 0 || k > pop(free))
        return;
    for (int subset : choices[free][k]) {
        int take = subset | must;
        if (take & same & ~(take << 1))
            continue;
        State next{};
        for (int c = 0; c < columns; c++)
            next[c] = tree[state[c]].child[take >> c & 1];
        visit(at + 1, next);
    }
}
void run() {
    for (int i = 0; i < n; i++) {
        demand[i] = 8 + (i == empty_row) - degree_of[i];
        if (demand[i] < 0 || demand[i] > columns)
            return;
        for (int h = 0; h < i; h++)
            if ((adj[i] & bit(h)) && demand[h] + demand[i] > columns)
                return;
    }
    State initial{};
    for (int i = 0; i < columns; i++)
        initial[i] = i < large ? 2 : 1;
    visit(0, initial);
}
int main() {
    for (int free = 0; free < 512; free++)
        for (int i = 0; i <= free; i++)
            if ((i & free) == i)
                choices[free][pop(i)].push_back(i);
    while (cin >> line) {
        n = line[0] - 63;
        if (n < 13 || n > 15 || int(line.size()) != 1 + (n * (n - 1) / 2 + 5) / 6)
            throw runtime_error("core format");
        ++cores;
        full = bit(n) - 1;
        edges = 0;
        fill(adj, adj + n, 0);
        int digit = 1, place = 32;
        for (int y = 0; y < n; y++)
            for (int x = 0; x < y; x++) {
                if ((line[digit] - 63) & place) {
                    adj[y] |= bit(x);
                    adj[x] |= bit(y);
                    edges++;
                }
                place >>= 1;
                if (!place) {
                    digit++;
                    place = 32;
                }
            }
        columns = edges > 23 ? 8 : 9;
        large = edges == 22 ? 5 : (edges == 23 || edges == 30 ? 4 : 0);
        int seen = 0;
        for (int i = 0; i < n; i++)
            degree_of[i] = pop(adj[i]);
        for (int i = 0; i < n; i++) {
            int best = -999;
            for (int v = 0; v < n; v++)
                if (!(seen & bit(v))) {
                    int score = 32 * pop(seen & adj[v]) - degree_of[v];
                    if (score > best)
                        best = score, order[i] = v;
                }
            seen |= bit(order[i]);
        }
        tree.clear();
        tree.resize(3);
        subsets(0, 0, 0, 0);
        if (large && !tree[2].child[0] && !tree[2].child[1])
            continue;
        if (edges == 21 || edges == 23)
            for (empty_row = 0; empty_row < n; empty_row++)
                run();
        else {
            empty_row = -1;
            run();
        }
    }
    cout.flush();
    if (!cout || !cin.eof())
        throw runtime_error("stream");
    cerr << cores << " " << visits << " " << found << "\n";
}
