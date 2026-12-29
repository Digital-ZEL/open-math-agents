"""Validate the survey by an independent C++ recurrence, then check both overlaps."""
from pathlib import Path as P
import hashlib,sys,json,subprocess as sp,tempfile,re
if not __debug__:raise RuntimeError
prior,children,intersection,duo=map(P,sys.argv[1:])
assert hashlib.sha256(prior.read_bytes()).hexdigest()=='631e66e1c8e5005fc063afcd9f760813544c4b7a3b47f6f8faf8b21689f35fa8'
assert hashlib.sha256(children.read_bytes()).hexdigest()=='ccd9cfb7b8d719645ab9302ee4c9162fc86a0872d20d0a06bc54deca873235ac'
data=json.loads(P('survey.json').read_text())
c=data['counts']
with tempfile.TemporaryDirectory() as temp:
    exe=P(temp)/'scan'
    sp.run(['g++','-O3','-std=c++17','-Wall','-Wextra','-Werror','scan.cpp','-o',exe],check=True)
    result=sp.run([exe,children,prior],capture_output=True,check=True)
    assert list(map(int,result.stdout.split()))==data['rejected']
    assert list(map(int,result.stderr.split()))==[c['retained'],c['improved']]+[c.get('selected_'+str(i),0) for i in range(13)]
parents=set(map(int,prior.read_text().split()))
crown={m for m in map(int,intersection.read_text().split()) if m%(1<<55) in parents}
previous=list(map(int,duo.read_text().split()))
extra=list(map(int,re.search(r'def overlap : List Nat := \[(.*)\]',P('HazelJoint.lean').read_text())[1].split(',')))
assert len(previous)==7 and len(set(extra))==len(extra)==39
assert previous+extra==data['rejected']
assert len(crown)==1862 and crown.intersection(data['rejected'])==set(extra)
assert c['retained']-len(crown.union(data['rejected']))==1161029
print('Verified',c,'overlap',len(extra))
