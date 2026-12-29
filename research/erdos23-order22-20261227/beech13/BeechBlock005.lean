import DeepRows
import Direct
namespace BeechBlock005
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([768], [(0, 5), (3, 8), (4, 9), (7, 11)]), ([3584, 384], [(0, 7), (1, 10), (2, 11), (5, 8), (6, 12), (8, 10), (9, 11), (11, 12)]), ([896], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 13513006545705035 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([256], [(3, 4), (7, 8)]), ([768], [(3, 4), (7, 8)]), ([896, 640], [(11, 12)]), ([896, 384], [(11, 12)]), ([3072, 896], [(0, 10), (1, 7), (2, 8), (3, 9), (4, 12), (5, 9), (6, 11), (7, 10), (8, 10), (9, 10), (10, 12), (11, 12)]), ([768, 896], [(3, 4), (7, 8)]), ([640, 896], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11)]), ([384, 896], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11)]), ([896, 896], [(0, 7), (1, 3), (2, 10), (3, 11), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31527400727775307 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([3328, 640], [(0, 9), (1, 10), (2, 11), (4, 6), (5, 7), (6, 12), (7, 9), (8, 10), (9, 11), (10, 12)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22522947017185355 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(7, 8), (10, 11)]), ([1792], [(7, 8), (10, 11)]), ([3840, 128], [(7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4503875047326795 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(7, 8), (10, 11)]), ([1792], [(7, 8), (10, 11)]), ([3840, 128], [(7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4505250518041675 :=
  DeepRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def t5 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(2, 3), (7, 8), (10, 11)]), ([1792], [(2, 3), (7, 8), (10, 11)]), ([3840, 128], [(2, 3), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e5 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4506900859225163 :=
  DeepRows.exclude 0 rfl t5 2 11 _ (by decide +kernel)
def t6 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(0, 6), (1, 8), (2, 9), (4, 5), (5, 11), (6, 11), (7, 11), (10, 11)]), ([1792], [(0, 6), (1, 8), (2, 9), (4, 5), (5, 11), (6, 11), (7, 11), (10, 11)]), ([3840, 128], [(0, 6), (1, 8), (2, 9), (4, 5), (5, 12), (6, 12), (7, 12), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e6 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508019166812235 :=
  DeepRows.exclude 0 rfl t6 2 11 _ (by decide +kernel)
def t7 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(3, 4), (7, 8), (10, 11)]), ([1792], [(3, 4), (7, 8), (10, 11)]), ([3840, 128], [(3, 4), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e7 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4510201009084491 :=
  DeepRows.exclude 0 rfl t7 2 11 _ (by decide +kernel)
def roots : List Nat := [13513006545705035, 31527400727775307, 22522947017185355, 4503875047326795, 4505250518041675, 4506900859225163, 4508019166812235, 4510201009084491]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
  · exact e4
  · exact e5
  · exact e6
  · exact e7
end BeechBlock005
