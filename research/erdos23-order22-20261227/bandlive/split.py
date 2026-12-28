from pathlib import Path
import sys
for n in sys.argv[1:]:
 s=Path('Fast'+n+'.lean').read_text().replace('Fast'+n,'Split'+n)
 a=s.index('def packed : List Nat := [')+len('def packed : List Nat := [')
 b=s.index(']',a)
 raw=[int(x) for x in s[a:b].split(',')]
 body=''
 xs=[]
 for j in range(0,len(raw),8):
  x=f'chunk{j}'
  xs.append(x)
  body+=f'def {x} := ({raw[j:j+8]} : List Nat).map Compact64.unpack\ntheorem ok{j} : {x}.all Aligned.valid = true := by decide +kernel\n'
 body+='def rows := '+' ++ '.join(xs)+'\ntheorem checked : rows.all Aligned.valid = true := by\n  simp only [rows,List.all_append,'+', '.join('ok'+x[5:] for x in xs)+',Bool.and_self]\n'
 s=s[:s.index('def packed')]+body+s[s.index('def moves'):]
 Path('Split'+n+'.lean').write_text(s)
