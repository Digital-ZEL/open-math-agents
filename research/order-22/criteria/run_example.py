import json,sys
from pathlib import Path
base=Path(__file__).resolve().parent
sys.path.insert(0,str(base/'scripts'))
from workflows import execute
g=json.loads((base/'examples/ten-to-half.json').read_text())
r=execute('ten-to-half',g)['result']
def count(s):
    return sum(i in s and j in s for i,j in g['edges'])
assert all(count(set(g['seed'])|{x})==10 for x in set(range(22))-set(g['seed']))
assert len(set(r['subset']))==11 and count(set(r['subset']))==r['edge_count']<=9
print(json.dumps(r,indent=2))
