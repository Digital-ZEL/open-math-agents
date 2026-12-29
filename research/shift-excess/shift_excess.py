"""Certify a formula at every label count by two endpoint comparisons."""
from distinct_shifts import _domain, check_assignment, shift_kernel


def shift_excess(shifts, count=None, lower=0, window_states=60000):
    """Test constancy of the excess over the cheapest consecutive originals.

    This runs a separate check on the actual input, independent of results.txt.
    An exact constant supplies a witness template for all counts at least m.
    """
    if type(shifts) is not list:
        raise ValueError("shifts must be a list")
    m = len(shifts)
    _domain(m if count is None else count,lower,shifts,None,None)
    if count is not None and count<m:
        raise ValueError("an example needs count at least the number of shifts")
    if 0 in shifts:
        return dict(status="infeasible",reason="a zero shift repeats its label")
    small = shift_kernel(m,0,shifts,window_states=window_states)
    q = len(small["model"]["shifts"])
    last = max(m,5*q-4)
    large = small if m==last else shift_kernel(last,0,shifts,window_states=window_states)

    def endpoint(k,result):
        base = k*(k-1)//2
        value = result["minimum"]
        return dict(count=k,excess=None if value is None else value-base,
                    excess_at_least=result["lower_bound"]-base)

    first,end = endpoint(m,small),endpoint(last,large)
    out = dict(min_count=m,stabilizes_by=last,retained_shifts=q,first=first,last=end,
               excess=None,minimum=None,lower=lower,example_count=count)
    if first["excess"] is None or end["excess"] is None:
        out.update(status="inconclusive",reason="an endpoint search returned only bounds")
        return out
    delta = first["excess"]
    if delta<end["excess"]:
        raise ValueError("endpoint costs violate monotonicity")
    if delta>end["excess"]:
        out.update(status="decreases",reason="the excess is strictly smaller at the last endpoint")
        return out
    pairs = small["witness"]["pairs"]
    if small["witness"]["unpaired"]:
        raise ValueError("unexpected singles at the first count")
    out.update(status="constant",excess=delta,template=pairs,
               formula="k*(2*a+k-1)//2 + excess for all k >= min_count and all integer a")
    if count is None:
        return out
    move = lower+count-m
    w = dict(pairs=[[x+move,y+move] for x,y in pairs],
             unpaired=[[lower,move-1]] if count>m else [])
    value = check_assignment(count,lower,shifts,w)
    if value!=count*(2*lower+count-1)//2+delta:
        raise ValueError("translated witness has the wrong cost")
    out.update(witness=w,minimum=value)
    return out
