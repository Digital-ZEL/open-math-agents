from audit import audit,P,sys
inventory=P(sys.argv[1])
src=P('SweepCertificate.lean').read_text()
data=P('sufficient.json').read_text()
for corruption,reason in [(src.replace('(1, 0)','(0, 1)',1),'edge orientation'),(src.replace('(1, 0),','',1),'mask'),(src.replace('{1,2,3,4,5,6}', '{1,2,3,4,5}',1),'side')]:
 try:audit(inventory,corruption,data)
 except ValueError as e:
  if str(e)!=reason:raise
  print('Rejected',reason)
 else:raise RuntimeError('corruption accepted')
