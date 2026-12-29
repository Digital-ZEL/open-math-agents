import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch045
import Batch050
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch070
import Batch074
import Batch080
import Batch088
import Batch091
import Batch097
import Batch100
import Batch106
import Batch108
import Batch114
import Batch115
import Batch138
import Batch167
import Batch171
import Batch173
import Batch175
import Batch177
import Batch180
import Batch184
import Batch186
import Batch188
import Batch191
import Batch192
import Batch214
import Batch222
import Batch234
import Batch235
import Batch241
import Batch243
import Batch248
import Batch250
import Batch256
import Batch258
import Batch262
import Batch263
import Batch267
import Batch270
import Batch276
import Batch278
import Batch285
import Batch306
import Batch308
import Batch309
import Batch312
import Batch314
import Batch315
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x25
def keys : List Nat := [16150070169535185995, 9460883035908825613387, 37795081933126696895563, 47239814898865987322955, 75574013796083858605131, 85018746761823149032523, 113352945659041020314699, 122797678624780310742091, 151131877521998182024267, 188910809384955343733835, 226689741247912505443403, 264468673110869667152971]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 65 (v := 16150070169535185995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 149 (v := 9460883035908825613387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 186 (v := 37795081933126696895563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 136 (v := 47239814898865987322955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 5 (v := 75574013796083858605131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 91 (v := 85018746761823149032523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 42 (v := 113352945659041020314699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 23 (v := 122797678624780310742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 149 (v := 151131877521998182024267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 145 (v := 188910809384955343733835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 89 (v := 226689741247912505443403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 176 (v := 264468673110869667152971) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 16150070169535185995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16150070169535185995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16150070169535185995 keys moves eq walked)
end EmberLeaf4x25
namespace EmberLeaf4x26
def keys : List Nat := [16726530921838609483, 1197318151639249912907, 2377909772356661216331, 9461459496661129036875, 10642051117378540340299, 11822642738095951643723, 37795658393879000319051, 47240391359618290746443, 75574590256836162028619, 76755181877553573332043, 77935773498270984635467, 85019323222575452456011, 86199914843292863759435, 87380506464010275062859, 113353522119793323738187, 122798255085532614165579, 151132453982750485447755, 153493637224185308054603, 188911385845707647157323, 226690317708664808866891, 229051500950099631473739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 81 (v := 16726530921838609483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 53 (v := 1197318151639249912907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 117 (v := 2377909772356661216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 156 (v := 9461459496661129036875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 5 (v := 10642051117378540340299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 153 (v := 11822642738095951643723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 8 (v := 37795658393879000319051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 143 (v := 47240391359618290746443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 17 (v := 75574590256836162028619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 67 (v := 76755181877553573332043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 162 (v := 77935773498270984635467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 97 (v := 85019323222575452456011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 35 (v := 86199914843292863759435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 18 (v := 87380506464010275062859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 50 (v := 113353522119793323738187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 28 (v := 122798255085532614165579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 162 (v := 151132453982750485447755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 86 (v := 153493637224185308054603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 158 (v := 188911385845707647157323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 99 (v := 226690317708664808866891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 148 (v := 229051500950099631473739) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (240, [(11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1120, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1136, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1264, [(11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 16726530921838609483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16726530921838609483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16726530921838609483 keys moves eq walked)
end EmberLeaf4x26
namespace EmberLeaf4x27
def keys : List Nat := [17879452426445456459, 1198471073143856759883, 75575743178340768875595, 76756334799058180179019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 106 (v := 17879452426445456459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 61 (v := 1198471073143856759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 34 (v := 75575743178340768875595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 72 (v := 76756334799058180179019) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (128, [(0, 11), (1, 6), (2, 8), (3, 7)]), (144, [(0, 11), (1, 6), (2, 8), (3, 7)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (224, [(4, 5)]), (240, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (512, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (640, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1152, [(0, 11), (1, 6), (2, 8), (3, 7)]), (1168, [(0, 11), (1, 6), (2, 8), (3, 7)]), (1184, [(4, 5)]), (1200, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1248, [(4, 5)]), (1536, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1664, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 17879452426445456459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17879452426445456459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17879452426445456459 keys moves eq walked)
end EmberLeaf4x27
namespace EmberLeaf4x28
def keys : List Nat := [18455913178748879947, 75576319639093072299083, 151134183365007395718219, 226692047090921719137355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 129 (v := 18455913178748879947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 56 (v := 75576319639093072299083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 8 (v := 151134183365007395718219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 133 (v := 226692047090921719137355) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18455913178748879947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18455913178748879947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18455913178748879947 keys moves eq walked)
end EmberLeaf4x28
namespace EmberLeaf4x29
def keys : List Nat := [18744143554900591691, 609039953913606243403, 1199335764272311895115, 3560519005707134501963, 4741110626424545805387, 5921702247141957108811, 8282885488576779715659, 9463477109294191019083, 10644068730011602322507, 13005251971446424929355, 14185843592163836232779, 15366435212881247536203, 17727618454316070143051, 18908210075033481446475, 20088801695750892749899, 23630576557903126660171, 24811168178620537963595, 28352943040772771873867, 29533534661490183177291, 33075309523642417087563, 34255901144359828390987, 75576607869469224010827, 76166903679827929662539, 76757199490186635314251, 79118382731621457921099, 80298974352338869224523, 81479565973056280527947, 83840749214491103134795, 85021340835208514438219, 86201932455925925741643, 88563115697360748348491, 151134471595383547429963, 152315063216100958733387, 155856838078253192643659, 157037429698970603947083, 160579204561122837857355, 161759796181840249160779, 165301571043992483071051, 166482162664709894374475, 170023937526862128284747, 171204529147579539588171, 179468670492601418712139, 180649262113318830015563, 226692335321297870849099, 227872926942015282152523, 231414701804167516062795, 232595293424884927366219, 236137068287037161276491, 237317659907754572579915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 166 (v := 18744143554900591691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 111 (v := 609039953913606243403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 73 (v := 1199335764272311895115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 163 (v := 3560519005707134501963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 39 (v := 4741110626424545805387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 142 (v := 5921702247141957108811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 178 (v := 8282885488576779715659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 176 (v := 9463477109294191019083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 20 (v := 10644068730011602322507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 97 (v := 13005251971446424929355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 33 (v := 14185843592163836232779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 71 (v := 15366435212881247536203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 64 (v := 17727618454316070143051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 188 (v := 18908210075033481446475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 67 (v := 20088801695750892749899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 143 (v := 23630576557903126660171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 46 (v := 24811168178620537963595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 45 (v := 28352943040772771873867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 171 (v := 29533534661490183177291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 121 (v := 33075309523642417087563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 1 (v := 34255901144359828390987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 92 (v := 75576607869469224010827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 72 (v := 76166903679827929662539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 78 (v := 76757199490186635314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 37 (v := 79118382731621457921099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 160 (v := 80298974352338869224523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 60 (v := 81479565973056280527947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 86 (v := 83840749214491103134795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 114 (v := 85021340835208514438219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 42 (v := 86201932455925925741643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 113 (v := 88563115697360748348491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 45 (v := 151134471595383547429963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 4 (v := 152315063216100958733387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 78 (v := 155856838078253192643659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 118 (v := 157037429698970603947083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 70 (v := 160579204561122837857355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 168 (v := 161759796181840249160779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 70 (v := 165301571043992483071051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 36 (v := 166482162664709894374475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 54 (v := 170023937526862128284747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 21 (v := 171204529147579539588171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 158 (v := 179468670492601418712139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 64 (v := 180649262113318830015563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 169 (v := 226692335321297870849099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 190 (v := 227872926942015282152523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 29 (v := 231414701804167516062795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 189 (v := 232595293424884927366219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 175 (v := 236137068287037161276491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 105 (v := 237317659907754572579915) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (136, [(11, 12)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (288, [(4, 5)]), (304, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (352, [(4, 5)]), (368, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (416, [(4, 5)]), (432, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (480, [(4, 5)]), (496, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5)]), (2096, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2144, [(4, 5)]), (2160, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2208, [(4, 5)]), (2224, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2272, [(4, 5)]), (2288, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2336, [(4, 5)]), (2352, [(0, 8), (1, 9), (2, 12), (4, 9), (5, 10), (6, 11), (7, 9), (8, 10), (9, 10), (10, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2464, [(4, 5)]), (2480, [(0, 8), (1, 9), (2, 12), (4, 9), (5, 10), (6, 11), (7, 9), (8, 10), (9, 10), (10, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2512, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(4, 5)]), (3104, [(4, 5)]), (3120, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (3168, [(4, 5)]), (3184, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (3232, [(4, 5)]), (3248, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3296, [(4, 5)])]
theorem walked : RowMask.check 18744143554900591691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18744143554900591691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18744143554900591691 keys moves eq walked)
end EmberLeaf4x29
