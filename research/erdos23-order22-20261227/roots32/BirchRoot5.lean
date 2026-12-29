import BirchBlock5x12
import BirchBlock5x18
import BirchBlock5x23
import BirchBlock5x3
import BirchBlock5x31
import BirchBlock5x36
import BirchBlock5x37
import BirchBlock5x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot5
def keys : List Nat := [13804923087422539, 302035299239134283, 590265675390846027, 1166726427694269515, 1743187179997693003, 2319647932301116491, 2896108684604539979, 3472569436907963467, 4049030189211386955, 4625490941514810443, 4913721317666522187, 5201951693818233931, 5778412446121657419, 6354873198425080907, 6931333950728504395, 7507794703031927883, 8084255455335351371, 8660716207638774859, 9237176959942198347, 9525407336093910091, 10390098464549045323, 11543019969155892299, 12695941473762739275, 13848862978369586251, 15001784482976433227, 18460548996796974155, 20766392006010668107, 27683921033651749963, 29989764042865443915, 36907293070506525771, 37483753822809949259, 38060214575113372747, 38636675327416796235, 39213136079720219723, 39789596832023643211, 40366057584327066699, 40942518336630490187, 55354037144216077387]
def moves : PivotRows.Table := [(24, [(10, 11)]), (40, [(10, 11)]), (56, [(10, 11)]), (152, [(10, 11)]), (168, [(10, 11)]), (184, [(10, 11)]), (296, [(10, 11)]), (392, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 9), (6, 8), (7, 10), (8, 10), (9, 11), (10, 11)]), (424, [(10, 11)]), (448, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (480, [(0, 7), (3, 11), (4, 9), (5, 10), (9, 11), (10, 11)]), (1600, [(0, 9), (1, 3), (2, 11), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 11)])]
theorem walked : BandStep.check 11 13804923087422539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 13804923087422539) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 13804923087422539 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf5x0.sound H peak he
  · exact BirchLeaf5x1.sound H peak he
  · exact BirchLeaf5x2.sound H peak he
  · exact BirchLeaf5x3.sound H peak he
  · exact BirchLeaf5x4.sound H peak he
  · exact BirchLeaf5x5.sound H peak he
  · exact BirchLeaf5x6.sound H peak he
  · exact BirchLeaf5x7.sound H peak he
  · exact BirchLeaf5x8.sound H peak he
  · exact BirchLeaf5x9.sound H peak he
  · exact BirchLeaf5x10.sound H peak he
  · exact BirchLeaf5x11.sound H peak he
  · exact BirchLeaf5x12.sound H peak he
  · exact BirchLeaf5x13.sound H peak he
  · exact BirchLeaf5x14.sound H peak he
  · exact BirchLeaf5x15.sound H peak he
  · exact BirchLeaf5x16.sound H peak he
  · exact BirchLeaf5x17.sound H peak he
  · exact BirchLeaf5x18.sound H peak he
  · exact BirchLeaf5x19.sound H peak he
  · exact BirchLeaf5x20.sound H peak he
  · exact BirchLeaf5x21.sound H peak he
  · exact BirchLeaf5x22.sound H peak he
  · exact BirchLeaf5x23.sound H peak he
  · exact BirchLeaf5x24.sound H peak he
  · exact BirchLeaf5x25.sound H peak he
  · exact BirchLeaf5x26.sound H peak he
  · exact BirchLeaf5x27.sound H peak he
  · exact BirchLeaf5x28.sound H peak he
  · exact BirchLeaf5x29.sound H peak he
  · exact BirchLeaf5x30.sound H peak he
  · exact BirchLeaf5x31.sound H peak he
  · exact BirchLeaf5x32.sound H peak he
  · exact BirchLeaf5x33.sound H peak he
  · exact BirchLeaf5x34.sound H peak he
  · exact BirchLeaf5x35.sound H peak he
  · exact BirchLeaf5x36.sound H peak he
  · exact BirchLeaf5x37.sound H peak he
end BirchRoot5
