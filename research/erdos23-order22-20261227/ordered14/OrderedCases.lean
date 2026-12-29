import Corner0
import Corner1
import Corner2
import RowBound00
import RowBound01
import RowBound02
import RowBound03
import RowBound04
import RowBound05
import RowBound06
import RowBound07
import RowBound08
import RowBound09
import RowBound10
import RowBound11
import RowBound12
import RowBound13
import RowBound14
import RowMeet00
import RowMeet01
import RowMeet02
import RowMeet03
import RowMeet04
import RowMeet05
import RowMeet06
import RowMeet07
import RowMeet08
import RowMeet09
import RowMeet10
import RowMeet11
import RowMeet12
import RowMeet13
import RowMeet14
import RowMeet15
import RowMeet16
import RowMeet17
import RowMeet18
import RowMeet19
import RowMeet20
import RowMeet21
import RowMeet22
import RowMeet23
import RowMeet24
import RowMeet25
import RowMeet26
import RowMeet27
import RowMeet28
import HazelJoint
/-! Distinct depth-twelve cases obtained using the order of the visible rows. -/
namespace OrderedCases
open DuoSeven
set_option maxHeartbeats 120000000
set_option maxRecDepth 160000
def listBound := RowBound00.masks ++ RowBound01.masks ++ RowBound02.masks ++ RowBound03.masks ++ RowBound04.masks ++ RowBound05.masks ++ RowBound06.masks ++ RowBound07.masks ++ RowBound08.masks ++ RowBound09.masks ++ RowBound10.masks ++ RowBound11.masks ++ RowBound12.masks ++ RowBound13.masks ++ RowBound14.masks
theorem okBound : listBound.all (fun m => OrderedBound.reject 0 7 36 12 (unpack m)) = true := by
  simp only [listBound,List.all_append,RowBound00.checked,
    RowBound01.checked,
    RowBound02.checked,
    RowBound03.checked,
    RowBound04.checked,
    RowBound05.checked,
    RowBound06.checked,
    RowBound07.checked,
    RowBound08.checked,
    RowBound09.checked,
    RowBound10.checked,
    RowBound11.checked,
    RowBound12.checked,
    RowBound13.checked,
    RowBound14.checked,Bool.and_self]

def impossible (m : Nat) := ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack m

theorem join {a b : List Nat} (ha : ∀ m ∈ a, impossible m)
    (hb : ∀ m ∈ b, impossible m) : ∀ m ∈ a ++ b, impossible m := by
  intro m hm
  exact (List.mem_append.mp hm).elim (ha m) (hb m)

theorem viaMeet {xs : List Nat}
    (h : xs.all (fun m => OrderedMeet.reject 0 7 36 12 (unpack m)) = true) :
    ∀ m ∈ xs, impossible m :=
  fun m hm => OrderedMeet.exclude 0 rfl 12 _ (List.all_eq_true.mp h m hm)

def listMeet := RowMeet00.masks ++ RowMeet01.masks ++ RowMeet02.masks ++ RowMeet03.masks ++ RowMeet04.masks ++ RowMeet05.masks ++ RowMeet06.masks ++ RowMeet07.masks ++ RowMeet08.masks ++ RowMeet09.masks ++ RowMeet10.masks ++ RowMeet11.masks ++ RowMeet12.masks ++ RowMeet13.masks ++ RowMeet14.masks ++ RowMeet15.masks ++ RowMeet16.masks ++ RowMeet17.masks ++ RowMeet18.masks ++ RowMeet19.masks ++ RowMeet20.masks ++ RowMeet21.masks ++ RowMeet22.masks ++ RowMeet23.masks ++ RowMeet24.masks ++ RowMeet25.masks ++ RowMeet26.masks ++ RowMeet27.masks ++ RowMeet28.masks
theorem okMeet : ∀ m ∈ listMeet, impossible m :=
  (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (viaMeet RowMeet00.checked)
    (viaMeet RowMeet01.checked))
    (viaMeet RowMeet02.checked))
    (viaMeet RowMeet03.checked))
    (viaMeet RowMeet04.checked))
    (viaMeet RowMeet05.checked))
    (viaMeet RowMeet06.checked))
    (viaMeet RowMeet07.checked))
    RowMeet08.checked)
    (viaMeet RowMeet09.checked))
    (viaMeet RowMeet10.checked))
    (viaMeet RowMeet11.checked))
    (viaMeet RowMeet12.checked))
    (viaMeet RowMeet13.checked))
    (viaMeet RowMeet14.checked))
    (viaMeet RowMeet15.checked))
    (viaMeet RowMeet16.checked))
    (viaMeet RowMeet17.checked))
    (viaMeet RowMeet18.checked))
    (viaMeet RowMeet19.checked))
    (viaMeet RowMeet20.checked))
    (viaMeet RowMeet21.checked))
    (viaMeet RowMeet22.checked))
    (viaMeet RowMeet23.checked))
    (viaMeet RowMeet24.checked))
    (viaMeet RowMeet25.checked))
    (viaMeet RowMeet26.checked))
    (viaMeet RowMeet27.checked))
    (viaMeet RowMeet28.checked))
def corners : List Nat := [9228444086149712011, 41516434268730034315, 41516435368250050699]
def selected := ((listBound ++ listMeet) ++ corners).map unpack
theorem exclusions :
    listBound.length = 58 ∧ listMeet.length = 115 ∧ corners.length = 3 ∧ selected.length = 176 ∧
    selected.Nodup ∧
    ∀ E ∈ selected, ¬ ∃ H : BaseCut.Matrix 14,
      RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 12 = E := by
  refine ⟨rfl,rfl,rfl,rfl,HazelJoint.distinct (by decide +kernel) (by decide +kernel),?_⟩
  intro E he
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp he
  rcases List.mem_append.mp hm with main|extra
  · rcases List.mem_append.mp main with h|h
    · exact OrderedBound.exclude 0 rfl 12 _ (List.all_eq_true.mp okBound m h)
    exact okMeet m h
  simp only [corners,List.mem_cons,List.not_mem_nil,or_false] at extra
  rcases extra with rfl|rfl|rfl
  · exact Corner0.excluded
  · exact Corner1.excluded
  exact Corner2.excluded
end OrderedCases
