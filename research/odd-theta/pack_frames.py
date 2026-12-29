"""Translate each of the thirteen frame tables to a Lean incidence proof."""
from collections import defaultdict
from pathlib import Path
from audit import check_tiles,lines
from theta import require, tiles

def field(col):
    bits = max(1,max(col).bit_length())
    value = sum(x << (bits*i) for i,x in enumerate(col))
    return f"field {bits} {value:#x}"


def data(n,rings):
    pts = [p for row in rings for p in row]
    line = defaultdict(list)
    for i,p in enumerate(pts):
        for key in lines(p):
            line[key].append(i)
    out = dict(zip("xyz",zip(*pts)))
    out.update(single=[],edge=[],first=[0]*(3*n*n),second=[0]*(3*n*n))
    seen = set()
    for i,p in enumerate(pts):
        j = (i//6)*6+(i+1)%6
        for name,t in [("single",i),("edge",j)]:
            key, = [key for key in lines(p) if set(line[key])=={i,t}]
            require(key not in seen,"repeated mark")
            seen.add(key)
            d,x,y = key
            out[name].append(d)
            k = (d*n+x)*n+y
            out["first"][k],out["second"][k] = i,t
    require(seen==line.keys(),"missing marks")
    return "".join(f"  {k} := {field(col)}\n" for k,col in out.items())


def generate():
    check_tiles()
    src = """import UniformStarts

namespace NumberCube.Geometry.ThetaFrames
open TileCheck

/-- The last h symbols on each axis are reserved for an inner tile. -/
def Frame (m h q : ℕ) : Prop :=
  ∃ v : Fin (6*q) → Pt (Fin (m+h)), IsRing v (nextHex q) ∧
    ∀ i d, (pr d (v i)).1.val < m ∨ (pr d (v i)).2.val < m

def outside {n : ℕ} (m : ℕ) (p : Pt (Fin n)) : Bool :=
  let f := fun d => decide ((pr d p).1.val < m ∨ (pr d p).2.val < m)
  f 0 && f 1 && f 2

"""
    items = []
    names = []
    for key,rings in tiles().items():
        if key=="core":
            continue
        m,h = map(int,key.split("-"))
        q = len(rings)
        name = f"tile{m}x{h}"
        goal = f"Frame {m} {h} {q}"
        names.append(name)
        items.append(goal)
        src += f"""private def {name}Data : Data where
{data(m+h,rings)}
set_option maxHeartbeats 14000000 in
private theorem {name} : {goal} := by
  obtain ⟨v,h,he⟩ := sound (n := {m+h}) {name}Data (nextHex {q}) (outside {m})
    {(6*q-1).bit_length()} (by decide +kernel)
  refine ⟨v,h,?_⟩
  intro i
  have hi := he i
  simp only [outside,Bool.and_eq_true,decide_eq_true_eq] at hi
  exact all_three hi.1.1 hi.1.2 hi.2

"""
    src += "theorem tiles :\n    "+" ∧\n    ".join(items)+" :=\n  ⟨"+", ".join(names)+"⟩\n\nend NumberCube.Geometry.ThetaFrames\n"
    return src


if __name__=="__main__":
    dest = Path(__file__).resolve().parent/"lean"/"ThetaFrames.lean"
    dest.write_text(generate())
