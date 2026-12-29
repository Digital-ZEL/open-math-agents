import Batch008
import Batch023
import Batch034
import Batch043
import Batch052
import Batch060
import Batch065
import Batch076
import Batch084
import Batch089
import Batch098
import Batch106
import Batch116
import Batch124
import Batch130
import Batch139
import Batch143
import Batch146
import Batch149
import Batch150
import Batch152
import Batch154
import Batch157
import Batch168
import Batch169
import Batch181
import Batch214
import Batch219
import Batch236
import Batch248
import Batch257
import Batch262
import Batch268
import Batch307
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x37
def keys : List Nat := [25379192929228620875, 9470112158668519048267, 18914845124407809475659, 37804311055886390330443, 47249044021625680757835, 56693776987364971185227, 75583242918843552040011, 113362174781800713749579, 151141106644757875459147, 170030572576236456313931, 226698970370672198878283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 42 (v := 25379192929228620875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 0 (v := 9470112158668519048267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 20 (v := 18914845124407809475659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 74 (v := 37804311055886390330443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 122 (v := 47249044021625680757835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 174 (v := 56693776987364971185227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 133 (v := 75583242918843552040011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 159 (v := 113362174781800713749579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 96 (v := 151141106644757875459147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 63 (v := 170030572576236456313931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 189 (v := 226698970370672198878283) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 25379192929228620875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25379192929228620875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25379192929228620875 keys moves eq walked)
end EmberLeaf3x37
namespace EmberLeaf3x38
def keys : List Nat := [26532114433835467851, 2387715355868658074699, 18915998045912416322635, 21277181287347238929483, 37805463977390997177419, 40166647218825819784267, 56694929908869578032203, 59056113150304400639051, 75584395840348158886987, 113363327703305320596555, 151142259566262482306123, 170031725497741063160907, 226700123292176805725259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 55 (v := 26532114433835467851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 132 (v := 2387715355868658074699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 33 (v := 18915998045912416322635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 77 (v := 21277181287347238929483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 83 (v := 37805463977390997177419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 73 (v := 40166647218825819784267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 180 (v := 56694929908869578032203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 124 (v := 59056113150304400639051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 142 (v := 75584395840348158886987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 162 (v := 113363327703305320596555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 107 (v := 151142259566262482306123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 74 (v := 170031725497741063160907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 5 (v := 226700123292176805725259) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (160, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (672, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (928, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 26532114433835467851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26532114433835467851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26532114433835467851 keys moves eq walked)
end EmberLeaf3x38
namespace EmberLeaf3x39
def keys : List Nat := [27685035938442314827, 18917150967417023169611, 37806616898895604024395, 56696082830374184879179, 75585548761852765733963, 113364480624809927443531, 151143412487767089153099, 226701276213681412572235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 69 (v := 27685035938442314827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 45 (v := 18917150967417023169611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 92 (v := 37806616898895604024395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 189 (v := 56696082830374184879179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 156 (v := 75585548761852765733963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 165 (v := 113364480624809927443531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 120 (v := 151143412487767089153099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 17 (v := 226701276213681412572235) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27685035938442314827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27685035938442314827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27685035938442314827 keys moves eq walked)
end EmberLeaf3x39
namespace EmberLeaf3x40
def keys : List Nat := [28837957443049161803, 2390021198877871768651, 4751204440312694375499, 9473570923182339589195, 14195937406051984802891, 18918303888921630016587, 21279487130356452623435, 23640670371791275230283, 28363036854660920443979, 33085403337530565657675, 37807769820400210871371, 40168953061835033478219, 42530136303269856085067, 47252502786139501298763, 51974869269009146512459, 56697235751878791726155, 61419602234748436939851, 66141968717618082153547, 75586701683357372580939, 80309068166227017794635, 113365633546314534290507, 118088000029184179504203, 151144565409271696000075, 155866931892141341213771, 160589298375010986427467, 165311664857880631641163, 226702429135186019419211, 231424795618055664632907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 90 (v := 28837957443049161803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 151 (v := 2390021198877871768651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 62 (v := 4751204440312694375499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 21 (v := 9473570923182339589195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 130 (v := 14195937406051984802891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 65 (v := 18918303888921630016587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 90 (v := 21279487130356452623435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 73 (v := 23640670371791275230283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 37 (v := 28363036854660920443979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 182 (v := 33085403337530565657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 108 (v := 37807769820400210871371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 87 (v := 40168953061835033478219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 66 (v := 42530136303269856085067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 138 (v := 47252502786139501298763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 35 (v := 51974869269009146512459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 14 (v := 56697235751878791726155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 44 (v := 61419602234748436939851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 126 (v := 66141968717618082153547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 172 (v := 75586701683357372580939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 160 (v := 80309068166227017794635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 168 (v := 113365633546314534290507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 132 (v := 118088000029184179504203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 140 (v := 151144565409271696000075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 190 (v := 155866931892141341213771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 33 (v := 160589298375010986427467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 116 (v := 165311664857880631641163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 33 (v := 226702429135186019419211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 117 (v := 231424795618055664632907) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(0, 8), (1, 11), (2, 12), (3, 4), (4, 11), (5, 10), (6, 9), (7, 10), (9, 12), (10, 11), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (10, 12), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 28837957443049161803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28837957443049161803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28837957443049161803 keys moves eq walked)
end EmberLeaf3x40
namespace EmberLeaf3x41
def keys : List Nat := [29990878947656008779, 4752357361817301222475, 9474723844686946436171, 18919456810426236863563, 28364189776165527290955, 37808922741904817718347, 47253655707644108145739, 56698388673383398573131, 66143121639122689000523, 75587854604861979427915, 80310221087731624641611, 113366786467819141137483, 151145718330776302847051, 160590451296515593274443, 226703582056690626266187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 104 (v := 29990878947656008779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 72 (v := 4752357361817301222475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 32 (v := 9474723844686946436171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 79 (v := 18919456810426236863563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 47 (v := 28364189776165527290955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 119 (v := 37808922741904817718347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 145 (v := 47253655707644108145739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 24 (v := 56698388673383398573131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 133 (v := 66143121639122689000523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 183 (v := 75587854604861979427915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 170 (v := 80310221087731624641611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 171 (v := 113366786467819141137483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 153 (v := 151145718330776302847051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 44 (v := 160590451296515593274443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 42 (v := 226703582056690626266187) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 29990878947656008779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29990878947656008779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29990878947656008779 keys moves eq walked)
end EmberLeaf3x41
namespace EmberLeaf3x42
def keys : List Nat := [31143800452262855755, 2392327041887085462603, 4753510283321908069451, 7114693524756730676299, 9475876766191553283147, 11837060007626375889995, 18920609731930843710539, 21281792973365666317387, 28365342697670134137931, 37810075663409424565323, 40171258904844247172171, 47254808629148714992715, 49615991870583537599563, 56699541594888005420107, 66144274560627295847499, 75589007526366586274891, 113367939389323747984459, 151146871252280909694027, 160591604218020200121419, 226704734978195233113163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 114 (v := 31143800452262855755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 166 (v := 2392327041887085462603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 81 (v := 4753510283321908069451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 103 (v := 7114693524756730676299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 42 (v := 9475876766191553283147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 114 (v := 11837060007626375889995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 88 (v := 18920609731930843710539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 101 (v := 21281792973365666317387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 56 (v := 28365342697670134137931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 126 (v := 37810075663409424565323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 99 (v := 40171258904844247172171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 151 (v := 47254808629148714992715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 175 (v := 49615991870583537599563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 33 (v := 56699541594888005420107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 139 (v := 66144274560627295847499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 1 (v := 75589007526366586274891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 174 (v := 113367939389323747984459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 163 (v := 151146871252280909694027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 54 (v := 160591604218020200121419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 52 (v := 226704734978195233113163) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (416, [(0, 8), (1, 10), (2, 12), (3, 10), (5, 11), (6, 7), (7, 11), (9, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (800, [(0, 8), (1, 11), (2, 12), (3, 4), (4, 11), (5, 10), (6, 9), (7, 10), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (864, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (928, [(0, 8), (1, 10), (2, 12), (3, 10), (5, 11), (6, 7), (7, 11), (9, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 31143800452262855755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 31143800452262855755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 31143800452262855755 keys moves eq walked)
end EmberLeaf3x42
