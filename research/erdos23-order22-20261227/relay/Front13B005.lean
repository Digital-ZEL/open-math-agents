import NarrowRows
import Direct
namespace Front13B005
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1152], [(9, 10)]), ([1920, 1664], [(11, 12)]), ([384], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([1408], [(9, 10)]), ([896], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([1920], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([320], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2256200150352971 :=
  NarrowRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1152], [(9, 10)]), ([1920, 1664], [(11, 12)]), ([384], [(6, 7), (9, 11), (10, 11)]), ([1408], [(9, 10)]), ([896], [(6, 7), (9, 11), (10, 11)]), ([1920], [(6, 7), (9, 11), (10, 11)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2256198938204235 :=
  NarrowRows.exclude 0 rfl t1 2 11 _ (by decide +kernel)
def t2 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1152], [(9, 10)]), ([1920, 1664], [(11, 12)]), ([384], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([1408], [(9, 10)]), ([896], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([1920], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e2 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2256200016140363 :=
  NarrowRows.exclude 0 rfl t2 2 11 _ (by decide +kernel)
def t3 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1152], [(9, 10)]), ([1920, 1664], [(11, 12)]), ([384], [(6, 7), (9, 11), (10, 11)]), ([1408], [(9, 10)]), ([896], [(6, 7), (9, 11), (10, 11)]), ([1920], [(6, 7), (9, 11), (10, 11)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e3 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2256202172209227 :=
  NarrowRows.exclude 0 rfl t3 2 11 _ (by decide +kernel)
def t4 : DeepRows.Table := [([1024], [(9, 10)]), ([1280], [(9, 10)]), ([1152], [(9, 10)]), ([1920, 1664], [(11, 12)]), ([384], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([1408], [(9, 10)]), ([896], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([1920], [(1, 2), (6, 7), (9, 11), (10, 11)]), ([320], [(10, 11)]), ([192], [(10, 11)]), ([448], [(10, 11)])]
theorem e4 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 2256206458591307 :=
  NarrowRows.exclude 0 rfl t4 2 11 _ (by decide +kernel)
def roots : List Nat := [2256200150352971, 2256198938204235, 2256200016140363, 2256202172209227, 2256206458591307]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl
  · exact e0
  · exact e1
  · exact e2
  · exact e3
  · exact e4
end Front13B005
