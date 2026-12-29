import Batch005
import Batch015
import Batch021
import Batch022
import Batch049
import Batch050
import Batch059
import Batch074
import Batch080
import Batch083
import Batch096
import Batch102
import Batch103
import Batch166
import Batch175
import Batch197
import Batch201
import Batch233
import Batch234
import Batch243
import Batch255
import Batch256
import Batch260
import Batch305
import Batch309
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x22
def keys : List Nat := [11534575716633347147, 9456267541455923774539, 18901000507195214201931, 28345733472934504629323, 75569398301630956766283, 94458864233109537621067, 151127262027545280185419, 160571994993284570612811, 226685125753459603604555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 45 (v := 11534575716633347147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 186 (v := 9456267541455923774539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 61 (v := 18901000507195214201931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 113 (v := 28345733472934504629323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 30 (v := 75569398301630956766283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 47 (v := 94458864233109537621067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 139 (v := 151127262027545280185419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 178 (v := 160571994993284570612811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 121 (v := 226685125753459603604555) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 11534575716633347147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11534575716633347147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11534575716633347147 keys moves eq walked)
end BirchLeaf2x22
namespace BirchLeaf2x23
def keys : List Nat := [12111036468936770635, 1192702657186348074059, 2373294277903759377483, 9456844002208227198027, 11818027243643049804875, 18901576967947517625419, 20082168588664928928843, 21262760209382340232267, 28346309933686808052811, 30707493175121630659659, 75569974762383260189771, 77931158003818082796619, 94459440693861841044555, 96820623935296663651403, 151127838488297583608907, 153489021729732406215755, 160572571454036874036299, 162933754695471696643147, 226685702214211907028043, 229046885455646729634891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 78 (v := 12111036468936770635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 170 (v := 1192702657186348074059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 184 (v := 2373294277903759377483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 24 (v := 9456844002208227198027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 62 (v := 11818027243643049804875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 84 (v := 18901576967947517625419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 37 (v := 20082168588664928928843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 99 (v := 21262760209382340232267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 132 (v := 28346309933686808052811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 186 (v := 30707493175121630659659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 58 (v := 75569974762383260189771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 116 (v := 77931158003818082796619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 64 (v := 94459440693861841044555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 98 (v := 96820623935296663651403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 172 (v := 151127838488297583608907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 38 (v := 153489021729732406215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 16 (v := 160572571454036874036299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 21 (v := 162933754695471696643147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 149 (v := 226685702214211907028043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 135 (v := 229046885455646729634891) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (144, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (400, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 12111036468936770635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12111036468936770635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12111036468936770635 keys moves eq walked)
end BirchLeaf2x23
namespace BirchLeaf2x24
def keys : List Nat := [12687497221240194123, 2373870738656062800971, 9457420462960530621515, 11818603704395353228363, 18902153428699821048907, 21263336670134643655755, 28346886394439111476299, 30708069635873934083147, 75570551223135563613259, 77931734464570386220107, 94460017154614144468043, 96821200396048967074891, 151128414949049887032395, 160573147914789177459787, 226686278674964210451531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 100 (v := 12687497221240194123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 14 (v := 2373870738656062800971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 45 (v := 9457420462960530621515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 83 (v := 11818603704395353228363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 96 (v := 18902153428699821048907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 108 (v := 21263336670134643655755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 143 (v := 28346886394439111476299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 2 (v := 30708069635873934083147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 79 (v := 75570551223135563613259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 122 (v := 77931734464570386220107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 73 (v := 94460017154614144468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 100 (v := 96821200396048967074891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 2 (v := 151128414949049887032395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 37 (v := 160573147914789177459787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 170 (v := 226686278674964210451531) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 12687497221240194123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12687497221240194123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12687497221240194123 keys moves eq walked)
end BirchLeaf2x24
namespace BirchLeaf2x25
def keys : List Nat := [13263957973543617611, 2374447199408366224459, 9457996923712834045003, 11819180165147656651851, 18902729889452124472395, 21263913130886947079243, 28347462855191414899787, 30708646096626237506635, 75571127683887867036747, 77932310925322689643595, 94460593615366447891531, 96821776856801270498379, 151128991409802190455883, 160573724375541480883275, 226686855135716513875019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 126 (v := 13263957973543617611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 39 (v := 2374447199408366224459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 67 (v := 9457996923712834045003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 104 (v := 11819180165147656651851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 113 (v := 18902729889452124472395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 124 (v := 21263913130886947079243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 159 (v := 28347462855191414899787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 13 (v := 30708646096626237506635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 100 (v := 75571127683887867036747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 133 (v := 77932310925322689643595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 85 (v := 94460593615366447891531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 106 (v := 96821776856801270498379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 26 (v := 151128991409802190455883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 59 (v := 160573724375541480883275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 191 (v := 226686855135716513875019) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (144, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (176, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (272, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (304, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (400, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (432, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 13263957973543617611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13263957973543617611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13263957973543617611 keys moves eq walked)
end BirchLeaf2x25
