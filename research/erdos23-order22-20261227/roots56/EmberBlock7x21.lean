import Batch006
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch050
import Batch055
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch109
import Batch114
import Batch115
import Batch120
import Batch123
import Batch125
import Batch129
import Batch132
import Batch134
import Batch138
import Batch141
import Batch143
import Batch144
import Batch145
import Batch146
import Batch147
import Batch157
import Batch158
import Batch159
import Batch160
import Batch161
import Batch166
import Batch167
import Batch180
import Batch188
import Batch193
import Batch206
import Batch209
import Batch234
import Batch243
import Batch248
import Batch285
import Batch288
import Batch291
import Batch306
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x19
def keys : List Nat := [15584425451643241547, 1196176046169054544971, 3557359287603877151819, 4737950908321288455243, 5918542529038699758667, 9460317391190933668939, 10640909011908344972363, 13002092253343167579211, 14182683874060578882635, 15363275494777990186059, 28349783322669514523723, 29530374943386925827147, 31891558184821748433995, 33072149805539159737419, 34252741426256571040843, 37794516288408804951115, 38975107909126216254539, 41336291150561038861387, 42516882771278450164811, 43697474391995861468235, 47239249254148095378507, 48419840874865506681931, 50781024116300329288779, 51961615737017740592203, 53142207357735151895627, 66128715185626676233291, 67309306806344087536715, 70851081668496321446987, 72031673289213732750411, 75573448151365966660683, 80295814634235611874379, 85018181117105257088075, 89740547599974902301771, 103907647048583837942859, 108630013531453483156555, 151131311877280290079819, 155853678360149935293515, 188910243740237451789387, 193632610223107097003083, 226689175603194613498955, 231411542086064258712651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 51 (v := 15584425451643241547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 44 (v := 1196176046169054544971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 147 (v := 3557359287603877151819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 8 (v := 4737950908321288455243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 125 (v := 5918542529038699758667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 140 (v := 9460317391190933668939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 190 (v := 10640909011908344972363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 84 (v := 13002092253343167579211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 7 (v := 14182683874060578882635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 55 (v := 15363275494777990186059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 16 (v := 28349783322669514523723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 153 (v := 29530374943386925827147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 174 (v := 31891558184821748433995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 97 (v := 33072149805539159737419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 177 (v := 34252741426256571040843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 173 (v := 37794516288408804951115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 104 (v := 38975107909126216254539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 153 (v := 41336291150561038861387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 77 (v := 42516882771278450164811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 55 (v := 43697474391995861468235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 127 (v := 47239249254148095378507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 96 (v := 48419840874865506681931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 102 (v := 50781024116300329288779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 148 (v := 51961615737017740592203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 132 (v := 53142207357735151895627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 2 (v := 66128715185626676233291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 87 (v := 67309306806344087536715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 132 (v := 70851081668496321446987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 73 (v := 72031673289213732750411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 188 (v := 75573448151365966660683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 138 (v := 80295814634235611874379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 85 (v := 85018181117105257088075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 110 (v := 89740547599974902301771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 153 (v := 103907647048583837942859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 183 (v := 108630013531453483156555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 135 (v := 151131311877280290079819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 69 (v := 155853678360149935293515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 132 (v := 188910243740237451789387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 101 (v := 193632610223107097003083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 80 (v := 226689175603194613498955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 23 (v := 231411542086064258712651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(11, 12)]), (928, [(4, 5)]), (944, [(11, 12)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)])]
theorem walked : RowMask.check 15584425451643241547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15584425451643241547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15584425451643241547 keys moves eq walked)
end EmberLeaf7x19
namespace EmberLeaf7x20
def keys : List Nat := [16160886203946665035, 4738527369073591878731, 9460893851943237092427, 14183260334812882306123, 28350359783421817947211, 33072726266291463160907, 37795092749161108374603, 42517459232030753588299, 47239825714900398801995, 51962192197770044015691, 66129291646378979656779, 75574024612118270084171, 80296391094987915297867, 85018757577857560511563, 89741124060727205725259, 103908223509336141366347, 151131888338032593503307, 188910820200989755212875, 226689752063946916922443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 69 (v := 16160886203946665035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 16 (v := 4738527369073591878731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 151 (v := 9460893851943237092427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 14 (v := 14183260334812882306123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 23 (v := 28350359783421817947211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 103 (v := 33072726266291463160907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 190 (v := 37795092749161108374603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 85 (v := 42517459232030753588299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 138 (v := 47239825714900398801995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 155 (v := 51962192197770044015691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 9 (v := 66129291646378979656779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 7 (v := 75574024612118270084171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 142 (v := 80296391094987915297867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 92 (v := 85018757577857560511563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 114 (v := 89741124060727205725259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 157 (v := 103908223509336141366347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 153 (v := 151131888338032593503307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 149 (v := 188910820200989755212875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 91 (v := 226689752063946916922443) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 16160886203946665035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16160886203946665035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16160886203946665035 keys moves eq walked)
end EmberLeaf7x20
namespace EmberLeaf7x21
def keys : List Nat := [16737346956250088523, 1197328967673661391947, 2377920588391072695371, 4739103829825895302219, 5919695450543306605643, 7100287071260717909067, 9461470312695540515915, 10642061933412951819339, 11822653554130363122763, 14183836795565185729611, 15364428416282597033035, 16545020037000008336459, 28350936244174121370699, 29531527864891532674123, 30712119485608943977547, 33073302727043766584395, 34253894347761177887819, 35434485968478589191243, 37795669209913411798091, 38976260830630823101515, 40156852451348234404939, 42518035692783057011787, 43698627313500468315211, 44879218934217879618635, 47240402175652702225483, 48420993796370113528907, 49601585417087524832331, 51962768658522347439179, 53143360279239758742603, 54323951899957170046027, 66129868107131283080267, 67310459727848694383691, 68491051348566105687115, 70852234590000928293963, 75574601072870573507659, 80296967555740218721355, 85019334038609863935051, 89741700521479509148747, 103908799970088444789835, 108631166452958090003531, 151132464798784896926795, 153493648040219719533643, 188911396661742058636363, 191272579903176881243211, 226690328524699220345931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 84 (v := 16737346956250088523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 56 (v := 1197328967673661391947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 120 (v := 2377920588391072695371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 22 (v := 4739103829825895302219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 131 (v := 5919695450543306605643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 139 (v := 7100287071260717909067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 158 (v := 9461470312695540515915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 7 (v := 10642061933412951819339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 155 (v := 11822653554130363122763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 19 (v := 14183836795565185729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 61 (v := 15364428416282597033035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 13 (v := 16545020037000008336459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 28 (v := 28350936244174121370699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 160 (v := 29531527864891532674123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 50 (v := 30712119485608943977547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 108 (v := 33073302727043766584395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 183 (v := 34253894347761177887819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 5 (v := 35434485968478589191243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 11 (v := 37795669209913411798091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 106 (v := 38976260830630823101515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 119 (v := 40156852451348234404939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 91 (v := 42518035692783057011787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 56 (v := 43698627313500468315211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 24 (v := 44879218934217879618635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 145 (v := 47240402175652702225483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 98 (v := 48420993796370113528907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 65 (v := 49601585417087524832331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 160 (v := 51962768658522347439179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 133 (v := 53143360279239758742603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 79 (v := 54323951899957170046027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 14 (v := 66129868107131283080267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 88 (v := 67310459727848694383691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 51 (v := 68491051348566105687115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 138 (v := 70852234590000928293963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 20 (v := 75574601072870573507659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 148 (v := 80296967555740218721355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 99 (v := 85019334038609863935051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 119 (v := 89741700521479509148747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 162 (v := 103908799970088444789835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 188 (v := 108631166452958090003531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 165 (v := 151132464798784896926795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 89 (v := 153493648040219719533643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 159 (v := 188911396661742058636363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 165 (v := 191272579903176881243211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 102 (v := 226690328524699220345931) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)])]
theorem walked : RowMask.check 16737346956250088523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16737346956250088523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16737346956250088523 keys moves eq walked)
end EmberLeaf7x21
