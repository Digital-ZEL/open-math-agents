import Batch001
import Batch002
import Batch014
import Batch019
import Batch020
import Batch029
import Batch030
import Batch037
import Batch040
import Batch041
import Batch047
import Batch048
import Batch055
import Batch057
import Batch058
import Batch063
import Batch071
import Batch072
import Batch081
import Batch082
import Batch087
import Batch092
import Batch094
import Batch095
import Batch102
import Batch110
import Batch111
import Batch126
import Batch127
import Batch148
import Batch153
import Batch163
import Batch172
import Batch174
import Batch178
import Batch185
import Batch211
import Batch212
import Batch230
import Batch231
import Batch242
import Batch246
import Batch254
import Batch255
import Batch259
import Batch261
import Batch265
import Batch270
import Batch272
import Batch275
import Batch276
import Batch278
import Batch282
import Batch297
import Batch302
import Batch303
import Batch309
import Batch310
import Batch322
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf5x4
def keys : List Nat := [1743187179997693003, 4724109670049642906699, 9446476152919288120395, 14168842635788933334091, 18891209118658578547787, 23613575601528223761483, 28335942084397868975179, 37780675050137159402571, 42503041533006804616267, 56670140981615740257355, 61392507464485385471051, 75559606913094321112139, 80281973395963966325835, 113338538776051482821707, 151117470639008644531275, 155839837121878289744971, 160562203604747934958667, 165284570087617580172363, 170006936570487225386059, 174729303053356870599755, 179451669536226515813451, 226675334364922967950411, 231397700847792613164107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 110 (v := 1743187179997693003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 174 (v := 4724109670049642906699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 81 (v := 9446476152919288120395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 134 (v := 14168842635788933334091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 84 (v := 18891209118658578547787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 2 (v := 23613575601528223761483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 140 (v := 28335942084397868975179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 169 (v := 37780675050137159402571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 180 (v := 42503041533006804616267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 38 (v := 56670140981615740257355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 53 (v := 61392507464485385471051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 31 (v := 75559606913094321112139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 49 (v := 80281973395963966325835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 99 (v := 113338538776051482821707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 44 (v := 151117470639008644531275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 147 (v := 155839837121878289744971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 48 (v := 160562203604747934958667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 183 (v := 165284570087617580172363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 13 (v := 170006936570487225386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 117 (v := 174729303053356870599755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 169 (v := 179451669536226515813451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 136 (v := 226675334364922967950411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 163 (v := 231397700847792613164107) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (32, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (80, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (96, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (112, [(11, 12)]), (144, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (160, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (176, [(11, 12)]), (208, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (224, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (240, [(11, 12)]), (288, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (352, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (416, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1040, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1056, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1072, [(11, 12)]), (1104, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1120, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1136, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2880, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3648, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1743187179997693003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1743187179997693003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1743187179997693003 keys moves eq walked)
end BirchLeaf5x4
namespace BirchLeaf5x5
def keys : List Nat := [2319647932301116491, 4724686130801946330187, 9447052613671591543883, 18891785579410881971275, 28336518545150172398667, 37781251510889462826059, 56670717442368043680843, 75560183373846624535627, 113339115236803786245195, 151118047099760947954763, 160562780065500238382155, 170007513031239528809547, 179452245996978819236939, 188896978962718109664331, 207786444894196690519115, 226675910825675271373899, 264454842688632433083467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 175 (v := 2319647932301116491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 39 (v := 4724686130801946330187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 138 (v := 9447052613671591543883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 126 (v := 18891785579410881971275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 185 (v := 28336518545150172398667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 30 (v := 37781251510889462826059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 54 (v := 56670717442368043680843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 79 (v := 75560183373846624535627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 134 (v := 113339115236803786245195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 107 (v := 151118047099760947954763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 102 (v := 160562780065500238382155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 55 (v := 170007513031239528809547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 20 (v := 179452245996978819236939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 27 (v := 188896978962718109664331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 156 (v := 207786444894196690519115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 184 (v := 226675910825675271373899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 148 (v := 264454842688632433083467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (832, [(11, 12)]), (1088, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 2319647932301116491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2319647932301116491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2319647932301116491 keys moves eq walked)
end BirchLeaf5x5
namespace BirchLeaf5x6
def keys : List Nat := [2896108684604539979, 1183487729402015843403, 2364079350119427146827, 4725262591554249753675, 5905854212271661057099, 7086445832989072360523, 9447629074423894967371, 10628220695141306270795, 11808812315858717574219, 18892362040163185394763, 21253545281598008001611, 23614728523032830608459, 25975911764467653215307, 28337095005902475822155, 30698278247337298429003, 37781827971641766249547, 42504194454511411463243, 56671293903120347104331, 61393660385989992318027, 75560759834598927959115, 76741351455316339262539, 77921943076033750565963, 80283126317468573172811, 82644309558903395779659, 113339691697556089668683, 151118623560513251378251, 153479806801948073985099, 160563356526252541805643, 162924539767687364412491, 170008089491991832233035, 172369272733426654839883, 179452822457731122660427, 181814005699165945267275, 188897555423470413087819, 207787021354948993942603, 226676487286427574797387, 229037670527862397404235, 264455419149384736506955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 36 (v := 2896108684604539979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 71 (v := 1183487729402015843403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 148 (v := 2364079350119427146827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 88 (v := 4725262591554249753675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 103 (v := 5905854212271661057099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 172 (v := 7086445832989072360523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 186 (v := 9447629074423894967371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 10 (v := 10628220695141306270795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 158 (v := 11808812315858717574219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 161 (v := 18892362040163185394763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 178 (v := 21253545281598008001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 29 (v := 23614728523032830608459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 32 (v := 25975911764467653215307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 33 (v := 28337095005902475822155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 21 (v := 30698278247337298429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 73 (v := 37781827971641766249547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 37 (v := 42504194454511411463243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 69 (v := 56671293903120347104331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 66 (v := 61393660385989992318027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 126 (v := 75560759834598927959115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 24 (v := 76741351455316339262539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 150 (v := 77921943076033750565963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 104 (v := 80283126317468573172811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 33 (v := 82644309558903395779659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 164 (v := 113339691697556089668683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 159 (v := 151118623560513251378251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 67 (v := 153479806801948073985099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 149 (v := 160563356526252541805643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 134 (v := 162924539767687364412491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 90 (v := 170008089491991832233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 142 (v := 172369272733426654839883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 59 (v := 179452822457731122660427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 173 (v := 181814005699165945267275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 69 (v := 188897555423470413087819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 171 (v := 207787021354948993942603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 38 (v := 226676487286427574797387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 71 (v := 229037670527862397404235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 177 (v := 264455419149384736506955) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2896108684604539979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2896108684604539979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2896108684604539979 keys moves eq walked)
end BirchLeaf5x6
namespace BirchLeaf5x7
def keys : List Nat := [3472569436907963467, 2364655810871730570315, 4725839052306553177163, 7087022293741375784011, 9448205535176198390859, 11809388776611020997707, 18892938500915488818251, 21254121742350311425099, 23615304983785134031947, 28337671466654779245643, 30698854708089601852491, 37782404432394069673035, 42504770915263714886731, 56671870363872650527819, 61394236846742295741515, 75561336295351231382603, 77922519536786053989451, 80283702778220876596299, 113340268158308393092171, 151119200021265554801739, 160563932987004845229131, 170008665952744135656523, 179453398918483426083915, 188898131884222716511307, 207787597815701297366091, 226677063747179878220875, 264455995610137039930443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 94 (v := 3472569436907963467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 14 (v := 2364655810871730570315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 132 (v := 4725839052306553177163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 29 (v := 7087022293741375784011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 45 (v := 9448205535176198390859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 15 (v := 11809388776611020997707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 8 (v := 18892938500915488818251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 17 (v := 21254121742350311425099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 55 (v := 23615304983785134031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 75 (v := 28337671466654779245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 50 (v := 30698854708089601852491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 115 (v := 37782404432394069673035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 72 (v := 42504770915263714886731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 83 (v := 56671870363872650527819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 76 (v := 61394236846742295741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 173 (v := 75561336295351231382603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 169 (v := 77922519536786053989451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 143 (v := 80283702778220876596299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 1 (v := 113340268158308393092171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 20 (v := 151119200021265554801739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 5 (v := 160563932987004845229131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 128 (v := 170008665952744135656523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 99 (v := 179453398918483426083915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 108 (v := 188898131884222716511307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 185 (v := 207787597815701297366091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 85 (v := 226677063747179878220875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 14 (v := 264455995610137039930443) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 3472569436907963467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3472569436907963467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3472569436907963467 keys moves eq walked)
end BirchLeaf5x7
