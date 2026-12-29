import AffineCover

namespace NumberCube.Theta
open NumberCube.AffineCover

set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

/-- Positions 0 and 1 are hidden. The three paths have interior positions
    2 through 5, 6 through 13 and 14 through 37, respectively. -/
structure Seed where
  vertex : List Form
  left : List Run
  right : List Run

def vertex (d : Seed) (i : Nat) : Form := d.vertex.getD i ⟨0,0,0⟩

def fixed (d : Seed) (k : Nat) : Form :=
  if k < 36 then vertex d (k+2)
  else if k < 72 then
    let i := k-34
    plus (vertex d i) (vertex d (if i = 5 ∨ i = 13 ∨ i = 37 then 1 else i+1))
  else plus (vertex d 0) (vertex d (if k = 72 then 2 else if k = 73 then 6 else 14))

def entry (d : Seed) (b : Bool) (i : Nat) : Run :=
  (if b then d.right else d.left).getD i ⟨⟨0,0,0⟩,0⟩

def moving (d : Seed) (b : Bool) (k : Nat) : Run :=
  if k < 6 then entry d b k else
    let x := entry d b (k-6)
    let y := entry d b ((k-5)%6)
    ⟨plus x.start y.start,x.step+y.step⟩

def system (d : Seed) : AffineCover.System := ⟨fixed d, moving d, 75, 12⟩

/-- Every integer in the interval is a singleton or an adjacent pair sum.
    The interval length equals the total number of marks. -/
def Realizes (q t : Int) : Prop :=
  ∃ (d : Seed) (u v : Int), 0 ≤ u ∧ 0 ≤ v ∧ u+v = q ∧
    ∀ z : Int, t ≤ z → z < t+75+12*q → Hit (system d) u v z

private def Law (f : Form) : Prop :=
  ∀ u v : Int, 0 ≤ u → 0 ≤ v → Realizes (u+v) (f.val u v)

private theorem certify {f : Form} (d : Seed) (steps : List Tile)
    (h : check (system d) (plus f ⟨75,12,12⟩) f steps = true) : Law f := by
  intro u v hu hv
  refine ⟨d,u,v,hu,hv,rfl,?_⟩
  intro z lo hi
  refine sound h lo ?_
  rw [val_plus]
  have e : (Form.mk 75 12 12).val u v = 75+12*u+12*v := rfl
  rw [e]
  omega

private theorem transport {q t q' t' : Int} (h : Realizes q t)
    (hq : q = q') (ht : t = t') : Realizes q' t' := by
  rwa [← hq,← ht]

def seed1 : Seed where
  vertex := [
    ⟨20,3,3⟩, ⟨1,0,0⟩, ⟨55,9,10⟩, ⟨16,3,3⟩, ⟨53,9,10⟩, ⟨8,0,1⟩,
    ⟨54,9,10⟩, ⟨14,3,3⟩, ⟨4,0,1⟩, ⟨15,3,3⟩, ⟨21,3,4⟩, ⟨39,6,7⟩,
    ⟨34,6,6⟩, ⟨1,0,1⟩, ⟨43,7,8⟩, ⟨24,5,5⟩, ⟨42,7,8⟩, ⟨6,0,1⟩,
    ⟨25,5,5⟩, ⟨7,0,1⟩, ⟨26,5,5⟩, ⟨44,7,8⟩, ⟨5,0,1⟩, ⟨45,7,8⟩,
    ⟨27,5,5⟩, ⟨3,0,1⟩, ⟨38,6,7⟩, ⟨20,3,4⟩, ⟨37,6,7⟩, ⟨22,3,4⟩,
    ⟨40,6,7⟩, ⟨11,2,3⟩, ⟨17,3,3⟩, ⟨12,2,3⟩, ⟨52,8,10⟩, ⟨13,2,3⟩,
    ⟨10,2,1⟩, ⟨46,7,9⟩]
  left := [
    ⟨⟨8,2,1⟩,-2⟩, ⟨⟨14,2,3⟩,1⟩, ⟨⟨53,8,10⟩,1⟩,
    ⟨⟨9,2,1⟩,-2⟩, ⟨⟨24,4,5⟩,1⟩, ⟨⟨42,6,8⟩,1⟩]
  right := [
    ⟨⟨9,2,3⟩,-2⟩, ⟨⟨18,3,3⟩,1⟩, ⟨⟨46,7,8⟩,1⟩,
    ⟨⟨10,2,3⟩,-2⟩, ⟨⟨24,4,4⟩,1⟩, ⟨⟨41,6,7⟩,1⟩]

private theorem verified1 : Law ⟨1,0,1⟩ := by
  refine certify seed1 [
    .point 11, .point 47, .point 23, .point 6, .point 20, .point 15,
    .point 17, .point 3, .point 39, .reversed false 0 3, .point 34, .reversed true 0 3,
    .point 29, .point 31, .point 33, .up false 1, .point 5, .point 7,
    .point 1, .point 30, .up true 1, .point 41, .point 42, .point 25,
    .point 8, .point 27, .down false 6, .point 69, .up true 4, .up false 4,
    .point 13, .point 16, .point 18, .point 22, .down true 6, .point 65,
    .point 66, .point 58, .point 51, .point 52, .point 53, .down false 9,
    .point 10, .down true 9, .point 46, .point 43, .point 26, .point 24,
    .point 9, .point 28, .up true 5, .point 59, .up false 5, .point 14,
    .point 12, .point 19, .point 21, .up true 2, .point 35, .point 71,
    .point 50, .point 55, .point 56, .down false 11, .down true 11, .point 64,
    .point 32, .up false 2, .point 2, .point 4, .point 0, .point 70,
    .down true 8, .point 61, .point 60, .point 62, .point 44, .point 38,
    .point 63, .down false 8, .point 74, .evenOdd true 7 10, .point 67, .point 68,
    .evenOdd false 10 7, .point 49, .point 48, .point 40, .point 37, .point 54,
    .point 36, .point 57, .point 45, .point 73, .point 72] ?_
  decide +kernel

def seed2 : Seed where
  vertex := [
    ⟨19,3,3⟩, ⟨10,2,2⟩, ⟨12,3,3⟩, ⟨62,10,10⟩, ⟨5,1,1⟩, ⟨23,4,4⟩,
    ⟨51,8,8⟩, ⟨13,3,3⟩, ⟨43,7,7⟩, ⟨14,3,3⟩, ⟨61,10,10⟩, ⟨8,1,1⟩,
    ⟨16,3,3⟩, ⟨50,8,8⟩, ⟨3,1,1⟩, ⟨44,7,7⟩, ⟨2,1,1⟩, ⟨52,8,8⟩,
    ⟨11,3,3⟩, ⟨19,3,3⟩, ⟨53,8,8⟩, ⟨20,3,3⟩, ⟨9,3,3⟩, ⟨27,4,4⟩,
    ⟨10,3,3⟩, ⟨45,7,7⟩, ⟨26,4,4⟩, ⟨42,7,7⟩, ⟨7,1,1⟩, ⟨18,3,3⟩,
    ⟨41,7,7⟩, ⟨35,6,6⟩, ⟨4,1,1⟩, ⟨34,6,6⟩, ⟨6,1,1⟩, ⟨15,3,3⟩,
    ⟨17,3,3⟩, ⟨48,8,8⟩]
  left := [
    ⟨⟨7,3,3⟩,-2⟩, ⟨⟨21,3,3⟩,1⟩, ⟨⟨54,8,8⟩,1⟩,
    ⟨⟨8,3,3⟩,-2⟩, ⟨⟨46,7,7⟩,1⟩, ⟨⟨28,4,4⟩,1⟩]
  right := [
    ⟨⟨7,1,3⟩,-2⟩, ⟨⟨21,4,3⟩,1⟩, ⟨⟨54,9,8⟩,1⟩,
    ⟨⟨8,1,3⟩,-2⟩, ⟨⟨46,8,7⟩,1⟩, ⟨⟨28,5,4⟩,1⟩]

private theorem verified2 : Law ⟨2,1,1⟩ := by
  refine certify seed2 [
    .point 14, .point 12, .point 30, .point 2, .point 32, .point 26,
    .point 9, .reversed true 0 3, .reversed false 0 3, .point 20, .point 22, .point 16,
    .point 0, .point 5, .point 7, .point 33, .point 10, .point 34,
    .point 27, .point 17, .point 19, .up false 1, .up true 1, .point 68,
    .point 74, .point 3, .point 45, .point 62, .point 24, .point 21,
    .up false 5, .up true 5, .point 38, .down true 6, .down false 6, .point 55,
    .point 52, .point 72, .point 69, .point 39, .point 31, .point 29,
    .down true 11, .down false 11, .point 56, .point 57, .point 66, .point 65,
    .point 67, .point 28, .point 25, .point 6, .point 13, .point 23,
    .up false 4, .up true 4, .point 49, .point 48, .point 35, .point 61,
    .point 11, .point 4, .point 15, .point 18, .up false 2, .up true 2,
    .point 50, .down true 9, .down false 9, .point 58, .point 41, .point 42,
    .point 71, .point 63, .point 47, .point 8, .point 1, .down true 8,
    .down false 8, .point 51, .point 40, .point 70, .point 46, .point 37,
    .point 60, .point 44, .point 73, .point 59, .point 53, .point 54,
    .evenOdd false 10 7, .evenOdd true 10 7, .point 36, .point 43, .point 64] ?_
  decide +kernel

def seed3 : Seed where
  vertex := [
    ⟨6,2,2⟩, ⟨4,0,0⟩, ⟨52,8,8⟩, ⟨19,3,3⟩, ⟨51,8,8⟩, ⟨5,1,1⟩,
    ⟨55,8,8⟩, ⟨14,3,3⟩, ⟨46,7,7⟩, ⟨4,1,1⟩, ⟨43,7,7⟩, ⟨6,1,1⟩,
    ⟨20,3,3⟩, ⟨17,3,3⟩, ⟨29,4,4⟩, ⟨25,4,4⟩, ⟨28,4,4⟩, ⟨36,6,6⟩,
    ⟨27,4,4⟩, ⟨39,6,6⟩, ⟨18,3,3⟩, ⟨44,7,7⟩, ⟨15,3,3⟩, ⟨33,5,5⟩,
    ⟨7,1,1⟩, ⟨31,5,5⟩, ⟨41,6,6⟩, ⟨32,5,5⟩, ⟨42,6,6⟩, ⟨3,1,1⟩,
    ⟨65,10,10⟩, ⟨11,1,1⟩, ⟨13,3,3⟩, ⟨10,1,1⟩, ⟨67,10,10⟩, ⟨8,1,1⟩,
    ⟨22,3,3⟩, ⟨12,3,3⟩]
  left := [
    ⟨⟨10,3,3⟩,-2⟩, ⟨⟨23,3,3⟩,1⟩, ⟨⟨56,8,8⟩,1⟩,
    ⟨⟨11,3,3⟩,-2⟩, ⟨⟨31,4,4⟩,1⟩, ⟨⟨47,7,7⟩,1⟩]
  right := [
    ⟨⟨10,1,3⟩,-2⟩, ⟨⟨23,4,3⟩,1⟩, ⟨⟨56,9,8⟩,1⟩,
    ⟨⟨11,1,3⟩,-2⟩, ⟨⟨31,5,4⟩,1⟩, ⟨⟨47,8,7⟩,1⟩]

