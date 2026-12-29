import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch074
import Batch075
import Batch083
import Batch088
import Batch092
import Batch097
import Batch103
import Batch106
import Batch109
import Batch115
import Batch167
import Batch175
import Batch180
import Batch185
import Batch197
import Batch203
import Batch234
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch256
import Batch258
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch267
import Batch271
import Batch273
import Batch274
import Batch276
import Batch279
import Batch280
import Batch285
import Batch306
import Batch312
import Group00
import Group01
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group10
import Group11
import Group13
import Group14
import Group17
import Group19
import Group20
import Group21
import Group23
import Group25
import Group30
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x31
def keys : List Nat := [15299592430039794763, 605595402788745446475, 1195891213147451098187, 3557074454582273705035, 4737666075299685008459, 5918257696017096311883, 8279440937451918918731, 9460032558169330222155, 10050328368528035873867, 10640624178886741525579, 13001807420321564132427, 14182399041038975435851, 15362990661756386739275, 17724173903191209346123, 18904765523908620649547, 19495061334267326301259, 23627132006778265863243, 28349498489647911076939, 38974823076104612807755, 43697189558974258021451, 75573163318344363213899, 80295529801214008427595, 94462629249822944068683, 99184995732692589282379, 152311618664976097936459, 157033985147845743150155, 226688890770173010052171, 231411257253042655265867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 39 (v := 15299592430039794763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 89 (v := 605595402788745446475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 46 (v := 1195891213147451098187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 16 (v := 3557074454582273705035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 75 (v := 4737666075299685008459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 42 (v := 5918257696017096311883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 57 (v := 8279440937451918918731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 95 (v := 9460032558169330222155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 32 (v := 10050328368528035873867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 47 (v := 10640624178886741525579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 28 (v := 13001807420321564132427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 56 (v := 14182399041038975435851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 79 (v := 15362990661756386739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 28 (v := 17724173903191209346123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 66 (v := 18904765523908620649547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 89 (v := 19495061334267326301259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 18 (v := 23627132006778265863243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 12 (v := 28349498489647911076939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 46 (v := 38974823076104612807755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 74 (v := 43697189558974258021451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 71 (v := 75573163318344363213899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 14 (v := 80295529801214008427595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 58 (v := 94462629249822944068683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 1 (v := 99184995732692589282379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 86 (v := 152311618664976097936459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 30 (v := 157033985147845743150155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 27 (v := 226688890770173010052171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 85 (v := 231411257253042655265867) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(1, 2), (4, 5), (8, 9), (10, 11)]), (40, [(1, 2), (4, 5), (8, 9), (10, 11)]), (56, [(11, 12)]), (96, [(1, 2), (4, 5), (8, 9), (10, 11)]), (152, [(11, 12)]), (160, [(1, 2), (4, 5), (8, 9), (10, 11)]), (168, [(1, 2), (4, 5), (8, 9), (10, 11)]), (184, [(11, 12)]), (224, [(1, 2), (4, 5), (8, 9), (10, 11)]), (288, [(1, 2), (4, 5), (8, 9), (10, 11)]), (296, [(1, 2), (4, 5), (8, 9), (10, 11)]), (352, [(1, 2), (4, 5), (8, 9), (10, 11)]), (392, [(0, 7), (1, 11), (2, 12), (3, 11), (4, 12), (5, 10), (6, 8), (7, 11), (8, 11), (9, 12)]), (416, [(1, 2), (4, 5), (8, 9), (10, 11)]), (424, [(1, 2), (4, 5), (8, 9), (10, 11)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(1, 2), (4, 5), (8, 9), (10, 11)]), (512, [(1, 2), (4, 5), (8, 9), (10, 11)]), (520, [(1, 2), (4, 5), (8, 9), (10, 11)]), (536, [(11, 12)]), (576, [(1, 2), (4, 5), (8, 9), (10, 11)]), (640, [(1, 2), (4, 5), (8, 9), (10, 11)]), (648, [(1, 2), (4, 5), (8, 9), (10, 11)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (704, [(1, 2), (4, 5), (8, 9), (10, 11)]), (720, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (1056, [(1, 2), (4, 5), (8, 9), (10, 11)]), (1120, [(1, 2), (4, 5), (8, 9), (10, 11)]), (1312, [(1, 2), (4, 5), (8, 9), (10, 11)]), (1376, [(1, 2), (4, 5), (8, 9), (10, 11)]), (2048, [(1, 2), (4, 5), (8, 9), (10, 11)]), (2112, [(1, 2), (4, 5), (8, 9), (10, 11)]), (2560, [(1, 2), (4, 5), (8, 9), (10, 11)]), (2576, [(0, 9), (1, 8), (2, 12), (3, 5), (4, 12), (5, 10), (6, 11), (7, 12), (8, 9)]), (2624, [(1, 2), (4, 5), (8, 9), (10, 11)]), (2640, [(0, 9), (1, 8), (2, 12), (3, 5), (4, 12), (5, 10), (6, 11), (7, 12), (8, 9)])]
theorem walked : RowMask.check 15299592430039794763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15299592430039794763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15299592430039794763 keys moves eq walked)
end EmberLeaf2x31
namespace EmberLeaf2x32
def keys : List Nat := [16164283558494929995, 18905630215037075784779, 37795096146515656639563, 75574028009472818349131, 94463493940951399203915, 151131891735387141768267, 188910823598344303477835, 226689755461301465187403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 72 (v := 16164283558494929995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 176 (v := 18905630215037075784779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 1 (v := 37795096146515656639563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 10 (v := 75574028009472818349131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 131 (v := 94463493940951399203915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 156 (v := 151131891735387141768267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 152 (v := 188910823598344303477835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 94 (v := 226689755461301465187403) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 16164283558494929995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16164283558494929995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16164283558494929995 keys moves eq walked)
end EmberLeaf2x32
namespace EmberLeaf2x33
def keys : List Nat := [17317205063101776971, 2378500446497924383819, 18906783136541682631755, 21267966377976505238603, 37796249068020263486539, 75575180930977425196107, 77936364172412247802955, 94464646862456006050891, 151133044656891748615243, 188911976519848910324811, 226690908382806072034379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 101 (v := 17317205063101776971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 137 (v := 2378500446497924383819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 183 (v := 18906783136541682631755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 163 (v := 21267966377976505238603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 25 (v := 37796249068020263486539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 31 (v := 75575180930977425196107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 168 (v := 77936364172412247802955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 134 (v := 94464646862456006050891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 174 (v := 151133044656891748615243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 168 (v := 188911976519848910324811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 109 (v := 226690908382806072034379) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (160, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1312, [(0, 8), (1, 9), (2, 12), (3, 4), (4, 9), (5, 11), (6, 10), (7, 11), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 17317205063101776971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17317205063101776971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17317205063101776971 keys moves eq walked)
end EmberLeaf2x33
namespace EmberLeaf2x34
def keys : List Nat := [18470126567708623947, 75576333852482032043083, 151134197578396355462219, 226692061304310678881355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 150 (v := 18470126567708623947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 77 (v := 75576333852482032043083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 29 (v := 151134197578396355462219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 154 (v := 226692061304310678881355) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18470126567708623947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18470126567708623947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18470126567708623947 keys moves eq walked)
end EmberLeaf2x34
namespace EmberLeaf2x35
def keys : List Nat := [18758356943860335691, 609054167302565987403, 1199349977661271639115, 2379941598378682942539, 3560533219096094245963, 4741124839813505549387, 5921716460530916852811, 7102308081248328156235, 8282899701965739459659, 9463491322683150763083, 10644082943400562066507, 11824674564117973369931, 13005266184835384673355, 14185857805552795976779, 15366449426270207280203, 16547041046987618583627, 17727632667705029887051, 18908224288422441190475, 21269407529857263797323, 23630590771292086404171, 25991774012726909011019, 28352957254161731617867, 30714140495596554224715, 33075323737031376831563, 35436506978466199438411, 75576622082858183754827, 77937805324293006361675, 80298988565727828968523, 82660171807162651575371, 94466088014336764609611, 99188454497206409823307, 151134485808772507173963, 152315077429489918477387, 153495669050207329780811, 154676260670924741084235, 155856852291642152387659, 157037443912359563691083, 158218035533076974994507, 159398627153794386297931, 160579218774511797601355, 161759810395229208904779, 162940402015946620208203, 164120993636664031511627, 165301585257381442815051, 166482176878098854118475, 167662768498816265421899, 168843360119533676725323, 170023951740251088028747, 172385134981685910635595, 174746318223120733242443, 177107501464555555849291, 179468684705990378456139, 181829867947425201062987, 184191051188860023669835, 186552234430294846276683, 226692349534686830593099, 231414716017556475806795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 174 (v := 18758356943860335691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 118 (v := 609054167302565987403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 81 (v := 1199349977661271639115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 155 (v := 2379941598378682942539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 169 (v := 3560533219096094245963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 45 (v := 4741124839813505549387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 147 (v := 5921716460530916852811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 166 (v := 7102308081248328156235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 183 (v := 8282899701965739459659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 183 (v := 9463491322683150763083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 25 (v := 10644082943400562066507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 175 (v := 11824674564117973369931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 102 (v := 13005266184835384673355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 37 (v := 14185857805552795976779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 74 (v := 15366449426270207280203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 34 (v := 16547041046987618583627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 68 (v := 17727632667705029887051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 2 (v := 18908224288422441190475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 172 (v := 21269407529857263797323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 147 (v := 23630590771292086404171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 183 (v := 25991774012726909011019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 52 (v := 28352957254161731617867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 70 (v := 30714140495596554224715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 125 (v := 33075323737031376831563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 25 (v := 35436506978466199438411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 99 (v := 75576622082858183754827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 174 (v := 77937805324293006361675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 165 (v := 80298988565727828968523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 141 (v := 82660171807162651575371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 140 (v := 94466088014336764609611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 114 (v := 99188454497206409823307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 53 (v := 151134485808772507173963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 12 (v := 152315077429489918477387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 104 (v := 153495669050207329780811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 65 (v := 154676260670924741084235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 84 (v := 155856852291642152387659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 123 (v := 157037443912359563691083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 9 (v := 158218035533076974994507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 20 (v := 159398627153794386297931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 77 (v := 160579218774511797601355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 173 (v := 161759810395229208904779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 48 (v := 162940402015946620208203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 17 (v := 164120993636664031511627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 74 (v := 165301585257381442815051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 39 (v := 166482176878098854118475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 148 (v := 167662768498816265421899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 24 (v := 168843360119533676725323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 60 (v := 170023951740251088028747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 36 (v := 172385134981685910635595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 42 (v := 174746318223120733242443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 145 (v := 177107501464555555849291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 165 (v := 179468684705990378456139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 8 (v := 181829867947425201062987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 27 (v := 184191051188860023669835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 139 (v := 186552234430294846276683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 176 (v := 226692349534686830593099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 34 (v := 231414716017556475806795) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (1312, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 11), (6, 12), (7, 8), (9, 11), (10, 11)]), (1376, [(0, 9), (1, 10), (2, 8), (3, 5), (4, 8), (5, 11), (6, 12), (7, 8), (9, 11), (10, 11)]), (3104, [(0, 9), (1, 10), (2, 11), (3, 5), (4, 11), (5, 8), (6, 12), (7, 8), (9, 11), (10, 11)]), (3168, [(0, 9), (1, 10), (2, 11), (3, 5), (4, 11), (5, 8), (6, 12), (7, 8), (9, 11), (10, 11)]), (3328, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 12), (7, 8), (8, 11), (11, 12)]), (3360, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)]), (3392, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 12), (7, 8), (8, 11), (11, 12)]), (3424, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 18758356943860335691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18758356943860335691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18758356943860335691 keys moves eq walked)
end EmberLeaf2x35
