import ThetaCore

namespace NumberCube.Theta
open NumberCube.AffineCover
set_option maxRecDepth 8192
set_option maxHeartbeats 18000000

def goodCore (p : Form) : Prop := 0 < p.c ∧ 0 ≤ p.a ∧ 0 ≤ p.b

def goodRow (b : Bool) (p : Run) : Prop :=
  let c := if b then p.start.b else p.start.a
  0 ≤ p.start.a ∧ 0 ≤ p.start.b ∧ 0 < p.start.c+c ∧ 0 ≤ p.step+c

private theorem core_pos {p : Form} (h : goodCore p) {u v : Int}
    (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 < p.val u v := by
  obtain ⟨ha,hb,hc⟩ := h
  have h1 := Int.mul_nonneg hb hu
  have h2 := Int.mul_nonneg hc hv
  unfold Form.val
  omega

private theorem row_pos {p : Run} {b : Bool} (h : goodRow b p) {u v i : Int}
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hi : 0 ≤ i) (hi' : i < count b u v) :
    0 < p.start.val u v+p.step*i := by
  unfold Form.val
  cases b <;> simp only [goodRow,count,Bool.false_eq_true,if_false,if_true] at h hi'
  · obtain ⟨ha,hb,hc,hd⟩ := h
    have A := Int.mul_nonneg ha (show 0 ≤ u-i-1 by omega)
    have B := Int.mul_nonneg hb hv
    have D := Int.mul_nonneg hd hi
    simp only [Int.mul_sub,Int.mul_one,Int.add_mul] at A D
    omega
  · obtain ⟨ha,hb,hc,hd⟩ := h
    have A := Int.mul_nonneg ha hu
    have B := Int.mul_nonneg hb (show 0 ≤ v-i-1 by omega)
    have D := Int.mul_nonneg hd hi
    simp only [Int.mul_sub,Int.mul_one,Int.add_mul] at B D
    omega

def positive (d : Seed) : Prop :=
  (∀ i : Fin 38, goodCore (vertex d i.val)) ∧
    (∀ j : Fin 6, goodRow false (entry d false j.val) ∧ goodRow true (entry d true j.val))

local instance (p : Form) : Decidable (goodCore p) := by unfold goodCore; infer_instance
local instance (b : Bool) (p : Run) : Decidable (goodRow b p) := by unfold goodRow; dsimp; infer_instance
local instance (d : Seed) : Decidable (positive d) := by unfold positive; infer_instance

def PositiveRealization (q t : Int) : Prop :=
  ∃ (d : Seed) (u v : Int), 0 ≤ u ∧ 0 ≤ v ∧ u+v = q ∧
    (∀ j : Nat, j < 38 → 0 < (vertex d j).val u v) ∧
    (∀ b j i, j < 6 → 0 ≤ i → i < count b u v →
      0 < (entry d b j).start.val u v + (entry d b j).step*i) ∧
    ∀ z : Int, t ≤ z → z < t+75+12*q → Hit (system d) u v z

private def Strong (f : Form) : Prop :=
  ∀ u v : Int, 0 ≤ u → 0 ≤ v → PositiveRealization (u+v) (f.val u v)

private theorem strong {f : Form} (d : Seed) (steps : List Tile) (hp : positive d)
    (h : check (system d) (plus f ⟨75,12,12⟩) f steps = true) : Strong f := by
  intro u v hu hv
  refine ⟨d,u,v,hu,hv,rfl,?_,?_,?_⟩
  · intro j hj
    exact core_pos (hp.1 ⟨j,hj⟩) hu hv
  · intro b j i hj hi hi'
    apply row_pos _ hu hv hi hi'
    cases b
    · exact (hp.2 ⟨j,hj⟩).1
    · exact (hp.2 ⟨j,hj⟩).2
  · intro z lo hi
    refine sound h lo ?_
    rw [val_plus]
    have e : (Form.mk 75 12 12).val u v = 75+12*u+12*v := rfl
    rw [e]
    omega

private theorem pos1 : Strong ⟨1,0,1⟩ := by
  refine strong seed1 [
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
    .point 36, .point 57, .point 45, .point 73, .point 72] (by decide +kernel) ?_
  decide +kernel

private theorem pos2 : Strong ⟨2,1,1⟩ := by
  refine strong seed2 [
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
    .evenOdd false 10 7, .evenOdd true 10 7, .point 36, .point 43, .point 64] (by decide +kernel) ?_
  decide +kernel

private theorem pos3 : Strong ⟨3,1,1⟩ := by
  refine strong seed3 [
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
    .point 68, .point 64, .point 67, .evenOdd false 10 7, .evenOdd true 10 7] (by decide +kernel) ?_
  decide +kernel

private theorem pos4 : Strong ⟨4,1,1⟩ := by
  refine strong seed4 [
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
    .evenOdd false 7 10, .evenOdd true 7 10, .point 62, .point 68, .point 69] (by decide +kernel) ?_
  decide +kernel

private theorem pos5 : Strong ⟨5,1,1⟩ := by
  refine strong seed5 [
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
    .point 54, .point 55, .evenOdd false 7 10, .evenOdd true 7 10, .point 73] (by decide +kernel) ?_
  decide +kernel

private theorem pos6 : Strong ⟨6,1,1⟩ := by
  refine strong seed6 [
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
    .point 52, .point 53, .point 60, .point 74, .point 54] (by decide +kernel) ?_
  decide +kernel

private theorem pos7 : Strong ⟨7,1,1⟩ := by
  refine strong seed7 [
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
    .point 44, .point 59, .point 43, .point 46, .point 58] (by decide +kernel) ?_
  decide +kernel

private theorem pos8 : Strong ⟨8,1,1⟩ := by
  refine strong seed8 [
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
    .evenOdd false 7 10, .evenOdd true 7 10, .point 61, .point 60, .point 59] (by decide +kernel) ?_
  decide +kernel

private theorem pos9 : Strong ⟨9,1,1⟩ := by
  refine strong seed9 [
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
    .evenOdd false 10 7, .evenOdd true 10 7, .point 39, .point 38, .point 67] (by decide +kernel) ?_
  decide +kernel

private theorem pos10 : Strong ⟨10,1,1⟩ := by
  refine strong seed10 [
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
    .point 68, .point 67, .point 45, .evenOdd false 10 7, .evenOdd true 10 7] (by decide +kernel) ?_
  decide +kernel

private theorem pos11 : Strong ⟨11,1,1⟩ := by
  refine strong seed11 [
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
    .point 65, .point 44, .point 53, .evenOdd false 7 10, .evenOdd true 7 10] (by decide +kernel) ?_
  decide +kernel

private theorem pos12 : Strong ⟨12,1,1⟩ := by
  refine strong seed12 [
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
    .point 57, .point 54, .point 58, .point 43, .point 42] (by decide +kernel) ?_
  decide +kernel

private theorem pos13 : Strong ⟨13,1,1⟩ := by
  refine strong seed13 [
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
    .point 38, .point 53, .point 54, .point 40, .point 59] (by decide +kernel) ?_
  decide +kernel

private theorem pos14 : Strong ⟨14,1,1⟩ := by
  refine strong seed14 [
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
    .point 64, .point 48, .point 40, .point 49, .point 70] (by decide +kernel) ?_
  decide +kernel

private theorem pos15 : Strong ⟨15,1,1⟩ := by
  refine strong seed15 [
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
    .point 58, .point 62, .point 65, .evenOdd false 10 7, .evenOdd true 10 7] (by decide +kernel) ?_
  decide +kernel

private theorem pos16 : Strong ⟨16,1,1⟩ := by
  refine strong seed16 [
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
    .point 57, .point 56, .evenOdd false 10 7, .evenOdd true 10 7, .point 54] (by decide +kernel) ?_
  decide +kernel

private theorem pos17 : Strong ⟨17,1,1⟩ := by
  refine strong seed17 [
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
    .evenOdd false 10 7, .evenOdd true 10 7, .point 47, .point 69, .point 46] (by decide +kernel) ?_
  decide +kernel

private theorem pos18 : Strong ⟨18,1,1⟩ := by
  refine strong seed18 [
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
    .point 51, .point 54, .point 48, .evenOdd false 7 10, .evenOdd true 7 10] (by decide +kernel) ?_
  decide +kernel

private theorem pos19 : Strong ⟨19,1,1⟩ := by
  refine strong seed19 [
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
    .point 61, .point 48, .point 50, .point 67, .point 62] (by decide +kernel) ?_
  decide +kernel

private theorem pos20 : Strong ⟨20,1,1⟩ := by
  refine strong seed20 [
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
    .point 56, .point 55, .point 54, .point 53, .point 59] (by decide +kernel) ?_
  decide +kernel

private theorem pos21 : Strong ⟨21,1,1⟩ := by
  refine strong seed21 [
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
    .point 65, .point 70, .point 60, .evenOdd false 7 10, .evenOdd true 7 10] (by decide +kernel) ?_
  decide +kernel

private theorem pos22 : Strong ⟨22,1,1⟩ := by
  refine strong seed22 [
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
    .point 43, .point 55, .point 61, .evenOdd false 7 10, .evenOdd true 7 10] (by decide +kernel) ?_
  decide +kernel

private theorem pos23 : Strong ⟨23,1,1⟩ := by
  refine strong seed23 [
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
    .point 43, .point 42, .point 45, .evenOdd false 7 10, .evenOdd true 7 10] (by decide +kernel) ?_
  decide +kernel

private theorem pos24 : Strong ⟨24,3,1⟩ := by
  refine strong seed24 [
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
    .point 57, .point 58, .point 64, .down false 8, .evenOdd true 10 7] (by decide +kernel) ?_
  decide +kernel

private theorem pos25 : Strong ⟨25,3,1⟩ := by
  refine strong seed25 [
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
    .down false 8, .point 48, .point 38, .point 40, .evenOdd true 10 7] (by decide +kernel) ?_
  decide +kernel

private theorem castStrong {q t q' t' : Int} (h : PositiveRealization q t)
    (hq : q = q') (ht : t = t') : PositiveRealization q' t' := by
  rwa [← hq,← ht]

/-- One theta graph and q six-cycles realize the entire positive plateau. -/
theorem positiveCoverage (q t : Int) (hq : 0 ≤ q) (ht : 1 ≤ t) (h : t ≤ 3*q+25) :
    PositiveRealization q t := by
  by_cases low : t ≤ q+1
  · have H := pos1 (q+1-t) (t-1) (by omega) (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band2 : t = q+2
  · have H := pos2 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band3 : t = q+3
  · have H := pos3 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band4 : t = q+4
  · have H := pos4 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band5 : t = q+5
  · have H := pos5 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band6 : t = q+6
  · have H := pos6 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band7 : t = q+7
  · have H := pos7 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band8 : t = q+8
  · have H := pos8 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band9 : t = q+9
  · have H := pos9 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band10 : t = q+10
  · have H := pos10 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band11 : t = q+11
  · have H := pos11 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band12 : t = q+12
  · have H := pos12 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band13 : t = q+13
  · have H := pos13 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band14 : t = q+14
  · have H := pos14 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band15 : t = q+15
  · have H := pos15 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band16 : t = q+16
  · have H := pos16 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band17 : t = q+17
  · have H := pos17 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band18 : t = q+18
  · have H := pos18 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band19 : t = q+19
  · have H := pos19 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band20 : t = q+20
  · have H := pos20 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band21 : t = q+21
  · have H := pos21 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band22 : t = q+22
  · have H := pos22 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases band23 : t = q+23
  · have H := pos23 q 0 hq (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  by_cases parity : (t-q-24)%2 = 0
  · have H := pos24 ((t-q-24)/2) (q-(t-q-24)/2) (by omega) (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)
  · have H := pos25 ((t-q-25)/2) (q-(t-q-25)/2) (by omega) (by omega)
    simp only [Form.val] at H
    exact castStrong H (by omega) (by omega)

end NumberCube.Theta
