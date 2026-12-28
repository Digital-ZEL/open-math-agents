from pathlib import Path as P
import generate,sys
if not __debug__:raise RuntimeError("Enable assertions")
keys=P("t14.left").read_text().splitlines()
assert len(keys)==len(set(keys))==9
assert set(keys)<=set(P(sys.argv[1]).read_text().splitlines())
for g,s in zip(keys,P('t14.w').read_text().splitlines(),strict=True):
 assert s.split()[0]==g and ord(g[0])==77
 assert generate.check(s)[-1]>0
end=P('t14.log').read_text().splitlines()[-1]
assert end=='summary 6794307 9 66732017'
assert int(P('pilot.count').read_text().splitlines()[-1].split()[1])==int(end.split()[1])
print(end,'all nine have positive margins and prior table membership')
