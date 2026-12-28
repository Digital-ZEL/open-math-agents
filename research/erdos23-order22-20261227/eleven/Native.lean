import Std
/-! Independent native enumeration of one-vertex extensions. The lower
triangle is packed with a low bit at (1,0). All mask arithmetic uses Nat. -/
namespace Direct
abbrev Graph := Array Nat

def graph (k m : Nat) : Graph := Id.run do
  let mut g := Array.replicate k 0
  for i in [:k] do
    for j in [:i] do
      if m.testBit (i*(i-1)/2+j) then
        g := g.modify i (· ||| (1 <<< j))
        g := g.modify j (· ||| (1 <<< i))
  return g

def weight (k x : Nat) : Nat := Id.run do
  let mut c := 0
  for i in [:k] do
    if x.testBit i then c := c+1
  return c

def beats (g : Graph) (p : Array Nat) (used : Nat) : Nat → Bool
  | 0 => false
  | fuel+1 => Id.run do
    let i := p.size
    let mut tried := 0
    for x in [:g.size] do
      if used.testBit x then continue
      let mut tied := true
      for j in [:i] do
        let a := g[x]!.testBit p[j]!
        let b := g[i]!.testBit j
        if a != b then
          if a then return true
          tied := false
          break
      if tied then
        let mut twin := false
        for y in [:x] do
          if tried.testBit y && g[x]! == g[y]! then
            twin := true
            break
        if !twin then
          tried := tried ||| (1 <<< x)
          if beats g (p.push x) (used ||| (1 <<< x)) fuel then return true
    return false

def possible (n : Nat) (g : Graph) : Bool := Id.run do
  let k := g.size
  let t := n-k
  let mut d := 20-n
  let mut e := 0
  let mut closed := 0
  let mut blank := false
  for i in [:k] do
    let row := g[i]! &&& ((1 <<< i)-1)
    if row == 0 then
      if (blank && e < 18) || e+(n-i)^2/4 < 18 then return false
    blank := row == 0
    if i > 0 && !row.testBit 0 then d := min d (i-1)
    for j in [closed:i] do
      if row.testBit j then break
      closed := j+1
    e := e + weight i row
  if e > n+14 || e+t*d < 18 || n*d < 36 then return false
  let mut u := 0
  let mut w := 0
  for i in [:k] do
    let r := weight k g[i]!
    if r > d then return false
    if i ≥ closed then
      u := u + min (d-r) t
      w := w + min (d-r) (t-1)
  return decide (2*e+u+t*d ≥ 36 ∧ e+max u (w+t^2/4) ≥ 18)

def extend (n k m : Nat) : Array Nat := Id.run do
  let g := graph k m
  let mut res := #[]
  for s in [:(1 <<< k)] do
    let mut ok := true
    for i in [:k] do
      if s.testBit i && (g[i]! &&& s) != 0 then
        ok := false
        break
    if !ok || weight k s > 20-n then continue
    let mut h := g.push s
    for i in [:k] do
      if s.testBit i then h := h.modify i (· ||| (1 <<< k))
    if possible n h && !beats h #[] 0 h.size then
      res := res.push (m ||| (s <<< (k*(k-1)/2)))
  return res
end Direct
