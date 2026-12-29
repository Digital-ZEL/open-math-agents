import Batch006
import Batch007
import Batch008
import Batch009
import Batch017
import Batch022
import Batch023
import Batch024
import Batch032
import Batch033
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch074
import Batch075
import Batch076
import Batch084
import Batch088
import Batch089
import Batch093
import Batch097
import Batch098
import Batch103
import Batch114
import Batch115
import Batch116
import Batch117
import Batch123
import Batch124
import Batch129
import Batch130
import Batch134
import Batch138
import Batch139
import Batch140
import Batch143
import Batch144
import Batch166
import Batch167
import Batch168
import Batch180
import Batch181
import Batch214
import Batch219
import Batch234
import Batch235
import Batch236
import Batch237
import Batch244
import Batch248
import Batch249
import Batch252
import Batch256
import Batch257
import Batch260
import Batch267
import Batch268
import Batch271
import Batch273
import Batch274
import Batch276
import Batch277
import Batch285
import Batch286
import Batch288
import Batch291
import Batch292
import Batch295
import Batch296
import Batch306
import Batch307
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf7x26
def keys : List Nat := [15002916975691629643, 2376186158410514236491, 4737369399845336843339, 18904468848454272484427, 23626835331323917698123, 37793934779932853339211, 40155118021367675946059, 42516301262802498552907, 75572866642890015048779, 80295233125759660262475, 113351798505847176758347, 118074164988716821972043, 151130730368804338467915, 155853096851673983681611, 188909662231761500177483, 193632028714631145391179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 28 (v := 15002916975691629643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 90 (v := 2376186158410514236491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 179 (v := 4737369399845336843339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 157 (v := 18904468848454272484427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 129 (v := 23626835331323917698123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 153 (v := 37793934779932853339211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 96 (v := 40155118021367675946059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 60 (v := 42516301262802498552907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 170 (v := 75572866642890015048779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 122 (v := 80295233125759660262475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 23 (v := 113351798505847176758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 60 (v := 118074164988716821972043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 113 (v := 151130730368804338467915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 49 (v := 155853096851673983681611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 115 (v := 188909662231761500177483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 87 (v := 193632028714631145391179) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (288, [(0, 8), (1, 10), (2, 11), (3, 10), (4, 12), (5, 9), (6, 7), (7, 9), (8, 10), (9, 10), (10, 11), (11, 12)]), (352, [(11, 12)]), (608, [(11, 12)]), (3072, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3136, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3584, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3648, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)])]
theorem walked : RowMask.check 15002916975691629643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15002916975691629643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15002916975691629643 keys moves eq walked)
end CedarLeaf7x26
namespace CedarLeaf7x27
def keys : List Nat := [18461681489512170571, 37797393544446673880139, 75576325407403835589707, 151134189133318159008843, 226692052859232482427979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 142 (v := 18461681489512170571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 51 (v := 37797393544446673880139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 69 (v := 75576325407403835589707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 21 (v := 151134189133318159008843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 146 (v := 226692052859232482427979) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18461681489512170571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18461681489512170571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18461681489512170571 keys moves eq walked)
end CedarLeaf7x27
namespace CedarLeaf7x28
def keys : List Nat := [19614602994119017547, 2380797844428941624395, 4741981085863764231243, 9464347568733409444939, 18909080534472699872331, 23631447017342345086027, 28353813500211990299723, 37798546465951280727115, 40159729707386103333963, 42520912948820925940811, 47243279431690571154507, 75577478328908442436683, 80299844811778087650379, 113356410191865604146251, 118078776674735249359947, 151135342054822765855819, 155857708537692411069515, 160580075020562056283211, 170024807986301346710603, 174747174469170991924299, 179469540952040637137995, 226693205780737089274955, 231415572263606734488651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 23 (v := 19614602994119017547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 4 (v := 2380797844428941624395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 80 (v := 4741981085863764231243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 23 (v := 9464347568733409444939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 33 (v := 18909080534472699872331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 170 (v := 23631447017342345086027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 80 (v := 28353813500211990299723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 108 (v := 37798546465951280727115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 173 (v := 40159729707386103333963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 139 (v := 42520912948820925940811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 191 (v := 47243279431690571154507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 136 (v := 75577478328908442436683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 6 (v := 80299844811778087650379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 85 (v := 113356410191865604146251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 99 (v := 118078776674735249359947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 93 (v := 151135342054822765855819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 119 (v := 155857708537692411069515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 107 (v := 160580075020562056283211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 91 (v := 170024807986301346710603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 64 (v := 174747174469170991924299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 191 (v := 179469540952040637137995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 18 (v := 226693205780737089274955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 63 (v := 231415572263606734488651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 19614602994119017547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19614602994119017547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19614602994119017547 keys moves eq walked)
end CedarLeaf7x28
namespace CedarLeaf7x29
def keys : List Nat := [20767524498725864523, 4743134007368371078219, 9465500490238016291915, 18910233455977306719307, 28354966421716597146699, 37799699387455887574091, 42522065870325532787787, 47244432353195178001483, 75578631250413049283659, 80300997733282694497355, 113357563113370210993227, 151136494976327372702795, 160581227942066663130187, 170025960907805953557579, 179470693873545243984971, 226694358702241696121931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 88 (v := 20767524498725864523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 137 (v := 4743134007368371078219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 80 (v := 9465500490238016291915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 84 (v := 18910233455977306719307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 128 (v := 28354966421716597146699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 157 (v := 37799699387455887574091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 180 (v := 42522065870325532787787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 40 (v := 47244432353195178001483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 5 (v := 75578631250413049283659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 59 (v := 80300997733282694497355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 108 (v := 113357563113370210993227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 154 (v := 151136494976327372702795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 161 (v := 160581227942066663130187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 139 (v := 170025960907805953557579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 44 (v := 179470693873545243984971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 73 (v := 226694358702241696121931) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 20767524498725864523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20767524498725864523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20767524498725864523 keys moves eq walked)
end CedarLeaf7x29
namespace CedarLeaf7x30
def keys : List Nat := [21920446003332711499, 2383103687438155318347, 4744286928872977925195, 7105470170307800532043, 9466653411742623138891, 11827836653177445745739, 18911386377481913566283, 21272569618916736173131, 23633752860351558779979, 28356119343221203993675, 30717302584656026600523, 37800852308960494421067, 40162035550395317027915, 42523218791830139634763, 44884402033264962241611, 47245585274699784848459, 49606768516134607455307, 75579784171917656130635, 80302150654787301344331, 113358716034874817840203, 151137647897831979549771, 160582380863571269977163, 170027113829310560404555, 179471846795049850831947, 226695511623746302968907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 129 (v := 21920446003332711499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 66 (v := 2383103687438155318347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 173 (v := 4744286928872977925195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 42 (v := 7105470170307800532043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 117 (v := 9466653411742623138891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 43 (v := 11827836653177445745739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 114 (v := 18911386377481913566283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 27 (v := 21272569618916736173131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 10 (v := 23633752860351558779979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 159 (v := 28356119343221203993675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 114 (v := 30717302584656026600523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 189 (v := 37800852308960494421067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 28 (v := 40162035550395317027915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 12 (v := 42523218791830139634763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 90 (v := 44884402033264962241611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 69 (v := 47245585274699784848459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 127 (v := 49606768516134607455307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 46 (v := 75579784171917656130635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 94 (v := 80302150654787301344331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 122 (v := 113358716034874817840203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 1 (v := 151137647897831979549771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 4 (v := 160582380863571269977163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 168 (v := 170027113829310560404555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 72 (v := 179471846795049850831947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 112 (v := 226695511623746302968907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (10, 12)]), (736, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 8), (4, 11), (5, 11), (6, 10), (7, 10), (8, 9), (10, 12)])]
theorem walked : RowMask.check 21920446003332711499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21920446003332711499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21920446003332711499 keys moves eq walked)
end CedarLeaf7x30
namespace CedarLeaf7x31
def keys : List Nat := [23073367507939558475, 18912539298986520413259, 37802005230465101268043, 75580937093422262977611, 113359868956379424687179, 151138800819336586396747, 170028266750815167251531, 226696664545250909815883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 169 (v := 23073367507939558475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 148 (v := 18912539298986520413259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 29 (v := 37802005230465101268043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 83 (v := 75580937093422262977611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 139 (v := 113359868956379424687179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 38 (v := 151138800819336586396747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 6 (v := 170028266750815167251531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 147 (v := 226696664545250909815883) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23073367507939558475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23073367507939558475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23073367507939558475 keys moves eq walked)
end CedarLeaf7x31
namespace CedarLeaf7x32
def keys : List Nat := [24226289012546405451, 2385409530447369012299, 4746592771882191619147, 18913692220491127260235, 21274875461925949867083, 23636058703360772473931, 37803158151969708115019, 40164341393404530721867, 42525524634839353328715, 75582090014926869824587, 80304456497796515038283, 113361021877884031534155, 118083388360753676747851, 151139953740841193243723, 155862320223710838457419, 170029419672319774098507, 174751786155189419312203, 226697817466755516662859, 231420183949625161876555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 14 (v := 24226289012546405451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 109 (v := 2385409530447369012299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 17 (v := 4746592771882191619147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 184 (v := 18913692220491127260235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 57 (v := 21274875461925949867083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 38 (v := 23636058703360772473931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 55 (v := 37803158151969708115019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 59 (v := 40164341393404530721867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 37 (v := 42525524634839353328715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 113 (v := 75582090014926869824587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 123 (v := 80304456497796515038283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 152 (v := 113361021877884031534155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 122 (v := 118083388360753676747851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 73 (v := 151139953740841193243723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 169 (v := 155862320223710838457419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 40 (v := 170029419672319774098507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 96 (v := 174751786155189419312203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 172 (v := 226697817466755516662859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 100 (v := 231420183949625161876555) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 24226289012546405451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24226289012546405451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24226289012546405451 keys moves eq walked)
end CedarLeaf7x32
namespace CedarLeaf7x33
def keys : List Nat := [36908425563221722187, 151152635877391868560459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 188 (v := 36908425563221722187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 41 (v := 151152635877391868560459) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36908425563221722187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36908425563221722187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36908425563221722187 keys moves eq walked)
end CedarLeaf7x33
namespace CedarLeaf7x34
def keys : List Nat := [37484886315525145675, 1218076507032936449099, 2398668127750347752523, 4759851369185170359371, 7121034610619992966219, 9482217852054815573067, 11843401093489638179915, 18926950817794106000459, 21288134059228928607307, 23649317300663751214155, 26010500542098573821003, 28371683783533396427851, 30732867024968219034699, 37816416749272686855243, 40177599990707509462091, 42538783232142332068939, 44899966473577154675787, 47261149715011977282635, 49622332956446799889483, 151153212338144171983947, 153514395579578994590795, 155875578821013817197643, 158236762062448639804491, 160597945303883462411339, 162959128545318285018187, 170042678269622752838731, 172403861511057575445579, 174765044752492398052427, 177126227993927220659275, 188932144201101333693515, 191293327442536156300363, 193654510683970978907211, 196015693925405801514059, 198376877166840624120907, 200738060408275446727755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 42 (v := 37484886315525145675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 45 (v := 1218076507032936449099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 25 (v := 2398668127750347752523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 135 (v := 4759851369185170359371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 137 (v := 7121034610619992966219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 101 (v := 9482217852054815573067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 147 (v := 11843401093489638179915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 127 (v := 18926950817794106000459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 123 (v := 21288134059228928607307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 111 (v := 23649317300663751214155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 53 (v := 26010500542098573821003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 108 (v := 28371683783533396427851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 182 (v := 30732867024968219034699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 1 (v := 37816416749272686855243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 135 (v := 40177599990707509462091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 124 (v := 42538783232142332068939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 143 (v := 44899966473577154675787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 3 (v := 47261149715011977282635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 5 (v := 49622332956446799889483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 87 (v := 151153212338144171983947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 17 (v := 153514395579578994590795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 40 (v := 155875578821013817197643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 73 (v := 158236762062448639804491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 80 (v := 160597945303883462411339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 107 (v := 162959128545318285018187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 102 (v := 170042678269622752838731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 83 (v := 172403861511057575445579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 124 (v := 174765044752492398052427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 165 (v := 177126227993927220659275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 9 (v := 188932144201101333693515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 182 (v := 191293327442536156300363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 127 (v := 193654510683970978907211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 160 (v := 196015693925405801514059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 49 (v := 198376877166840624120907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 86 (v := 200738060408275446727755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2432, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 8), (7, 11), (8, 10), (9, 11), (10, 12), (11, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 8), (7, 11), (8, 10), (9, 11), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 37484886315525145675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37484886315525145675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37484886315525145675 keys moves eq walked)
end CedarLeaf7x34