private theorem verified3 : Law ⟨3,1,1⟩ := by
  refine certify seed3 [
    .point 27, .point 7, .point 3, .point 9, .point 22, .point 33,
    .point 39, .point 31, .point 29, .reversed true 0 3, .reversed false 0 3, .point 35,
    .point 30, .point 5, .point 20, .point 71, .point 11, .point 18,
    .point 1, .point 10, .point 47, .point 34, .up false 1, .up true 1,
    .point 66, .point 65, .point 13, .point 45, .point 16, .point 14,
    .point 12, .point 69, .up false 4, .up true 4, .point 23, .point 25,
    .point 21, .down true 6, .down false 6, .point 70, .point 74, .point 15,
    .point 46, .point 58, .point 17, .point 57, .point 24, .point 26,
    .down true 9, .down false 9, .point 8, .point 19, .point 62, .point 6,
    .up false 5, .up true 5, .point 43, .point 56, .point 44, .point 42,
    .point 2, .point 0, .point 49, .point 48, .point 4, .up false 2,
    .up true 2, .point 38, .point 53, .down true 11, .down false 11, .point 72,
    .point 55, .point 41, .point 73, .point 54, .point 51, .point 50,
    .point 28, .point 52, .point 32, .down true 8, .down false 8, .point 63,
    .point 40, .point 37, .point 36, .point 59, .point 60, .point 61,
    .point 68, .point 64, .point 67, .evenOdd false 10 7, .evenOdd true 10 7] ?_
  decide +kernel

def seed4 : Seed where
  vertex := [
    ⟨11,2,2⟩, ⟨19,3,3⟩, ⟨25,4,4⟩, ⟨35,6,6⟩, ⟨24,4,4⟩, ⟨37,6,6⟩,
    ⟨5,1,1⟩, ⟨63,10,10⟩, ⟨11,1,1⟩, ⟨62,10,10⟩, ⟨8,1,1⟩, ⟨32,5,5⟩,
    ⟨6,1,1⟩, ⟨46,8,8⟩, ⟨4,1,1⟩, ⟨23,3,3⟩, ⟨7,1,1⟩, ⟨44,7,7⟩,
    ⟨31,4,4⟩, ⟨12,3,3⟩, ⟨42,6,6⟩, ⟨13,3,3⟩, ⟨34,5,5⟩, ⟨14,3,3⟩,
    ⟨39,6,6⟩, ⟨33,5,5⟩, ⟨17,3,3⟩, ⟨9,1,1⟩, ⟨58,10,10⟩, ⟨18,3,3⟩,
    ⟨10,1,1⟩, ⟨19,3,3⟩, ⟨22,3,3⟩, ⟨49,8,8⟩, ⟨20,3,3⟩, ⟨57,10,10⟩,
    ⟨21,3,3⟩, ⟨45,8,8⟩]
  left := [
    ⟨⟨10,3,3⟩,-2⟩, ⟨⟨24,3,3⟩,1⟩, ⟨⟨52,8,8⟩,1⟩,
    ⟨⟨11,3,3⟩,-2⟩, ⟨⟨45,7,7⟩,1⟩, ⟨⟨32,4,4⟩,1⟩]
  right := [
    ⟨⟨10,1,3⟩,-2⟩, ⟨⟨24,4,3⟩,1⟩, ⟨⟨52,9,8⟩,1⟩,
    ⟨⟨11,1,3⟩,-2⟩, ⟨⟨45,8,7⟩,1⟩, ⟨⟨32,5,4⟩,1⟩]

private theorem verified4 : Law ⟨4,1,1⟩ := by
  refine certify seed4 [
    .point 12, .point 4, .point 10, .point 14, .point 8, .point 25,
    .point 28, .point 6, .reversed true 0 3, .reversed false 0 3, .point 17, .point 19,
    .point 21, .point 74, .point 73, .point 24, .point 27, .point 29,
    .point 32, .point 34, .point 30, .point 13, .up false 1, .up true 1,
    .point 2, .point 0, .point 60, .point 48, .point 63, .point 64,
    .point 49, .point 16, .up false 5, .up true 5, .point 9, .point 23,
    .point 20, .down true 6, .down false 6, .point 1, .point 72, .point 3,
    .point 45, .point 22, .point 44, .point 65, .point 18, .down true 11,
    .down false 11, .point 52, .point 15, .up false 4, .up true 4, .point 35,
    .point 11, .point 55, .point 56, .point 31, .point 59, .point 50,
    .up false 2, .up true 2, .point 46, .point 57, .point 53, .point 54,
    .point 39, .down true 9, .down false 9, .point 33, .point 26, .point 37,
    .point 36, .point 38, .point 7, .point 5, .down true 8, .down false 8,
    .point 71, .point 47, .point 70, .point 61, .point 40, .point 67,
    .point 43, .point 66, .point 58, .point 42, .point 41, .point 51,
    .evenOdd false 7 10, .evenOdd true 7 10, .point 62, .point 68, .point 69] ?_
  decide +kernel

def seed5 : Seed where
  vertex := [
    ⟨17,3,3⟩, ⟨4,0,0⟩, ⟨33,5,5⟩, ⟨37,6,6⟩, ⟨27,4,4⟩, ⟨41,7,7⟩,
    ⟨62,10,10⟩, ⟨9,1,1⟩, ⟨65,10,10⟩, ⟨10,1,1⟩, ⟨66,10,10⟩, ⟨6,1,1⟩,
    ⟨48,7,7⟩, ⟨15,3,3⟩, ⟨25,4,4⟩, ⟨7,1,1⟩, ⟨52,8,8⟩, ⟨17,3,3⟩,
    ⟨40,6,6⟩, ⟨16,3,3⟩, ⟨28,4,4⟩, ⟨49,7,7⟩, ⟨29,4,4⟩, ⟨14,3,3⟩,
    ⟨22,3,3⟩, ⟨13,3,3⟩, ⟨11,1,1⟩, ⟨12,3,3⟩, ⟨55,8,8⟩, ⟨18,3,3⟩,
    ⟨20,3,3⟩, ⟨26,4,4⟩, ⟨5,1,1⟩, ⟨53,8,8⟩, ⟨8,1,1⟩, ⟨39,6,6⟩,
    ⟨21,3,3⟩, ⟨30,5,5⟩]
  left := [
    ⟨⟨10,3,3⟩,-2⟩, ⟨⟨56,8,8⟩,1⟩, ⟨⟨23,3,3⟩,1⟩,
    ⟨⟨11,3,3⟩,-2⟩, ⟨⟨50,7,7⟩,1⟩, ⟨⟨30,4,4⟩,1⟩]
  right := [
    ⟨⟨10,1,3⟩,-2⟩, ⟨⟨56,9,8⟩,1⟩, ⟨⟨23,4,3⟩,1⟩,
    ⟨⟨11,1,3⟩,-2⟩, ⟨⟨50,8,7⟩,1⟩, ⟨⟨30,5,4⟩,1⟩]

private theorem verified5 : Law ⟨5,1,1⟩ := by
  refine certify seed5 [
    .point 30, .point 9, .point 13, .point 32, .point 5, .point 7,
    .point 24, .reversed true 0 3, .reversed false 0 3, .point 25, .point 23, .point 21,
    .point 11, .point 17, .point 15, .point 27, .point 47, .point 28,
    .point 34, .point 22, .up false 2, .up true 2, .point 60, .point 59,
    .point 12, .point 29, .point 2, .point 18, .point 20, .up false 5,
    .up true 5, .point 35, .point 65, .point 48, .point 0, .point 71,
    .down true 8, .down false 8, .point 58, .point 57, .point 1, .point 63,
    .point 33, .point 16, .down true 11, .down false 11, .point 3, .point 74,
    .point 56, .point 53, .point 39, .point 64, .point 68, .point 10,
    .point 19, .up false 4, .up true 4, .point 72, .point 70, .point 14,
    .point 31, .point 45, .point 26, .up false 1, .up true 1, .point 52,
    .point 51, .point 66, .point 49, .point 69, .point 67, .down true 9,
    .down false 9, .point 4, .point 46, .point 37, .point 6, .point 8,
    .down true 6, .down false 6, .point 61, .point 38, .point 50, .point 36,
    .point 40, .point 44, .point 62, .point 41, .point 42, .point 43,
    .point 54, .point 55, .evenOdd false 7 10, .evenOdd true 7 10, .point 73] ?_
  decide +kernel

def seed6 : Seed where
  vertex := [
    ⟨20,3,3⟩, ⟨11,2,2⟩, ⟨8,1,1⟩, ⟨48,8,8⟩, ⟨6,1,1⟩, ⟨20,3,3⟩,
    ⟨9,1,1⟩, ⟨32,5,5⟩, ⟨13,3,3⟩, ⟨33,5,5⟩, ⟨14,3,3⟩, ⟨39,6,6⟩,
    ⟨25,4,4⟩, ⟨38,6,6⟩, ⟨59,10,10⟩, ⟨7,1,1⟩, ⟨58,10,10⟩, ⟨11,1,1⟩,
    ⟨61,10,10⟩, ⟨15,3,3⟩, ⟨62,10,10⟩, ⟨18,3,3⟩, ⟨22,3,3⟩, ⟨51,8,8⟩,
    ⟨17,3,3⟩, ⟨10,1,1⟩, ⟨57,10,10⟩, ⟨21,3,3⟩, ⟨16,3,3⟩, ⟨34,5,5⟩,
    ⟨36,6,6⟩, ⟨24,4,4⟩, ⟨19,3,3⟩, ⟨52,8,8⟩, ⟨23,3,3⟩, ⟨12,3,3⟩,
    ⟨30,4,4⟩, ⟨44,7,7⟩]
  left := [
    ⟨⟨10,3,3⟩,-2⟩, ⟨⟨24,3,3⟩,1⟩, ⟨⟨53,8,8⟩,1⟩,
    ⟨⟨11,3,3⟩,-2⟩, ⟨⟨45,7,7⟩,1⟩, ⟨⟨31,4,4⟩,1⟩]
  right := [
    ⟨⟨10,1,3⟩,-2⟩, ⟨⟨24,4,3⟩,1⟩, ⟨⟨53,9,8⟩,1⟩,
    ⟨⟨11,1,3⟩,-2⟩, ⟨⟨45,8,7⟩,1⟩, ⟨⟨31,5,4⟩,1⟩]

private theorem verified6 : Law ⟨6,1,1⟩ := by
  refine certify seed6 [
    .point 2, .point 13, .point 0, .point 4, .point 23, .point 15,
    .reversed true 0 3, .reversed false 0 3, .point 33, .point 6, .point 8, .point 17,
    .point 26, .point 22, .point 19, .point 30, .point 3, .point 25,
    .point 20, .point 32, .up false 1, .up true 1, .point 29, .point 10,
    .point 38, .point 58, .point 72, .point 73, .point 34, .up false 5,
    .up true 5, .point 39, .point 5, .point 7, .point 27, .down true 6,
    .down false 6, .point 68, .point 28, .point 61, .point 11, .point 9,
    .point 55, .point 40, .down true 11, .down false 11, .point 69, .point 65,
    .point 35, .up false 4, .up true 4, .point 41, .point 42, .point 43,
    .point 1, .point 47, .point 62, .point 21, .point 31, .up false 2,
    .up true 2, .point 44, .point 37, .point 71, .point 36, .down true 9,
    .down false 9, .point 24, .point 14, .point 12, .point 64, .point 16,
    .point 18, .point 46, .point 45, .down true 8, .down false 8, .point 49,
    .point 48, .point 59, .point 57, .point 50, .point 63, .point 66,
    .point 51, .point 56, .point 70, .point 67, .evenOdd false 10 7, .evenOdd true 10 7,
    .point 52, .point 53, .point 60, .point 74, .point 54] ?_
  decide +kernel

