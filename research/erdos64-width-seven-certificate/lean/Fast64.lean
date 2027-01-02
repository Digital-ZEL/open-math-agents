import Sparse64
namespace Fast64
open Byte64 Read64 Raw64 Tally64 Link64

def forced (r : Rows) := (List.range r.length).any (Forced64.must r)
def pivotOK (r : Rows) (p : Nat) :=
  if forced r then Forced64.chosen r p else decide (p = r.length) || flag r p

def skipAt (r : Rows) (p k : Nat) (i : Nat) :=
  let later := !forced r && !decide (p = r.length) && decide (0 < k)
  flag r i && !forced r && (!later || decide (i < p))

def make (r : Rows) (p : Nat) (t : BitVec 128) : Move :=
  let k := count r t.getLsbD
  ⟨p,t,Sparse64.scatter id (skipAt r p k) (List.range r.length),
   if p = r.length then 1 else 0,3 - degree r p - k⟩

def targets (r : Rows) :=
  (List.range (2^(front r).length)).map fun b =>
    Sparse64.expand (labels r) (BitVec.ofNat 8 b)

def moves (r : Rows) :=
  let ts := targets r
  (((List.range (r.length+1)).filter (pivotOK r)).flatMap fun p =>
    ts.map (make r p)).filter (Eligible64.check r)

theorem recover (r : Rows) (q : Enum64.Quad)
    (h : Eligible64.check r (Enum64.read r q) = true) :
    make r q.1.val (Enum64.read r q).targets = Enum64.read r q := by
  let m := Enum64.read r q
  let k := count r m.targets.getLsbD
  obtain ⟨⟨⟨_,eq⟩,_⟩,each⟩ := by
    change Eligible64.check r m = true at h
    unfold Eligible64.check at h
    dsimp only at h
    simp only [Bool.and_eq_true,decide_eq_true_eq] at h
    exact h
  have skip : Sparse64.scatter id (skipAt r m.pivot k) (List.range r.length) = m.skip := by
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    apply Bool.eq_iff_iff.mpr
    rw [Sparse64.bit _ _ _ _ hi]
    simp only [id_eq,List.mem_range]
    have sound (lt : i < r.length) : m.skip.getLsbD i = skipAt r m.pivot k i :=
      beq_iff_eq.mp (Bool.and_eq_true_iff.mp (List.all_eq_true.mp each i (List.mem_range.mpr lt))).1
    constructor
    · rintro ⟨j,lt,eq,t⟩
      subst j
      exact (sound lt).trans t
    · intro t
      have lt := Sparse64.support r (skipBits q.2.2.1.val) i hi t
      exact ⟨i,lt,rfl,(sound lt).symm.trans t⟩
  have fresh : 3 - degree r m.pivot - k = m.fresh := by
    change k + m.fresh = 3 - degree r m.pivot at eq
    omega
  change make r m.pivot m.targets = m
  unfold make
  dsimp only
  rw [skip,fresh]
  rfl

theorem verified (r : Rows) (m : Move) (mem : m ∈ Eligible64.moves r) : m ∈ moves r := by
  obtain ⟨raw,check⟩ := List.mem_filter.mp mem
  obtain ⟨q,dom,rfl⟩ := List.mem_map.mp raw
  obtain ⟨p,hp,d⟩ := List.mem_flatMap.mp dom
  obtain ⟨b,hb,d⟩ := List.mem_flatMap.mp d
  obtain ⟨s,_,d⟩ := List.mem_flatMap.mp d
  obtain ⟨f,_,rfl⟩ := List.mem_map.mp d
  have ok : pivotOK r p.val :=
    (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp check).1).1).1
  refine List.mem_filter.mpr ⟨List.mem_flatMap.mpr ⟨p.val,List.mem_filter.mpr
    ⟨List.mem_range.mpr (of_decide_eq_true (List.mem_filter.mp hp).2),ok⟩,?_⟩,check⟩
  refine List.mem_map.mpr ⟨_,?_,recover r (p,b,s,f) check⟩
  refine List.mem_map.mpr ⟨b.val,List.mem_range.mpr (of_decide_eq_true (List.mem_filter.mp hb).2),?_⟩
  exact Sparse64.verified _ _
end Fast64
