import Batch000
import Batch013
import Batch018
import Batch029
import Batch040
import Batch046
import Batch057
import Batch070
import Batch081
import Batch094
import Batch101
import Batch110
import Batch126
import Batch135
import Batch162
import Batch174
import Batch177
import Batch184
import Batch186
import Batch191
import Batch195
import Batch200
import Batch205
import Batch208
import Batch210
import Batch211
import Batch220
import Batch228
import Batch229
import Batch241
import Batch245
import Batch246
import Batch251
import Batch253
import Batch259
import Batch264
import Batch270
import Batch275
import Batch278
import Batch281
import Batch289
import Batch293
import Batch301
import Batch302
import Batch309
import Batch310
import Batch313
import Batch315
import Batch316
import Batch319
import Batch320
import Batch321
import Batch322
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x0
def keys : List Nat := [302917094409291, 151115727754745741247563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 2 (v := 302917094409291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 128 (v := 151115727754745741247563) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 302917094409291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 302917094409291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 302917094409291 keys moves eq walked)
end DeltaLeaf4x0
namespace DeltaLeaf4x1
def keys : List Nat := [576763669397832779, 1181168384386809136203, 2361760005104220439627, 4722943246539043046475, 7084126487973865653323, 9445309729408688260171, 11806492970843510867019, 18890042695147978687563, 21251225936582801294411, 28334775660887269114955, 30695958902322091721803, 37779508626626559542347, 42501875109496204756043, 47224241592365849969739, 75558440489583721251915, 77919623731018543858763, 80280806972453366465611, 82641990213888189072459, 85003173455323011679307, 87364356696757834286155, 94447906421062302106699, 96809089662497124713547, 103892639386801592534091, 106253822628236415140939, 113337372352540882961483, 122782105318280173388875, 151116304215498044671051, 153477487456932867277899, 155838670698367689884747, 158199853939802512491595, 160561037181237335098443, 162922220422672157705291, 170005770146976625525835, 172366953388411448132683, 179450503112715915953227, 181811686354150738560075, 188895236078455206380619, 198339969044194496808011, 226674167941412368090187, 229035351182847190697035, 231396534424282013303883, 233757717665716835910731, 236118900907151658517579, 238480084148586481124427, 245563633872890948944971, 247924817114325771551819, 255008366838630239372363, 257369550080065061979211, 264453099804369529799755, 273897832770108820227147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 113 (v := 576763669397832779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 77 (v := 1181168384386809136203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 110 (v := 2361760005104220439627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 0 (v := 4722943246539043046475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 12 (v := 7084126487973865653323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 123 (v := 9445309729408688260171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 16 (v := 11806492970843510867019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 139 (v := 18890042695147978687563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 78 (v := 21251225936582801294411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 10 (v := 28334775660887269114955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 107 (v := 30695958902322091721803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 18 (v := 37779508626626559542347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 47 (v := 42501875109496204756043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 133 (v := 47224241592365849969739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 69 (v := 75558440489583721251915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 90 (v := 77919623731018543858763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 105 (v := 80280806972453366465611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 173 (v := 82641990213888189072459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 126 (v := 85003173455323011679307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 121 (v := 87364356696757834286155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 46 (v := 94447906421062302106699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 176 (v := 96809089662497124713547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 109 (v := 103892639386801592534091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 151 (v := 106253822628236415140939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 190 (v := 113337372352540882961483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 147 (v := 122782105318280173388875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 50 (v := 151116304215498044671051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 159 (v := 153477487456932867277899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 167 (v := 155838670698367689884747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 27 (v := 158199853939802512491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 93 (v := 160561037181237335098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 61 (v := 162922220422672157705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 70 (v := 170005770146976625525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 93 (v := 172366953388411448132683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 42 (v := 179450503112715915953227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 120 (v := 181811686354150738560075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 21 (v := 188895236078455206380619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 37 (v := 198339969044194496808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 176 (v := 226674167941412368090187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 35 (v := 229035351182847190697035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 34 (v := 231396534424282013303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 25 (v := 233757717665716835910731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 129 (v := 236118900907151658517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 121 (v := 238480084148586481124427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 142 (v := 245563633872890948944971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 24 (v := 247924817114325771551819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 74 (v := 255008366838630239372363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 102 (v := 257369550080065061979211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 19 (v := 264453099804369529799755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 45 (v := 273897832770108820227147) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3296, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3424, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)]), (3776, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 576763669397832779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 576763669397832779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 576763669397832779 keys moves eq walked)
end DeltaLeaf4x1
namespace DeltaLeaf4x2
def keys : List Nat := [1153224421701256267, 2362336465856523863115, 4723519707291346469963, 9445886190160991683659, 18890619155900282111051, 28335352121639572538443, 37780085087378862965835, 42502451570248508179531, 47224818053118153393227, 75559016950336024675403, 80281383433205669889099, 85003749916075315102795, 94448482881814605530187, 103893215847553895957579, 113337948813293186384971, 122782681779032476812363, 151116880676250348094539, 155839247159119993308235, 160561613641989638521931, 170006346607728928949323, 179451079573468219376715, 188895812539207509804107, 193618179022077155017803, 198340545504946800231499, 226674744402164671513675, 231397110885034316727371, 236119477367903961941067, 245564210333643252368459, 255008943299382542795851, 264453676265121833223243, 273898409230861123650635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 186 (v := 1153224421701256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 183 (v := 2362336465856523863115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 65 (v := 4723519707291346469963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 183 (v := 9445886190160991683659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 188 (v := 18890619155900282111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 62 (v := 28335352121639572538443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 77 (v := 37780085087378862965835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 98 (v := 42502451570248508179531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 177 (v := 47224818053118153393227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 133 (v := 75559016950336024675403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 163 (v := 80281383433205669889099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 159 (v := 85003749916075315102795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 75 (v := 94448482881814605530187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 134 (v := 103893215847553895957579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 35 (v := 113337948813293186384971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 166 (v := 122782681779032476812363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 121 (v := 151116880676250348094539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 39 (v := 155839247159119993308235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 151 (v := 160561613641989638521931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 118 (v := 170006346607728928949323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 92 (v := 179451079573468219376715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 80 (v := 188895812539207509804107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 161 (v := 193618179022077155017803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 81 (v := 198340545504946800231499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 47 (v := 226674744402164671513675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 88 (v := 231397110885034316727371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 162 (v := 236119477367903961941067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 168 (v := 245564210333643252368459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 99 (v := 255008943299382542795851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 56 (v := 264453676265121833223243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 64 (v := 273898409230861123650635) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1312, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)]), (3776, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1153224421701256267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1153224421701256267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1153224421701256267 keys moves eq walked)
end DeltaLeaf4x2
