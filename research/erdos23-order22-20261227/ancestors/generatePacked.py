from pathlib import Path as P
if not __debug__:raise RuntimeError
codes=[]
for i in range(329):
 codes.extend(int(t) for t in P(f'Batch{i:03}.lean').read_text().split('List Nat := [')[1].split(']')[0].split(','))
keys=[v%(1<<78) for v in codes]
assert keys==sorted(set(keys)) and len(keys)==63027
P('codes.actual').write_text(''.join(f'{x}\n' for x in codes))
