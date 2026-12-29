import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch072
import Batch073
import Batch079
import Batch080
import Batch082
import Batch083
import Batch085
import Batch087
import Batch088
import Batch091
import Batch112
import Batch113
import Batch120
import Batch127
import Batch128
import Batch132
import Batch164
import Batch165
import Batch172
import Batch179
import Batch184
import Batch187
import Batch196
import Batch200
import Batch202
import Batch203
import Batch204
import Batch212
import Batch213
import Batch216
import Batch218
import Batch220
import Batch232
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch259
import Batch266
import Batch272
import Batch283
import Batch284
import Batch287
import Batch290
import Batch292
import Batch304
import Batch305
import Batch308
import Batch311
import Batch312
import Batch314
import Batch317
import Batch319
import Batch323
import Batch324
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x11
def keys : List Nat := [5766044036633134155, 2366949285471455741003, 4728132526906278347851, 18895231975515213988939, 21256415216950036595787, 23617598458384859202635, 37784697906993794843723, 42507064389863440057419, 75563629769950956553291, 80285996252820601766987, 94453095701429537408075, 99175462184299182621771, 113342561632908118262859, 118064928115777763476555, 151121493495865279972427, 155843859978734925186123, 170010959427343860827211, 174733325910213506040907, 188900425358822441681995, 193622791841692086895691, 226679357221779603391563, 231401723704649248605259, 245568823153258184246347, 250291189636127829460043, 264458289084736765101131, 269180655567606410314827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 84 (v := 5766044036633134155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 133 (v := 2366949285471455741003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 60 (v := 4728132526906278347851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 164 (v := 18895231975515213988939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 106 (v := 21256415216950036595787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 142 (v := 23617598458384859202635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 81 (v := 37784697906993794843723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 175 (v := 42507064389863440057419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 137 (v := 75563629769950956553291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 57 (v := 80285996252820601766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 83 (v := 94453095701429537408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 184 (v := 99175462184299182621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 98 (v := 113342561632908118262859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 95 (v := 118064928115777763476555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 6 (v := 151121493495865279972427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 41 (v := 155843859978734925186123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 90 (v := 170010959427343860827211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 181 (v := 174733325910213506040907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 67 (v := 188900425358822441681995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 117 (v := 193622791841692086895691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 45 (v := 226679357221779603391563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 41 (v := 231401723704649248605259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 170 (v := 245568823153258184246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 158 (v := 250291189636127829460043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 98 (v := 264458289084736765101131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 140 (v := 269180655567606410314827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)])]
theorem walked : RowMask.check 5766044036633134155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5766044036633134155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5766044036633134155 keys moves eq walked)
end CedarLeaf2x11
namespace CedarLeaf2x12
def keys : List Nat := [9224808550453675083, 18898690740029034529867, 37788156671507615384651, 75567088534464777094219, 113346020397421938803787, 151124952260379100513355, 188903884123336262222923, 226682815986293423932491, 264461747849250585642059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 63 (v := 9224808550453675083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 137 (v := 18898690740029034529867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 31 (v := 37788156671507615384651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 79 (v := 75567088534464777094219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 190 (v := 113346020397421938803787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 165 (v := 151124952260379100513355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 13 (v := 188903884123336262222923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 173 (v := 226682815986293423932491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 173 (v := 264461747849250585642059) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9224808550453675083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9224808550453675083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9224808550453675083 keys moves eq walked)
end CedarLeaf2x12
namespace CedarLeaf2x13
def keys : List Nat := [9513038926605386827, 1190104659644016690251, 2370696280361427993675, 3551287901078839297099, 4731879521796250600523, 5912471142513661903947, 7093062763231073207371, 8273654383948484510795, 9454246004665895814219, 11815429246100718421067, 18898978970405186241611, 20079570591122597545035, 21260162211840008848459, 22440753832557420151883, 23621345453274831455307, 24801937073992242758731, 37788444901883767096395, 38969036522601178399819, 42510811384753412310091, 43691403005470823613515, 75567376764840928805963, 76747968385558340109387, 80289743247710574019659, 81470334868427985323083, 85012109730580219233355, 94456842696319509660747, 95637434317036920964171, 99179209179189154874443, 100359800799906566177867, 113346308627798090515531, 114526900248515501818955, 118068675110667735729227, 119249266731385147032651, 151125240490755252225099, 152305832111472663528523, 153486423732190074831947, 154667015352907486135371, 155847606973624897438795, 157028198594342308742219, 158208790215059720045643, 159389381835777131349067, 160569973456494542652491, 162931156697929365259339, 188904172353712413934667, 190084763974429825238091, 193626538836582059148363, 194807130457299470451787, 226683104216669575644235, 227863695837386986947659, 231405470699539220857931, 232586062320256632161355, 236127837182408866071627, 264462036079626737353803, 265642627700344148657227]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 103 (v := 9513038926605386827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 79 (v := 1190104659644016690251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 58 (v := 2370696280361427993675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 71 (v := 3551287901078839297099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 159 (v := 4731879521796250600523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 43 (v := 5912471142513661903947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 182 (v := 7093062763231073207371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 134 (v := 8273654383948484510795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 76 (v := 9454246004665895814219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 176 (v := 11815429246100718421067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 163 (v := 18898978970405186241611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 180 (v := 20079570591122597545035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 18 (v := 21260162211840008848459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 159 (v := 22440753832557420151883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 33 (v := 23621345453274831455307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 12 (v := 24801937073992242758731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 67 (v := 37788444901883767096395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 58 (v := 38969036522601178399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 69 (v := 42510811384753412310091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 28 (v := 43691403005470823613515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 111 (v := 75567376764840928805963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 149 (v := 76747968385558340109387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 134 (v := 80289743247710574019659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 2 (v := 81470334868427985323083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 180 (v := 85012109730580219233355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 175 (v := 94456842696319509660747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 49 (v := 95637434317036920964171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 39 (v := 99179209179189154874443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 154 (v := 100359800799906566177867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 21 (v := 113346308627798090515531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 132 (v := 114526900248515501818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 146 (v := 118068675110667735729227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 86 (v := 119249266731385147032651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 12 (v := 151125240490755252225099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 142 (v := 152305832111472663528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 170 (v := 153486423732190074831947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 31 (v := 154667015352907486135371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 99 (v := 155847606973624897438795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 80 (v := 157028198594342308742219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 127 (v := 158208790215059720045643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 184 (v := 159389381835777131349067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 73 (v := 160569973456494542652491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 164 (v := 162931156697929365259339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 49 (v := 188904172353712413934667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 131 (v := 190084763974429825238091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 167 (v := 193626538836582059148363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 31 (v := 194807130457299470451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 12 (v := 226683104216669575644235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 170 (v := 227863695837386986947659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 84 (v := 231405470699539220857931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 175 (v := 232586062320256632161355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 110 (v := 236127837182408866071627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 4 (v := 264462036079626737353803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 11 (v := 265642627700344148657227) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (352, [(0, 8), (3, 9), (4, 12), (5, 11), (6, 7), (10, 11), (11, 12)]), (368, [(0, 8), (3, 9), (4, 12), (5, 11), (6, 7), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3664, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9513038926605386827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9513038926605386827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9513038926605386827 keys moves eq walked)
end CedarLeaf2x13
namespace CedarLeaf2x14
def keys : List Nat := [9801269302757098571, 1190392890020168401995, 2370984510737579705419, 4732167752172402312267, 7093350993607224919115, 9454534235042047525963, 11815717476476870132811, 18899267200781337953355, 20079858821498749256779, 21260450442216160560203, 23621633683650983167051, 37788733132259918808139, 38969324752977330111563, 42511099615129564021835, 75567664995217080517707, 76748256615934491821131, 80290031478086725731403, 85012397960956370945099, 94457130926695661372491, 99179497409565306586187, 113346596858174242227275, 114527188478891653530699, 118068963341043887440971, 151125528721131403936843, 153486711962566226543691, 155847895204001049150539, 158209078445435871757387, 160570261686870694364235, 162931444928305516971083, 188904460584088565646411, 193626827066958210860107, 226683392447045727355979, 231405758929915372569675, 236128125412785017783371, 264462324310002889065547, 269184690792872534279243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 128 (v := 9801269302757098571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 104 (v := 1190392890020168401995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 83 (v := 2370984510737579705419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 181 (v := 4732167752172402312267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 13 (v := 7093350993607224919115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 98 (v := 9454534235042047525963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 5 (v := 11815717476476870132811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 182 (v := 18899267200781337953355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 1 (v := 20079858821498749256779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 33 (v := 21260450442216160560203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 47 (v := 23621633683650983167051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 91 (v := 37788733132259918808139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 69 (v := 38969324752977330111563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 90 (v := 42511099615129564021835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 134 (v := 75567664995217080517707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 166 (v := 76748256615934491821131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 155 (v := 80290031478086725731403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 188 (v := 85012397960956370945099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 189 (v := 94457130926695661372491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 50 (v := 99179497409565306586187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 35 (v := 113346596858174242227275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 133 (v := 114527188478891653530699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 155 (v := 118068963341043887440971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 36 (v := 151125528721131403936843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 2 (v := 153486711962566226543691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 120 (v := 155847895204001049150539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 149 (v := 158209078445435871757387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 95 (v := 160570261686870694364235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 185 (v := 162931444928305516971083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 72 (v := 188904460584088565646411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 185 (v := 193626827066958210860107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 35 (v := 226683392447045727355979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 104 (v := 231405758929915372569675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 118 (v := 236128125412785017783371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 13 (v := 264462324310002889065547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 166 (v := 269184690792872534279243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(0, 8), (3, 9), (4, 12), (5, 11), (6, 7), (9, 11), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (592, [(11, 12)]), (1104, [(11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1616, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9801269302757098571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9801269302757098571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9801269302757098571 keys moves eq walked)
end CedarLeaf2x14
