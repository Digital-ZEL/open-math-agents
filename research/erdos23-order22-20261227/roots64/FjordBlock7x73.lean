import Batch011
import Batch018
import Batch025
import Batch036
import Batch039
import Batch044
import Batch054
import Batch061
import Batch066
import Batch069
import Batch078
import Batch081
import Batch090
import Batch091
import Batch099
import Batch107
import Batch150
import Batch151
import Batch154
import Batch155
import Batch158
import Batch161
import Batch171
import Batch174
import Batch176
import Batch183
import Batch184
import Batch186
import Batch190
import Batch192
import Batch194
import Batch195
import Batch199
import Batch200
import Batch204
import Batch205
import Batch208
import Batch210
import Batch225
import Batch226
import Batch227
import Batch239
import Batch244
import Batch258
import Batch260
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x70
def keys : List Nat := [66869801732521624651, 4789236284602166838347, 9511602767471812052043, 18956335733211102479435, 23678702216080747693131, 28401068698950392906827, 56735267596168264189003, 61457634079037909402699, 66180000561907554616395, 75624733527646845043787, 80347100010516490257483, 85069466493386135471179, 94514199459125425898571, 99236565941995071112267, 103958932424864716325963, 132293131322082587608139, 137015497804952232821835, 141737864287821878035531, 151182597253561168462923, 160627330219300458890315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 106 (v := 66869801732521624651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 25 (v := 4789236284602166838347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 12 (v := 9511602767471812052043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 60 (v := 18956335733211102479435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 51 (v := 23678702216080747693131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 142 (v := 28401068698950392906827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 151 (v := 56735267596168264189003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 108 (v := 61457634079037909402699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 52 (v := 66180000561907554616395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 23 (v := 75624733527646845043787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 16 (v := 80347100010516490257483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 85 (v := 85069466493386135471179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 135 (v := 94514199459125425898571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 92 (v := 99236565941995071112267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 41 (v := 103958932424864716325963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 55 (v := 132293131322082587608139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 17 (v := 137015497804952232821835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 112 (v := 141737864287821878035531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 128 (v := 151182597253561168462923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 75 (v := 160627330219300458890315) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1472, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 66869801732521624651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 66869801732521624651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 66869801732521624651 keys moves eq walked)
end FjordLeaf7x70
namespace FjordLeaf7x71
def keys : List Nat := [67446262484825048139, 1248037883202236351563, 2428629503919647654987, 4789812745354470261835, 5970404366071881565259, 7150995986789292868683, 9512179228224115475531, 11873362469658938082379, 14234545711093760689227, 16595728952528583296075, 18956912193963405902923, 20137503814680817206347, 23679278676833051116619, 24859870297550462420043, 28401645159702696330315, 33124011642572341544011, 56735844056920567612491, 57916435677637978915915, 61458210539790212826187, 62638802160507624129611, 66180577022659858039883, 70902943505529503253579, 75625309988399148467275, 76805901609116559770699, 77986493229833971074123, 80347676471268793680971, 81528268091986204984395, 82708859712703616287819, 85070042954138438894667, 87431226195573261501515, 89792409437008084108363, 92153592678442906715211, 94514775919877729322059, 95695367540595140625483, 99237142402747374535755, 100417734023464785839179, 103959508885617019749451, 108681875368486664963147, 132293707782834891031627, 133474299403552302335051, 137016074265704536245323, 141738440748574181459019, 151183173714313471886411, 153544356955748294493259, 160627906680052762313803, 162989089921487584920651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 108 (v := 67446262484825048139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 3 (v := 1248037883202236351563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 47 (v := 2428629503919647654987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 26 (v := 4789812745354470261835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 124 (v := 5970404366071881565259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 80 (v := 7150995986789292868683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 14 (v := 9512179228224115475531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 96 (v := 11873362469658938082379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 90 (v := 14234545711093760689227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 156 (v := 16595728952528583296075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 62 (v := 18956912193963405902923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 33 (v := 20137503814680817206347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 52 (v := 23679278676833051116619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 117 (v := 24859870297550462420043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 144 (v := 28401645159702696330315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 85 (v := 33124011642572341544011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 152 (v := 56735844056920567612491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 124 (v := 57916435677637978915915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 109 (v := 61458210539790212826187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 6 (v := 62638802160507624129611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 53 (v := 66180577022659858039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 58 (v := 70902943505529503253579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 25 (v := 75625309988399148467275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 67 (v := 76805901609116559770699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 166 (v := 77986493229833971074123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 17 (v := 80347676471268793680971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 155 (v := 81528268091986204984395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 52 (v := 82708859712703616287819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 86 (v := 85070042954138438894667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 102 (v := 87431226195573261501515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 73 (v := 89792409437008084108363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 19 (v := 92153592678442906715211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 137 (v := 94514775919877729322059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 166 (v := 95695367540595140625483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 93 (v := 99237142402747374535755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 12 (v := 100417734023464785839179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 42 (v := 103959508885617019749451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 112 (v := 108681875368486664963147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 56 (v := 132293707782834891031627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 93 (v := 133474299403552302335051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 18 (v := 137016074265704536245323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 113 (v := 141738440748574181459019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 130 (v := 151183173714313471886411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 128 (v := 153544356955748294493259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 76 (v := 160627906680052762313803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 166 (v := 162989089921487584920651) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1072, [(11, 12)]), (1136, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)])]
theorem walked : RowMask.check 67446262484825048139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 67446262484825048139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 67446262484825048139 keys moves eq walked)
end FjordLeaf7x71
namespace FjordLeaf7x72
def keys : List Nat := [69175644741735318603, 18958641576220316173387, 56737573439177477882955, 75627039370656058737739, 94516505302134639592523, 132295437165091801302091, 151184903096570382156875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 110 (v := 69175644741735318603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 64 (v := 18958641576220316173387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 154 (v := 56737573439177477882955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 26 (v := 75627039370656058737739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 138 (v := 94516505302134639592523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 58 (v := 132295437165091801302091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 132 (v := 151184903096570382156875) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (512, [(8, 9)]), (640, [(8, 9)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1536, [(8, 9)]), (1664, [(8, 9)]), (1920, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 69175644741735318603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 69175644741735318603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 69175644741735318603 keys moves eq walked)
end FjordLeaf7x72
namespace FjordLeaf7x73
def keys : List Nat := [71481487750949012555, 4793847970620594226251, 18960947419229529867339, 23683313902099175081035, 56739879282186691576907, 61462245765056336790603, 75629345213665272431691, 80351711696534917645387, 94518811145143853286475, 99241177628013498500171, 132297743008101014996043, 137020109490970660209739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 117 (v := 71481487750949012555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 28 (v := 4793847970620594226251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 65 (v := 18960947419229529867339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 53 (v := 23683313902099175081035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 155 (v := 56739879282186691576907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 110 (v := 61462245765056336790603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 29 (v := 75629345213665272431691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 18 (v := 80351711696534917645387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 139 (v := 94518811145143853286475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 94 (v := 99241177628013498500171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 59 (v := 132297743008101014996043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 19 (v := 137020109490970660209739) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12)]), (192, [(0, 7), (5, 11), (6, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12)]), (1216, [(0, 7), (5, 11), (6, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1920, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (2048, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 12), (9, 11), (10, 11)])]
theorem walked : RowMask.check 71481487750949012555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 71481487750949012555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 71481487750949012555 keys moves eq walked)
end FjordLeaf7x73
