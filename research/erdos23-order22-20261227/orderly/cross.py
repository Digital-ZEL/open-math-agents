from pathlib import Path
from ast import literal_eval
from mirror import tree
p=Path('quick.log').read_text()
assert p.startswith('(')
s=p.index('[',p.index('388'))
keys=literal_eval(p[s:])
assert keys==tree(9,7)
print('Exact match with the independent bit-mask generator on',len(keys),'labeled outputs')
Path('cases.checked').write_text(p[:s]+str(keys)+'\n')
