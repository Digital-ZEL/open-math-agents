import SixteenLeaf2x0
import SixteenLeaf2x1
import SixteenLeaf2x2
import SixteenLeaf2x3
import SixteenLeaf2x4
import SixteenLeaf2x5
import SixteenLeaf2x6
import SixteenLeaf2x7
import SixteenLeaf2x8
import SixteenLeaf2x9
import SixteenLeaf2x10
import SixteenLeaf2x11
import SixteenLeaf2x12
import SixteenLeaf2x13
import SixteenLeaf2x14
import SixteenLeaf2x15
import SixteenLeaf2x16
import SixteenLeaf2x17
import SixteenLeaf2x18
import SixteenLeaf2x19
import SixteenLeaf2x20
import SixteenLeaf2x21
import SixteenLeaf2x22
import SixteenLeaf2x23
import SixteenLeaf2x24
import SixteenLeaf2x25
import SixteenLeaf2x26
import SixteenLeaf2x27
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace SixteenRoot2
def moves : PivotRows.Table := [(24, [(10, 11)]), (40, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (56, [(10, 11)]), (168, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (192, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (224, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (280, [(10, 11)]), (296, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (312, [(10, 11)]), (384, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (392, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (416, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (424, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (448, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (480, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (704, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (1536, [(0, 9), (1, 3), (2, 5), (3, 4), (4, 8), (5, 11), (6, 9), (7, 10), (9, 11), (10, 11)]), (1600, [(0, 9), (1, 3), (2, 5), (3, 4), (4, 8), (5, 11), (6, 9), (7, 10), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 14939615899616331 [14939615899616331, 303169992051328075, 591400368203039819, 1167861120506463307, 1744321872809886795, 2320782625113310283, 2897243377416733771, 3473704129720157259, 4050164882023580747, 4626625634327004235, 4914856010478715979, 5779547138933851211, 9238311652754392139, 9526542028906103883, 9814772405057815627, 10391233157361239115, 10967693909664662603, 11544154661968086091, 12120615414271509579, 12697076166574933067, 13273536918878356555, 18461683689609167947, 20767526698822861899, 23073369708036555851, 36908427763318719563, 37484888515622143051, 39214270772532413515, 39790731524835837003] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 14939615899616331) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 14939615899616331 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact SixteenLeaf2x0.sound H peak he
  · exact SixteenLeaf2x1.sound H peak he
  · exact SixteenLeaf2x2.sound H peak he
  · exact SixteenLeaf2x3.sound H peak he
  · exact SixteenLeaf2x4.sound H peak he
  · exact SixteenLeaf2x5.sound H peak he
  · exact SixteenLeaf2x6.sound H peak he
  · exact SixteenLeaf2x7.sound H peak he
  · exact SixteenLeaf2x8.sound H peak he
  · exact SixteenLeaf2x9.sound H peak he
  · exact SixteenLeaf2x10.sound H peak he
  · exact SixteenLeaf2x11.sound H peak he
  · exact SixteenLeaf2x12.sound H peak he
  · exact SixteenLeaf2x13.sound H peak he
  · exact SixteenLeaf2x14.sound H peak he
  · exact SixteenLeaf2x15.sound H peak he
  · exact SixteenLeaf2x16.sound H peak he
  · exact SixteenLeaf2x17.sound H peak he
  · exact SixteenLeaf2x18.sound H peak he
  · exact SixteenLeaf2x19.sound H peak he
  · exact SixteenLeaf2x20.sound H peak he
  · exact SixteenLeaf2x21.sound H peak he
  · exact SixteenLeaf2x22.sound H peak he
  · exact SixteenLeaf2x23.sound H peak he
  · exact SixteenLeaf2x24.sound H peak he
  · exact SixteenLeaf2x25.sound H peak he
  · exact SixteenLeaf2x26.sound H peak he
  · exact SixteenLeaf2x27.sound H peak he
end SixteenRoot2
