from pathlib import Path
import json,sys
folder=Path(sys.argv[1])
omit={r[1] for r in json.load(open(sys.argv[2]))}
for n in (13,14):
 for x in map(int,open(folder/f'remaining{n}.txt')):
  if n!=13 or x not in omit:print(n,x)
