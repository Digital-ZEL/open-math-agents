"""Build, check or query either family of exact prescribed intervals."""
import argparse
import json
from pathlib import Path
import odd_bridge as new
import odd_bands as prior
import early51


def select(n,a):
    new.parameters(n)
    new.require(type(a) is int, "integer first sum required")
    N = 3*n*n
    t = max(a,1-N-a)
    if n==51 and 1900<=t<=1957:
        return early51
    step = t-(N+29)//4
    return new if step==0 or 1<=step%27<=13 else prior


def combined(n,a,check_file=None,summary=False):
    source = select(n,a)
    info = source.formula(n,a)
    info["generator"] = source.__name__
    if summary:
        return info
    cells = source.construct(n,a) if check_file is None else json.loads(check_file.read_text())
    source.check(n,a,cells)
    return cells if check_file is None else info


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n",type=int)
    parser.add_argument("a",type=int)
    opt = parser.add_mutually_exclusive_group()
    opt.add_argument("--formula",action="store_true")
    opt.add_argument("--check",type=Path)
    args = parser.parse_args()
    try:
        print(json.dumps(combined(args.n,args.a,args.check,args.formula),separators=(",",":")))
    except ValueError as exc:
        parser.error(str(exc))