def seed7 : Seed where
  vertex := [
    ⟨25,4,4⟩, ⟨22,3,3⟩, ⟨19,3,3⟩, ⟨35,6,6⟩, ⟨7,1,1⟩, ⟨29,5,5⟩,
    ⟨30,5,5⟩, ⟨37,6,6⟩, ⟨20,3,3⟩, ⟨18,3,3⟩, ⟨61,10,10⟩, ⟨16,3,3⟩,
    ⟨52,8,8⟩, ⟨28,5,5⟩, ⟨31,5,5⟩, ⟨27,4,4⟩, ⟨48,7,7⟩, ⟨11,3,3⟩,
    ⟨21,3,3⟩, ⟨53,8,8⟩, ⟨13,3,3⟩, ⟨47,7,7⟩, ⟨26,4,4⟩, ⟨46,7,7⟩,
    ⟨17,3,3⟩, ⟨64,10,10⟩, ⟨14,3,3⟩, ⟨62,10,10⟩, ⟨9,1,1⟩, ⟨40,7,7⟩,
    ⟨25,4,4⟩, ⟨45,7,7⟩, ⟨24,4,4⟩, ⟨15,3,3⟩, ⟨8,1,1⟩, ⟨33,6,6⟩,
    ⟨10,1,1⟩, ⟨12,3,3⟩]
  left := [
    ⟨⟨9,3,3⟩,-2⟩, ⟨⟨22,3,3⟩,1⟩, ⟨⟨54,8,8⟩,1⟩,
    ⟨⟨10,3,3⟩,-2⟩, ⟨⟨28,4,4⟩,1⟩, ⟨⟨49,7,7⟩,1⟩]
  right := [
    ⟨⟨9,1,3⟩,-2⟩, ⟨⟨22,4,3⟩,1⟩, ⟨⟨54,9,8⟩,1⟩,
    ⟨⟨10,1,3⟩,-2⟩, ⟨⟨28,5,4⟩,1⟩, ⟨⟨49,8,7⟩,1⟩]

private theorem verified7 : Law ⟨7,1,1⟩ := by
  refine certify seed7 [
    .point 2, .point 32, .point 26, .point 34, .reversed true 0 3, .reversed false 0 3,
    .point 15, .point 35, .point 18, .point 24, .point 31, .point 9,
    .point 22, .point 7, .point 0, .point 6, .point 16, .up false 1,
    .up true 1, .point 70, .point 67, .point 30, .point 28, .point 20,
    .point 13, .up false 4, .up true 4, .point 11, .point 3, .point 4,
    .point 12, .down true 6, .down false 6, .point 51, .point 33, .point 71,
    .point 1, .point 38, .point 5, .point 42, .down true 9, .down false 9,
    .point 66, .point 27, .point 68, .point 37, .point 69, .point 72,
    .point 29, .point 21, .point 19, .point 14, .up false 5, .up true 5,
    .point 62, .point 47, .point 39, .point 10, .point 17, .up false 2,
    .up true 2, .point 36, .point 73, .point 74, .point 41, .point 48,
    .down true 11, .down false 11, .point 50, .point 54, .point 8, .point 25,
    .point 57, .point 23, .down true 8, .down false 8, .point 63, .point 53,
    .point 40, .point 45, .point 65, .point 64, .point 61, .point 56,
    .point 55, .point 52, .point 49, .evenOdd false 7 10, .evenOdd true 7 10, .point 60,
    .point 44, .point 59, .point 43, .point 46, .point 58] ?_
  decide +kernel

def seed8 : Seed where
  vertex := [
    ⟨15,2,2⟩, ⟨19,3,3⟩, ⟨19,3,3⟩, ⟨49,7,7⟩, ⟨17,3,3⟩, ⟨56,8,8⟩,
    ⟨62,9,9⟩, ⟨9,1,1⟩, ⟨70,10,10⟩, ⟨8,1,1⟩, ⟨39,6,6⟩, ⟨11,1,1⟩,
    ⟨31,5,5⟩, ⟨36,5,5⟩, ⟨25,4,4⟩, ⟨35,5,5⟩, ⟨18,3,3⟩, ⟨20,3,3⟩,
    ⟨21,3,3⟩, ⟨48,7,7⟩, ⟨28,4,4⟩, ⟨33,5,5⟩, ⟨10,1,1⟩, ⟨16,3,3⟩,
    ⟨13,1,1⟩, ⟨24,4,4⟩, ⟨58,9,9⟩, ⟨23,4,4⟩, ⟨57,9,9⟩, ⟨15,1,1⟩,
    ⟨30,5,5⟩, ⟨14,1,1⟩, ⟨51,8,8⟩, ⟨12,1,1⟩, ⟨52,8,8⟩, ⟨22,3,3⟩,
    ⟨32,5,5⟩, ⟨27,4,4⟩]
  left := [
    ⟨⟨14,3,3⟩,-2⟩, ⟨⟨23,3,3⟩,1⟩, ⟨⟨57,8,8⟩,1⟩,
    ⟨⟨15,3,3⟩,-2⟩, ⟨⟨30,4,4⟩,1⟩, ⟨⟨51,7,7⟩,1⟩]
  right := [
    ⟨⟨14,1,3⟩,-2⟩, ⟨⟨23,4,3⟩,1⟩, ⟨⟨57,9,8⟩,1⟩,
    ⟨⟨15,1,3⟩,-2⟩, ⟨⟨30,5,4⟩,1⟩, ⟨⟨51,8,7⟩,1⟩]

private theorem verified8 : Law ⟨8,1,1⟩ := by
  refine certify seed8 [
    .point 7, .point 5, .point 20, .point 9, .point 31, .point 22,
    .point 29, .point 27, .reversed true 0 3, .reversed false 0 3, .point 21, .point 2,
    .point 14, .point 0, .point 15, .point 16, .point 33, .up false 1,
    .up true 1, .point 25, .point 23, .point 12, .point 56, .point 35,
    .point 18, .point 57, .up false 4, .up true 4, .point 28, .point 10,
    .point 34, .point 19, .point 72, .point 13, .point 11, .point 58,
    .down true 6, .down false 6, .point 50, .point 8, .point 74, .point 51,
    .point 45, .point 55, .point 64, .point 63, .down true 9, .down false 9,
    .point 71, .point 43, .point 17, .point 1, .point 44, .up false 5,
    .up true 5, .point 30, .point 32, .point 49, .point 69, .point 47,
    .point 3, .up false 2, .up true 2, .point 26, .point 24, .point 70,
    .point 48, .point 54, .point 4, .point 66, .point 67, .point 65,
    .down true 11, .down false 11, .point 37, .point 46, .point 36, .point 52,
    .point 6, .point 40, .point 62, .down true 8, .down false 8, .point 38,
    .point 68, .point 39, .point 53, .point 73, .point 42, .point 41,
    .evenOdd false 7 10, .evenOdd true 7 10, .point 61, .point 60, .point 59] ?_
  decide +kernel

def seed9 : Seed where
  vertex := [
    ⟨3,0,0⟩, ⟨23,4,4⟩, ⟨51,8,8⟩, ⟨13,1,1⟩, ⟨24,4,4⟩, ⟨58,9,9⟩,
    ⟨66,10,10⟩, ⟨10,1,1⟩, ⟨36,5,5⟩, ⟨21,3,3⟩, ⟨41,6,6⟩, ⟨38,5,5⟩,
    ⟨34,5,5⟩, ⟨44,6,6⟩, ⟨27,4,4⟩, ⟨25,4,4⟩, ⟨45,6,6⟩, ⟨26,4,4⟩,
    ⟨22,3,3⟩, ⟨18,3,3⟩, ⟨35,5,5⟩, ⟨20,3,3⟩, ⟨43,6,6⟩, ⟨32,5,5⟩,
    ⟨15,1,1⟩, ⟨59,9,9⟩, ⟨14,1,1⟩, ⟨17,3,3⟩, ⟨12,1,1⟩, ⟨68,10,10⟩,
    ⟨9,1,1⟩, ⟨19,3,3⟩, ⟨23,3,3⟩, ⟨33,5,5⟩, ⟨50,8,8⟩, ⟨11,1,1⟩,
    ⟨49,8,8⟩, ⟨16,1,1⟩]
  left := [
    ⟨⟨15,3,3⟩,-2⟩, ⟨⟨24,3,3⟩,1⟩, ⟨⟨58,8,8⟩,1⟩,
    ⟨⟨16,3,3⟩,-2⟩, ⟨⟨49,7,7⟩,1⟩, ⟨⟨32,4,4⟩,1⟩]
  right := [
    ⟨⟨15,1,3⟩,-2⟩, ⟨⟨24,4,3⟩,1⟩, ⟨⟨58,9,8⟩,1⟩,
    ⟨⟨16,1,3⟩,-2⟩, ⟨⟨49,8,7⟩,1⟩, ⟨⟨32,5,4⟩,1⟩]

private theorem verified9 : Law ⟨9,1,1⟩ := by
  refine certify seed9 [
    .point 28, .point 5, .point 33, .point 26, .point 1, .point 24,
    .point 22, .point 35, .reversed true 0 3, .reversed false 0 3, .point 25, .point 17,
    .point 29, .point 19, .point 7, .point 16, .point 30, .up false 1,
    .up true 1, .point 2, .point 13, .point 15, .point 12, .point 64,
    .point 61, .point 74, .point 60, .up false 5, .up true 5, .point 21,
    .point 31, .point 10, .point 18, .point 6, .point 37, .point 9,
    .point 71, .down true 6, .down false 6, .point 52, .point 8, .point 65,
    .point 20, .point 11, .point 14, .point 41, .point 57, .down true 11,
    .down false 11, .point 51, .up false 4, .up true 4, .point 34, .point 32,
    .point 0, .point 48, .point 53, .point 72, .point 54, .point 66,
    .point 42, .up false 2, .up true 2, .point 3, .point 23, .point 69,
    .point 68, .point 43, .point 55, .point 36, .point 70, .down true 9,
    .down false 9, .point 4, .point 47, .point 27, .point 73, .point 49,
    .point 50, .point 45, .point 59, .point 58, .down true 8, .down false 8,
    .point 56, .point 40, .point 63, .point 46, .point 44, .point 62,
    .evenOdd false 10 7, .evenOdd true 10 7, .point 39, .point 38, .point 67] ?_
  decide +kernel

