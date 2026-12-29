import FjordBlock7x1
import FjordBlock7x10
import FjordBlock7x12
import FjordBlock7x14
import FjordBlock7x16
import FjordBlock7x18
import FjordBlock7x20
import FjordBlock7x24
import FjordBlock7x27
import FjordBlock7x3
import FjordBlock7x30
import FjordBlock7x32
import FjordBlock7x36
import FjordBlock7x38
import FjordBlock7x41
import FjordBlock7x46
import FjordBlock7x48
import FjordBlock7x5
import FjordBlock7x50
import FjordBlock7x53
import FjordBlock7x56
import FjordBlock7x60
import FjordBlock7x64
import FjordBlock7x69
import FjordBlock7x7
import FjordBlock7x73
import FjordBlock7x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot7
def keys : List Nat := [354465324500043, 144469653400355915, 288584841476211787, 432700029552067659, 576815217627923531, 720930405703779403, 865045593779635275, 1153275969931347019, 1297391158007202891, 1441506346083058763, 1729736722234770507, 2017967098386482251, 2306197474538193995, 2450312662614049867, 2594427850689905739, 2882658226841617483, 3170888602993329227, 3459118979145040971, 3603234167220896843, 3747349355296752715, 4035579731448464459, 4612040483751887947, 5764961988358734923, 6917883492965581899, 8070804997572428875, 9223726502179275851, 9511956878330987595, 9800187254482699339, 10088417630634411083, 11529569511392969803, 11817799887544681547, 12106030263696393291, 12394260639848105035, 13835412520606663755, 16141255529820357707, 27670470575888827467, 27958700952040539211, 28246931328192250955, 28535161704343962699, 29976313585102521419, 30264543961254233163, 30552774337405944907, 30841004713557656651, 32282156594316215371, 34587999603529909323, 36893842612743603275, 37037957800819459147, 37470303365047026763, 37614418553122882635, 38046764117350450251, 38190879305426306123, 38623224869653873739, 39199685621957297227, 39343800810033153099, 39776146374260720715, 40352607126564144203, 40496722314640000075, 40929067878867567691, 41505528631170991179, 42658450135777838155, 43811371640384685131, 44964293144991532107, 46117214649598379083, 46693675401901802571, 48423057658812073035, 48999518411115496523, 50728900668025766987, 53034743677239460939, 64563958723307930699, 65140419475611354187, 66869801732521624651, 67446262484825048139, 69175644741735318603, 71481487750949012555]
def moves : PivotRows.Table := [(2, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 10), (6, 11), (7, 8), (8, 10), (9, 10)]), (6, [(10, 11)]), (10, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (14, [(10, 11)]), (18, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 10), (6, 11), (7, 8), (8, 10), (9, 10)]), (22, [(10, 11)]), (26, [(10, 11)]), (28, [(1, 2), (10, 11)]), (30, [(10, 11)]), (34, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 10), (6, 11), (7, 8), (8, 10), (9, 10)]), (38, [(10, 11)]), (42, [(10, 11)]), (44, [(1, 2), (10, 11)]), (46, [(10, 11)]), (50, [(3, 4), (10, 11)]), (52, [(1, 2), (3, 4), (10, 11)]), (54, [(10, 11)]), (58, [(10, 11)]), (60, [(1, 2), (10, 11)]), (62, [(10, 11)]), (66, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 10), (6, 11), (7, 8), (8, 10), (9, 10)]), (70, [(10, 11)]), (74, [(10, 11)]), (76, [(1, 2), (10, 11)]), (78, [(10, 11)]), (82, [(3, 4), (10, 11)]), (84, [(1, 2), (3, 4), (10, 11)]), (86, [(10, 11)]), (90, [(10, 11)]), (92, [(1, 2), (10, 11)]), (94, [(10, 11)]), (98, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 10), (6, 11), (7, 8), (8, 10), (9, 10)]), (102, [(10, 11)]), (106, [(10, 11)]), (108, [(1, 2), (10, 11)]), (110, [(10, 11)]), (114, [(3, 4), (10, 11)]), (116, [(1, 2), (3, 4), (10, 11)]), (118, [(10, 11)]), (120, [(1, 3), (2, 4), (8, 11), (9, 11), (10, 11)]), (122, [(10, 11)]), (124, [(1, 2), (10, 11)]), (126, [(10, 11)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1076, [(1, 2), (3, 4), (10, 11)]), (1108, [(1, 2), (3, 4), (10, 11)]), (1140, [(1, 2), (3, 4), (10, 11)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)])]
theorem walked : BandStep.check 11 354465324500043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 354465324500043) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 354465324500043 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf7x0.sound H peak he
  · exact FjordLeaf7x1.sound H peak he
  · exact FjordLeaf7x2.sound H peak he
  · exact FjordLeaf7x3.sound H peak he
  · exact FjordLeaf7x4.sound H peak he
  · exact FjordLeaf7x5.sound H peak he
  · exact FjordLeaf7x6.sound H peak he
  · exact FjordLeaf7x7.sound H peak he
  · exact FjordLeaf7x8.sound H peak he
  · exact FjordLeaf7x9.sound H peak he
  · exact FjordLeaf7x10.sound H peak he
  · exact FjordLeaf7x11.sound H peak he
  · exact FjordLeaf7x12.sound H peak he
  · exact FjordLeaf7x13.sound H peak he
  · exact FjordLeaf7x14.sound H peak he
  · exact FjordLeaf7x15.sound H peak he
  · exact FjordLeaf7x16.sound H peak he
  · exact FjordLeaf7x17.sound H peak he
  · exact FjordLeaf7x18.sound H peak he
  · exact FjordLeaf7x19.sound H peak he
  · exact FjordLeaf7x20.sound H peak he
  · exact FjordLeaf7x21.sound H peak he
  · exact FjordLeaf7x22.sound H peak he
  · exact FjordLeaf7x23.sound H peak he
  · exact FjordLeaf7x24.sound H peak he
  · exact FjordLeaf7x25.sound H peak he
  · exact FjordLeaf7x26.sound H peak he
  · exact FjordLeaf7x27.sound H peak he
  · exact FjordLeaf7x28.sound H peak he
  · exact FjordLeaf7x29.sound H peak he
  · exact FjordLeaf7x30.sound H peak he
  · exact FjordLeaf7x31.sound H peak he
  · exact FjordLeaf7x32.sound H peak he
  · exact FjordLeaf7x33.sound H peak he
  · exact FjordLeaf7x34.sound H peak he
  · exact FjordLeaf7x35.sound H peak he
  · exact FjordLeaf7x36.sound H peak he
  · exact FjordLeaf7x37.sound H peak he
  · exact FjordLeaf7x38.sound H peak he
  · exact FjordLeaf7x39.sound H peak he
  · exact FjordLeaf7x40.sound H peak he
  · exact FjordLeaf7x41.sound H peak he
  · exact FjordLeaf7x42.sound H peak he
  · exact FjordLeaf7x43.sound H peak he
  · exact FjordLeaf7x44.sound H peak he
  · exact FjordLeaf7x45.sound H peak he
  · exact FjordLeaf7x46.sound H peak he
  · exact FjordLeaf7x47.sound H peak he
  · exact FjordLeaf7x48.sound H peak he
  · exact FjordLeaf7x49.sound H peak he
  · exact FjordLeaf7x50.sound H peak he
  · exact FjordLeaf7x51.sound H peak he
  · exact FjordLeaf7x52.sound H peak he
  · exact FjordLeaf7x53.sound H peak he
  · exact FjordLeaf7x54.sound H peak he
  · exact FjordLeaf7x55.sound H peak he
  · exact FjordLeaf7x56.sound H peak he
  · exact FjordLeaf7x57.sound H peak he
  · exact FjordLeaf7x58.sound H peak he
  · exact FjordLeaf7x59.sound H peak he
  · exact FjordLeaf7x60.sound H peak he
  · exact FjordLeaf7x61.sound H peak he
  · exact FjordLeaf7x62.sound H peak he
  · exact FjordLeaf7x63.sound H peak he
  · exact FjordLeaf7x64.sound H peak he
  · exact FjordLeaf7x65.sound H peak he
  · exact FjordLeaf7x66.sound H peak he
  · exact FjordLeaf7x67.sound H peak he
  · exact FjordLeaf7x68.sound H peak he
  · exact FjordLeaf7x69.sound H peak he
  · exact FjordLeaf7x70.sound H peak he
  · exact FjordLeaf7x71.sound H peak he
  · exact FjordLeaf7x72.sound H peak he
  · exact FjordLeaf7x73.sound H peak he
end FjordRoot7
