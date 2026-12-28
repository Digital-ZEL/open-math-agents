from witness import decode,Path
import tempfile,subprocess as sp
if not __debug__:raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
def data(f):return (root/f).read_text().splitlines()
rows=[]
for fam,opt in [('families.txt','optimal.txt'),('extra.txt','extra-optimal.txt')]:
    for record,c in zip(data(fam),data(opt),strict=True):
        rows.append(' '.join(map(str,[int(c.split()[1]),*decode(record)[2]])))
with tempfile.TemporaryDirectory() as tmp:
    p=Path(tmp)/'exhaust'
    sp.run(['g++','-O3','-march=native','-std=c++17',root/'exhaust.cpp','-o',p],check=True)
    sp.run([p],input='\n'.join(rows)+'\n',text=True,check=True)
