from pathlib import Path
import hashlib,sys
b=Path('../seven/moves.cpp').read_bytes()
assert hashlib.sha256(b).hexdigest()=='84647475598d1646805dd2a5548327d44042268054f0360c550e73eeabee775a'
s=Path('../link64/links.cpp').read_text()
assert b.count(b'emit(h);')==1
s=s.replace('#include "../seven/moves.cpp"',b.decode().replace('emit(h);','emit(h,v,subset,skip,leaves);'))
s=s.replace('long count=0;', 'long count=0;vector<string> records(current.size());')
s=s.replace('Search{s,7}.advance([&](const State& h){','''vector<string> tags;
     Search{s,7}.advance([&](const State& h,int v,int subset,int skip,int leaves){
        tags.push_back(string{char(v),char(subset),char(skip),char(leaves)});
        // Reconstruct the update without the generator's connect helper.
        int size=s.n+(v==s.n)+leaves;
        Bits tgt=0,def=0;
        int j=0;
        for(int u=0;u<s.n;u++)if(s.status(u)){
          if((subset>>j)&1)tgt|=at(u);
          if(j<skip)def|=at(u);
          ++j;
        }
        require(h.n==size,"wrong size");
        Bits fresh=(at(size)-at(s.n))&~at(v);
        Bits kept=s.front&~at(v);
        require(h.front==(kept|fresh),"frontier disagreement");
        for(int x=0;x<size;x++){
          Bits edge=s.edge[x],ban=0;
          if(x==v)edge|=tgt|fresh;
          if((tgt|fresh)&at(x))edge|=at(v);
          if(kept&at(x)){
            ban=(s.ban[x]|((def&at(x))?kept:def))&kept&~at(x);
          }
          require(edge==h.edge[x]&&ban==h.ban[x],"descriptor mismatch");
        }''')
s=s.replace('auto& h=children[j].second;', 'records[i]+=tags[j];auto& h=children[j].second;')
s=s.replace('total+=current.size();','''ofstream out(string(argv[2])+"/M"+to_string(step),ios::binary);
   for(auto& r:records){require(r.size()<1024,"too many");out.put(r.size()/4);out<<r;}
   out.close();require(bool(out),"write error");
   total+=current.size();''').replace('argc==2?stoi','argc==3?stoi')
if len(sys.argv)>1:s=s.replace('if(j<skip)def','if(false)def')
print(s)
