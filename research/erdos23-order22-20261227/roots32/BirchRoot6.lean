import BirchBlock6x12
import BirchBlock6x17
import BirchBlock6x22
import BirchBlock6x29
import BirchBlock6x3
import BirchBlock6x35
import BirchBlock6x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot6
def keys : List Nat := [14937416876360779, 303167793028072523, 591398169179784267, 1167858921483207755, 1456089297634919499, 1744319673786631243, 2320780426090054731, 2897241178393478219, 3473701930696901707, 4050162683000325195, 4626623435303748683, 4914853811455460427, 5779544939910595659, 6067775316062307403, 9238309453731136587, 9526539829882848331, 9814770206034560075, 10391230958337983563, 10679461334489695307, 10967691710641407051, 11544152462944830539, 12120613215248254027, 12697073967551677515, 13273534719855101003, 18461681490585912395, 19614602995192759371, 20767524499799606347, 21920446004406453323, 23073367509013300299, 24226289013620147275, 36908425564295464011, 37484886316598887499, 39214268573509157963, 39790729325812581451, 55355169638005015627, 57661012647218709579]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (192, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (224, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (280, [(10, 11)]), (312, [(10, 11)]), (384, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (392, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (416, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (424, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (448, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (480, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (704, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (736, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)])]
theorem walked : BandStep.check 11 14937416876360779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 14937416876360779) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 14937416876360779 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf6x0.sound H peak he
  · exact BirchLeaf6x1.sound H peak he
  · exact BirchLeaf6x2.sound H peak he
  · exact BirchLeaf6x3.sound H peak he
  · exact BirchLeaf6x4.sound H peak he
  · exact BirchLeaf6x5.sound H peak he
  · exact BirchLeaf6x6.sound H peak he
  · exact BirchLeaf6x7.sound H peak he
  · exact BirchLeaf6x8.sound H peak he
  · exact BirchLeaf6x9.sound H peak he
  · exact BirchLeaf6x10.sound H peak he
  · exact BirchLeaf6x11.sound H peak he
  · exact BirchLeaf6x12.sound H peak he
  · exact BirchLeaf6x13.sound H peak he
  · exact BirchLeaf6x14.sound H peak he
  · exact BirchLeaf6x15.sound H peak he
  · exact BirchLeaf6x16.sound H peak he
  · exact BirchLeaf6x17.sound H peak he
  · exact BirchLeaf6x18.sound H peak he
  · exact BirchLeaf6x19.sound H peak he
  · exact BirchLeaf6x20.sound H peak he
  · exact BirchLeaf6x21.sound H peak he
  · exact BirchLeaf6x22.sound H peak he
  · exact BirchLeaf6x23.sound H peak he
  · exact BirchLeaf6x24.sound H peak he
  · exact BirchLeaf6x25.sound H peak he
  · exact BirchLeaf6x26.sound H peak he
  · exact BirchLeaf6x27.sound H peak he
  · exact BirchLeaf6x28.sound H peak he
  · exact BirchLeaf6x29.sound H peak he
  · exact BirchLeaf6x30.sound H peak he
  · exact BirchLeaf6x31.sound H peak he
  · exact BirchLeaf6x32.sound H peak he
  · exact BirchLeaf6x33.sound H peak he
  · exact BirchLeaf6x34.sound H peak he
  · exact BirchLeaf6x35.sound H peak he
end BirchRoot6
