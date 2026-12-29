"""Translate a true affine-progression multiset identity into a standalone Lean candidate.

Only validated integers enter the source. No code is executed by this module.
The conclusion is equality against every integer test function, hence equality
of multiplicities by indicator functions. Review and kernel replay are separate.
"""
from hashlib import sha256
from affine_identity import affine_identity

PREAMBLE = """import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Finset.Range
import Mathlib.Tactic.Ring

namespace ProgressionExport
open Finset
set_option maxHeartbeats 1200000

def delta (d : ℤ) (f : ℤ → ℤ) (z : ℤ) := f z - f (z+d)

def prefixSum (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) (z : ℤ) : ℤ :=
  if z < 0 then 0 else f z + prefixSum d hd f (z-d)
termination_by (z+1).toNat
decreasing_by omega

private theorem prefix_delta (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) (z : ℤ) :
    prefixSum d hd f z - prefixSum d hd f (z-d) = if z < 0 then 0 else f z := by
  rw [prefixSum]
  split
  · rw [prefixSum, if_pos (by omega)]
    omega
  · omega

theorem onto (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) : ∃ g, delta d g = f := by
  let r (z : ℤ) := f (-z-1)
  refine ⟨fun z => prefixSum d hd r (-z-1) - prefixSum d hd f (z-d), ?_⟩
  funext z
  have a := prefix_delta d hd f z
  have b := prefix_delta d hd r (-z-1)
  have e : r (-z-1) = f z := by simp only [r,show -(-z-1)-1 = z by omega]
  rw [e] at b
  simp only [delta,show -(z+d)-1 = -z-1-d by omega,show z+d-d=z by omega]
  split at a <;> split at b <;> omega


/-- The progression is taken in its original direction, with multiplicity. -/
def seq (a : ℤ) (n : ℕ) (d : ℤ) (f : ℤ → ℤ) : ℤ :=
  ∑ i ∈ range n, f (a+(i:ℤ)*d)

private theorem forward (a : ℤ) (n : ℕ) (d : ℤ) (f : ℤ → ℤ) :
    seq a n d (delta d f) = f a - f (a+(n:ℤ)*d) := by
  unfold seq
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,ih]
    simp only [delta,Nat.cast_succ,add_mul,one_mul,←add_assoc]
    omega

private theorem backward (a : ℤ) (n : ℕ) (d : ℤ) (f : ℤ → ℤ) :
    seq a n (-d) (delta d f) = f (a+d-(n:ℤ)*d) - f (a+d) := by
  unfold seq
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,ih]
    simp only [delta,Nat.cast_succ,add_mul,one_mul,mul_neg]
    rw [show a+d-((n:ℤ)*d+d) = a+ -((n:ℤ)*d) by omega,
        show a+ -((n:ℤ)*d)+d = a+d-(n:ℤ)*d by omega]
    omega

private theorem swap (a b : ℤ) (g : ℤ → ℤ) :
    delta a (delta b g) = delta b (delta a g) := by
  funext x
  simp only [delta,show x+a+b=x+b+a by omega]
  omega
"""


def _number(x):
    return str(x) if x>=0 else f"({x})"


def _form(values,natural=False):
    terms = [_number(values[0])] if values[0] else []
    for i,slope in enumerate(values[1:]):
        if slope:
            x = f"x{i}" if natural else f"(x{i}:ℤ)"
            terms.append(x if slope==1 else f"{_number(slope)}*{x}")
    return "("+" + ".join(terms or ["0"])+")"


def _expression(rows):
    terms = []
    for r in rows:
        prefix = "" if r.get("multiplicity",1)==1 else str(r["multiplicity"])+" * "
        terms.append(prefix+"seq "+_form(r["first"])+" "+_form(r["count"],True)
                     +" "+_number(r["step"])+" f")
    return " +\n      ".join(terms or ["0"])


def _proof(dim,left,right):
    params = ("("+" ".join(f"x{i}" for i in range(dim))+" : ℕ) ") if dim else ""
    goal = f"theorem affineLaw {params}(f : ℤ → ℤ) :\n    {_expression(left)} =\n    {_expression(right)} := by"
    d = sorted({abs(r["step"]) for r in left+right})
    lines = [PREAMBLE,goal]
    if not d or _expression(left)==_expression(right):
        lines.append("  rfl")
    else:
        for j,step in enumerate(d):
            prior = f"g{j-1}" if j else "f"
            lines.append(f"  obtain ⟨g{j},h{j}⟩ := onto {step} (by decide) {prior}")
        lines.append("  rw ["+", ".join(f"← h{i}" for i in range(len(d)))+"]")
        order = d.copy()
        def nested(v):
            s = f"g{len(d)-1}"
            for t in reversed(v):
                s = f"(delta {t} {s})"
            return s
        for j,step in enumerate(d):
            if j:
                was = nested(order)
                steps = []
                for i in range(j,0,-1):
                    steps.append(f"swap {order[i-1]} {step} {nested(order[i+1:])}")
                    order[i-1],order[i] = order[i],order[i-1]
                lines.append(f"  have e{j} : {was} = {nested(order)} := by")
                lines.append("    rw ["+", ".join(steps)+"]")
                lines.append(f"  rw [e{j}]")
            rules = ["forward" if r["step"]>0 else "backward" for r in left+right if abs(r["step"])==step]
            lines.append("  simp only ["+",".join(sorted(set(rules)))+"]")
        lines.append("  (try simp only [delta,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one]) <;> ring_nf")
    lines.extend(["","end ProgressionExport",""])
    return "\n".join(lines)


def affine_lean(parameters,left,right):
    decision = affine_identity(parameters,left,right)
    if not decision["equal"]:
        return dict(status="counterexample",decision=decision)
    source = _proof(parameters,left,right)
    return dict(status="candidate",theorem="ProgressionExport.affineLaw",decision=decision,
                source_sha256=sha256(source.encode()).hexdigest(),source=source,
                note="Review the generated statement, compile with Lean and run leanchecker before reporting a kernel result.")


if __name__=="__main__":
    import json,sys
    result = affine_lean(**json.load(sys.stdin))
    if result["status"]=="candidate":
        print(result["source"],end="")
    else:
        print(json.dumps(result["decision"]["counterexample"]),file=sys.stderr)
        sys.exit(1)
