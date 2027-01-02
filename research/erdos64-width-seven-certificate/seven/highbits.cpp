#define UNIT
#include "wide.cpp"
#include <cassert>
#ifdef NDEBUG
#error assertions required
#endif

int main(){
    for(int i=0;i<N;++i) {
        assert(first(at(i))==i);
        assert(sizeOf(at(i))==1);
        assert(sizeOf(at(i)-1)==i);
    }
    for(int base:{0,33,47,63,64,90}){
        State s;
        s.n=base+34;
        for(int i=base;i<base+33;++i){
            s.edge[i]|=at(i+1);
            s.edge[i+1]|=at(i);
        }
        s.edge[base]|=at(base+2);
        s.edge[base+2]|=at(base);
        s.front=at(base)|at(base+31)|at(base+33);
        s.ban[base]=at(base+33);
        s.ban[base+33]=at(base);
        Bits pool=(at(base+33)-at(base+1))&~at(base+31);
        assert(s.exact(base,base+31,31,pool));
        assert(!s.exact(base,base+31,31,pool&~at(base+1)));
        assert(s.exact(base,base+31,30,pool&~at(base+1)));
        auto key=s.pack();
        State t(key);
        assert(t.pack()==key);
        int degree=0,blocked=0;
        for(int j=0;j<t.n;++j){
            degree+=sizeOf(t.edge[j]);
            blocked+=sizeOf(t.ban[j]);
        }
        assert(t.n==s.n&&sizeOf(t.front)==3&&degree==68&&blocked==2);
    }
    // High-index edge code and maximum lower-neighbour ban code.
    std::string raw(126,'\0');
    raw[124]=1;
    raw[125]=1;
    raw.push_back(char(4+123));
    raw.push_back(char(130+124));
    State t(raw);
    assert(t.edge[125]==at(123)&&t.edge[123]==at(125));
    assert(t.ban[125]==at(124)&&t.ban[124]==at(125));
    std::cout<<"wide masks, 6 translated path traps, high unsigned edge and ban labels passed\n";
}
