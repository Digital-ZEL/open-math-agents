"""Fit integer-affine progression families to aligned observations, then decide the fitted law.

The inference step interpolates candidate formulas. A proof is only about these
explicit formulas, never about an unknown process that supplied the examples.
"""
from fractions import Fraction
from affine_identity import affine_identity, verify


def need(condition, message):
    if not condition:
        raise ValueError(message)


def solve(matrix,k):
    """Exact Gauss-Jordan elimination with many right-hand sides."""
    m = [[Fraction(x) for x in row] for row in matrix]
    for j in range(k):
        pivot = next((i for i in range(j,len(m)) if m[i][j]),None)
        need(pivot is not None,"parameter samples do not determine a unique affine law")
        m[j],m[pivot] = m[pivot],m[j]
        c = m[j][j]
        m[j] = [a/c for a in m[j]]
        for i,row in enumerate(m):
            if i!=j and row[j]:
                m[i] = [a-row[j]*b for a,b in zip(row,m[j],strict=True)]
    need(not any(any(row) for row in m[k:]),"observations disagree with every affine fit")
    need(all(a.denominator==1 for row in m[:k] for a in row[k:]),"fit needs fractional coefficients")
    return list(zip(*[[int(x) for x in row[k:]] for row in m[:k]],strict=True))


def infer(samples):
    need(type(samples) is list and samples,"supply at least one observation")
    schema = None
    matrix = []
    for sample in samples:
        need(type(sample) is dict and set(sample)=={"at","left","right"},"use at, left and right")
        values = sample["at"]
        need(type(values) is list and all(type(x) is int and x>=0 for x in values),
             "sample coordinates must be nonnegative integers")
        if schema is None:
            dim = len(values)
        need(len(values)==dim,"parameter dimension changed")
        fields = [1,*values]
        shape = []
        for name in ("left","right"):
            rows = sample[name]
            need(type(rows) is list,"each side must be a list of progressions")
            shape.append([])
            for row in rows:
                need(type(row) is dict and set(row) in ({"first","count","step"},
                     {"first","count","step","multiplicity"}),"invalid sample fields")
                a,n,d,m = row["first"],row["count"],row["step"],row.get("multiplicity",1)
                need(all(type(x) is int for x in (a,n,d,m)) and n>=0 and d and m>0,
                     "invalid progression in sample")
                fields.extend([a,n])
                shape[-1].append((d,m))
        if schema is None:
            schema = shape
        need(schema==shape,"align the rows and keep strides and multiplicities fixed")
        matrix.append(fields)
    columns = iter(solve(matrix,dim+1))
    result = dict(parameters=dim)
    for name,shape in zip(("left","right"),schema,strict=True):
        result[name] = []
        for d,m in shape:
            first,count = list(next(columns)),list(next(columns))
            need(min(count)>=0,"fitted count becomes negative on the parameter domain")
            row = dict(first=first,count=count,step=d)
            if m!=1:
                row["multiplicity"] = m
            result[name].append(row)
    return result


def affine_fit(samples):
    """Recover the unique affine forms, then prove or disprove the proposed identity."""
    job = infer(samples)
    decision = affine_identity(**job)
    verify(**job,claim=decision)
    return dict(scope="Only the displayed integer-affine model is certified.",
                observations=len(samples),model=job,decision=decision)


def observe(model,at):
    """Evaluate the row descriptions at one vector, including rows of count zero."""
    need(type(at) is list and len(at)==model["parameters"] and all(type(x) is int and x>=0 for x in at),
         "bad observation vector")
    def ev(f):
        return sum(a*b for a,b in zip([1,*at],f,strict=True))
    def row(r):
        return dict(r,first=ev(r["first"]),count=ev(r["count"]))
    return dict(at=at,left=list(map(row,model["left"])),right=list(map(row,model["right"])))
