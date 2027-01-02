from pathlib import Path
import tempfile,subprocess
def run(exe):
 with tempfile.TemporaryDirectory() as tmp:
  d=Path(tmp)
  for f in ['L0','L1','L2','W0','W1']:(d/f).write_bytes((Path('certificate')/f).read_bytes())
  def test(msg):
   r=subprocess.run([exe,'2'],cwd=d,capture_output=True,text=True)
   assert r.returncode==(7 if msg else 0) and r.stderr.strip()==msg,r
   print(msg or 'valid prefix')
  test('')
  for file,offset,val,msg in [('W1',4,0,'wrong child key'),('W0',8,2,'invalid permutation'),('W0',4,1,'index'),('W0',0,7,'short permutation'),('W0',8,0,'wrong child key')]:
   p=d/file; old=p.read_bytes();b=bytearray(old)
   if offset==8 and val==0:b[8],b[11]=b[11],b[8]
   else:b[offset]=val
   if offset==0:b=b[:-1]
   p.write_bytes(b);test(msg);p.write_bytes(old)
  test('')
if __name__=='__main__':
 import sys
 run(str(Path(sys.argv[1]).resolve()))
