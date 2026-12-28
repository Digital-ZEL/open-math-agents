import json
from pathlib import Path as P
d=json.loads(P('summary.json').read_bytes())
s=d['total']
assert [i['i'] for i in d['shards']]==list(range(500))
assert all(i['exceptions']<=i['graphs'] for i in d['shards'])
lines=['import Std','/-! Arithmetic on the recorded shard counts. No graph enumeration in this theorem. -/','namespace Ledger14','set_option maxRecDepth 50000','set_option maxHeartbeats 80000000']
for name in ('graphs','exceptions','terms','checks'):
 lines.append('def '+name+' : List Nat := '+str([i[name] for i in d['shards']]))
lines.append('''theorem counts :
    graphs.length = 500 ∧ exceptions.length = 500 ∧ terms.length = 500 ∧ checks.length = 500 ∧
    graphs.sum = 387874004 ∧ exceptions.sum = 22313 ∧ terms.sum = 3179667939 ∧
    checks.sum = 8595857907 ∧ graphs.sum - exceptions.sum = 387851691 ∧
    exceptions.sum = 19569 + 2744 ∧ graphs.sum + 18838128 = 406712132 ∧
    checks.sum + 321077971 = 8916935878 := by decide +kernel
end Ledger14''')
P('Ledger14.lean').write_text('\n'.join(lines)+'\n')
