import re,sys
from pathlib import Path
for n in sys.argv[1:]:
 s=Path(n+'.lean').read_text()
 a=s.index('def packed : List Nat := [')+len('def packed : List Nat := [')
 b=s.index(']',a)
 keys=[int(x)%2**78 for x in s[a:b].split(',')]
 s=s.replace(n,'Fast'+n)
 s=s.replace('theorem walked :',f'def keys : List Nat := {keys}\ntheorem linked : rows.map Prod.fst = keys := by decide +kernel\ntheorem walked :').replace('(rows.map Prod.fst) moves = true','keys moves = true').replace(' _ moves eq walked)', ' _ moves eq (by rw [linked]; exact walked))')
 Path('Fast'+n+'.lean').write_text(s)
