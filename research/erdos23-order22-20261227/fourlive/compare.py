from pathlib import Path
import json,sys
if not __debug__:raise RuntimeError
active=set(map(int,Path(sys.argv[1]).read_text().split()))
dead={int(m) for n,m,*_ in map(str.split,Path(sys.argv[2]).read_text().splitlines()) if n=='13'}
new=set(map(int,json.loads(Path('moves.json').read_text())))
assert len(active)==87142 and len(dead)==2735 and dead<=active
assert len(new)==4 and new<=active-dead and len(active-dead-new)==84403