def seed10 : Seed where
  vertex := [
    ⟨15,2,2⟩, ⟨21,3,3⟩, ⟨22,3,3⟩, ⟨21,3,3⟩, ⟨60,8,8⟩, ⟨20,3,3⟩,
    ⟨27,4,4⟩, ⟨25,4,4⟩, ⟨32,4,4⟩, ⟨45,6,6⟩, ⟨19,3,3⟩, ⟨48,6,6⟩,
    ⟨36,5,5⟩, ⟨34,5,5⟩, ⟨29,4,4⟩, ⟨30,4,4⟩, ⟨28,4,4⟩, ⟨46,6,6⟩,
    ⟨26,4,4⟩, ⟨47,6,6⟩, ⟨24,4,4⟩, ⟨15,1,1⟩, ⟨23,4,4⟩, ⟨17,1,1⟩,
    ⟨33,5,5⟩, ⟨16,1,1⟩, ⟨63,9,9⟩, ⟨12,1,1⟩, ⟨66,9,9⟩, ⟨10,1,1⟩,
    ⟨51,7,7⟩, ⟨11,1,1⟩, ⟨54,8,8⟩, ⟨14,1,1⟩, ⟨69,10,10⟩, ⟨13,1,1⟩,
    ⟨18,3,3⟩, ⟨35,5,5⟩]
  left := [
    ⟨⟨16,3,3⟩,-2⟩, ⟨⟨63,8,8⟩,1⟩, ⟨⟨23,3,3⟩,1⟩,
    ⟨⟨17,3,3⟩,-2⟩, ⟨⟨33,4,4⟩,1⟩, ⟨⟨52,7,7⟩,1⟩]
  right := [
    ⟨⟨16,1,3⟩,-2⟩, ⟨⟨63,9,8⟩,1⟩, ⟨⟨23,4,3⟩,1⟩,
    ⟨⟨17,1,3⟩,-2⟩, ⟨⟨33,5,4⟩,1⟩, ⟨⟨52,8,7⟩,1⟩]

private theorem verified10 : Law ⟨10,1,1⟩ := by
  refine certify seed10 [
    .point 27, .point 29, .point 25, .point 33, .point 31, .point 19,
    .point 23, .point 21, .reversed true 0 3, .reversed false 0 3, .point 34, .point 8,
    .point 3, .point 1, .point 0, .up false 2, .up true 2, .point 20,
    .point 18, .point 5, .point 16, .point 4, .point 14, .point 12,
    .point 13, .point 69, .point 6, .up false 4, .up true 4, .point 22,
    .point 11, .point 35, .point 10, .point 72, .point 55, .point 54,
    .point 56, .down true 8, .down false 8, .point 39, .point 73, .point 36,
    .point 74, .point 7, .point 15, .point 17, .point 9, .point 58,
    .point 57, .down true 9, .down false 9, .point 28, .up false 5, .up true 5,
    .point 40, .point 70, .point 30, .point 47, .point 71, .point 41,
    .point 49, .point 48, .point 2, .point 63, .point 64, .up false 1,
    .up true 1, .point 24, .point 43, .point 65, .point 26, .point 44,
    .point 66, .down true 11, .down false 11, .point 32, .point 46, .point 53,
    .point 51, .point 52, .point 50, .point 60, .point 62, .point 42,
    .point 61, .point 59, .down true 6, .down false 6, .point 38, .point 37,
    .point 68, .point 67, .point 45, .evenOdd false 10 7, .evenOdd true 10 7] ?_
  decide +kernel

def seed11 : Seed where
  vertex := [
    ⟨17,2,2⟩, ⟨25,4,4⟩, ⟨62,9,9⟩, ⟨12,1,1⟩, ⟨26,4,4⟩, ⟨11,1,1⟩,
    ⟨18,3,3⟩, ⟨46,6,6⟩, ⟨34,5,5⟩, ⟨27,4,4⟩, ⟨45,6,6⟩, ⟨39,5,5⟩,
    ⟨32,5,5⟩, ⟨16,1,1⟩, ⟨52,7,7⟩, ⟨30,4,4⟩, ⟨21,3,3⟩, ⟨28,4,4⟩,
    ⟨22,3,3⟩, ⟨43,6,6⟩, ⟨42,5,5⟩, ⟨17,3,3⟩, ⟨14,1,1⟩, ⟨56,8,8⟩,
    ⟨20,3,3⟩, ⟨47,6,6⟩, ⟨19,3,3⟩, ⟨44,6,6⟩, ⟨33,5,5⟩, ⟨24,3,3⟩,
    ⟨29,4,4⟩, ⟨25,3,3⟩, ⟨58,8,8⟩, ⟨23,3,3⟩, ⟨55,8,8⟩, ⟨13,1,1⟩,
    ⟨60,9,9⟩, ⟨15,1,1⟩]
  left := [
    ⟨⟨15,3,3⟩,-2⟩, ⟨⟨60,8,8⟩,1⟩, ⟨⟨26,3,3⟩,1⟩,
    ⟨⟨16,3,3⟩,-2⟩, ⟨⟨32,4,4⟩,1⟩, ⟨⟨55,7,7⟩,1⟩]
  right := [
    ⟨⟨15,1,3⟩,-2⟩, ⟨⟨60,9,8⟩,1⟩, ⟨⟨26,4,3⟩,1⟩,
    ⟨⟨16,1,3⟩,-2⟩, ⟨⟨32,5,4⟩,1⟩, ⟨⟨55,8,7⟩,1⟩]

private theorem verified11 : Law ⟨11,1,1⟩ := by
  refine certify seed11 [
    .point 3, .point 1, .point 33, .point 20, .point 35, .point 11,
    .reversed true 0 3, .reversed false 0 3, .point 19, .point 4, .point 24, .point 22,
    .point 14, .point 16, .point 31, .point 27, .point 29, .up false 2,
    .up true 2, .point 2, .point 7, .point 15, .point 28, .point 13,
    .point 55, .up false 4, .up true 4, .point 10, .point 26, .point 6,
    .point 73, .point 39, .point 38, .point 37, .point 9, .point 71,
    .point 47, .point 18, .down true 8, .down false 8, .point 17, .point 25,
    .point 8, .point 5, .point 23, .point 46, .down true 9, .down false 9,
    .point 50, .point 51, .point 49, .point 12, .point 63, .point 64,
    .up false 5, .up true 5, .point 32, .point 21, .point 62, .point 30,
    .point 54, .up false 1, .up true 1, .point 34, .point 42, .point 0,
    .point 60, .point 40, .point 52, .point 59, .point 58, .point 68,
    .point 74, .point 56, .down true 11, .down false 11, .point 45, .point 43,
    .point 69, .point 36, .point 70, .down true 6, .down false 6, .point 57,
    .point 61, .point 67, .point 72, .point 41, .point 66, .point 48,
    .point 65, .point 44, .point 53, .evenOdd false 7 10, .evenOdd true 7 10] ?_
  decide +kernel

def seed12 : Seed where
  vertex := [
    ⟨13,2,2⟩, ⟨14,2,2⟩, ⟨22,3,3⟩, ⟨49,7,7⟩, ⟨21,3,3⟩, ⟨48,7,7⟩,
    ⟨30,4,4⟩, ⟨50,7,7⟩, ⟨28,4,4⟩, ⟨58,9,9⟩, ⟨27,4,4⟩, ⟨34,5,5⟩,
    ⟨19,3,3⟩, ⟨54,8,8⟩, ⟨24,3,3⟩, ⟨52,8,8⟩, ⟨23,3,3⟩, ⟨51,8,8⟩,
    ⟨14,1,1⟩, ⟨33,5,5⟩, ⟨26,4,4⟩, ⟨57,9,9⟩, ⟨15,1,1⟩, ⟨16,3,3⟩,
    ⟨66,10,10⟩, ⟨18,3,3⟩, ⟨46,6,6⟩, ⟨17,3,3⟩, ⟨12,1,1⟩, ⟨32,5,5⟩,
    ⟨13,1,1⟩, ⟨25,4,4⟩, ⟨42,6,6⟩, ⟨39,5,5⟩, ⟨40,6,6⟩, ⟨20,3,3⟩,
    ⟨36,5,5⟩, ⟨41,6,6⟩]
  left := [
    ⟨⟨14,3,3⟩,-2⟩, ⟨⟨25,3,3⟩,1⟩, ⟨⟨57,8,8⟩,1⟩,
    ⟨⟨15,3,3⟩,-2⟩, ⟨⟨32,4,4⟩,1⟩, ⟨⟨51,7,7⟩,1⟩]
  right := [
    ⟨⟨14,1,3⟩,-2⟩, ⟨⟨25,4,3⟩,1⟩, ⟨⟨57,9,8⟩,1⟩,
    ⟨⟨15,1,3⟩,-2⟩, ⟨⟨32,5,4⟩,1⟩, ⟨⟨51,8,7⟩,1⟩]

private theorem verified12 : Law ⟨12,1,1⟩ := by
  refine certify seed12 [
    .point 26, .point 28, .point 16, .point 20, .reversed true 0 3, .reversed false 0 3,
    .point 21, .point 25, .point 23, .point 10, .point 33, .point 2,
    .point 0, .point 14, .point 12, .up false 1, .up true 1, .point 29,
    .point 18, .point 8, .point 6, .point 61, .point 4, .point 56,
    .up false 4, .up true 4, .point 27, .point 17, .point 9, .point 72,
    .point 34, .point 74, .point 64, .point 31, .down true 6, .down false 6,
    .point 32, .point 35, .point 30, .point 73, .point 62, .point 63,
    .point 24, .point 52, .down true 9, .down false 9, .point 3, .point 1,
    .point 5, .up false 5, .up true 5, .point 15, .point 13, .point 45,
    .point 11, .point 71, .point 69, .up false 2, .up true 2, .point 19,
    .point 7, .point 53, .point 68, .point 44, .point 39, .point 60,
    .point 59, .point 51, .down true 11, .down false 11, .point 22, .point 65,
    .point 47, .point 38, .point 37, .point 36, .point 55, .down true 8,
    .down false 8, .point 46, .point 50, .point 49, .point 48, .point 70,
    .point 41, .point 67, .point 40, .point 66, .evenOdd false 7 10, .evenOdd true 7 10,
    .point 57, .point 54, .point 58, .point 43, .point 42] ?_
  decide +kernel

def seed13 : Seed where
  vertex := [
    ⟨8,1,1⟩, ⟨14,4,4⟩, ⟨31,5,5⟩, ⟨36,5,5⟩, ⟨22,4,4⟩, ⟨61,9,9⟩,
    ⟨44,7,7⟩, ⟨42,6,6⟩, ⟨23,4,4⟩, ⟨54,9,9⟩, ⟨14,1,1⟩, ⟨55,9,9⟩,
    ⟨21,4,4⟩, ⟨59,9,9⟩, ⟨48,8,8⟩, ⟨30,5,5⟩, ⟨19,3,3⟩, ⟨26,4,4⟩,
    ⟨40,6,6⟩, ⟨24,4,4⟩, ⟨60,9,9⟩, ⟨25,4,4⟩, ⟨57,9,9⟩, ⟨13,1,1⟩,
    ⟨28,5,5⟩, ⟨53,8,8⟩, ⟨34,5,5⟩, ⟨38,6,6⟩, ⟨33,5,5⟩, ⟨18,3,3⟩,
    ⟨32,5,5⟩, ⟨47,8,8⟩, ⟨27,5,5⟩, ⟨16,1,1⟩, ⟨46,8,8⟩, ⟨17,1,1⟩,
    ⟨20,4,4⟩, ⟨15,1,1⟩]
  left := [
    ⟨⟨16,3,3⟩,-2⟩, ⟨⟨54,8,8⟩,1⟩, ⟨⟨20,3,3⟩,1⟩,
    ⟨⟨17,3,3⟩,-2⟩, ⟨⟨46,7,7⟩,1⟩, ⟨⟨27,4,4⟩,1⟩]
  right := [
    ⟨⟨16,1,3⟩,-2⟩, ⟨⟨54,9,8⟩,1⟩, ⟨⟨20,4,3⟩,1⟩,
    ⟨⟨17,1,3⟩,-2⟩, ⟨⟨46,8,7⟩,1⟩, ⟨⟨27,5,4⟩,1⟩]

