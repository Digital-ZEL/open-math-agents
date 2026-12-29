import Batch008
import Batch009
import Batch017
import Batch023
import Batch024
import Batch034
import Batch035
import Batch043
import Batch052
import Batch060
import Batch065
import Batch069
import Batch076
import Batch084
import Batch089
import Batch093
import Batch098
import Batch107
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch139
import Batch140
import Batch144
import Batch146
import Batch147
import Batch150
import Batch152
import Batch154
import Batch155
import Batch157
import Batch161
import Batch169
import Batch181
import Batch214
import Batch219
import Batch236
import Batch237
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch271
import Batch273
import Batch274
import Batch277
import Batch286
import Batch288
import Batch291
import Batch292
import Batch295
import Batch296
import Batch297
import Batch298
import Batch299
import Batch300
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x43
def keys : List Nat := [32296721956869702731, 9477029687696160130123, 18921762653435450557515, 37811228584914031412299, 47255961550653321839691, 56700694516392612267083, 75590160447871193121867, 113369092310828354831435, 151148024173785516541003, 226705887899699839960139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 124 (v := 32296721956869702731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 52 (v := 9477029687696160130123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 93 (v := 18921762653435450557515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 135 (v := 37811228584914031412299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 159 (v := 47255961550653321839691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 38 (v := 56700694516392612267083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 11 (v := 75590160447871193121867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 181 (v := 113369092310828354831435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 173 (v := 151148024173785516541003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 62 (v := 226705887899699839960139) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (896, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)])]
theorem walked : RowMask.check 32296721956869702731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32296721956869702731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32296721956869702731 keys moves eq walked)
end EmberLeaf3x43
namespace EmberLeaf3x44
def keys : List Nat := [33449643461476549707, 2394632884896299156555, 4755816126331121763403, 9478182609200766977099, 37812381506418638259275, 40173564747853460866123, 42534747989288283472971, 75591313369375799968843, 80313679852245445182539, 113370245232332961678411, 118092611715202606892107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 136 (v := 33449643461476549707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 175 (v := 2394632884896299156555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 90 (v := 4755816126331121763403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 61 (v := 9478182609200766977099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 147 (v := 37812381506418638259275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 108 (v := 40173564747853460866123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 84 (v := 42534747989288283472971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 22 (v := 75591313369375799968843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 185 (v := 80313679852245445182539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 185 (v := 113370245232332961678411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 137 (v := 118092611715202606892107) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 12), (6, 8), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (192, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (224, [(11, 12)]), (256, [(0, 8), (1, 11), (2, 10), (3, 11), (5, 12), (6, 7), (7, 12), (8, 9)]), (288, [(0, 8), (1, 10), (2, 11), (3, 10), (5, 12), (6, 7), (7, 12), (9, 11), (11, 12)]), (320, [(0, 8), (1, 11), (2, 10), (3, 11), (5, 12), (6, 7), (7, 12), (8, 9)]), (352, [(11, 12)]), (384, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (416, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (1, 11), (2, 10), (3, 11), (4, 12), (5, 10), (6, 8), (7, 10), (8, 9), (9, 11), (11, 12)]), (672, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 12), (6, 8), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (704, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (736, [(11, 12)]), (768, [(0, 8), (1, 11), (2, 10), (3, 11), (5, 12), (6, 7), (7, 12), (8, 9)]), (800, [(0, 8), (1, 10), (2, 11), (3, 10), (5, 12), (6, 7), (7, 12), (9, 11), (11, 12)]), (832, [(0, 8), (1, 11), (2, 10), (3, 11), (5, 12), (6, 7), (7, 12), (8, 9)]), (864, [(11, 12)]), (896, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (928, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(11, 12)]), (2048, [(0, 11), (1, 8), (2, 7), (3, 5), (4, 9), (5, 12), (6, 10), (7, 8), (8, 9), (10, 11), (11, 12)]), (2112, [(0, 11), (1, 8), (2, 7), (3, 5), (4, 9), (5, 12), (6, 10), (7, 8), (8, 9), (10, 11), (11, 12)]), (3072, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3136, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)])]
theorem walked : RowMask.check 33449643461476549707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33449643461476549707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33449643461476549707 keys moves eq walked)
end EmberLeaf3x44
namespace EmberLeaf3x45
def keys : List Nat := [34602564966083396683, 37813534427923245106251, 75592466290880406815819, 113371398153837568525387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 147 (v := 34602564966083396683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 157 (v := 37813534427923245106251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 32 (v := 75592466290880406815819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 190 (v := 113371398153837568525387) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (256, [(0, 8), (2, 11), (3, 10), (5, 12), (6, 7), (10, 11)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (768, [(0, 8), (2, 11), (3, 10), (5, 12), (6, 7), (10, 11)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 9), (5, 12)]), (3072, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 9), (5, 12)])]
theorem walked : RowMask.check 34602564966083396683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34602564966083396683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34602564966083396683 keys moves eq walked)
end EmberLeaf3x45
namespace EmberLeaf3x46
def keys : List Nat := [36908407975297090635, 151152635859803943928907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 186 (v := 36908407975297090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 39 (v := 151152635859803943928907) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36908407975297090635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36908407975297090635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36908407975297090635 keys moves eq walked)
end EmberLeaf3x46
namespace EmberLeaf3x47
def keys : List Nat := [37484868727600514123, 1218076489445011817547, 2398668110162423120971, 4759851351597245727819, 7121034593032068334667, 9482217834466890941515, 11843401075901713548363, 14204584317336536155211, 16565767558771358762059, 18926950800206181368907, 21288134041641003975755, 23649317283075826582603, 26010500524510649189451, 28371683765945471796299, 33094050248815117009995, 37816416731684762223691, 40177599973119584830539, 42538783214554407437387, 44899966455989230044235, 47261149697424052651083, 49622332938858875257931, 51983516180293697864779, 54344699421728520471627, 56705882663163343078475, 59067065904598165685323, 61428249146032988292171, 63789432387467810899019, 66150615628902633505867, 70872982111772278719563, 151153212320556247352395, 153514395561991069959243, 155875578803425892566091, 158236762044860715172939, 160597945286295537779787, 162959128527730360386635, 165320311769165182993483, 167681495010600005600331, 170042678252034828207179, 172403861493469650814027, 174765044734904473420875, 177126227976339296027723, 188932144183513409061963, 191293327424948231668811, 193654510666383054275659, 196015693907817876882507, 198376877149252699489355, 200738060390687522096203, 203099243632122344703051, 205460426873557167309899, 207821610114991989916747, 210182793356426812523595, 212543976597861635130443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 40 (v := 37484868727600514123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 43 (v := 1218076489445011817547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 23 (v := 2398668110162423120971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 133 (v := 4759851351597245727819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 135 (v := 7121034593032068334667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 99 (v := 9482217834466890941515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 145 (v := 11843401075901713548363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 172 (v := 14204584317336536155211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 111 (v := 16565767558771358762059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 125 (v := 18926950800206181368907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 121 (v := 21288134041641003975755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 109 (v := 23649317283075826582603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 51 (v := 26010500524510649189451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 106 (v := 28371683765945471796299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 26 (v := 33094050248815117009995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 191 (v := 37816416731684762223691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 133 (v := 40177599973119584830539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 122 (v := 42538783214554407437387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 141 (v := 44899966455989230044235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 2 (v := 47261149697424052651083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 4 (v := 49622332938858875257931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 61 (v := 51983516180293697864779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 140 (v := 54344699421728520471627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 57 (v := 56705882663163343078475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 150 (v := 59067065904598165685323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 64 (v := 61428249146032988292171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 115 (v := 63789432387467810899019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 172 (v := 66150615628902633505867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 27 (v := 70872982111772278719563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 85 (v := 151153212320556247352395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 15 (v := 153514395561991069959243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 38 (v := 155875578803425892566091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 71 (v := 158236762044860715172939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 78 (v := 160597945286295537779787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 105 (v := 162959128527730360386635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 138 (v := 165320311769165182993483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 171 (v := 167681495010600005600331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 100 (v := 170042678252034828207179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 81 (v := 172403861493469650814027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 122 (v := 174765044734904473420875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 163 (v := 177126227976339296027723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 7 (v := 188932144183513409061963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 180 (v := 191293327424948231668811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 125 (v := 193654510666383054275659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 158 (v := 196015693907817876882507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 48 (v := 198376877149252699489355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 85 (v := 200738060390687522096203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 35 (v := 203099243632122344703051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 76 (v := 205460426873557167309899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 107 (v := 207821610114991989916747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 53 (v := 210182793356426812523595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 144 (v := 212543976597861635130443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (416, [(0, 10), (1, 8), (2, 7), (3, 5), (4, 11), (6, 12), (7, 8), (8, 11), (9, 11), (11, 12)]), (480, [(0, 10), (1, 8), (2, 7), (3, 5), (4, 11), (6, 12), (7, 8), (8, 11), (9, 11), (11, 12)]), (928, [(0, 10), (1, 8), (2, 7), (3, 5), (4, 11), (6, 12), (7, 8), (8, 11), (9, 11), (11, 12)]), (992, [(0, 10), (1, 8), (2, 7), (3, 5), (4, 11), (6, 12), (7, 8), (8, 11), (9, 11), (11, 12)]), (2432, [(0, 10), (1, 8), (2, 7), (3, 11), (4, 11), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (2464, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (9, 10), (10, 11), (11, 12)]), (2496, [(0, 10), (1, 8), (2, 7), (3, 11), (4, 11), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (2528, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (9, 10), (10, 11), (11, 12)]), (2912, [(0, 12), (1, 8), (2, 11), (3, 5), (4, 6), (5, 9), (6, 10), (7, 10), (8, 12), (9, 12), (10, 11), (11, 12)]), (2944, [(0, 10), (1, 8), (2, 7), (3, 11), (4, 11), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (2976, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (9, 10), (10, 11), (11, 12)]), (3008, [(0, 10), (1, 8), (2, 7), (3, 11), (4, 11), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 37484868727600514123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37484868727600514123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37484868727600514123 keys moves eq walked)
end EmberLeaf3x47
namespace EmberLeaf3x48
def keys : List Nat := [39214250984510784587, 4761580733854155998283, 9483947216723801211979, 18928680182463091639371, 28373413148202382066763, 37818146113941672494155, 47262879079680962921547, 56707612045420253348939, 66152345011159543776331, 151154941702813157622859, 160599674668552448050251, 170044407634291738477643, 179489140600031028905035, 188933873565770319332427, 198378606531509609759819, 207823339497248900187211, 217268072462988190614603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 118 (v := 39214250984510784587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 9 (v := 4761580733854155998283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 153 (v := 9483947216723801211979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 182 (v := 18928680182463091639371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 151 (v := 28373413148202382066763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 55 (v := 37818146113941672494155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 31 (v := 47262879079680962921547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 78 (v := 56707612045420253348939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 185 (v := 66152345011159543776331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 161 (v := 151154941702813157622859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 129 (v := 160599674668552448050251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 156 (v := 170044407634291738477643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 144 (v := 179489140600031028905035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 60 (v := 188933873565770319332427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 74 (v := 198378606531509609759819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 125 (v := 207823339497248900187211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 167 (v := 217268072462988190614603) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)])]
theorem walked : RowMask.check 39214250984510784587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39214250984510784587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39214250984510784587 keys moves eq walked)
end EmberLeaf3x48
