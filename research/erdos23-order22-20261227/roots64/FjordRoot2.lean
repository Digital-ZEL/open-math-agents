import FjordBlock2x1
import FjordBlock2x11
import FjordBlock2x13
import FjordBlock2x16
import FjordBlock2x19
import FjordBlock2x2
import FjordBlock2x22
import FjordBlock2x25
import FjordBlock2x30
import FjordBlock2x33
import FjordBlock2x35
import FjordBlock2x37
import FjordBlock2x39
import FjordBlock2x4
import FjordBlock2x41
import FjordBlock2x46
import FjordBlock2x48
import FjordBlock2x5
import FjordBlock2x7
import FjordBlock2x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot2
def keys : List Nat := [1479259243709515, 145594447319565387, 433824823471277131, 577940011547133003, 722055199622988875, 1298515951926412363, 1730861516153979979, 1874976704229835851, 2307322268457403467, 2451437456533259339, 2739667832684971083, 2883783020760826955, 3027898208836682827, 3604358961140106315, 4036704525367673931, 4613165277671097419, 5189626029974520907, 6342547534581367883, 6919008286884791371, 7495469039188214859, 8648390543795061835, 13836537314525873227, 14412998066829296715, 15565919571436143691, 16142380323739567179, 16718841076042990667, 17871762580649837643, 18448223332953261131, 20754066342166955083, 23059909351380649035, 25365752360594342987, 32283281388235424843, 34589124397449118795, 37039082594738668619, 37471428158966236235, 37615543347042092107, 39344925603952362571, 39777271168179930187, 39921386356255786059, 42083114177393624139, 44388957186607318091, 51306486214248399947, 53612329223462093899, 55341711480372364363, 57647554489586058315, 59953397498799752267, 62259240508013446219, 69176769535654528075, 71482612544868222027]
def moves : PivotRows.Table := [(2, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (6, [(10, 11)]), (8, [(2, 3), (4, 5), (9, 10)]), (10, [(2, 3), (4, 5), (9, 10)]), (14, [(10, 11)]), (18, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (22, [(10, 11)]), (24, [(2, 3), (4, 5), (9, 10)]), (26, [(10, 11)]), (28, [(1, 2), (10, 11)]), (30, [(10, 11)]), (32, [(2, 3), (4, 5), (9, 10)]), (34, [(2, 3), (4, 5), (9, 10)]), (38, [(10, 11)]), (40, [(2, 3), (4, 5), (9, 10)]), (42, [(2, 3), (4, 5), (9, 10)]), (44, [(2, 3), (4, 5), (9, 10)]), (46, [(10, 11)]), (50, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (54, [(10, 11)]), (56, [(2, 3), (4, 5), (9, 10)]), (58, [(10, 11)]), (60, [(1, 2), (10, 11)]), (62, [(10, 11)]), (66, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (70, [(10, 11)]), (72, [(2, 3), (4, 5), (9, 10)]), (74, [(2, 3), (4, 5), (9, 10)]), (78, [(10, 11)]), (82, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (86, [(10, 11)]), (88, [(2, 3), (4, 5), (9, 10)]), (90, [(10, 11)]), (92, [(1, 2), (10, 11)]), (94, [(10, 11)]), (96, [(2, 3), (4, 5), (9, 10)]), (98, [(2, 3), (4, 5), (9, 10)]), (102, [(10, 11)]), (104, [(2, 3), (4, 5), (9, 10)]), (106, [(10, 11)]), (108, [(2, 3), (4, 5), (9, 10)]), (110, [(10, 11)]), (114, [(2, 4), (3, 5), (7, 11), (8, 11), (9, 11), (10, 11)]), (116, [(1, 2), (2, 4), (3, 5), (7, 11), (8, 11), (9, 11), (10, 11)]), (118, [(10, 11)]), (120, [(2, 3), (4, 5), (9, 10)]), (122, [(10, 11)]), (124, [(1, 2), (10, 11)]), (126, [(10, 11)]), (160, [(2, 3), (4, 5), (9, 10)]), (224, [(2, 3), (4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(2, 3), (4, 5), (9, 10)]), (480, [(2, 3), (4, 5), (9, 10)]), (520, [(2, 3), (4, 5), (9, 10)]), (544, [(2, 3), (4, 5), (9, 10)]), (552, [(2, 3), (4, 5), (9, 10)]), (584, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (616, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (736, [(2, 3), (4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10)]), (992, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : BandStep.check 11 1479259243709515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1479259243709515) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1479259243709515 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf2x0.sound H peak he
  · exact FjordLeaf2x1.sound H peak he
  · exact FjordLeaf2x2.sound H peak he
  · exact FjordLeaf2x3.sound H peak he
  · exact FjordLeaf2x4.sound H peak he
  · exact FjordLeaf2x5.sound H peak he
  · exact FjordLeaf2x6.sound H peak he
  · exact FjordLeaf2x7.sound H peak he
  · exact FjordLeaf2x8.sound H peak he
  · exact FjordLeaf2x9.sound H peak he
  · exact FjordLeaf2x10.sound H peak he
  · exact FjordLeaf2x11.sound H peak he
  · exact FjordLeaf2x12.sound H peak he
  · exact FjordLeaf2x13.sound H peak he
  · exact FjordLeaf2x14.sound H peak he
  · exact FjordLeaf2x15.sound H peak he
  · exact FjordLeaf2x16.sound H peak he
  · exact FjordLeaf2x17.sound H peak he
  · exact FjordLeaf2x18.sound H peak he
  · exact FjordLeaf2x19.sound H peak he
  · exact FjordLeaf2x20.sound H peak he
  · exact FjordLeaf2x21.sound H peak he
  · exact FjordLeaf2x22.sound H peak he
  · exact FjordLeaf2x23.sound H peak he
  · exact FjordLeaf2x24.sound H peak he
  · exact FjordLeaf2x25.sound H peak he
  · exact FjordLeaf2x26.sound H peak he
  · exact FjordLeaf2x27.sound H peak he
  · exact FjordLeaf2x28.sound H peak he
  · exact FjordLeaf2x29.sound H peak he
  · exact FjordLeaf2x30.sound H peak he
  · exact FjordLeaf2x31.sound H peak he
  · exact FjordLeaf2x32.sound H peak he
  · exact FjordLeaf2x33.sound H peak he
  · exact FjordLeaf2x34.sound H peak he
  · exact FjordLeaf2x35.sound H peak he
  · exact FjordLeaf2x36.sound H peak he
  · exact FjordLeaf2x37.sound H peak he
  · exact FjordLeaf2x38.sound H peak he
  · exact FjordLeaf2x39.sound H peak he
  · exact FjordLeaf2x40.sound H peak he
  · exact FjordLeaf2x41.sound H peak he
  · exact FjordLeaf2x42.sound H peak he
  · exact FjordLeaf2x43.sound H peak he
  · exact FjordLeaf2x44.sound H peak he
  · exact FjordLeaf2x45.sound H peak he
  · exact FjordLeaf2x46.sound H peak he
  · exact FjordLeaf2x47.sound H peak he
  · exact FjordLeaf2x48.sound H peak he
end FjordRoot2
