import DeepRows
import Direct
namespace TwinBlock000
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1024], [(6, 7), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(6, 7), (9, 10)]), ([2048, 256], [(7, 8), (10, 11)]), ([1024, 256], [(6, 7), (9, 10)]), ([3072, 256], [(6, 7), (9, 10)]), ([2560, 256], [(7, 8), (10, 11)]), ([256, 256], [(7, 8), (10, 11)]), ([1280, 256], [(11, 12)]), ([768, 256], [(11, 12)]), ([1792, 256], [(11, 12)]), ([1280], [(6, 7), (9, 10)]), ([768], [(7, 8), (10, 11)]), ([1792], [(7, 8), (10, 11)]), ([128], [(6, 7), (9, 10)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 4507998215013451 :=
  DeepRows.exclude 0 rfl t0 3 11 _ (by decide +kernel)
def t1 : DeepRows.Table := [([1024], [(1, 2), (6, 7), (9, 10)]), ([1536, 512], [(11, 12)]), ([1024, 1536], [(1, 2), (6, 7), (9, 10)]), ([2048, 256], [(2, 3), (7, 8), (10, 11)]), ([1024, 256], [(1, 2), (6, 7), (9, 10)]), ([3072, 256], [(1, 2), (6, 7), (9, 10)]), ([2560, 256], [(2, 3), (7, 8), (10, 11)]), ([256, 256], [(2, 3), (7, 8), (10, 11)]), ([1280, 256], [(11, 12)]), ([768, 256], [(11, 12)]), ([1792, 256], [(11, 12)]), ([1280], [(1, 2), (6, 7), (9, 10)]), ([768], [(2, 3), (7, 8), (10, 11)]), ([1792], [(2, 3), (7, 8), (10, 11)]), ([128], [(1, 2), (6, 7), (9, 10)]), ([640], [(10, 11)]), ([384], [(10, 11)]), ([896], [(10, 11)])]
theorem e1 : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 11 = DirectJoint.unpack 4507999829820491 :=
  DeepRows.exclude 0 rfl t1 3 11 _ (by decide +kernel)
def roots : List Nat := [4507998215013451, 4507999829820491]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl
  · exact e0
  · exact e1
end TwinBlock000
