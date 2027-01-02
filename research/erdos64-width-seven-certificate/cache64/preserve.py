from pathlib import Path
import hashlib,sys
s=Path('../seven/wide.cpp').read_bytes()
assert hashlib.sha256(s).hexdigest()=='983f695ac6b7f65260e42f1a4d820728623162ef345102daf34c1cec6b605472'
s=s.decode()
def change(a,b):
 global s
 assert s.count(a)==1,a
 s=s.replace(a,b)
change('struct State {', '''#include <atomic>
#include <cassert>
std::atomic<unsigned long long> saved{0};
struct State {''')
change('        return code;',r'''
        // Verify the actual chosen permutation and the decoder output.
        State decoded(code);
        assert(decoded.n==n);
        for(int i=0;i<n;i++){
            int u=id[i];
            assert(u>=0&&u<n&&inv[u]==unsigned(i)&&status(u)==decoded.status(i));
            Bits e=0,b=0;
            for(Bits m=decoded.edge[i];m;m&=m-1)e|=at(id[first(m)]);
            for(Bits m=decoded.ban[i];m;m&=m-1)b|=at(id[first(m)]);
            assert(e==edge[u]&&b==ban[u]);
        }
        return code;''')
change('                save(h);',r'''
                assert(h.n<=N && sizeOf(h.front)<=width);
                assert(sizeOf(h.edge[v])==3 && !h.status(v));
                // Reconstruct every row without using born, remaining or h.front.
                for(int i=0;i<h.n;i++){
                    bool created=i>=g.n&&i!=v;
                    assert(h.status(i)==(i!=v&&(g.status(i)||created)));
                    Bits e=g.edge[i],b=0;
                    if(i==v){
                        e|=sub;
                        for(int j=g.n;j<h.n;j++)if(j!=v)e|=at(j);
                    }else if(created||(sub&at(i)))e|=at(v);
                    if(g.status(i)&&i!=v){
                        for(Bits z=g.front;z;z&=z-1){
                            int j=first(z);
                            if(j!=i&&j!=v&&((g.ban[i]&at(j))||(defer&(at(i)|at(j)))))b|=at(j);
                        }
                    }
                    assert(h.edge[i]==e&&h.ban[i]==b);
                }
                saved.fetch_add(1,std::memory_order_relaxed);
                save(h);''')
change('Search(s,w).advance',r'''assert(s.n<=step+w && s.n+4<=N);
            assert(!step||s.front);
            for(int u=0;u<s.n;u++){
                assert(!(s.edge[u]&at(u))&&!(s.ban[u]&at(u)));
                if(s.status(u)){
                    assert(sizeOf(s.edge[u])>=1&&!(s.edge[u]&s.front));
                    assert(!(s.ban[u]&~s.front));
                }else assert(!s.ban[u]&&sizeOf(s.edge[u])==3);
            }
            Search(s,w).advance''')
change('std::cout<<"exhausted"', 'std::cerr<<saved.load()<<std::endl;std::cout<<"exhausted"')
change('num_threads(2)','num_threads(4)')
change('if(argc==3&&(guard||step==std::stoi(argv[2]))){','if(argc==3){std::sort(curr.begin(),curr.end());')
change('if(!out || std::rename("wide.tmp","wide.bin")) return 4;', 'if(!out || std::system("sha256sum wide.tmp | cut -c1-64 >> digests")) return 4;')
if len(sys.argv)>1:change('code.push_back(status(u));','code.push_back(0);')
print(s)
