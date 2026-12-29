import FjordBlock1x1
import FjordBlock1x12
import FjordBlock1x15
import FjordBlock1x18
import FjordBlock1x21
import FjordBlock1x24
import FjordBlock1x27
import FjordBlock1x3
import FjordBlock1x31
import FjordBlock1x33
import FjordBlock1x35
import FjordBlock1x37
import FjordBlock1x40
import FjordBlock1x43
import FjordBlock1x46
import FjordBlock1x5
import FjordBlock1x7
import FjordBlock1x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot1
def keys : List Nat := [1338521755354187, 289568897907065931, 577799274058777675, 866029650210489419, 1730720778665624651, 2018951154817336395, 2307181530969048139, 2595411907120759883, 2883642283272471627, 3171872659424183371, 4036563787879318603, 4613024540182742091, 5189485292486165579, 6342406797093012555, 6918867549396436043, 7495328301699859531, 8648249806306706507, 13836396577037517899, 14412857329340941387, 15565778833947788363, 16142239586251211851, 16718700338554635339, 17871621843161482315, 18448082595464905803, 18736312971616617547, 20753925604678599755, 21042155980830311499, 23059768613892293707, 25365611623105987659, 32283140650747069515, 34588983659960763467, 37471287421477880907, 37759517797629592651, 39777130430691574859, 40065360806843286603, 42082973439905268811, 44388816449118962763, 51306345476760044619, 53612188485973738571, 55341570742884009035, 55629801119035720779, 57647413752097702987, 57935644128249414731, 59953256761311396939, 62259099770525090891, 69176628798166172747, 71482471807379866699]
def moves : PivotRows.Table := [(2, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (4, [(1, 2)]), (6, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (10, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (12, [(1, 2)]), (14, [(10, 11)]), (18, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (20, [(1, 2)]), (22, [(10, 11)]), (26, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (28, [(1, 2)]), (30, [(10, 11)]), (32, [(4, 5), (9, 10)]), (34, [(4, 5), (9, 10)]), (36, [(4, 5), (9, 10)]), (38, [(4, 5), (9, 10)]), (40, [(4, 5), (9, 10)]), (42, [(4, 5), (9, 10)]), (44, [(4, 5), (9, 10)]), (46, [(10, 11)]), (50, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (52, [(1, 2)]), (54, [(10, 11)]), (58, [(2, 3), (9, 11), (10, 11)]), (60, [(1, 2)]), (62, [(10, 11)]), (66, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (68, [(1, 2)]), (70, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (74, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (76, [(1, 2)]), (78, [(10, 11)]), (82, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (84, [(1, 2)]), (86, [(10, 11)]), (90, [(2, 3), (9, 11), (10, 11)]), (92, [(1, 2)]), (94, [(10, 11)]), (96, [(4, 5), (9, 10)]), (98, [(4, 5), (9, 10)]), (100, [(4, 5), (9, 10)]), (102, [(10, 11)]), (104, [(4, 5), (9, 10)]), (106, [(4, 5), (9, 10)]), (108, [(4, 5), (9, 10)]), (110, [(10, 11)]), (114, [(2, 4), (3, 5), (7, 11), (8, 11), (9, 11), (10, 11)]), (116, [(1, 2)]), (118, [(10, 11)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 11), (8, 11), (9, 11), (10, 11)]), (122, [(2, 3), (9, 11), (10, 11)]), (124, [(1, 2)]), (126, [(10, 11)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (552, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (616, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1096, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : BandStep.check 11 1338521755354187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1338521755354187) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1338521755354187 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf1x0.sound H peak he
  · exact FjordLeaf1x1.sound H peak he
  · exact FjordLeaf1x2.sound H peak he
  · exact FjordLeaf1x3.sound H peak he
  · exact FjordLeaf1x4.sound H peak he
  · exact FjordLeaf1x5.sound H peak he
  · exact FjordLeaf1x6.sound H peak he
  · exact FjordLeaf1x7.sound H peak he
  · exact FjordLeaf1x8.sound H peak he
  · exact FjordLeaf1x9.sound H peak he
  · exact FjordLeaf1x10.sound H peak he
  · exact FjordLeaf1x11.sound H peak he
  · exact FjordLeaf1x12.sound H peak he
  · exact FjordLeaf1x13.sound H peak he
  · exact FjordLeaf1x14.sound H peak he
  · exact FjordLeaf1x15.sound H peak he
  · exact FjordLeaf1x16.sound H peak he
  · exact FjordLeaf1x17.sound H peak he
  · exact FjordLeaf1x18.sound H peak he
  · exact FjordLeaf1x19.sound H peak he
  · exact FjordLeaf1x20.sound H peak he
  · exact FjordLeaf1x21.sound H peak he
  · exact FjordLeaf1x22.sound H peak he
  · exact FjordLeaf1x23.sound H peak he
  · exact FjordLeaf1x24.sound H peak he
  · exact FjordLeaf1x25.sound H peak he
  · exact FjordLeaf1x26.sound H peak he
  · exact FjordLeaf1x27.sound H peak he
  · exact FjordLeaf1x28.sound H peak he
  · exact FjordLeaf1x29.sound H peak he
  · exact FjordLeaf1x30.sound H peak he
  · exact FjordLeaf1x31.sound H peak he
  · exact FjordLeaf1x32.sound H peak he
  · exact FjordLeaf1x33.sound H peak he
  · exact FjordLeaf1x34.sound H peak he
  · exact FjordLeaf1x35.sound H peak he
  · exact FjordLeaf1x36.sound H peak he
  · exact FjordLeaf1x37.sound H peak he
  · exact FjordLeaf1x38.sound H peak he
  · exact FjordLeaf1x39.sound H peak he
  · exact FjordLeaf1x40.sound H peak he
  · exact FjordLeaf1x41.sound H peak he
  · exact FjordLeaf1x42.sound H peak he
  · exact FjordLeaf1x43.sound H peak he
  · exact FjordLeaf1x44.sound H peak he
  · exact FjordLeaf1x45.sound H peak he
  · exact FjordLeaf1x46.sound H peak he
end FjordRoot1
