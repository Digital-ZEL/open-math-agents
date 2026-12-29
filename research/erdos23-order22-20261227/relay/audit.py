"""Reconcile the named Lean masks, exact input inventories and externally supplied queue."""
from pathlib import Path as P
import json,re,hashlib,csv,sys

def need(condition,why):
 if not condition:raise ValueError(why)

def read_numbers(path):
 lines=path.read_text().splitlines()
 nums=list(map(int,lines))
 need(sorted(set(nums))==nums and all(0<=v<2**55 for v in nums),'invalid inventory')
 return set(nums)

def audit(dest,previous,src):
 b=json.load(open(dest/'accepted.json'))
 queued=list(csv.DictReader((previous/'Erdos23-after-Laurel-queue.csv').open()))
 keys={(int(r['order']),int(r['mask_decimal'])) for r in queued}
 need(len(keys)==len(queued)==328,'wrong queue')
 report={}
 for n,prev,old,count in [(13,'Juniper',4495,82583),(14,'Laurel',1752,92889)]:
  before=read_numbers(previous/f'Erdos23-{prev}-remaining.txt')
  need(len(before)==count,'wrong input count')
  added=[]
  for name,(cost,masks) in b.items():
   need(re.fullmatch('Front1[34]B[0-9]{3}',name),'module name')
   if not name.startswith('Front'+str(n)):continue
   text=(src/(name+'.lean')).read_text()
   need(f'def roots : List Nat := {masks}' in text,'list mismatch')
   need([int(m) for m in re.findall(r'PrefixTree.slice H 11 = (?:Direct)?Joint.unpack (\d+) :=',text)]==masks,'theorem mismatch')
   need(all((n,m) in keys for m in masks),'unknown candidate')
   need('import '+name+'\n' in (dest/'Relay.lean').read_text(),'missing import')
   added.extend(masks)
  new=set(added)
  need(len(new)==len(added) and new<=before and new==read_numbers(dest/f'new{n}.txt'),'overlap or unexpected mask')
  remain=before-new
  need(remain==read_numbers(dest/f'remaining{n}.txt'),'incorrect difference')
  report[n]=dict(previous=len(before),new=len(new),excluded=old+len(new),remaining=len(remain),
                  pending=sum(nn==n and k not in new for nn,k in keys))
 return report
if __name__=='__main__':
 print(json.dumps(audit(*map(P,sys.argv[1:])),indent=2))
