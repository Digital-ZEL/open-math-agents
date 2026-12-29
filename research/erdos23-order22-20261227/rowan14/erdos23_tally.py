"""Check one recursive exclusion batch's row and subset counts against its hint paths."""
from pathlib import Path
from collections import Counter
import json,sys
from erdos23_chain import unique,require

def validate(n,rows,counts):
    require(type(n) is int and n in (13,14),'order')
    require(type(rows) is list and rows,'rows')
    require(type(counts) is dict and all(type(v) is int and v>=0 for v in counts.values()),'counts')
    levels=Counter()
    seen=set()
    improvements=0
    for m,children,hints in rows:
        require(type(m) is int and 0<=m<2**55 and m not in seen,'root')
        require(type(children) is int and children>0 and type(hints) is list,'case')
        seen.add(m)
        paths=set()
        descents={(11,m)}
        for k,c,s in hints:
            require(type(k) is int and 11<=k<n,'depth')
            require(type(c) is int and 0<=c<2**(k*(k+1)//2) and (k,c) not in paths,'child')
            paths.add((k,c))
            if s is None:
                require(k+1<n,'descent at leaf')
                descents.add((k+1,c))
                levels[k+1]+=1
            else:
                require(type(s) is str and len(s)>0 and len(s)%2==0,'move')
                improvements+=1
        for k,c in paths:
            require((k,c%(1<<(k*(k-1)//2))) in descents,'orphan hint')
    require(counts.get('descent')==sum(levels.values()),'descents')
    require(counts.get('improved')==improvements,'improvements')
    expected={f'level{k}':v for k,v in levels.items()}
    require({k:v for k,v in counts.items() if k.startswith('level')}==expected,'levels')
    require(counts['eligible']==sum(counts[k] for k in ('descent','improved','empty','range')),'partition')
    total=len(seen)*2048+sum(v*2**k for k,v in levels.items())
    require(counts['subsets']==total,'subsets')
    return total

if __name__=='__main__':
    for directory in sys.argv[1:]:
        def read(f):return json.loads((Path(directory)/f).read_bytes(),object_pairs_hook=unique)
        report=read('audit.json')
        rows=read('cases.json')
        require(len(rows)==report['added'],'batch size')
        print(Path(directory).name,validate(report['order'],rows,report['audit']))
