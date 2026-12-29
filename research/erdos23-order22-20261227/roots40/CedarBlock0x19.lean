import Batch004
import Batch005
import Batch006
import Batch015
import Batch016
import Batch021
import Batch022
import Batch027
import Batch031
import Batch032
import Batch042
import Batch049
import Batch050
import Batch055
import Batch059
import Batch113
import Batch114
import Batch120
import Batch128
import Batch129
import Batch137
import Batch138
import Batch141
import Batch213
import Batch214
import Batch216
import Batch218
import Batch219
import Batch221
import Batch222
import Batch223
import Batch232
import Batch233
import Batch234
import Batch243
import Batch247
import Batch248
import Batch251
import Batch255
import Batch259
import Batch284
import Batch285
import Batch291
import Batch294
import Batch323
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x14
def keys : List Nat := [9233665942289843275, 37788165528899451552843, 113346029254813774971979, 151124961117770936681547, 188903892980728098391115, 264461756706642421810251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 79 (v := 9233665942289843275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 44 (v := 37788165528899451552843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 9 (v := 113346029254813774971979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 181 (v := 151124961117770936681547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 26 (v := 188903892980728098391115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 184 (v := 264461756706642421810251) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(1024, [(9, 10)]), (3072, [(9, 10)])]
theorem walked : RowMask.check 9233665942289843275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9233665942289843275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9233665942289843275 keys moves eq walked)
end CedarLeaf0x14
namespace CedarLeaf0x15
def keys : List Nat := [9810126694593266763, 1190401747412004570187, 2370993368129415873611, 4732176609564238480459, 7093359850999061087307, 9454543092433883694155, 11815726333868706301003, 37788741989651754976331, 38969333610369166279755, 42511108472521400190027, 47233474955391045403723, 113346605715566078395467, 114527197336283489698891, 118068972198435723609163, 122791338681305368822859, 151125537578523240105035, 153486720819958062711883, 155847904061392885318731, 158209087302827707925579, 160570270544262530532427, 162931453785697353139275, 188904469441480401814603, 193626835924350047028299, 198349202407219692241995, 264462333167394725233739, 273907066133134015661131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 139 (v := 9810126694593266763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 112 (v := 1190401747412004570187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 94 (v := 2370993368129415873611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 190 (v := 4732176609564238480459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 18 (v := 7093359850999061087307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 107 (v := 9454543092433883694155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 11 (v := 11815726333868706301003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 100 (v := 37788741989651754976331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 70 (v := 38969333610369166279755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 98 (v := 42511108472521400190027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 139 (v := 47233474955391045403723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 44 (v := 113346605715566078395467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 134 (v := 114527197336283489698891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 163 (v := 118068972198435723609163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 132 (v := 122791338681305368822859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 46 (v := 151125537578523240105035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 12 (v := 153486720819958062711883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 129 (v := 155847904061392885318731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 154 (v := 158209087302827707925579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 104 (v := 160570270544262530532427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 191 (v := 162931453785697353139275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 80 (v := 188904469441480401814603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 1 (v := 193626835924350047028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 120 (v := 198349202407219692241995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 21 (v := 264462333167394725233739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 157 (v := 273907066133134015661131) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (656, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(11, 12)]), (1216, [(9, 10)]), (1680, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3648, [(0, 6), (5, 12)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9810126694593266763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9810126694593266763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9810126694593266763 keys moves eq walked)
end CedarLeaf0x15
namespace CedarLeaf0x16
def keys : List Nat := [10386587446896690251, 2371569828881719297099, 4732753070316541903947, 9455119553186187117643, 37789318450404058399819, 42511684933273703613515, 47234051416143348827211, 113347182176318381818955, 118069548659188027032651, 122791915142057672246347, 151126114039275543528523, 155848480522145188742219, 160570847005014833955915, 188905045902232705238091, 193627412385102350451787, 198349778867971995665483, 264462909628147028657227, 269185276111016673870923, 273907642593886319084619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 173 (v := 10386587446896690251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 126 (v := 2371569828881719297099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 26 (v := 4732753070316541903947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 131 (v := 9455119553186187117643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 131 (v := 37789318450404058399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 123 (v := 42511684933273703613515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 157 (v := 47234051416143348827211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 65 (v := 113347182176318381818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 176 (v := 118069548659188027032651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 138 (v := 122791915142057672246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 79 (v := 151126114039275543528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 157 (v := 155848480522145188742219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 127 (v := 160570847005014833955915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 110 (v := 188905045902232705238091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 26 (v := 193627412385102350451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 138 (v := 198349778867971995665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 42 (v := 264462909628147028657227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 185 (v := 269185276111016673870923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 163 (v := 273907642593886319084619) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10386587446896690251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10386587446896690251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10386587446896690251 keys moves eq walked)
end CedarLeaf0x16
namespace CedarLeaf0x17
def keys : List Nat := [10963048199200113739, 1191554668916611417163, 2372146289634022720587, 3552737910351434024011, 4733329531068845327435, 7094512772503667934283, 9455696013938490541131, 10636287634655901844555, 11816879255373313147979, 37789894911156361823307, 38970486531873773126731, 42512261394026007037003, 47234627876895652250699, 48415219497613063554123, 113347758637070685242443, 114528350257788096545867, 118070125119940330456139, 122792491602809975669835, 123973083223527386973259, 151126690500027846952011, 155849056982897492165707, 160571423465767137379403, 188905622362985008661579, 193627988845854653875275, 198350355328724299088971, 264463486088899332080715, 269185852571768977294411, 273908219054638622508107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 23 (v := 10963048199200113739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 152 (v := 1191554668916611417163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 164 (v := 2372146289634022720587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 110 (v := 3552737910351434024011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 62 (v := 4733329531068845327435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 50 (v := 7094512772503667934283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 169 (v := 9455696013938490541131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 148 (v := 10636287634655901844555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 45 (v := 11816879255373313147979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 167 (v := 37789894911156361823307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 84 (v := 38970486531873773126731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 154 (v := 42512261394026007037003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 184 (v := 47234627876895652250699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 87 (v := 48415219497613063554123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 86 (v := 113347758637070685242443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 137 (v := 114528350257788096545867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 0 (v := 118070125119940330456139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 146 (v := 122792491602809975669835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 47 (v := 123973083223527386973259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 119 (v := 151126690500027846952011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 0 (v := 155849056982897492165707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 163 (v := 160571423465767137379403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 141 (v := 188905622362985008661579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 52 (v := 193627988845854653875275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 161 (v := 198350355328724299088971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 56 (v := 264463486088899332080715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 2 (v := 269185852571768977294411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 168 (v := 273908219054638622508107) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10963048199200113739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10963048199200113739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10963048199200113739 keys moves eq walked)
end CedarLeaf0x17
namespace CedarLeaf0x18
def keys : List Nat := [13845351960717231179, 9458578317700007658571, 37792777214917878940747, 47237510180657169368139, 113350640940832202359883, 122795373906571492787275, 151129572803789364069451, 188908504666746525779019, 264466368392660849198155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 156 (v := 13845351960717231179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 86 (v := 9458578317700007658571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 93 (v := 37792777214917878940747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 74 (v := 47237510180657169368139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 177 (v := 113350640940832202359883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 181 (v := 122795373906571492787275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 51 (v := 151129572803789364069451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 59 (v := 188908504666746525779019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 135 (v := 264466368392660849198155) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1024, [(9, 10)]), (1152, [(9, 10)]), (3072, [(9, 10)])]
theorem walked : RowMask.check 13845351960717231179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13845351960717231179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13845351960717231179 keys moves eq walked)
end CedarLeaf0x18
namespace CedarLeaf0x19
def keys : List Nat := [14421812713020654667, 1195013433430431958091, 2375605054147843261515, 4736788295582665868363, 7097971537017488475211, 9459154778452311082059, 10639746399169722385483, 11820338019887133688907, 37793353675670182364235, 38973945296387593667659, 42515720158539827577931, 47238086641409472791627, 48418678262126884095051, 113351217401584505783371, 114531809022301917086795, 118073583884454150997067, 122795950367323796210763, 123976541988041207514187, 151130149264541667492939, 153491332505976490099787, 155852515747411312706635, 158213698988846135313483, 188909081127498829202507, 193631447610368474416203, 264466944853413152621643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 6 (v := 14421812713020654667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 25 (v := 1195013433430431958091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 68 (v := 2375605054147843261515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 160 (v := 4736788295582665868363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 122 (v := 7097971537017488475211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 110 (v := 9459154778452311082059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 176 (v := 10639746399169722385483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 122 (v := 11820338019887133688907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 133 (v := 37793353675670182364235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 101 (v := 38973945296387593667659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 45 (v := 42515720158539827577931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 98 (v := 47238086641409472791627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 93 (v := 48418678262126884095051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 8 (v := 113351217401584505783371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 143 (v := 114531809022301917086795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 49 (v := 118073583884454150997067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 1 (v := 122795950367323796210763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 48 (v := 123976541988041207514187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 92 (v := 151130149264541667492939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 75 (v := 153491332505976490099787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 31 (v := 155852515747411312706635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 183 (v := 158213698988846135313483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 97 (v := 188909081127498829202507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 74 (v := 193631447610368474416203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 150 (v := 264466944853413152621643) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3648, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 14421812713020654667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14421812713020654667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14421812713020654667 keys moves eq walked)
end CedarLeaf0x19
