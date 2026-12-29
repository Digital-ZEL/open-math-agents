import Batch001
import Batch013
import Batch014
import Batch019
import Batch026
import Batch029
import Batch037
import Batch040
import Batch045
import Batch047
import Batch057
import Batch071
import Batch079
import Batch081
import Batch085
import Batch086
import Batch087
import Batch090
import Batch091
import Batch092
import Batch093
import Batch110
import Batch121
import Batch126
import Batch132
import Batch133
import Batch135
import Batch136
import Batch142
import Batch148
import Batch151
import Batch153
import Batch155
import Batch162
import Batch163
import Batch171
import Batch177
import Batch178
import Batch183
import Batch211
import Batch217
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch264
import Batch265
import Batch269
import Batch272
import Batch274
import Batch281
import Batch289
import Batch290
import Batch293
import Batch297
import Batch299
import Batch302
import Batch308
import Batch310
import Batch312
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x3
def keys : List Nat := [1167841329297163339, 2362351082764119770187, 4723534324198942377035, 9445900807068587590731, 18890633772807878018123, 23613000255677523231819, 37780099704286458872907, 42502466187156104086603, 47224832670025749300299, 56669565635765039727691, 61391932118634684941387, 75559031567243620582475, 80281398050113265796171, 113337963430200782292043, 118060329913070427505739, 151116895293157944001611, 155839261776027589215307, 160561628258897234429003, 170006361224636524856395, 174728727707506170070091, 188895827156115105711179, 193618193638984750924875, 198340560121854396138571, 207785293087593686565963, 212507659570463331779659, 226674759019072267420747, 231397125501941912634443, 264453690882029429130315, 269176057364899074344011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 25 (v := 1167841329297163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 21 (v := 2362351082764119770187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 93 (v := 4723534324198942377035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 10 (v := 9445900807068587590731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 19 (v := 18890633772807878018123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 140 (v := 23613000255677523231819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 97 (v := 37780099704286458872907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 116 (v := 42502466187156104086603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 188 (v := 47224832670025749300299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 13 (v := 56669565635765039727691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 34 (v := 61391932118634684941387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 156 (v := 75559031567243620582475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 181 (v := 80281398050113265796171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 54 (v := 113337963430200782292043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 150 (v := 118060329913070427505739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 152 (v := 151116895293157944001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 67 (v := 155839261776027589215307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 170 (v := 160561628258897234429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 141 (v := 170006361224636524856395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 64 (v := 174728727707506170070091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 100 (v := 188895827156115105711179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 179 (v := 193618193638984750924875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 92 (v := 198340560121854396138571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 117 (v := 207785293087593686565963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 86 (v := 212507659570463331779659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 70 (v := 226674759019072267420747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 106 (v := 231397125501941912634443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 75 (v := 264453690882029429130315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 84 (v := 269176057364899074344011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3008, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1167841329297163339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1167841329297163339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1167841329297163339 keys moves eq walked)
end DeltaLeaf2x3
namespace DeltaLeaf2x4
def keys : List Nat := [1456071705448875083, 1182047692422860178507, 2362639313140271481931, 3543230933857682785355, 4723822554575094088779, 5904414175292505392203, 7085005796009916695627, 8265597416727327999051, 9446189037444739302475, 11807372278879561909323, 18890922003184029729867, 20071513623901441033291, 21252105244618852336715, 22432696865336263640139, 23613288486053674943563, 24793880106771086246987, 25974471727488497550411, 27155063348205908853835, 37780387934662610584651, 40141571176097433191499, 42502754417532255798347, 44863937658967078405195, 47225120900401901012043, 49586304141836723618891, 56669853866141191439435, 59031037107576014046283, 61392220349010836653131, 63753403590445659259979, 75559319797619772294219, 76739911418337183597643, 80281686280489417507915, 81462277901206828811339, 113338251660576934003787, 118060618143446579217483, 151117183523534095713355, 152297775144251507016779, 155839550006403740927051, 157020141627121152230475, 160561916489273386140747, 170006649455012676568139, 171187241075730087871563, 174729015937882321781835, 175909607558599733085259, 188896115386491257422923, 193618481869360902636619, 198340848352230547850315, 207785581317969838277707, 212507947800839483491403, 226675047249448419132491, 227855638870165830435915, 231397413732318064346187, 232578005353035475649611, 264453979112405580842059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 62 (v := 1456071705448875083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 156 (v := 1182047692422860178507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 56 (v := 2362639313140271481931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 60 (v := 3543230933857682785355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 129 (v := 4723822554575094088779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 9 (v := 5904414175292505392203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 85 (v := 7085005796009916695627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 16 (v := 8265597416727327999051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 42 (v := 9446189037444739302475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 78 (v := 11807372278879561909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 47 (v := 18890922003184029729867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 0 (v := 20071513623901441033291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 123 (v := 21252105244618852336715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 89 (v := 22432696865336263640139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 164 (v := 23613288486053674943563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 109 (v := 24793880106771086246987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 187 (v := 25974471727488497550411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 106 (v := 27155063348205908853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 128 (v := 37780387934662610584651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 111 (v := 40141571176097433191499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 143 (v := 42502754417532255798347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 180 (v := 44863937658967078405195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 22 (v := 47225120900401901012043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 7 (v := 49586304141836723618891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 24 (v := 56669853866141191439435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 160 (v := 59031037107576014046283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 43 (v := 61392220349010836653131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 33 (v := 63753403590445659259979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 186 (v := 75559319797619772294219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 149 (v := 76739911418337183597643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 15 (v := 80281686280489417507915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 80 (v := 81462277901206828811339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 71 (v := 113338251660576934003787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 165 (v := 118060618143446579217483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 189 (v := 151117183523534095713355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 58 (v := 152297775144251507016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 103 (v := 155839550006403740927051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 30 (v := 157020141627121152230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 10 (v := 160561916489273386140747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 169 (v := 170006649455012676568139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 166 (v := 171187241075730087871563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 88 (v := 174729015937882321781835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 11 (v := 175909607558599733085259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 131 (v := 188896115386491257422923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 14 (v := 193618481869360902636619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 118 (v := 198340848352230547850315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 128 (v := 207785581317969838277707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 95 (v := 212507947800839483491403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 100 (v := 226675047249448419132491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 133 (v := 227855638870165830435915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 132 (v := 231397413732318064346187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 158 (v := 232578005353035475649611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 91 (v := 264453979112405580842059) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3008, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1456071705448875083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1456071705448875083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1456071705448875083 keys moves eq walked)
end DeltaLeaf2x4
namespace DeltaLeaf2x5
def keys : List Nat := [1744302081600586827, 1182335922799011890251, 2362927543516423193675, 3543519164233834497099, 4724110784951245800523, 5904702405668657103947, 7085294026386068407371, 9446477267820891014219, 11807660509255713621067, 18891210233560181441611, 20071801854277592745035, 21252393474995004048459, 23613576716429826655307, 24794168337147237958731, 25974759957864649262155, 37780676165038762296395, 40141859406473584903243, 42503042647908407510091, 44864225889343230116939, 47225409130778052723787, 49586592372212875330635, 56670142096517343151179, 59031325337952165758027, 61392508579386988364875, 63753691820821810971723, 75559608027995924005963, 76740199648713335309387, 80281974510865569219659, 81462566131582980523083, 113338539890953085715531, 118060906373822730929227, 151117471753910247425099, 155839838236779892638795, 160562204719649537852491, 170006937685388828279883, 174729304168258473493579, 188896403616867409134667, 193618770099737054348363, 198341136582606699562059, 207785869548345989989451, 212508236031215635203147, 226675335479824570844235, 231397701962694216057931, 264454267342781732553803, 269176633825651377767499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 112 (v := 1744302081600586827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 8 (v := 1182335922799011890251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 93 (v := 2362927543516423193675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 99 (v := 3543519164233834497099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 176 (v := 4724110784951245800523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 46 (v := 5904702405668657103947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 120 (v := 7085294026386068407371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 82 (v := 9446477267820891014219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 108 (v := 11807660509255713621067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 85 (v := 18891210233560181441611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 25 (v := 20071801854277592745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 149 (v := 21252393474995004048459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 3 (v := 23613576716429826655307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 128 (v := 24794168337147237958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 15 (v := 25974759957864649262155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 170 (v := 37780676165038762296395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 134 (v := 40141859406473584903243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 181 (v := 42503042647908407510091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 8 (v := 44864225889343230116939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 49 (v := 47225409130778052723787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 24 (v := 49586592372212875330635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 39 (v := 56670142096517343151179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 168 (v := 59031325337952165758027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 54 (v := 61392508579386988364875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 39 (v := 63753691820821810971723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 32 (v := 75559608027995924005963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 179 (v := 76740199648713335309387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 51 (v := 80281974510865569219659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 105 (v := 81462566131582980523083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 100 (v := 113338539890953085715531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 188 (v := 118060906373822730929227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 46 (v := 151117471753910247425099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 149 (v := 155839838236779892638795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 49 (v := 160562204719649537852491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 14 (v := 170006937685388828279883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 118 (v := 174729304168258473493579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 169 (v := 188896403616867409134667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 48 (v := 193618770099737054348363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 143 (v := 198341136582606699562059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 141 (v := 207785869548345989989451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 104 (v := 212508236031215635203147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 137 (v := 226675335479824570844235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 165 (v := 231397701962694216057931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 114 (v := 264454267342781732553803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 113 (v := 269176633825651377767499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2944, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (3008, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1744302081600586827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1744302081600586827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1744302081600586827 keys moves eq walked)
end DeltaLeaf2x5
