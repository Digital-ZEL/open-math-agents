from pathlib import Path
import json,sys
if not __debug__:raise RuntimeError
active=set(map(int,Path(sys.argv[1]).read_text().split()))
dead={int(m) for n,m,*_ in map(str.split,Path(sys.argv[2]).read_text().splitlines()) if n=='13'}
new=set(map(int,json.loads(Path('moves.json').read_text())))
assert len(active)==87142 and len(dead)==2735 and dead<=active
old=set(map(int,json.loads(Path(sys.argv[3]).read_text())))
assert len(new)==len(old)==4 and not new&old
assert (new|old)<=active-dead and len(active-dead-new-old)==84399
