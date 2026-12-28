from pathlib import Path
def rows(n,what):
 return Path(f'../ten/{what}{n}.txt').read_text().split()
with open('live.jobs','w') as f:
 for n in (13,14):
  dead=set(rows(n,'dead'))
  print(n,next(m for m in rows(n,'remaining') if m not in dead),file=f)
Path('live.moves').write_text('')
