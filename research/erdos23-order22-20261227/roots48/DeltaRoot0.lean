import DeltaBlock0x12
import DeltaBlock0x17
import DeltaBlock0x22
import DeltaBlock0x3
import DeltaBlock0x30
import DeltaBlock0x36
import DeltaBlock0x38
import DeltaBlock0x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot0
def keys : List Nat := [5932416644875339, 294162792796587083, 582393168948298827, 1158853921251722315, 1735314673555145803, 2311775425858569291, 2888236178161992779, 3464696930465416267, 4041157682768839755, 4617618435072263243, 4905848811223974987, 5770539939679110219, 6923461444285957195, 8076382948892804171, 9229304453499651147, 9517534829651362891, 9805765205803074635, 10382225958106498123, 10958686710409921611, 11535147462713345099, 12111608215016768587, 12688068967320192075, 13840990471927039051, 14129220848078750795, 14993911976533886027, 18452676490354426955, 20758519499568120907, 23064362508781814859, 25370205517995508811, 36899420564063978571, 37475881316367402059, 39205263573277672523, 39781724325581096011, 46122792600918754379, 46699253353222177867, 48428635610132448331, 49005096362435871819, 55346164637773530187, 57652007646987224139]
def moves : PivotRows.Table := [(24, [(10, 11)]), (40, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (56, [(10, 11)]), (168, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (280, [(10, 11)]), (296, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (312, [(10, 11)]), (368, [(3, 4), (6, 7), (10, 11)]), (424, [(10, 11)]), (448, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (480, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)])]
theorem walked : BandStep.check 11 5932416644875339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 5932416644875339) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 5932416644875339 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf0x0.sound H peak he
  · exact DeltaLeaf0x1.sound H peak he
  · exact DeltaLeaf0x2.sound H peak he
  · exact DeltaLeaf0x3.sound H peak he
  · exact DeltaLeaf0x4.sound H peak he
  · exact DeltaLeaf0x5.sound H peak he
  · exact DeltaLeaf0x6.sound H peak he
  · exact DeltaLeaf0x7.sound H peak he
  · exact DeltaLeaf0x8.sound H peak he
  · exact DeltaLeaf0x9.sound H peak he
  · exact DeltaLeaf0x10.sound H peak he
  · exact DeltaLeaf0x11.sound H peak he
  · exact DeltaLeaf0x12.sound H peak he
  · exact DeltaLeaf0x13.sound H peak he
  · exact DeltaLeaf0x14.sound H peak he
  · exact DeltaLeaf0x15.sound H peak he
  · exact DeltaLeaf0x16.sound H peak he
  · exact DeltaLeaf0x17.sound H peak he
  · exact DeltaLeaf0x18.sound H peak he
  · exact DeltaLeaf0x19.sound H peak he
  · exact DeltaLeaf0x20.sound H peak he
  · exact DeltaLeaf0x21.sound H peak he
  · exact DeltaLeaf0x22.sound H peak he
  · exact DeltaLeaf0x23.sound H peak he
  · exact DeltaLeaf0x24.sound H peak he
  · exact DeltaLeaf0x25.sound H peak he
  · exact DeltaLeaf0x26.sound H peak he
  · exact DeltaLeaf0x27.sound H peak he
  · exact DeltaLeaf0x28.sound H peak he
  · exact DeltaLeaf0x29.sound H peak he
  · exact DeltaLeaf0x30.sound H peak he
  · exact DeltaLeaf0x31.sound H peak he
  · exact DeltaLeaf0x32.sound H peak he
  · exact DeltaLeaf0x33.sound H peak he
  · exact DeltaLeaf0x34.sound H peak he
  · exact DeltaLeaf0x35.sound H peak he
  · exact DeltaLeaf0x36.sound H peak he
  · exact DeltaLeaf0x37.sound H peak he
  · exact DeltaLeaf0x38.sound H peak he
end DeltaRoot0
