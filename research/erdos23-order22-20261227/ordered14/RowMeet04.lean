import OrderedMeet
import DuoSeven
/-! Four or fewer depth-twelve checks. -/
namespace RowMeet04
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def masks : List Nat := [9243640438513076619, 9243640438513211467, 9243640459979458635, 9243640459987912779]
theorem step0 : OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack 9243640438513076619) = true := by
  have h : ((OpenSetBound.choices (DuoSeven.unpack 9243640438513076619) 12
      (Strong.bound 0 7 12 (DuoSeven.unpack 9243640438513076619))).filter fun J =>
      OrderedBound.fits (DuoSeven.unpack 9243640438513076619) 12 J = true) = {∅, {8}, {9}, {10}, {11}, {9, 11}, {10, 11}} := by decide +kernel
  simp only [OrderedMeet.reject,OrderedMeet.meet,OrderedBound.bound,h]
  decide +kernel
theorem step1 : OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack 9243640438513211467) = true := by
  have h : ((OpenSetBound.choices (DuoSeven.unpack 9243640438513211467) 12
      (Strong.bound 0 7 12 (DuoSeven.unpack 9243640438513211467))).filter fun J =>
      OrderedBound.fits (DuoSeven.unpack 9243640438513211467) 12 J = true) = {∅, {8}, {9}, {10}, {11}, {9, 11}, {10, 11}} := by decide +kernel
  simp only [OrderedMeet.reject,OrderedMeet.meet,OrderedBound.bound,h]
  decide +kernel
theorem step2 : OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack 9243640459979458635) = true := by
  have h : ((OpenSetBound.choices (DuoSeven.unpack 9243640459979458635) 12
      (Strong.bound 0 7 12 (DuoSeven.unpack 9243640459979458635))).filter fun J =>
      OrderedBound.fits (DuoSeven.unpack 9243640459979458635) 12 J = true) = {∅, {8}, {9}, {10}, {11}, {9, 11}, {10, 11}} := by decide +kernel
  simp only [OrderedMeet.reject,OrderedMeet.meet,OrderedBound.bound,h]
  decide +kernel
theorem step3 : OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack 9243640459987912779) = true := by
  have h : ((OpenSetBound.choices (DuoSeven.unpack 9243640459987912779) 12
      (Strong.bound 0 7 12 (DuoSeven.unpack 9243640459987912779))).filter fun J =>
      OrderedBound.fits (DuoSeven.unpack 9243640459987912779) 12 J = true) = {∅, {8}, {9}, {10}, {11}, {9, 11}, {10, 11}} := by decide +kernel
  simp only [OrderedMeet.reject,OrderedMeet.meet,OrderedBound.bound,h]
  decide +kernel
theorem checked : masks.all (fun m => OrderedMeet.reject 0 7 36 12 (DuoSeven.unpack m)) = true := by
  simp only [masks,List.all_cons,List.all_nil,step0,step1,step2,step3,Bool.and_self]
end RowMeet04
