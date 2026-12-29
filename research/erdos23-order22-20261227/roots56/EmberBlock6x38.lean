import Batch008
import Batch012
import Batch016
import Batch023
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch060
import Batch065
import Batch069
import Batch075
import Batch076
import Batch078
import Batch080
import Batch089
import Batch091
import Batch098
import Batch116
import Batch119
import Batch120
import Batch124
import Batch126
import Batch130
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch149
import Batch150
import Batch151
import Batch154
import Batch157
import Batch168
import Batch173
import Batch181
import Batch184
import Batch198
import Batch200
import Batch203
import Batch204
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch273
import Batch308
import Batch309
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x35
def keys : List Nat := [24235277116376548427, 2385418518551199155275, 4746601759986021762123, 18913701208594957403211, 23636067691464602616907, 37803167140073538257995, 40164350381508360864843, 42525533622943183471691, 56692633071552119112779, 61414999554421764326475, 75582099003030699967563, 80304465485900345181259, 94471564934509280822347, 99193931417378926036043, 151139962728945023386699, 155862329211814668600395, 170029428660423604241483, 174751795143293249455179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 20 (v := 24235277116376548427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 115 (v := 2385418518551199155275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 23 (v := 4746601759986021762123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 190 (v := 18913701208594957403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 44 (v := 23636067691464602616907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 61 (v := 37803167140073538257995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 65 (v := 40164350381508360864843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 43 (v := 42525533622943183471691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 165 (v := 56692633071552119112779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 22 (v := 61414999554421764326475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 119 (v := 75582099003030699967563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 128 (v := 80304465485900345181259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 58 (v := 94471564934509280822347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 168 (v := 99193931417378926036043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 79 (v := 151139962728945023386699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 175 (v := 155862329211814668600395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 46 (v := 170029428660423604241483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 102 (v := 174751795143293249455179) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (608, [(11, 12)]), (3072, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)]), (3136, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)]), (3328, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)]), (3392, [(0, 10), (1, 5), (2, 7), (3, 9), (4, 9), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10)])]
theorem walked : RowMask.check 24235277116376548427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24235277116376548427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24235277116376548427 keys moves eq walked)
end EmberLeaf6x35
namespace EmberLeaf6x36
def keys : List Nat := [24523507492528260171, 614819317851233911883, 1205115128209939563595, 2385706748927350867019, 3566298369644762170443, 4746889990362173473867, 5927481611079584777291, 7108073231796996080715, 8288664852514407384139, 18913989438971109114955, 19504285249329814766667, 20094581059688520418379, 23636355921840754328651, 24816947542558165632075, 37803455370449689969739, 38984046991167101273163, 42525821853319335183435, 43706413474036746486859, 56692921301928270824523, 57873512922645682127947, 61415287784797916038219, 62595879405515327341643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 25 (v := 24523507492528260171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 162 (v := 614819317851233911883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 172 (v := 1205115128209939563595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 120 (v := 2385706748927350867019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 39 (v := 3566298369644762170443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 27 (v := 4746889990362173473867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 10 (v := 5927481611079584777291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 74 (v := 7108073231796996080715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 29 (v := 8288664852514407384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 3 (v := 18913989438971109114955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 138 (v := 19504285249329814766667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 110 (v := 20094581059688520418379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 47 (v := 23636355921840754328651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 71 (v := 24816947542558165632075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 65 (v := 37803455370449689969739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 172 (v := 38984046991167101273163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 46 (v := 42525821853319335183435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 91 (v := 43706413474036746486859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 167 (v := 56692921301928270824523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 90 (v := 57873512922645682127947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 23 (v := 61415287784797916038219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 182 (v := 62595879405515327341643) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (280, [(11, 12)]), (520, [(0, 3), (1, 10), (2, 11), (4, 12), (5, 6), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (536, [(11, 12)]), (544, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (560, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (568, [(11, 12)]), (608, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (624, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (776, [(0, 3), (1, 10), (2, 11), (4, 12), (5, 6), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (792, [(11, 12)]), (1024, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1040, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1088, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1104, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1280, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1296, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1344, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (1360, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (2048, [(10, 11)]), (2064, [(10, 11)]), (2112, [(10, 11)]), (2128, [(10, 11)]), (2304, [(10, 11)]), (2320, [(10, 11)]), (2368, [(10, 11)]), (2384, [(10, 11)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3088, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3152, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3344, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)]), (3392, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3408, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 24523507492528260171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24523507492528260171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24523507492528260171 keys moves eq walked)
end EmberLeaf6x36
namespace EmberLeaf6x37
def keys : List Nat := [27694041630197089355, 18917159973108777944139, 37806625904587358798923, 56696091836065939653707, 75585557767544520508491, 94475023699023101363275, 151143421493458843927627, 226701285219373167346763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 72 (v := 27694041630197089355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 48 (v := 18917159973108777944139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 95 (v := 37806625904587358798923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 0 (v := 56696091836065939653707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 159 (v := 75585557767544520508491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 89 (v := 94475023699023101363275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 123 (v := 151143421493458843927627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 20 (v := 226701285219373167346763) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27694041630197089355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27694041630197089355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27694041630197089355 keys moves eq walked)
end EmberLeaf6x37
namespace EmberLeaf6x38
def keys : List Nat := [27982272006348801099, 618278082365054452811, 1208573892723760104523, 2389165513441171407947, 3569757134158582711371, 4750348754875994014795, 5930940375593405318219, 7111531996310816621643, 8292123617028227925067, 9472715237745639228491, 11833898479180461835339, 14195081720615284442187, 16556264962050107049035, 18917448203484929655883, 19507744013843635307595, 20098039824202340959307, 23639814686354574869579, 24820406307071986173003, 28362181169224220083275, 37806914134963510510667, 38397209945322216162379, 38987505755680921814091, 40168097376398333117515, 41348688997115744420939, 42529280617833155724363, 43709872238550567027787, 44890463859267978331211, 46071055479985389634635, 47251647100702800938059, 49612830342137623544907, 56696380066442091365451, 57286675876800797017163, 57876971687159502668875, 61418746549311736579147, 62599338170029147882571, 66141113032181381792843, 75585845997920672220235, 76766437618638083523659, 80308212480790317433931, 81488804101507728737355, 94475311929399253075019, 95655903550116664378443, 99197678412268898288715, 100378270032986309592139, 151143709723834995639371, 152324301344552406942795, 153504892965269818246219, 154685484585987229549643, 155866076206704640853067, 157046667827422052156491, 158227259448139463459915, 159407851068856874763339, 160588442689574286066763, 162949625931009108673611, 165310809172443931280459, 167671992413878753887307, 226701573449749319058507, 227882165070466730361931, 231423939932618964272203, 232604531553336375575627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 78 (v := 27982272006348801099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 168 (v := 618278082365054452811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 184 (v := 1208573892723760104523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 139 (v := 2389165513441171407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 46 (v := 3569757134158582711371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 53 (v := 4750348754875994014795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 17 (v := 5930940375593405318219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 88 (v := 7111531996310816621643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 32 (v := 8292123617028227925067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 12 (v := 9472715237745639228491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 97 (v := 11833898479180461835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 125 (v := 14195081720615284442187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 84 (v := 16556264962050107049035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 54 (v := 18917448203484929655883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 143 (v := 19507744013843635307595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 119 (v := 20098039824202340959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 66 (v := 23639814686354574869579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 77 (v := 24820406307071986173003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 29 (v := 28362181169224220083275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 100 (v := 37806914134963510510667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 114 (v := 38397209945322216162379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 179 (v := 38987505755680921814091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 79 (v := 40168097376398333117515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 0 (v := 41348688997115744420939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 61 (v := 42529280617833155724363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 96 (v := 43709872238550567027787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 115 (v := 44890463859267978331211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 96 (v := 46071055479985389634635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 131 (v := 47251647100702800938059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 163 (v := 49612830342137623544907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 4 (v := 56696380066442091365451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 190 (v := 57286675876800797017163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 96 (v := 57876971687159502668875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 37 (v := 61418746549311736579147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 187 (v := 62599338170029147882571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 118 (v := 66141113032181381792843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 163 (v := 75585845997920672220235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 124 (v := 76766437618638083523659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 151 (v := 80308212480790317433931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 88 (v := 81488804101507728737355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 92 (v := 94475311929399253075019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 100 (v := 95655903550116664378443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 185 (v := 99197678412268898288715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 179 (v := 100378270032986309592139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 128 (v := 151143709723834995639371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 57 (v := 152324301344552406942795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 163 (v := 153504892965269818246219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 87 (v := 154685484585987229549643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 181 (v := 155866076206704640853067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 150 (v := 157046667827422052156491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 44 (v := 158227259448139463459915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 31 (v := 159407851068856874763339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 24 (v := 160588442689574286066763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 81 (v := 162949625931009108673611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 112 (v := 165310809172443931280459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 158 (v := 167671992413878753887307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 24 (v := 226701573449749319058507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 15 (v := 227882165070466730361931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 108 (v := 231423939932618964272203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 8 (v := 232604531553336375575627) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (168, [(11, 12)]), (280, [(11, 12)]), (392, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (792, [(11, 12)]), (904, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 27982272006348801099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27982272006348801099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27982272006348801099 keys moves eq walked)
end EmberLeaf6x38
