// Count exact load profiles only. No mask search for m=39.
#define main prefix_program
#include "prefix.cpp"
#undef main
#include <fstream>
int main() {
    ifstream input("core10.txt");
    string g;
    m = 39;
    for (id = 0; id < 12172; id++) {
        if (!(input >> g))
            throw runtime_error("missing core");
        if (!readcore(g))
            continue;
        profiles.clear();
        gena(0, 0);
        if (!profiles.empty())
            cout << id << " " << e << " " << profiles.size() << "\n";
    }
    if (input >> g || !cout.flush())
        throw runtime_error("stream error");
    return 0;
}
