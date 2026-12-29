import DeepRows
import Direct
namespace AlderBlock002
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([3328, 640], [(0, 7), (1, 8), (2, 10), (4, 11), (5, 12), (6, 7), (7, 8), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 22520235831662667 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(1, 2), (7, 8), (10, 11)]), ([1792], [(1, 2), (7, 8), (10, 11)]), ([3840, 128], [(1, 2), (7, 8), (10, 12), (11, 12)]), ([640], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4504734577132619 :=
  DeepRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1792, 1280], [(11, 12)]), ([768], [(0, 6), (2, 8), (3, 7), (4, 9), (7, 11), (9, 11), (10, 11)]), ([1792], [(0, 6), (2, 8), (3, 7), (4, 9), (7, 11), (9, 11), (10, 11)]), ([3840, 128], [(0, 6), (2, 8), (3, 7), (4, 9), (7, 12), (9, 12), (10, 12), (11, 12)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 4508023586363467 :=
  DeepRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([512], [(8, 9)]), ([640], [(8, 9)]), ([896, 896], [(1, 2), (6, 7), (8, 10), (9, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 31529612626429003 :=
  DeepRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def roots : List Nat := [22520235831662667, 4504734577132619, 4508023586363467, 31529612626429003]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
end AlderBlock002
