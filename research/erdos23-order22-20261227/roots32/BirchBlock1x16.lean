import Batch003
import Batch004
import Batch015
import Batch021
import Batch027
import Batch031
import Batch032
import Batch041
import Batch042
import Batch049
import Batch055
import Batch064
import Batch073
import Batch112
import Batch113
import Batch122
import Batch123
import Batch128
import Batch133
import Batch165
import Batch172
import Batch179
import Batch187
import Batch188
import Batch191
import Batch193
import Batch212
import Batch213
import Batch218
import Batch232
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch251
import Batch255
import Batch258
import Batch262
import Batch266
import Batch283
import Batch284
import Batch288
import Batch290
import Batch291
import Batch292
import Batch304
import Batch305
import Batch308
import Batch311
import Batch314
import Batch315
import Batch316
import Batch323
import Batch324
import Batch325
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group12
import Group13
import Group14
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf1x11
def keys : List Nat := [6927971641017173067, 18896393903119598027851, 37785859834598178882635, 75564791697555340592203, 113343723560512502301771, 151122655423469664011339, 170012121354948244866123, 188901587286426825720907, 226680519149383987430475, 264459451012341149140043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 168 (v := 6927971641017173067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 54 (v := 18896393903119598027851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 156 (v := 37785859834598178882635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 12 (v := 75564791697555340592203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 148 (v := 113343723560512502301771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 89 (v := 151122655423469664011339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 172 (v := 170012121354948244866123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 140 (v := 188901587286426825720907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 107 (v := 226680519149383987430475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 141 (v := 264459451012341149140043) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 6927971641017173067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6927971641017173067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6927971641017173067 keys moves eq walked)
end BirchLeaf1x11
namespace BirchLeaf1x12
def keys : List Nat := [9233814650230867019, 37788165677607392576587, 75567097540564554286155, 113346029403521715995723, 151124961266478877705291, 188903893129436039414859, 226682824992393201124427, 264461756855350362833995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 81 (v := 9233814650230867019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 46 (v := 37788165677607392576587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 92 (v := 75567097540564554286155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 11 (v := 113346029403521715995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 183 (v := 151124961266478877705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 28 (v := 188903893129436039414859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 186 (v := 226682824992393201124427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 186 (v := 264461756855350362833995) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 9233814650230867019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9233814650230867019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9233814650230867019 keys moves eq walked)
end BirchLeaf1x12
namespace BirchLeaf1x13
def keys : List Nat := [9522045026382578763, 1190113665743793882187, 2370705286461205185611, 3551296907178616489035, 4731888527896027792459, 7093071769330850399307, 9454255010765673006155, 10634846631483084309579, 14176621493635318219851, 37788453907983544288331, 40149637149418366895179, 42510820390853189502027, 44872003632288012108875, 75567385770940705997899, 76747977391658117301323, 80289752253810351211595, 85012118736679996425291, 86192710357397407728715, 89734485219549641638987, 113346317633897867707467, 118068684116767512921163, 151125249496855029417035, 152305841117572440720459, 153486432738289852023883, 154667024359007263327307, 155847615979724674630731, 158208799221159497237579, 160569982462594319844427, 161750574083311731147851, 165292348945463965058123, 188904181359812191126603, 191265364601247013733451, 193626547842681836340299, 195987731084116658947147, 226683113222769352836171, 227863704843486764139595, 231405479705638998049867, 236127846188508643263563, 237308437809226054566987, 264462045085726514545739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 110 (v := 9522045026382578763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 86 (v := 1190113665743793882187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 65 (v := 2370705286461205185611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 75 (v := 3551296907178616489035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 166 (v := 4731888527896027792459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 189 (v := 7093071769330850399307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 82 (v := 9454255010765673006155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 128 (v := 10634846631483084309579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 109 (v := 14176621493635318219851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 73 (v := 37788453907983544288331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 159 (v := 40149637149418366895179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 75 (v := 42510820390853189502027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 138 (v := 44872003632288012108875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 117 (v := 75567385770940705997899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 152 (v := 76747977391658117301323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 140 (v := 80289752253810351211595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 182 (v := 85012118736679996425291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 3 (v := 86192710357397407728715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 80 (v := 89734485219549641638987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 25 (v := 113346317633897867707467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 149 (v := 118068684116767512921163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 18 (v := 151125249496855029417035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 148 (v := 152305841117572440720459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 176 (v := 153486432738289852023883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 34 (v := 154667024359007263327307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 105 (v := 155847615979724674630731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 133 (v := 158208799221159497237579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 79 (v := 160569982462594319844427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 147 (v := 161750574083311731147851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 14 (v := 165292348945463965058123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 54 (v := 188904181359812191126603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 105 (v := 191265364601247013733451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 172 (v := 193626547842681836340299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 123 (v := 195987731084116658947147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 18 (v := 226683113222769352836171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 173 (v := 227863704843486764139595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 90 (v := 231405479705638998049867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 112 (v := 236127846188508643263563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 102 (v := 237308437809226054566987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 6 (v := 264462045085726514545739) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(3264, [(0, 6), (5, 12)]), (3648, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 11), (5, 6), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9522045026382578763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9522045026382578763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9522045026382578763 keys moves eq walked)
end BirchLeaf1x13
namespace BirchLeaf1x14
def keys : List Nat := [9810275402534290507, 1190401896119945593931, 2370993516837356897355, 4732176758272179504203, 7093359999707002111051, 9454543241141824717899, 14176909724011469931595, 37788742138359696000075, 40149925379794518606923, 42511108621229341213771, 44872291862664163820619, 75567674001316857709643, 76748265622034269013067, 80290040484186502923339, 85012406967056148137035, 89734773449925793350731, 113346605864274019419211, 118068972347143664632907, 151125537727231181128779, 153486720968666003735627, 155847904210100826342475, 158209087451535648949323, 160570270692970471556171, 165292637175840116769867, 188904469590188342838347, 191265652831623165445195, 193626836073057988052043, 195988019314492810658891, 226683401453145504547915, 231405767936015149761611, 236128134418884794975307, 264462333316102666257483, 269184699798972311471179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 141 (v := 9810275402534290507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 114 (v := 1190401896119945593931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 96 (v := 2370993516837356897355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 0 (v := 4732176758272179504203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 19 (v := 7093359999707002111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 108 (v := 9454543241141824717899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 124 (v := 14176909724011469931595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 102 (v := 37788742138359696000075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 176 (v := 40149925379794518606923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 100 (v := 42511108621229341213771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 150 (v := 44872291862664163820619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 146 (v := 75567674001316857709643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 174 (v := 76748265622034269013067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 165 (v := 80290040484186502923339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 0 (v := 85012406967056148137035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 82 (v := 89734773449925793350731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 46 (v := 113346605864274019419211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 165 (v := 118068972347143664632907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 48 (v := 151125537727231181128779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 14 (v := 153486720968666003735627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 131 (v := 155847904210100826342475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 155 (v := 158209087451535648949323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 105 (v := 160570270692970471556171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 29 (v := 165292637175840116769867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 82 (v := 188904469590188342838347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 122 (v := 191265652831623165445195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 3 (v := 193626836073057988052043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 134 (v := 195988019314492810658891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 47 (v := 226683401453145504547915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 114 (v := 231405767936015149761611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 122 (v := 236128134418884794975307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 23 (v := 264462333316102666257483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 174 (v := 269184699798972311471179) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (1168, [(11, 12)]), (3264, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 9810275402534290507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9810275402534290507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9810275402534290507 keys moves eq walked)
end BirchLeaf1x14
namespace BirchLeaf1x15
def keys : List Nat := [10386736154837713995, 2371569977589660320843, 4732753219024482927691, 9455119701894128141387, 14177486184763773355083, 37789318599111999423563, 40150501840546822030411, 42511685081981644637259, 75568250462069161133131, 80290616944938806346827, 85012983427808451560523, 89735349910678096774219, 113347182325026322842699, 118069548807895968056395, 151126114187983484552267, 155848480670853129765963, 160570847153722774979659, 165293213636592420193355, 188905046050940646261835, 193627412533810291475531, 226683977913897807971403, 231406344396767453185099, 236128710879637098398795, 240851077362506743612491, 264462909776854969680971, 269185276259724614894667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 174 (v := 10386736154837713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 127 (v := 2371569977589660320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 27 (v := 4732753219024482927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 132 (v := 9455119701894128141387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 138 (v := 14177486184763773355083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 132 (v := 37789318599111999423563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 2 (v := 40150501840546822030411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 124 (v := 42511685081981644637259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 172 (v := 75568250462069161133131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 187 (v := 80290616944938806346827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 7 (v := 85012983427808451560523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 87 (v := 89735349910678096774219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 66 (v := 113347182325026322842699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 177 (v := 118069548807895968056395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 80 (v := 151126114187983484552267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 158 (v := 155848480670853129765963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 128 (v := 160570847153722774979659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 41 (v := 165293213636592420193355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 111 (v := 188905046050940646261835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 27 (v := 193627412533810291475531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 73 (v := 226683977913897807971403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 135 (v := 231406344396767453185099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 129 (v := 236128710879637098398795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 50 (v := 240851077362506743612491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 43 (v := 264462909776854969680971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 186 (v := 269185276259724614894667) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 10386736154837713995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10386736154837713995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10386736154837713995 keys moves eq walked)
end BirchLeaf1x15
namespace BirchLeaf1x16
def keys : List Nat := [10674966530989425739, 1191266587248400729163, 2371858207965812032587, 3552449828683223336011, 4733041449400634639435, 7094224690835457246283, 9455407932270279853131, 10635999552987691156555, 14177774415139925066827, 37789606829488151135307, 40150790070922973742155, 42511973312357796349003, 44873156553792618955851, 75568538692445312844875, 76749130313162724148299, 80290905175314958058571, 85013271658184603272267, 86193863278902014575691, 89735638141054248485963, 113347470555402474554443, 118069837038272119768139, 226684266144273959683147, 227864857764991370986571, 231406632627143604896843, 236128999110013250110539, 264463198007231121392715]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 26 (v := 10674966530989425739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 35 (v := 1191266587248400729163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 16 (v := 2371858207965812032587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 5 (v := 3552449828683223336011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 62 (v := 4733041449400634639435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 85 (v := 7094224690835457246283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 87 (v := 9455407932270279853131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 45 (v := 10635999552987691156555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 55 (v := 14177774415139925066827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 82 (v := 37789606829488151135307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 67 (v := 40150790070922973742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 30 (v := 42511973312357796349003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 87 (v := 44873156553792618955851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 59 (v := 75568538692445312844875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 21 (v := 76749130313162724148299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 2 (v := 80290905175314958058571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 85 (v := 85013271658184603272267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 12 (v := 86193863278902014575691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 35 (v := 89735638141054248485963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 65 (v := 113347470555402474554443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 20 (v := 118069837038272119768139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 17 (v := 226684266144273959683147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 48 (v := 227864857764991370986571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 76 (v := 231406632627143604896843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 13 (v := 236128999110013250110539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 56 (v := 264463198007231121392715) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(2048, [(10, 11)]), (2064, [(10, 11)]), (2112, [(10, 11)]), (2176, [(10, 11)]), (2192, [(10, 11)]), (2240, [(10, 11)]), (2560, [(10, 11)]), (2624, [(10, 11)])]
theorem walked : RowMask.check 10674966530989425739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10674966530989425739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10674966530989425739 keys moves eq walked)
end BirchLeaf1x16
