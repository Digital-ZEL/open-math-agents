from pathlib import Path
import hashlib,sys
def source(name,sha):
 s=Path('../seven/'+name+'.cpp').read_bytes()
 assert hashlib.sha256(s).hexdigest()==sha
 return s.decode()
s=source('wide','983f695ac6b7f65260e42f1a4d820728623162ef345102daf34c1cec6b605472')
m=source('moves','84647475598d1646805dd2a5548327d44042268054f0360c550e73eeabee775a')
extra='''
#include <atomic>
namespace direct {
''' + m[m.index('using Bits'):m.index('#ifndef UNIT')] + '''
}
std::atomic<unsigned long long> compared{0},parents{0};
// Full labeled rows, no hashing and no canonicalization.
template<class T> std::string raw(const T& s){
 std::string v(reinterpret_cast<const char*>(&s.front),sizeof(s.front));
 v.append(reinterpret_cast<const char*>(s.edge),s.n*sizeof(Bits));
 v.append(reinterpret_cast<const char*>(s.ban),s.n*sizeof(Bits));
 return v;
}
'''
s=s.replace('#ifndef UNIT',extra+'\n#ifndef UNIT')
s=s.replace('Search(s,w).advance([&](const State& h){','''
            direct::State other;
            other.n=s.n;other.front=s.front;
            std::copy_n(s.edge,N,other.edge);
            std::copy_n(s.ban,N,other.ban);
            std::vector<std::string> expected;
            direct::Search{other,w}.advance([&](const direct::State& x){expected.push_back(raw(x));});
            parents.fetch_add(1,std::memory_order_relaxed);
            Search(s,w).advance([&](const State& h){
                auto pos=std::find(expected.begin(),expected.end(),raw(h));
                if(pos==expected.end()){std::cerr<<"extra child"<<std::endl;std::exit(7);}
                *pos=std::move(expected.back());
                expected.pop_back();
                compared.fetch_add(1,std::memory_order_relaxed);
''')
s=s.replace('next[bucket].emplace(std::move(key));\n            });','''next[bucket].emplace(std::move(key));
            });
            if(!expected.empty()){std::cerr<<"missing child"<<std::endl;std::exit(8);}''')
assert 'missing child' in s
s=s.replace('std::cout<<"exhausted"', 'std::cerr<<parents.load()<<" "<<compared.load()<<std::endl;std::cout<<"exhausted"')
s=s.replace('num_threads(2)','num_threads(6)')
s=s.replace('if(argc==3&&(guard||step==std::stoi(argv[2]))){','if(argc==3){std::sort(curr.begin(),curr.end());')
s=s.replace('if(!out || std::rename("wide.tmp","wide.bin")) return 4;', 'if(!out || std::system("sha256sum wide.tmp | cut -c1-64 >> digests")) return 4;')
if len(sys.argv)>1:s=s.replace('                save(h);','                if(sub)save(h);')
print(s)
