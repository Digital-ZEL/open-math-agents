import Batch003
import Batch004
import Batch005
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch032
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch059
import Batch073
import Batch074
import Batch079
import Batch080
import Batch082
import Batch083
import Batch085
import Batch087
import Batch088
import Batch090
import Batch091
import Batch092
import Batch093
import Batch096
import Batch102
import Batch112
import Batch113
import Batch122
import Batch123
import Batch128
import Batch133
import Batch164
import Batch165
import Batch166
import Batch172
import Batch173
import Batch179
import Batch180
import Batch183
import Batch184
import Batch196
import Batch197
import Batch200
import Batch203
import Batch232
import Batch233
import Batch240
import Batch243
import Batch247
import Batch248
import Batch250
import Batch251
import Batch255
import Batch260
import Batch266
import Batch270
import Batch273
import Batch274
import Batch283
import Batch284
import Batch288
import Batch290
import Batch291
import Batch292
import Batch305
import Batch311
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x13
def keys : List Nat := [6076782241512883275, 1186668402958924186699, 2367260023676335490123, 3547851644393746793547, 4728443265111158096971, 5909034885828569400395, 7089626506545980703819, 8270218127263392007243, 18895542713720093738059, 20076134334437505041483, 21256725955154916344907, 22437317575872327648331, 23617909196589738951755, 24798500817307150255179, 25979092438024561558603, 27159684058741972862027, 37785008645198674592843, 40146191886633497199691, 42507375128068319806539, 44868558369503142413387, 75563940508155836302411, 76744532128873247605835, 80286306991025481516107, 81466898611742892819531, 94453406439634417157195, 95633998060351828460619, 151121804234070159721547, 152302395854787571024971, 155844170716939804935243, 157024762337657216238667, 170011270165548740576331, 171191861786266151879755, 174733636648418385790027, 175914228269135797093451, 188900736097027321431115, 193623102579896966644811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 122 (v := 6076782241512883275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 18 (v := 1186668402958924186699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 171 (v := 2367260023676335490123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 32 (v := 3547851644393746793547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 97 (v := 4728443265111158096971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 14 (v := 5909034885828569400395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 141 (v := 7089626506545980703819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 126 (v := 8270218127263392007243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 9 (v := 18895542713720093738059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 136 (v := 20076134334437505041483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 139 (v := 21256725955154916344907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 132 (v := 22437317575872327648331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 175 (v := 23617909196589738951755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 181 (v := 24798500817307150255179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 104 (v := 25979092438024561558603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 128 (v := 27159684058741972862027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 117 (v := 37785008645198674592843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 109 (v := 40146191886633497199691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 15 (v := 42507375128068319806539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 110 (v := 44868558369503142413387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 169 (v := 75563940508155836302411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 112 (v := 76744532128873247605835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 87 (v := 80286306991025481516107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 179 (v := 81466898611742892819531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 106 (v := 94453406439634417157195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 31 (v := 95633998060351828460619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 43 (v := 151121804234070159721547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 136 (v := 152302395854787571024971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 76 (v := 155844170716939804935243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 76 (v := 157024762337657216238667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 127 (v := 170011270165548740576331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 16 (v := 171191861786266151879755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 20 (v := 174733636648418385790027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 36 (v := 175914228269135797093451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 102 (v := 188900736097027321431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 148 (v := 193623102579896966644811) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(1344, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (1360, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3088, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 9), (9, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 8), (6, 8), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 8), (6, 8), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (3328, [(0, 3), (1, 10), (2, 11), (4, 8), (5, 6), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (3344, [(0, 3), (1, 10), (2, 11), (4, 8), (5, 6), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6076782241512883275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6076782241512883275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6076782241512883275 keys moves eq walked)
end BirchLeaf7x13
namespace BirchLeaf7x14
def keys : List Nat := [9247316379181712459, 18898713247857762567243, 37788179179336343422027, 75567111042293505131595, 151124974768207828550731, 188903906631164990260299, 226682838494122151969867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 96 (v := 9247316379181712459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 157 (v := 18898713247857762567243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 61 (v := 37788179179336343422027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 106 (v := 75567111042293505131595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 6 (v := 151124974768207828550731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 43 (v := 188903906631164990260299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 8 (v := 226682838494122151969867) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9247316379181712459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9247316379181712459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9247316379181712459 keys moves eq walked)
end BirchLeaf7x14
namespace BirchLeaf7x15
def keys : List Nat := [9823777131485135947, 1190415397848896439371, 2371007018566307742795, 4732190260001130349643, 7093373501435952956491, 9454556742870775563339, 11815739984305598170187, 18899289708610065990731, 20079881329327477294155, 21260472950044888597579, 23621656191479711204427, 25982839432914533811275, 28344022674349356418123, 30705205915784179024971, 37788755640088646845515, 40149938881523469452363, 42511122122958292059211, 44872305364393114666059, 75567687503045808555083, 76748279123763219858507, 80290053985915453768779, 94457153434524389409867, 99179519917394034623563, 151125551228960131974219, 153486734470394954581067, 155847917711829777187915, 158209100953264599794763, 160570284194699422401611, 162931467436134245008459, 188904483091917293683787, 191265666333352116290635, 193626849574786938897483, 195988032816221761504331, 226683414954874455393355, 231405781437744100607051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 151 (v := 9823777131485135947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 124 (v := 1190415397848896439371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 106 (v := 2371007018566307742795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 9 (v := 4732190260001130349643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 29 (v := 7093373501435952956491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 118 (v := 9454556742870775563339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 21 (v := 11815739984305598170187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 1 (v := 18899289708610065990731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 11 (v := 20079881329327477294155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 42 (v := 21260472950044888597579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 56 (v := 23621656191479711204427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 146 (v := 25982839432914533811275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 69 (v := 28344022674349356418123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 164 (v := 30705205915784179024971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 112 (v := 37788755640088646845515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 184 (v := 40149938881523469452363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 108 (v := 42511122122958292059211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 157 (v := 44872305364393114666059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 155 (v := 75567687503045808555083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 182 (v := 76748279123763219858507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 174 (v := 80290053985915453768779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 6 (v := 94457153434524389409867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 57 (v := 99179519917394034623563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 58 (v := 151125551228960131974219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 24 (v := 153486734470394954581067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 140 (v := 155847917711829777187915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 165 (v := 158209100953264599794763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 115 (v := 160570284194699422401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 9 (v := 162931467436134245008459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 92 (v := 188904483091917293683787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 130 (v := 191265666333352116290635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 11 (v := 193626849574786938897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 141 (v := 195988032816221761504331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 56 (v := 226683414954874455393355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 122 (v := 231405781437744100607051) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 9823777131485135947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9823777131485135947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9823777131485135947 keys moves eq walked)
end BirchLeaf7x15
namespace BirchLeaf7x16
def keys : List Nat := [10400237883788559435, 2371583479318611166283, 4732766720753433773131, 9455133203623078986827, 18899866169362369414219, 21261049410797192021067, 23622232652232014627915, 28344599135101659841611, 37789332100840950269003, 40150515342275772875851, 42511698583710595482699, 75568263963798111978571, 80290630446667757192267, 94457729895276692833355, 99180096378146338047051, 151126127689712435397707, 155848494172582080611403, 160570860655451725825099, 188905059552669597107275, 193627426035539242320971, 226683991415626758816843, 231406357898496404030539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 187 (v := 10400237883788559435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 140 (v := 2371583479318611166283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 40 (v := 4732766720753433773131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 145 (v := 9455133203623078986827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 27 (v := 18899866169362369414219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 67 (v := 21261049410797192021067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 76 (v := 23622232652232014627915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 87 (v := 28344599135101659841611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 145 (v := 37789332100840950269003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 11 (v := 40150515342275772875851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 135 (v := 42511698583710595482699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 184 (v := 75568263963798111978571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 7 (v := 80290630446667757192267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 22 (v := 94457729895276692833355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 68 (v := 99180096378146338047051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 93 (v := 151126127689712435397707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 171 (v := 155848494172582080611403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 141 (v := 160570860655451725825099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 124 (v := 188905059552669597107275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 38 (v := 193627426035539242320971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 85 (v := 226683991415626758816843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 147 (v := 231406357898496404030539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 10400237883788559435 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10400237883788559435) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10400237883788559435 keys moves eq walked)
end BirchLeaf7x16
namespace BirchLeaf7x17
def keys : List Nat := [10976698636091982923, 1191568319353503286347, 2372159940070914589771, 3552751560788325893195, 4733343181505737196619, 5913934802223148500043, 7094526422940559803467, 9455709664375382410315, 11816892905810205017163, 18900442630114672837707, 20081034250832084141131, 21261625871549495444555, 22442217492266906747979, 23622809112984318051403, 24803400733701729354827, 25983992354419140658251, 28345175595853963265099, 30706358837288785871947, 37789908561593253692491, 40151091803028076299339, 42512275044462898906187, 44873458285897721513035, 75568840424550415402059, 76749432045267826705483, 80291206907420060615755, 81471798528137471919179, 94458306356028996256843, 99180672838898641470539, 151126704150464738821195, 155849070633334384034891, 160571437116204029248587, 188905636013421900530763, 193628002496291545744459, 226684567876379062240331, 231406934359248707454027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 32 (v := 10976698636091982923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 159 (v := 1191568319353503286347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 172 (v := 2372159940070914589771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 116 (v := 3552751560788325893195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 71 (v := 4733343181505737196619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 83 (v := 5913934802223148500043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 58 (v := 7094526422940559803467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 177 (v := 9455709664375382410315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 52 (v := 11816892905810205017163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 51 (v := 18900442630114672837707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 29 (v := 20081034250832084141131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 91 (v := 21261625871549495444555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 178 (v := 22442217492266906747979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 92 (v := 23622809112984318051403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 30 (v := 24803400733701729354827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 157 (v := 25983992354419140658251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 107 (v := 28345175595853963265099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 180 (v := 30706358837288785871947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 176 (v := 37789908561593253692491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 30 (v := 40151091803028076299339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 161 (v := 42512275044462898906187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 171 (v := 44873458285897721513035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 20 (v := 75568840424550415402059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 11 (v := 76749432045267826705483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 32 (v := 80291206907420060615755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 28 (v := 81471798528137471919179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 39 (v := 94458306356028996256843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 81 (v := 99180672838898641470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 127 (v := 151126704150464738821195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 8 (v := 155849070633334384034891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 170 (v := 160571437116204029248587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 148 (v := 188905636013421900530763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 57 (v := 193628002496291545744459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 111 (v := 226684567876379062240331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 171 (v := 231406934359248707454027) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1296, [(0, 4), (1, 7), (2, 9), (3, 4), (4, 12), (5, 11), (6, 9), (7, 10), (8, 10), (9, 10), (10, 12)]), (1360, [(0, 4), (1, 7), (2, 9), (3, 4), (4, 12), (5, 11), (6, 9), (7, 10), (8, 10), (9, 10), (10, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 10976698636091982923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10976698636091982923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10976698636091982923 keys moves eq walked)
end BirchLeaf7x17