private theorem verified13 : Law ⟨13,1,1⟩ := by
  refine certify seed13 [
    .point 21, .point 8, .point 35, .point 31, .point 33, .reversed true 0 3,
    .reversed false 0 3, .point 27, .point 14, .up false 2, .up true 2, .point 34,
    .point 10, .point 2, .point 6, .point 17, .point 19, .point 15,
    .up false 5, .up true 5, .point 30, .point 22, .point 71, .point 13,
    .point 0, .point 28, .point 26, .point 24, .point 70, .point 1,
    .point 69, .down true 8, .down false 8, .point 25, .point 72, .point 16,
    .point 57, .point 5, .point 66, .down true 11, .down false 11, .point 4,
    .point 50, .up false 4, .up true 4, .point 32, .point 29, .point 12,
    .point 49, .point 63, .point 62, .point 73, .point 23, .up false 1,
    .up true 1, .point 7, .point 9, .point 74, .point 20, .point 37,
    .point 11, .point 18, .point 3, .point 67, .point 68, .down true 9,
    .down false 9, .point 52, .point 41, .point 51, .point 36, .point 43,
    .point 44, .point 56, .down true 6, .down false 6, .point 61, .point 60,
    .evenOdd false 10 7, .evenOdd true 10 7, .point 47, .point 65, .point 39, .point 45,
    .point 42, .point 48, .point 64, .point 46, .point 58, .point 55,
    .point 38, .point 53, .point 54, .point 40, .point 59] ?_
  decide +kernel

def seed14 : Seed where
  vertex := [
    ⟨12,2,2⟩, ⟨10,2,2⟩, ⟨22,3,3⟩, ⟨21,3,3⟩, ⟨51,8,8⟩, ⟨23,3,3⟩,
    ⟨59,9,9⟩, ⟨27,4,4⟩, ⟨54,9,9⟩, ⟨28,4,4⟩, ⟨55,9,9⟩, ⟨24,4,4⟩,
    ⟨38,5,5⟩, ⟨39,6,6⟩, ⟨35,5,5⟩, ⟨50,8,8⟩, ⟨37,5,5⟩, ⟨16,3,3⟩,
    ⟨14,1,1⟩, ⟨15,3,3⟩, ⟨63,10,10⟩, ⟨17,3,3⟩, ⟨52,8,8⟩, ⟨18,3,3⟩,
    ⟨40,6,6⟩, ⟨26,4,4⟩, ⟨41,6,6⟩, ⟨19,3,3⟩, ⟨45,7,7⟩, ⟨20,3,3⟩,
    ⟨48,8,8⟩, ⟨36,5,5⟩, ⟨25,4,4⟩, ⟨32,5,5⟩, ⟨44,6,6⟩, ⟨31,5,5⟩,
    ⟨42,6,6⟩, ⟨46,7,7⟩]
  left := [
    ⟨⟨13,3,3⟩,-2⟩, ⟨⟨54,8,8⟩,1⟩, ⟨⟨24,3,3⟩,1⟩,
    ⟨⟨14,3,3⟩,-2⟩, ⟨⟨48,7,7⟩,1⟩, ⟨⟨31,4,4⟩,1⟩]
  right := [
    ⟨⟨13,1,3⟩,-2⟩, ⟨⟨54,9,8⟩,1⟩, ⟨⟨24,4,3⟩,1⟩,
    ⟨⟨14,1,3⟩,-2⟩, ⟨⟨48,8,7⟩,1⟩, ⟨⟨31,5,4⟩,1⟩]

private theorem verified14 : Law ⟨14,1,1⟩ := by
  refine certify seed14 [
    .point 16, .reversed true 0 3, .reversed false 0 3, .point 17, .point 15, .point 19,
    .point 21, .point 25, .point 27, .point 1, .point 0, .point 3,
    .up false 2, .up true 2, .point 9, .point 30, .point 23, .point 5,
    .point 7, .point 52, .point 51, .up false 5, .up true 5, .point 33,
    .point 31, .point 39, .point 72, .point 12, .point 29, .point 14,
    .point 10, .down true 8, .down false 8, .point 11, .point 22, .point 24,
    .point 34, .point 36, .point 32, .down true 11, .down false 11, .point 26,
    .point 35, .point 74, .up false 4, .up true 4, .point 28, .point 47,
    .point 13, .point 2, .point 20, .point 50, .up false 1, .up true 1,
    .point 6, .point 8, .point 71, .point 66, .point 57, .point 4,
    .point 60, .point 65, .point 45, .down true 9, .down false 9, .point 18,
    .point 61, .point 62, .point 58, .point 59, .down true 6, .down false 6,
    .point 63, .point 55, .point 56, .point 73, .point 37, .point 69,
    .point 38, .point 68, .point 67, .point 46, .evenOdd false 7 10, .evenOdd true 7 10,
    .point 53, .point 44, .point 54, .point 41, .point 42, .point 43,
    .point 64, .point 48, .point 40, .point 49, .point 70] ?_
  decide +kernel

def seed15 : Seed where
  vertex := [
    ⟨20,4,4⟩, ⟨26,3,3⟩, ⟨51,6,6⟩, ⟨27,4,4⟩, ⟨33,4,4⟩, ⟨53,7,7⟩,
    ⟨16,1,1⟩, ⟨26,4,4⟩, ⟨48,6,6⟩, ⟨32,4,4⟩, ⟨52,7,7⟩, ⟨20,3,3⟩,
    ⟨15,1,1⟩, ⟨55,8,8⟩, ⟨34,4,4⟩, ⟨28,4,4⟩, ⟨37,5,5⟩, ⟨19,3,3⟩,
    ⟨39,5,5⟩, ⟨38,5,5⟩, ⟨31,4,4⟩, ⟨44,6,6⟩, ⟨29,4,4⟩, ⟨30,4,4⟩,
    ⟨46,6,6⟩, ⟨41,5,5⟩, ⟨22,3,3⟩, ⟨23,3,3⟩, ⟨24,3,3⟩, ⟨64,8,8⟩,
    ⟨21,3,3⟩, ⟨40,5,5⟩, ⟨49,6,6⟩, ⟨17,3,3⟩, ⟨50,6,6⟩, ⟨18,3,3⟩,
    ⟨25,3,3⟩, ⟨57,8,8⟩]
  left := [
    ⟨⟨15,3,3⟩,-2⟩, ⟨⟨65,8,8⟩,1⟩, ⟨⟨26,3,3⟩,1⟩,
    ⟨⟨16,3,3⟩,-2⟩, ⟨⟨54,7,7⟩,1⟩, ⟨⟨36,4,4⟩,1⟩]
  right := [
    ⟨⟨15,1,3⟩,-2⟩, ⟨⟨65,9,8⟩,1⟩, ⟨⟨26,4,3⟩,1⟩,
    ⟨⟨16,1,3⟩,-2⟩, ⟨⟨54,8,7⟩,1⟩, ⟨⟨36,5,4⟩,1⟩]

private theorem verified15 : Law ⟨15,1,1⟩ := by
  refine certify seed15 [
    .point 10, .point 4, .reversed true 0 3, .reversed false 0 3, .point 31, .point 33,
    .point 15, .point 9, .point 28, .point 24, .point 25, .point 26,
    .point 34, .up false 2, .up true 2, .point 5, .point 1, .point 13,
    .point 20, .point 21, .point 18, .point 7, .point 2, .point 12,
    .point 45, .up false 5, .up true 5, .point 73, .point 14, .point 17,
    .point 16, .point 29, .point 23, .point 40, .down true 8, .down false 8,
    .point 69, .point 19, .point 60, .point 22, .point 61, .point 6,
    .point 30, .point 32, .point 0, .down true 11, .down false 11, .point 8,
    .point 3, .up false 4, .up true 4, .point 74, .point 11, .point 50,
    .point 35, .point 51, .point 56, .point 37, .point 64, .point 48,
    .point 59, .point 27, .up false 1, .up true 1, .point 49, .point 66,
    .point 67, .point 68, .point 53, .point 46, .down true 9, .down false 9,
    .point 72, .point 44, .point 55, .point 41, .point 54, .point 57,
    .point 52, .point 36, .point 39, .point 42, .down true 6, .down false 6,
    .point 47, .point 70, .point 71, .point 43, .point 63, .point 38,
    .point 58, .point 62, .point 65, .evenOdd false 10 7, .evenOdd true 10 7] ?_
  decide +kernel

def seed16 : Seed where
  vertex := [
    ⟨8,1,1⟩, ⟨8,1,1⟩, ⟨59,8,8⟩, ⟨23,3,3⟩, ⟨38,5,5⟩, ⟨24,3,3⟩,
    ⟨35,4,4⟩, ⟨46,6,6⟩, ⟨31,4,4⟩, ⟨44,6,6⟩, ⟨42,5,5⟩, ⟨22,3,3⟩,
    ⟨25,3,3⟩, ⟨58,8,8⟩, ⟨40,5,5⟩, ⟨45,6,6⟩, ⟨39,5,5⟩, ⟨21,3,3⟩,
    ⟨53,7,7⟩, ⟨20,3,3⟩, ⟨36,5,5⟩, ⟨54,8,8⟩, ⟨17,1,1⟩, ⟨72,10,10⟩,
    ⟨16,1,1⟩, ⟨18,3,3⟩, ⟨52,6,6⟩, ⟨26,4,4⟩, ⟨29,4,4⟩, ⟨51,6,6⟩,
    ⟨28,4,4⟩, ⟨37,5,5⟩, ⟨50,6,6⟩, ⟨19,3,3⟩, ⟨49,6,6⟩, ⟨27,4,4⟩,
    ⟨30,4,4⟩, ⟨33,4,4⟩]
  left := [
    ⟨⟨16,3,3⟩,-2⟩, ⟨⟨65,8,8⟩,1⟩, ⟨⟨26,3,3⟩,1⟩,
    ⟨⟨17,3,3⟩,-2⟩, ⟨⟨54,7,7⟩,1⟩, ⟨⟨36,4,4⟩,1⟩]
  right := [
    ⟨⟨16,1,3⟩,-2⟩, ⟨⟨65,9,8⟩,1⟩, ⟨⟨26,4,3⟩,1⟩,
    ⟨⟨17,1,3⟩,-2⟩, ⟨⟨54,8,7⟩,1⟩, ⟨⟨36,5,4⟩,1⟩]

