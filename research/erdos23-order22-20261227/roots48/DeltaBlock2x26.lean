import Batch005
import Batch006
import Batch007
import Batch022
import Batch023
import Batch032
import Batch033
import Batch042
import Batch050
import Batch051
import Batch059
import Batch075
import Batch088
import Batch114
import Batch115
import Batch123
import Batch129
import Batch133
import Batch134
import Batch138
import Batch139
import Batch143
import Batch149
import Batch153
import Batch166
import Batch167
import Batch168
import Batch180
import Batch181
import Batch213
import Batch214
import Batch219
import Batch234
import Batch235
import Batch248
import Batch256
import Batch267
import Batch273
import Batch285
import Batch295
import Batch305
import Batch306
import Batch307
import Batch312
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x22
def keys : List Nat := [12697056375365633099, 2373880297810188239947, 4735063539245010846795, 7096246780679833453643, 9457430022114656060491, 11818613263549478667339, 37791628919332527342667, 40152812160767349949515, 42513995402202172556363, 44875178643636995163211, 47236361885071817770059, 49597545126506640376907, 75570560782289689052235, 80292927265159334265931, 113349492645246850761803, 118071859128116495975499, 151128424508204012471371, 160573157473943302898763, 188907356371161174180939, 198352089336900464608331, 226686288234118335890507, 264465220097075497600075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 110 (v := 12697056375365633099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 24 (v := 2373880297810188239947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 121 (v := 4735063539245010846795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 87 (v := 7096246780679833453643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 54 (v := 9457430022114656060491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 90 (v := 11818613263549478667339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 56 (v := 37791628919332527342667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 53 (v := 40152812160767349949515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 15 (v := 42513995402202172556363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 184 (v := 44875178643636995163211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 48 (v := 47236361885071817770059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 20 (v := 49597545126506640376907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 86 (v := 75570560782289689052235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 76 (v := 80292927265159334265931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 146 (v := 113349492645246850761803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 29 (v := 118071859128116495975499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 12 (v := 151128424508204012471371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 46 (v := 160573157473943302898763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 27 (v := 188907356371161174180939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 24 (v := 198352089336900464608331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 177 (v := 226686288234118335890507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 111 (v := 264465220097075497600075) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(11, 12)]), (256, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (288, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (736, [(11, 12)]), (768, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (800, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (832, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 12697056375365633099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12697056375365633099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12697056375365633099 keys moves eq walked)
end DeltaLeaf2x22
namespace DeltaLeaf2x23
def keys : List Nat := [13273517127669056587, 2374456758562491663435, 4735639999997314270283, 7096823241432136877131, 37792205380084830766155, 40153388621519653373003, 42514571862954475979851, 44875755104389298586699, 75571137243041992475723, 80293503725911637689419, 113350069105999154185291, 118072435588868799398987, 226686864694870639313995, 264465796557827801023563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 131 (v := 13273517127669056587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 41 (v := 2374456758562491663435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 133 (v := 4735639999997314270283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 101 (v := 7096823241432136877131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 72 (v := 37792205380084830766155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 65 (v := 40153388621519653373003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 23 (v := 42514571862954475979851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 1 (v := 44875755104389298586699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 102 (v := 75571137243041992475723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 86 (v := 80293503725911637689419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 157 (v := 113350069105999154185291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 34 (v := 118072435588868799398987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 1 (v := 226686864694870639313995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 117 (v := 264465796557827801023563) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7), (10, 11)]), (48, [(3, 4), (6, 7), (10, 11)]), (80, [(3, 4), (6, 7), (10, 11)]), (112, [(3, 4), (6, 7), (10, 11)]), (128, [(3, 4), (6, 7), (10, 11)]), (160, [(3, 4), (6, 7), (10, 11)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (256, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (272, [(3, 4), (6, 7), (10, 11)]), (288, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (304, [(3, 4), (6, 7), (10, 11)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(3, 4), (6, 7), (10, 11)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(3, 4), (6, 7), (10, 11)]), (384, [(3, 4), (6, 7), (10, 11)]), (416, [(3, 4), (6, 7), (10, 11)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(3, 4), (6, 7), (10, 11)]), (672, [(3, 4), (6, 7), (10, 11)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (736, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (768, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (800, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (832, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(3, 4), (6, 7), (10, 11)]), (928, [(3, 4), (6, 7), (10, 11)]), (960, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1040, [(3, 4), (6, 7), (10, 11)]), (1104, [(3, 4), (6, 7), (10, 11)]), (2048, [(3, 4), (6, 7), (10, 11)]), (2176, [(3, 4), (6, 7), (10, 11)]), (2560, [(3, 4), (6, 7), (10, 11)]), (2688, [(3, 4), (6, 7), (10, 11)])]
theorem walked : RowMask.check 13273517127669056587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13273517127669056587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13273517127669056587 keys moves eq walked)
end DeltaLeaf2x23
namespace DeltaLeaf2x24
def keys : List Nat := [18461663898399867979, 37797393526855561577547, 75576325389812723287115, 151134189115727046706251, 226692052841641370125387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 139 (v := 18461663898399867979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 48 (v := 37797393526855561577547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 66 (v := 75576325389812723287115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 18 (v := 151134189115727046706251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 143 (v := 226692052841641370125387) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18461663898399867979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18461663898399867979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18461663898399867979 keys moves eq walked)
end DeltaLeaf2x24
namespace DeltaLeaf2x25
def keys : List Nat := [19614585403006714955, 2380797826837829321803, 4741981068272651928651, 9464347551142297142347, 18909080516881587569739, 23631446999751232783435, 37798546448360168424523, 40159729689794991031371, 42520912931229813638219, 47243279414099458851915, 56688012379838749279307, 61410378862708394493003, 75577478311317330134091, 80299844794186975347787, 113356410174274491843659, 118078776657144137057355, 151135342037231653553227, 155857708520101298766923, 160580075002970943980619, 170024807968710234408011, 174747174451579879621707, 226693205763145976972363, 231415572246015622186059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 20 (v := 19614585403006714955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 1 (v := 2380797826837829321803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 77 (v := 4741981068272651928651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 20 (v := 9464347551142297142347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 30 (v := 18909080516881587569739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 167 (v := 23631446999751232783435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 105 (v := 37798546448360168424523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 170 (v := 40159729689794991031371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 136 (v := 42520912931229813638219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 189 (v := 47243279414099458851915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 100 (v := 56688012379838749279307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 185 (v := 61410378862708394493003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 133 (v := 75577478311317330134091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 3 (v := 80299844794186975347787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 82 (v := 113356410174274491843659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 96 (v := 118078776657144137057355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 90 (v := 151135342037231653553227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 116 (v := 155857708520101298766923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 104 (v := 160580075002970943980619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 88 (v := 170024807968710234408011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 61 (v := 174747174451579879621707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 15 (v := 226693205763145976972363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 60 (v := 231415572246015622186059) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 19614585403006714955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19614585403006714955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19614585403006714955 keys moves eq walked)
end DeltaLeaf2x25
namespace DeltaLeaf2x26
def keys : List Nat := [20767506907613561931, 4743133989777258775627, 9465500472646903989323, 18910233438386194416715, 37799699369864775271499, 42522065852734420485195, 47244432335604065698891, 56689165301343356126283, 75578631232821936981067, 80300997715691582194763, 113357563095779098690635, 151136494958736260400203, 160581227924475550827595, 170025960890214841254987, 226694358684650583819339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 85 (v := 20767506907613561931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 134 (v := 4743133989777258775627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 77 (v := 9465500472646903989323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 81 (v := 18910233438386194416715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 154 (v := 37799699369864775271499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 177 (v := 42522065852734420485195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 38 (v := 47244432335604065698891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 120 (v := 56689165301343356126283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 2 (v := 75578631232821936981067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 56 (v := 80300997715691582194763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 105 (v := 113357563095779098690635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 151 (v := 151136494958736260400203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 158 (v := 160581227924475550827595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 136 (v := 170025960890214841254987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 70 (v := 226694358684650583819339) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(11, 12)]), (1600, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 20767506907613561931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20767506907613561931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20767506907613561931 keys moves eq walked)
end DeltaLeaf2x26
