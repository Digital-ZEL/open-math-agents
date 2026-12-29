# Inferring and checking affine progressions

Use this method when the objects to compare can be written as lists of finite arithmetic progressions. Repeated labels count separately. A row has one fixed nonzero integer stride, an integer-affine first term and an integer-affine count. All parameters independently range over the nonnegative integers. Every count coefficient, including the constant, must therefore be nonnegative. Fixed positive integer multiplicity defaults to one.

## An example that defeats sampling

At x = 0 and x = 1 the multisets {0,1} and {x,1−x} agree. A rule inferred from either observation alone can be misleading. Fit both observations with the singleton positions kept in the same order.

```python
from affine_fit import affine_fit
from affine_identity import verify

def singleton(x):
    return dict(first=x, count=1, step=1)

samples = [dict(at=[x], left=[singleton(0), singleton(1)],
                right=[singleton(x), singleton(1-x)]) for x in (0, 1)]
result = affine_fit(samples)
model, claim = result["model"], result["decision"]
assert not claim["equal"]
assert verify(**model, claim=claim)
print(claim["counterexample"])
```

The decisive substitution gives x = 3. The first discrepancy is −2, with zero copies on the left and one on the right. This is a witness at a particular parameter, with no claim that it is the least failing parameter.

## A certificate for infinitely many counts

For every u,v ≥ 0 the integers from 0 through 2u+v−1 can be taken as the first u even terms, the first u odd terms in reverse order, and a final block of length v. The empty blocks are allowed.

```python
from affine_identity import affine_identity, verify
from endpoint_check import endpoint_check
from affine_fit import affine_fit, observe

job = dict(parameters=2,
    left=[dict(first=[0,0,0], count=[0,2,1], step=1)],
    right=[dict(first=[0,0,0], count=[0,1,0], step=2),
           dict(first=[-1,2,0], count=[0,1,0], step=-2),
           dict(first=[0,2,0], count=[0,0,1], step=1)])
claim = affine_identity(**job)
assert claim["equal"] and verify(**job, claim=claim)
assert endpoint_check(**job)["equal"]
samples = [observe(job, x) for x in ([2,1], [0,0], [2,4], [13,7])]
assert affine_fit(samples)["model"] == job
```

Each coefficient vector starts with the constant and then lists one slope per parameter. In observations use numerical first terms and counts. Supply at least one more affinely independent observation than the number of parameters. Keep corresponding rows aligned, including rows whose count is zero. Exact elimination rejects incomplete rank, inconsistent extra observations, fractional coefficients, changed strides or multiplicities, and coefficients allowing negative counts. The conclusion concerns the displayed fitted model. A map from the underlying mathematical objects to these rows remains a separate proof obligation.

## What is checked

1. Reverse negative strides, drop identically empty rows, normalize singletons and combine identical signed rows.
2. Bound all shifted endpoint coefficients after clearing one factor for each distinct positive stride, including the constant component. In a coordinate of width w use radix w+1. The first place value is one. Evaluate the parameters at the remaining place values. The proof is in the research note and the modules Decisive, RadixTest and ProgressionEnergy.
3. At that point the exact squared error is a weighted sum of pairwise intersection sizes. For steps d and e, a common term requires the two starting values to agree modulo gcd(d,e). Solve the reduced congruence and restrict the common progression of step lcm(d,e) to the overlapping interval. Evaluation uses a quadratic number of pair tests in the remaining row count. It does not depend linearly on the number of represented terms.
4. If the error is positive, test prefixes by binary search. Verify the two reported multiplicities directly from the supplied rows. A positive identity certificate is replayed by reconstructing the substitution and recomputing the energy.
5. For an independent check, endpoint_check.py accumulates the cleared Laurent numerator directly on coefficient vectors. It uses no substitution or pair intersections. Its expansion can grow exponentially with the number of strides. Reaching the optional resource limit is inconclusive. The primary mixed-radix procedure does not use that expansion.

The cube audit derives its rows from physical incidence, including all 75 core lines. It checks all 25 seeds by both algorithms. It also recovers their affine descriptions from four observations each. These are regression tests with known formulas. Seed discovery used a separate search.

The benchmark compares 800 generated identities and 800 mutations to 16,000 finite enumerations and to the independent endpoint algorithm. It also checks 19,305 finite intersections. The test suite includes huge coefficients, negative steps, duplicates, inconsistent data and modified proof claims.