private theorem verified16 : Law ⟨16,1,1⟩ := by
  refine certify seed16 [
    .point 22, .point 20, .reversed true 0 3, .reversed false 0 3, .point 23, .point 31,
    .point 17, .point 15, .point 9, .point 1, .point 3, .point 10,
    .up false 2, .up true 2, .point 25, .point 33, .point 28, .point 26,
    .point 34, .point 6, .point 39, .point 35, .point 58, .point 4,
    .up false 5, .up true 5, .point 18, .point 29, .point 2, .point 14,
    .point 12, .point 71, .point 8, .point 73, .down true 8, .down false 8,
    .point 7, .point 13, .point 5, .point 45, .point 74, .point 32,
    .point 30, .point 27, .point 24, .down true 11, .down false 11, .point 16,
    .up false 4, .up true 4, .point 19, .point 61, .point 53, .point 69,
    .point 11, .point 0, .point 50, .point 37, .point 38, .point 70,
    .point 44, .up false 1, .up true 1, .point 64, .point 47, .point 72,
    .point 67, .point 66, .point 59, .point 55, .down true 9, .down false 9,
    .point 21, .point 52, .point 51, .point 42, .point 68, .point 41,
    .point 60, .point 63, .point 62, .point 40, .down true 6, .down false 6,
    .point 36, .point 46, .point 49, .point 48, .point 43, .point 65,
    .point 57, .point 56, .evenOdd false 10 7, .evenOdd true 10 7, .point 54] ?_
  decide +kernel

def seed17 : Seed where
  vertex := [
    ⟨31,4,4⟩, ⟨23,4,4⟩, ⟨21,3,3⟩, ⟨42,5,5⟩, ⟨18,3,3⟩, ⟨51,6,6⟩,
    ⟨48,6,6⟩, ⟨38,5,5⟩, ⟨50,6,6⟩, ⟨37,5,5⟩, ⟨46,6,6⟩, ⟨34,4,4⟩,
    ⟨25,4,4⟩, ⟨66,9,9⟩, ⟨33,4,4⟩, ⟨43,6,6⟩, ⟨30,4,4⟩, ⟨35,5,5⟩,
    ⟨49,6,6⟩, ⟨32,4,4⟩, ⟨26,4,4⟩, ⟨41,5,5⟩, ⟨27,4,4⟩, ⟨29,4,4⟩,
    ⟨28,4,4⟩, ⟨47,6,6⟩, ⟨31,4,4⟩, ⟨39,5,5⟩, ⟨22,3,3⟩, ⟨23,3,3⟩,
    ⟨62,8,8⟩, ⟨20,3,3⟩, ⟨24,3,3⟩, ⟨53,7,7⟩, ⟨19,3,3⟩, ⟨36,5,5⟩,
    ⟨54,8,8⟩, ⟨17,1,1⟩]
  left := [
    ⟨⟨16,3,3⟩,-2⟩, ⟨⟨65,8,8⟩,1⟩, ⟨⟨25,3,3⟩,1⟩,
    ⟨⟨17,3,3⟩,-2⟩, ⟨⟨54,7,7⟩,1⟩, ⟨⟨35,4,4⟩,1⟩]
  right := [
    ⟨⟨16,1,3⟩,-2⟩, ⟨⟨65,9,8⟩,1⟩, ⟨⟨25,4,3⟩,1⟩,
    ⟨⟨17,1,3⟩,-2⟩, ⟨⟨54,8,7⟩,1⟩, ⟨⟨35,5,4⟩,1⟩]

private theorem verified17 : Law ⟨17,1,1⟩ := by
  refine certify seed17 [
    .point 35, .reversed true 0 3, .reversed false 0 3, .point 2, .point 32, .point 29,
    .point 0, .point 26, .point 27, .point 30, .up false 2, .up true 2,
    .point 10, .point 18, .point 20, .point 22, .point 21, .point 14,
    .point 24, .point 17, .point 12, .point 9, .up false 5, .up true 5,
    .point 15, .point 33, .point 7, .point 5, .point 25, .point 71,
    .point 19, .point 1, .down true 8, .down false 8, .point 13, .point 65,
    .point 62, .point 8, .point 23, .point 4, .point 16, .point 6,
    .point 3, .down true 11, .down false 11, .point 72, .point 31, .up false 4,
    .up true 4, .point 34, .point 68, .point 56, .point 57, .point 53,
    .point 45, .point 37, .point 61, .point 28, .point 36, .point 74,
    .up false 1, .up true 1, .point 50, .point 11, .point 54, .point 55,
    .point 38, .point 60, .point 70, .down true 9, .down false 9, .point 67,
    .point 49, .point 39, .point 58, .point 48, .point 66, .point 59,
    .point 73, .point 44, .point 52, .down true 6, .down false 6, .point 64,
    .point 43, .point 51, .point 63, .point 40, .point 42, .point 41,
    .evenOdd false 10 7, .evenOdd true 10 7, .point 47, .point 69, .point 46] ?_
  decide +kernel

def seed18 : Seed where
  vertex := [
    ⟨4,0,0⟩, ⟨7,1,1⟩, ⟨40,5,5⟩, ⟨31,4,4⟩, ⟨37,5,5⟩, ⟨47,5,5⟩,
    ⟨42,5,5⟩, ⟨39,5,5⟩, ⟨33,4,4⟩, ⟨36,5,5⟩, ⟨29,4,4⟩, ⟨38,5,5⟩,
    ⟨23,3,3⟩, ⟨63,8,8⟩, ⟨41,5,5⟩, ⟨51,6,6⟩, ⟨22,3,3⟩, ⟨58,7,7⟩,
    ⟨32,4,4⟩, ⟨43,5,5⟩, ⟨34,4,4⟩, ⟨57,7,7⟩, ⟨25,3,3⟩, ⟨62,8,8⟩,
    ⟨27,3,3⟩, ⟨26,3,3⟩, ⟨50,6,6⟩, ⟨24,3,3⟩, ⟨28,3,3⟩, ⟨60,8,8⟩,
    ⟨18,1,1⟩, ⟨30,4,4⟩, ⟨19,1,1⟩, ⟨64,9,9⟩, ⟨21,1,1⟩, ⟨35,5,5⟩,
    ⟨20,1,1⟩, ⟨59,8,8⟩]
  left := [
    ⟨⟨20,3,3⟩,-2⟩, ⟨⟨29,3,3⟩,1⟩, ⟨⟨64,8,8⟩,1⟩,
    ⟨⟨21,3,3⟩,-2⟩, ⟨⟨35,4,4⟩,1⟩, ⟨⟨59,7,7⟩,1⟩]
  right := [
    ⟨⟨20,1,3⟩,-2⟩, ⟨⟨29,4,3⟩,1⟩, ⟨⟨64,9,8⟩,1⟩,
    ⟨⟨21,1,3⟩,-2⟩, ⟨⟨35,5,4⟩,1⟩, ⟨⟨59,8,7⟩,1⟩]

private theorem verified18 : Law ⟨18,1,1⟩ := by
  refine certify seed18 [
    .point 28, .point 30, .point 34, .point 32, .reversed true 0 3, .reversed false 0 3,
    .point 14, .point 10, .point 25, .point 20, .point 23, .point 22,
    .point 26, .up false 1, .up true 1, .point 8, .point 29, .point 1,
    .point 16, .point 6, .point 18, .up false 4, .up true 4, .point 33,
    .point 7, .point 2, .point 9, .point 5, .point 0, .point 12,
    .point 4, .point 17, .point 72, .point 74, .point 73, .point 3,
    .point 64, .point 65, .down true 6, .down false 6, .point 24, .point 13,
    .point 61, .point 58, .point 39, .point 69, .point 68, .down true 9,
    .down false 9, .point 19, .point 15, .up false 5, .up true 5, .point 35,
    .point 27, .point 45, .point 21, .point 11, .up false 2, .up true 2,
    .point 31, .point 43, .point 71, .point 44, .point 37, .point 42,
    .point 47, .point 36, .point 41, .point 49, .point 60, .point 52,
    .point 59, .point 53, .point 63, .point 70, .down true 11, .down false 11,
    .point 50, .point 40, .point 55, .point 66, .point 38, .point 67,
    .down true 8, .down false 8, .point 46, .point 56, .point 62, .point 57,
    .point 51, .point 54, .point 48, .evenOdd false 7 10, .evenOdd true 7 10] ?_
  decide +kernel

def seed19 : Seed where
  vertex := [
    ⟨16,2,2⟩, ⟨37,7,7⟩, ⟨35,5,5⟩, ⟨31,4,4⟩, ⟨28,4,4⟩, ⟨50,6,6⟩,
    ⟨45,6,6⟩, ⟨37,5,5⟩, ⟨46,6,6⟩, ⟨30,4,4⟩, ⟨22,3,3⟩, ⟨32,5,5⟩,
    ⟨53,8,8⟩, ⟨19,1,1⟩, ⟨57,8,8⟩, ⟨33,5,5⟩, ⟨55,8,8⟩, ⟨36,5,5⟩,
    ⟨48,6,6⟩, ⟨27,4,4⟩, ⟨47,6,6⟩, ⟨20,3,3⟩, ⟨40,5,5⟩, ⟨39,5,5⟩,
    ⟨41,5,5⟩, ⟨24,4,4⟩, ⟨38,5,5⟩, ⟨25,4,4⟩, ⟨64,9,9⟩, ⟨29,4,4⟩,
    ⟨42,5,5⟩, ⟨26,4,4⟩, ⟨43,5,5⟩, ⟨34,5,5⟩, ⟨58,8,8⟩, ⟨23,3,3⟩,
    ⟨21,3,3⟩, ⟨49,6,6⟩]
  left := [
    ⟨⟨18,3,3⟩,-2⟩, ⟨⟨62,8,8⟩,1⟩, ⟨⟨24,3,3⟩,1⟩,
    ⟨⟨19,3,3⟩,-2⟩, ⟨⟨53,7,7⟩,1⟩, ⟨⟨32,4,4⟩,1⟩]
  right := [
    ⟨⟨18,1,3⟩,-2⟩, ⟨⟨62,9,8⟩,1⟩, ⟨⟨24,4,3⟩,1⟩,
    ⟨⟨19,1,3⟩,-2⟩, ⟨⟨53,8,7⟩,1⟩, ⟨⟨32,5,4⟩,1⟩]

private theorem verified19 : Law ⟨19,1,1⟩ := by
  refine certify seed19 [
    .point 11, .reversed true 0 3, .reversed false 0 3, .point 19, .point 34, .point 8,
    .point 33, .up false 2, .up true 2, .point 23, .point 25, .point 29,
    .point 17, .point 2, .point 27, .point 7, .point 1, .up false 5,
    .up true 5, .point 9, .point 13, .point 31, .point 0, .point 15,
    .point 5, .point 24, .point 21, .point 20, .point 22, .point 28,
    .point 30, .down true 8, .down false 8, .point 69, .point 4, .point 6,
    .point 18, .point 16, .point 35, .point 3, .down true 11, .down false 11,
    .point 72, .point 43, .up false 4, .up true 4, .point 10, .point 44,
    .point 14, .point 47, .point 12, .point 32, .point 37, .point 55,
    .point 73, .up false 1, .up true 1, .point 59, .point 60, .point 26,
    .point 58, .point 36, .point 54, .point 64, .point 65, .point 70,
    .point 63, .point 46, .down true 9, .down false 9, .point 74, .point 53,
    .point 52, .point 42, .point 66, .point 38, .point 56, .point 57,
    .down true 6, .down false 6, .point 68, .point 40, .point 41, .point 51,
    .evenOdd false 10 7, .evenOdd true 10 7, .point 45, .point 71, .point 39, .point 49,
    .point 61, .point 48, .point 50, .point 67, .point 62] ?_
  decide +kernel

