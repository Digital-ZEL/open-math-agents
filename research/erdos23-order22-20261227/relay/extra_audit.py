"""Check supplemental exclusions separately from the combined Lean statement."""
from pathlib import Path as P
from audit import audit,read_numbers,need
import csv,json,sys
def reconcile(d,prior):
 read_cache={n:read_numbers(d/f'remaining{n}.txt') for n in (13,14)}
 result=audit(d,prior,d)
 queue=list(csv.DictReader((prior/'Erdos23-after-Laurel-queue.csv').open()))
 pending={(int(r['order']),int(r['mask_decimal'])) for r in queue if int(r['mask_decimal']) in read_cache[int(r['order'])]}
 extra=json.loads((d/'supplement.json').read_text())
 for k,m in extra.items():
  need(k in ['Front13B075','Front13B076'] and type(m)==int and (13,m) in pending,'unexpected supplemental mask')
  s=(d/(k+'.lean')).read_text()
  need('def roots : List Nat := ['+str(m)+']' in s and 'theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧\n    PrefixTree.slice H 11 = Joint.unpack '+str(m)+' :=' in s,'wrong theorem')
  need(k in (d/'modules.txt').read_text().splitlines(),'missing module')
  pending.remove((13,m))
 need(read_cache[13]-set(extra.values())==read_numbers(d/'after13.txt'),'wrong final inventory')
 need(len(pending)==sum(r['pending'] for r in result.values())-len(extra),'wrong pending count')
 print(json.dumps(dict(combined=sum(r['new'] for r in result.values()),separate=len(extra),pending=sorted(pending),remaining13=len(read_cache[13])-len(extra),remaining14=len(read_cache[14]))))
if __name__=='__main__':
 d,prior=map(P,sys.argv[1:])
 reconcile(d,prior)
