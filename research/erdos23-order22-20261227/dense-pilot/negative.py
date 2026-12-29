from audit import *
t=Path('DensePoolPilot.lean').read_text()
inv=Path(sys.argv[1]).read_text()
assert audit(t,inv)==json.loads(Path('audit.json').read_text())
for src,why in [(t.replace('Equiv.swap 11 12','Equiv.swap 11 11',1),'permutation mismatch'),(t.replace('15472, 14462','15472, 14463',1),'wrong maximal sets'),(t.replace('19523871597541657331300738646743549036478590','19523871597541657331300738646743549036478591',1),'matrix mismatch')]:
 try:audit(src,inv)
 except ValueError as e:
  assert str(e)==why
  print('Rejected',why)
 else:raise ValueError('bad input accepted')