def seed20 : Seed where
  vertex := [
    ⟨7,1,1⟩, ⟨31,4,4⟩, ⟨61,8,8⟩, ⟨24,3,3⟩, ⟨55,7,7⟩, ⟨31,4,4⟩,
    ⟨56,7,7⟩, ⟨21,3,3⟩, ⟨39,5,5⟩, ⟨43,5,5⟩, ⟨28,4,4⟩, ⟨41,5,5⟩,
    ⟨42,5,5⟩, ⟨47,6,6⟩, ⟨45,5,5⟩, ⟨29,4,4⟩, ⟨38,5,5⟩, ⟨27,4,4⟩,
    ⟨46,5,5⟩, ⟨35,5,5⟩, ⟨58,8,8⟩, ⟨34,5,5⟩, ⟨57,8,8⟩, ⟨33,5,5⟩,
    ⟨20,1,1⟩, ⟨64,9,9⟩, ⟨30,4,4⟩, ⟨36,5,5⟩, ⟨44,5,5⟩, ⟨32,4,4⟩,
    ⟨40,5,5⟩, ⟨48,6,6⟩, ⟨22,3,3⟩, ⟨37,5,5⟩, ⟨50,6,6⟩, ⟨25,3,3⟩,
    ⟨26,3,3⟩, ⟨23,3,3⟩]
  left := [
    ⟨⟨19,3,3⟩,-2⟩, ⟨⟨27,3,3⟩,1⟩, ⟨⟨64,8,8⟩,1⟩,
    ⟨⟨20,3,3⟩,-2⟩, ⟨⟨33,4,4⟩,1⟩, ⟨⟨57,7,7⟩,1⟩]
  right := [
    ⟨⟨19,1,3⟩,-2⟩, ⟨⟨27,4,3⟩,1⟩, ⟨⟨64,9,8⟩,1⟩,
    ⟨⟨20,1,3⟩,-2⟩, ⟨⟨33,5,4⟩,1⟩, ⟨⟨57,8,7⟩,1⟩]

private theorem verified20 : Law ⟨20,1,1⟩ := by
  refine certify seed20 [
    .point 22, .reversed true 0 3, .reversed false 0 3, .point 5, .point 30, .point 35,
    .point 1, .point 33, .point 34, .up false 1, .up true 1, .point 15,
    .point 8, .point 13, .point 24, .point 3, .point 27, .up false 4,
    .up true 4, .point 21, .point 19, .point 17, .point 25, .point 31,
    .point 14, .point 6, .point 28, .point 9, .point 10, .point 7,
    .point 26, .point 12, .point 16, .down true 6, .down false 6, .point 11,
    .point 29, .point 70, .point 32, .point 69, .point 74, .point 57,
    .down true 9, .down false 9, .point 71, .point 2, .point 4, .up false 5,
    .up true 5, .point 20, .point 18, .point 66, .point 41, .point 0,
    .point 39, .point 73, .up false 2, .up true 2, .point 23, .point 50,
    .point 60, .point 49, .point 72, .point 44, .point 65, .point 43,
    .point 63, .point 51, .point 48, .point 68, .point 62, .down true 11,
    .down false 11, .point 40, .point 47, .point 37, .point 61, .point 52,
    .point 42, .point 45, .point 58, .down true 8, .down false 8, .point 36,
    .point 38, .point 67, .point 64, .point 46, .evenOdd false 10 7, .evenOdd true 10 7,
    .point 56, .point 55, .point 54, .point 53, .point 59] ?_
  decide +kernel

def seed21 : Seed where
  vertex := [
    ⟨34,5,5⟩, ⟨7,1,1⟩, ⟨34,4,4⟩, ⟨26,3,3⟩, ⟨25,3,3⟩, ⟨58,7,7⟩,
    ⟨21,1,1⟩, ⟨61,8,8⟩, ⟨28,3,3⟩, ⟨63,8,8⟩, ⟨27,3,3⟩, ⟨37,5,5⟩,
    ⟨35,4,4⟩, ⟨46,5,5⟩, ⟨33,4,4⟩, ⟨24,3,3⟩, ⟨56,6,6⟩, ⟨36,5,5⟩,
    ⟨49,5,5⟩, ⟨38,5,5⟩, ⟨31,4,4⟩, ⟨48,5,5⟩, ⟨30,4,4⟩, ⟨40,5,5⟩,
    ⟨44,5,5⟩, ⟨22,3,3⟩, ⟨54,6,6⟩, ⟨41,5,5⟩, ⟨47,5,5⟩, ⟨39,5,5⟩,
    ⟨23,3,3⟩, ⟨50,6,6⟩, ⟨43,5,5⟩, ⟨32,4,4⟩, ⟨45,5,5⟩, ⟨29,4,4⟩,
    ⟨42,5,5⟩, ⟨52,6,6⟩]
  left := [
    ⟨⟨20,3,3⟩,-2⟩, ⟨⟨29,3,3⟩,1⟩, ⟨⟨67,8,8⟩,1⟩,
    ⟨⟨21,3,3⟩,-2⟩, ⟨⟨61,7,7⟩,1⟩, ⟨⟨36,4,4⟩,1⟩]
  right := [
    ⟨⟨20,1,3⟩,-2⟩, ⟨⟨29,4,3⟩,1⟩, ⟨⟨67,9,8⟩,1⟩,
    ⟨⟨21,1,3⟩,-2⟩, ⟨⟨61,8,7⟩,1⟩, ⟨⟨36,5,4⟩,1⟩]

private theorem verified21 : Law ⟨21,1,1⟩ := by
  refine certify seed21 [
    .point 4, .reversed true 0 3, .reversed false 0 3, .point 23, .point 28, .point 13,
    .point 2, .point 1, .point 8, .point 6, .up false 1, .up true 1,
    .point 33, .point 20, .point 18, .point 31, .point 12, .point 0,
    .point 10, .up false 5, .up true 5, .point 15, .point 9, .point 17,
    .point 27, .point 21, .point 25, .point 34, .point 30, .point 22,
    .point 32, .point 11, .point 26, .point 19, .point 16, .down true 6,
    .down false 6, .point 29, .point 37, .point 35, .point 47, .point 24,
    .point 73, .point 14, .down true 11, .down false 11, .point 48, .point 3,
    .point 71, .point 36, .up false 4, .up true 4, .point 5, .point 63,
    .point 7, .point 44, .point 39, .point 58, .up false 2, .up true 2,
    .point 74, .point 72, .point 53, .point 56, .point 69, .point 45,
    .point 64, .point 68, .point 66, .point 59, .point 67, .point 55,
    .point 54, .point 49, .point 46, .point 40, .down true 9, .down false 9,
    .point 38, .point 57, .point 51, .point 62, .point 52, .point 61,
    .down true 8, .down false 8, .point 41, .point 43, .point 42, .point 50,
    .point 65, .point 70, .point 60, .evenOdd false 7 10, .evenOdd true 7 10] ?_
  decide +kernel

def seed22 : Seed where
  vertex := [
    ⟨35,4,4⟩, ⟨18,3,3⟩, ⟨26,3,3⟩, ⟨41,5,5⟩, ⟨30,4,4⟩, ⟨54,6,6⟩,
    ⟨25,3,3⟩, ⟨43,5,5⟩, ⟨22,3,3⟩, ⟨44,5,5⟩, ⟨50,6,6⟩, ⟨42,5,5⟩,
    ⟨31,4,4⟩, ⟨56,6,6⟩, ⟨53,6,6⟩, ⟨23,3,3⟩, ⟨52,6,6⟩, ⟨27,3,3⟩,
    ⟨32,4,4⟩, ⟨57,6,6⟩, ⟨36,5,5⟩, ⟨55,6,6⟩, ⟨40,5,5⟩, ⟨29,4,4⟩,
    ⟨49,5,5⟩, ⟨28,4,4⟩, ⟨35,4,4⟩, ⟨45,5,5⟩, ⟨51,6,6⟩, ⟨39,5,5⟩,
    ⟨47,5,5⟩, ⟨38,5,5⟩, ⟨24,3,3⟩, ⟨34,4,4⟩, ⟨48,5,5⟩, ⟨33,4,4⟩,
    ⟨37,5,5⟩, ⟨46,5,5⟩]
  left := [
    ⟨⟨20,3,3⟩,-2⟩, ⟨⟨69,8,8⟩,1⟩, ⟨⟨28,3,3⟩,1⟩,
    ⟨⟨21,3,3⟩,-2⟩, ⟨⟨36,4,4⟩,1⟩, ⟨⟨62,7,7⟩,1⟩]
  right := [
    ⟨⟨20,1,3⟩,-2⟩, ⟨⟨69,9,8⟩,1⟩, ⟨⟨28,4,3⟩,1⟩,
    ⟨⟨21,1,3⟩,-2⟩, ⟨⟨36,5,4⟩,1⟩, ⟨⟨62,8,7⟩,1⟩]

private theorem verified22 : Law ⟨22,1,1⟩ := by
  refine certify seed22 [
    .reversed true 0 3, .reversed false 0 3, .point 6, .point 13, .point 30, .point 4,
    .point 0, .point 15, .up false 2, .up true 2, .point 23, .point 21,
    .point 2, .point 10, .point 16, .point 33, .point 31, .point 24,
    .up false 4, .up true 4, .point 18, .point 34, .point 29, .point 27,
    .point 20, .point 1, .point 9, .point 5, .point 7, .point 25,
    .point 35, .point 28, .point 32, .point 22, .down true 8, .down false 8,
    .point 8, .point 26, .point 14, .point 12, .point 3, .point 19,
    .point 11, .point 17, .down true 9, .down false 9, .point 66, .point 51,
    .point 73, .point 72, .up false 5, .up true 5, .point 65, .point 59,
    .point 71, .point 41, .point 42, .point 36, .point 40, .up false 1,
    .up true 1, .point 56, .point 69, .point 37, .point 39, .point 45,
    .point 47, .point 49, .point 48, .point 58, .point 57, .point 50,
    .point 60, .point 68, .point 67, .down true 11, .down false 11, .point 70,
    .point 38, .point 64, .point 63, .point 46, .point 74, .point 52,
    .down true 6, .down false 6, .point 62, .point 54, .point 44, .point 53,
    .point 43, .point 55, .point 61, .evenOdd false 7 10, .evenOdd true 7 10] ?_
  decide +kernel

