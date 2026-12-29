"""Apply ordered batches of exclusions to an independently supplied list.
Checks external inventory accounting only. Replay Lean for proof validity.
"""
from pathlib import Path
import argparse,hashlib,json

def require(ok, why):
    if not ok:
        raise ValueError(why)

def digest(raw):
    return hashlib.sha256(raw).hexdigest()

def encode(entries):
    return ''.join(str(m)+'\n' for m in sorted(entries)).encode('ascii')

def step(order, raw, cases, report):
    require(type(order) is int and order in (13,14), 'invalid order')
    require(isinstance(report,dict) and type(report.get('order')) is int and
            order==report['order'], 'wrong order')
    masks=set(map(int,raw.splitlines()))
    require(masks and all(0<=m<2**55 for m in masks) and raw==encode(masks),
            'expected sorted unique decimal masks')
    require(digest(raw)==report.get('input_sha256'),'prior fingerprint')
    require(type(cases) is list and cases, 'empty batch')
    for row in cases:
        require(type(row) is list and len(row)==3 and type(row[0]) is int,'case format')
        require(row[0] in masks,'absent or repeated mask')
        masks.remove(row[0])
    for key,count in [('added',len(cases)),('previous',len(masks)+len(cases)),('remaining',len(masks))]:
        require(type(report.get(key)) is int and count==report[key],'wrong '+key)
    out=encode(masks)
    require(digest(out)==report.get('sha256'),'result fingerprint')
    return out

def unique(pairs):
    obj=dict(pairs)
    require(len(obj)==len(pairs),'duplicate field')
    return obj

def apply(order, raw, folder):
    def read(name):
        return json.loads((folder/name).read_bytes(),object_pairs_hook=unique)
    return step(order,raw,read('cases.json'),read('audit.json'))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('order',type=int,choices=[13,14])
    p.add_argument('prior',type=Path)
    p.add_argument('folders',type=Path,nargs='+')
    p.add_argument('--write',type=Path)
    a=p.parse_args()
    raw=a.prior.read_bytes()
    for folder in a.folders:
        raw=apply(a.order,raw,folder)
        print(folder.name,len(raw.splitlines()),digest(raw))
    if a.write:
        with a.write.open('xb') as f:
            f.write(raw)