def seed23 : Seed where
  vertex := [
    ⟨27,4,4⟩, ⟨15,3,3⟩, ⟨50,5,5⟩, ⟨34,4,4⟩, ⟨26,3,3⟩, ⟨57,6,6⟩,
    ⟨49,5,5⟩, ⟨33,4,4⟩, ⟨38,5,5⟩, ⟨58,6,6⟩, ⟨37,5,5⟩, ⟨55,6,6⟩,
    ⟨42,5,5⟩, ⟨48,5,5⟩, ⟨46,5,5⟩, ⟨32,4,4⟩, ⟨56,6,6⟩, ⟨30,4,4⟩,
    ⟨35,4,4⟩, ⟨52,6,6⟩, ⟨28,3,3⟩, ⟨51,6,6⟩, ⟨24,3,3⟩, ⟨43,5,5⟩,
    ⟨23,3,3⟩, ⟨36,4,4⟩, ⟨25,3,3⟩, ⟨39,5,5⟩, ⟨31,4,4⟩, ⟨54,6,6⟩,
    ⟨27,3,3⟩, ⟨41,5,5⟩, ⟨53,6,6⟩, ⟨40,5,5⟩, ⟨29,4,4⟩, ⟨45,5,5⟩,
    ⟨44,5,5⟩, ⟨47,5,5⟩]
  left := [
    ⟨⟨21,3,3⟩,-2⟩, ⟨⟨29,3,3⟩,1⟩, ⟨⟨69,8,8⟩,1⟩,
    ⟨⟨22,3,3⟩,-2⟩, ⟨⟨62,7,7⟩,1⟩, ⟨⟨37,4,4⟩,1⟩]
  right := [
    ⟨⟨21,1,3⟩,-2⟩, ⟨⟨29,4,3⟩,1⟩, ⟨⟨69,9,8⟩,1⟩,
    ⟨⟨22,1,3⟩,-2⟩, ⟨⟨62,8,7⟩,1⟩, ⟨⟨37,5,4⟩,1⟩]

private theorem verified23 : Law ⟨23,1,1⟩ := by
  refine certify seed23 [
    .reversed true 0 3, .reversed false 0 3, .point 22, .point 20, .point 24, .point 2,
    .point 28, .point 18, .up false 1, .up true 1, .point 32, .point 15,
    .point 26, .point 13, .point 5, .point 1, .point 16, .point 23,
    .up false 5, .up true 5, .point 8, .point 6, .point 25, .point 31,
    .point 29, .point 10, .point 21, .point 34, .point 33, .point 12,
    .point 35, .point 11, .point 4, .point 0, .down true 6, .down false 6,
    .point 19, .point 17, .point 30, .point 27, .point 9, .point 14,
    .point 3, .point 7, .down true 11, .down false 11, .point 58, .point 37,
    .point 59, .up false 4, .up true 4, .point 71, .point 47, .point 60,
    .point 51, .point 57, .point 56, .point 64, .up false 2, .up true 2,
    .point 67, .point 61, .point 41, .point 39, .point 74, .point 68,
    .point 55, .point 73, .point 72, .point 48, .point 54, .point 53,
    .point 63, .point 40, .point 38, .point 36, .down true 9, .down false 9,
    .point 62, .point 50, .point 52, .point 49, .point 69, .point 46,
    .point 70, .down true 8, .down false 8, .point 44, .point 66, .point 65,
    .point 43, .point 42, .point 45, .evenOdd false 7 10, .evenOdd true 7 10] ?_
  decide +kernel

def seed24 : Seed where
  vertex := [
    ⟨10,2,2⟩, ⟨21,2,3⟩, ⟨50,7,5⟩, ⟨41,6,5⟩, ⟨27,3,3⟩, ⟨57,9,6⟩,
    ⟨59,9,6⟩, ⟨26,3,3⟩, ⟨39,6,5⟩, ⟨51,7,5⟩, ⟨32,4,4⟩, ⟨49,7,5⟩,
    ⟨31,4,4⟩, ⟨58,9,6⟩, ⟨56,7,6⟩, ⟨36,6,4⟩, ⟨25,3,3⟩, ⟨38,6,5⟩,
    ⟨24,3,3⟩, ⟨40,6,5⟩, ⟨35,5,4⟩, ⟨37,6,5⟩, ⟨34,5,4⟩, ⟨52,7,6⟩,
    ⟨44,7,5⟩, ⟨53,7,6⟩, ⟨42,7,5⟩, ⟨28,4,3⟩, ⟨54,7,6⟩, ⟨33,5,4⟩,
    ⟨55,7,6⟩, ⟨43,7,5⟩, ⟨30,4,4⟩, ⟨47,7,5⟩, ⟨29,4,4⟩, ⟨45,7,5⟩,
    ⟨48,7,5⟩, ⟨46,7,5⟩]
  left := [
    ⟨⟨55,9,6⟩,-2⟩, ⟨⟨28,3,3⟩,1⟩, ⟨⟨42,6,5⟩,1⟩,
    ⟨⟨56,9,6⟩,-2⟩, ⟨⟨36,5,4⟩,1⟩, ⟨⟨33,4,4⟩,1⟩]
  right := [
    ⟨⟨22,3,3⟩,-2⟩, ⟨⟨29,4,3⟩,1⟩, ⟨⟨71,11,8⟩,1⟩,
    ⟨⟨23,3,3⟩,-2⟩, ⟨⟨62,9,7⟩,1⟩, ⟨⟨37,6,4⟩,1⟩]

private theorem verified24 : Law ⟨24,3,1⟩ := by
  refine certify seed24 [
    .reversed true 0 3, .point 16, .point 14, .point 5, .point 2, .up false 1,
    .point 25, .up true 1, .point 32, .point 30, .point 10, .point 8,
    .up false 5, .point 27, .point 20, .point 18, .up false 4, .point 13,
    .up true 5, .point 19, .point 15, .point 6, .point 17, .point 1,
    .up false 2, .point 24, .point 29, .point 22, .point 33, .point 35,
    .point 31, .point 34, .point 9, .point 0, .point 7, .down true 6,
    .point 21, .point 23, .point 26, .point 28, .point 12, .reversed false 0 3,
    .point 3, .point 11, .point 4, .down true 11, .point 72, .point 49,
    .up true 4, .point 51, .point 50, .point 52, .point 41, .point 74,
    .point 71, .point 37, .evenOdd false 10 7, .point 73, .point 60, .up true 2,
    .point 55, .point 54, .point 65, .point 68, .point 53, .point 67,
    .point 66, .point 39, .point 47, .point 45, .point 44, .point 61,
    .point 43, .down false 6, .point 38, .point 40, .down true 9, .point 56,
    .point 62, .point 63, .down false 11, .point 46, .point 42, .point 36,
    .point 48, .down false 9, .point 69, .point 70, .down true 8, .point 59,
    .point 57, .point 58, .point 64, .down false 8, .evenOdd true 10 7] ?_
  decide +kernel

def seed25 : Seed where
  vertex := [
    ⟨8,0,2⟩, ⟨12,2,2⟩, ⟨57,9,6⟩, ⟨27,3,3⟩, ⟨40,6,5⟩, ⟨58,9,6⟩,
    ⟨60,9,6⟩, ⟨39,6,5⟩, ⟨34,5,4⟩, ⟨38,6,5⟩, ⟨25,3,3⟩, ⟨36,6,4⟩,
    ⟨26,3,3⟩, ⟨59,9,6⟩, ⟨56,9,6⟩, ⟨41,6,5⟩, ⟨28,3,3⟩, ⟨55,9,6⟩,
    ⟨33,4,4⟩, ⟨48,7,5⟩, ⟨43,7,5⟩, ⟨49,7,5⟩, ⟨45,7,5⟩, ⟨32,4,4⟩,
    ⟨44,7,5⟩, ⟨30,4,4⟩, ⟨50,7,5⟩, ⟨29,4,4⟩, ⟨46,7,5⟩, ⟨47,7,5⟩,
    ⟨31,4,4⟩, ⟨51,7,5⟩, ⟨35,5,4⟩, ⟨52,7,5⟩, ⟨37,6,5⟩, ⟨53,7,5⟩,
    ⟨42,7,5⟩, ⟨54,7,6⟩]
  left := [
    ⟨⟨53,9,6⟩,-2⟩, ⟨⟨29,3,3⟩,1⟩, ⟨⟨42,6,5⟩,1⟩,
    ⟨⟨54,9,6⟩,-2⟩, ⟨⟨36,5,4⟩,1⟩, ⟨⟨34,4,4⟩,1⟩]
  right := [
    ⟨⟨23,3,3⟩,-2⟩, ⟨⟨72,11,8⟩,1⟩, ⟨⟨29,4,3⟩,1⟩,
    ⟨⟨24,3,3⟩,-2⟩, ⟨⟨63,9,7⟩,1⟩, ⟨⟨37,6,4⟩,1⟩]

private theorem verified25 : Law ⟨25,3,1⟩ := by
  refine certify seed25 [
    .reversed true 0 3, .point 8, .point 10, .point 1, .point 14, .up false 1,
    .up true 2, .point 25, .point 23, .point 28, .point 21, .point 16,
    .up false 5, .point 6, .point 30, .up false 4, .point 9, .up true 5,
    .point 32, .point 7, .point 5, .point 2, .point 13, .up false 2,
    .point 34, .point 18, .point 22, .point 20, .point 26, .point 27,
    .point 17, .point 19, .point 24, .point 29, .point 31, .point 33,
    .down true 8, .point 35, .reversed false 0 3, .point 15, .point 12, .point 0,
    .point 3, .point 11, .point 4, .down true 11, .point 44, .point 45,
    .up true 4, .point 43, .point 74, .point 72, .point 71, .point 37,
    .point 73, .point 49, .evenOdd false 10 7, .point 39, .point 47, .up true 1,
    .point 42, .point 41, .point 58, .point 61, .point 57, .point 56,
    .point 63, .point 60, .point 59, .point 52, .point 64, .down false 6,
    .point 50, .point 36, .point 46, .point 65, .point 66, .down true 9,
    .down false 11, .point 51, .point 67, .point 68, .down false 9, .point 53,
    .point 54, .point 62, .point 55, .point 69, .down true 6, .point 70,
    .down false 8, .point 48, .point 38, .point 40, .evenOdd true 10 7] ?_
  decide +kernel

/-- One theta graph and q six-cycles realize the entire positive plateau. -/
theorem coverage (q t : Int) (hq : 0 ≤ q) (ht : 1 ≤ t) (h : t ≤ 3*q+25) :
    Realizes q t := by
  by_cases low : t ≤ q+1
  · have H := verified1 (q+1-t) (t-1) (by omega) (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band2 : t = q+2
  · have H := verified2 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band3 : t = q+3
  · have H := verified3 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band4 : t = q+4
  · have H := verified4 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band5 : t = q+5
  · have H := verified5 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band6 : t = q+6
  · have H := verified6 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band7 : t = q+7
  · have H := verified7 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band8 : t = q+8
  · have H := verified8 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band9 : t = q+9
  · have H := verified9 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band10 : t = q+10
  · have H := verified10 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band11 : t = q+11
  · have H := verified11 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band12 : t = q+12
  · have H := verified12 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band13 : t = q+13
  · have H := verified13 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band14 : t = q+14
  · have H := verified14 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band15 : t = q+15
  · have H := verified15 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band16 : t = q+16
  · have H := verified16 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band17 : t = q+17
  · have H := verified17 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band18 : t = q+18
  · have H := verified18 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band19 : t = q+19
  · have H := verified19 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band20 : t = q+20
  · have H := verified20 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band21 : t = q+21
  · have H := verified21 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band22 : t = q+22
  · have H := verified22 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases band23 : t = q+23
  · have H := verified23 q 0 hq (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  by_cases parity : (t-q-24)%2 = 0
  · have H := verified24 ((t-q-24)/2) (q-(t-q-24)/2) (by omega) (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)
  · have H := verified25 ((t-q-25)/2) (q-(t-q-25)/2) (by omega) (by omega)
    simp only [Form.val] at H
    exact transport H (by omega) (by omega)

end NumberCube.Theta
