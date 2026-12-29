import Batch005
import Batch006
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch050
import Batch055
import Batch056
import Batch059
import Batch062
import Batch064
import Batch065
import Batch067
import Batch114
import Batch115
import Batch123
import Batch129
import Batch138
import Batch143
import Batch166
import Batch167
import Batch173
import Batch180
import Batch184
import Batch188
import Batch191
import Batch213
import Batch214
import Batch219
import Batch221
import Batch222
import Batch234
import Batch243
import Batch248
import Batch285
import Batch288
import Batch291
import Batch306
import Batch311
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x22
def keys : List Nat := [13845350861205079115, 9458578316600495506507, 37792777213818366788683, 47237510179557657216075, 113350640939732690207819, 122795373905471980635211, 151129572802689851917387, 188908504665647013626955, 264466368391561337046091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 155 (v := 13845350861205079115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 85 (v := 9458578316600495506507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 92 (v := 37792777213818366788683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 73 (v := 47237510179557657216075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 176 (v := 113350640939732690207819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 180 (v := 122795373905471980635211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 50 (v := 151129572802689851917387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 58 (v := 188908504665647013626955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 134 (v := 264466368391561337046091) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1024, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 13845350861205079115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13845350861205079115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13845350861205079115 keys moves eq walked)
end EmberLeaf1x22
namespace EmberLeaf1x23
def keys : List Nat := [14421811613508502603, 1195013432330919806027, 2375605053048331109451, 4736788294483153716299, 9459154777352798929995, 10639746398070210233419, 11820338018787621536843, 14181521260222444143691, 37793353674570670212171, 40154536916005492819019, 42515720157440315425867, 47238086640309960639563, 49599269881744783246411, 75572285537527831921739, 76752877158245243225163, 80294652020397477135435, 85017018503267122349131, 86197610123984533652555, 113351217400484993631307, 118073583883354638845003, 122795950366224284058699, 151130149263442155340875, 153491332504876977947723, 155852515746311800554571, 188909081126399317050443, 191270264367834139657291, 193631447609268962264139, 226688012989356478760011, 231410379472226123973707, 264466944852313640469579, 269189311335183285683275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 5 (v := 14421811613508502603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 24 (v := 1195013432330919806027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 67 (v := 2375605053048331109451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 159 (v := 4736788294483153716299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 109 (v := 9459154777352798929995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 175 (v := 10639746398070210233419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 121 (v := 11820338018787621536843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 182 (v := 14181521260222444143691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 132 (v := 37793353674570670212171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 81 (v := 40154536916005492819019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 44 (v := 42515720157440315425867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 97 (v := 47238086640309960639563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 38 (v := 49599269881744783246411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 154 (v := 75572285537527831921739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 51 (v := 76752877158245243225163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 108 (v := 80294652020397477135435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 68 (v := 85017018503267122349131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 23 (v := 86197610123984533652555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 7 (v := 113351217400484993631307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 48 (v := 118073583883354638845003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 0 (v := 122795950366224284058699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 91 (v := 151130149263442155340875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 74 (v := 153491332504876977947723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 30 (v := 155852515746311800554571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 96 (v := 188909081126399317050443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 156 (v := 191270264367834139657291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 73 (v := 193631447609268962264139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 49 (v := 226688012989356478760011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 189 (v := 231410379472226123973707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 149 (v := 264466944852313640469579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 10 (v := 269189311335183285683275) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 14421811613508502603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14421811613508502603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14421811613508502603 keys moves eq walked)
end EmberLeaf1x23
namespace EmberLeaf1x24
def keys : List Nat := [15574733118115349579, 1196166353835526653003, 3557349595270349259851, 4737941215987760563275, 5918532836705171866699, 9460307698857405776971, 10640899319574817080395, 13002082561009639687243, 14182674181727050990667, 15363265802444462294091, 37794506596075277059147, 42516873078944922272843, 47239239561814567486539, 76754030079749850072139, 81476396562619495285835, 86198763045489140499531, 113352370321989600478283, 118074736804859245691979, 122797103287728890905675, 151131302184946762187851, 155853668667816407401547, 188910234047903923897419, 193632600530773569111115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 50 (v := 15574733118115349579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 43 (v := 1196166353835526653003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 146 (v := 3557349595270349259851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 7 (v := 4737941215987760563275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 124 (v := 5918532836705171866699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 139 (v := 9460307698857405776971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 189 (v := 10640899319574817080395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 83 (v := 13002082561009639687243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 6 (v := 14182674181727050990667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 54 (v := 15363265802444462294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 172 (v := 37794506596075277059147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 76 (v := 42516873078944922272843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 126 (v := 47239239561814567486539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 62 (v := 76754030079749850072139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 53 (v := 81476396562619495285835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 31 (v := 86198763045489140499531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 32 (v := 113352370321989600478283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 67 (v := 118074736804859245691979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 17 (v := 122797103287728890905675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 134 (v := 151131302184946762187851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 68 (v := 155853668667816407401547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 131 (v := 188910234047903923897419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 100 (v := 193632600530773569111115) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 15574733118115349579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15574733118115349579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15574733118115349579 keys moves eq walked)
end EmberLeaf1x24
namespace EmberLeaf1x25
def keys : List Nat := [16151193870418773067, 9460884159609709200459, 37795083056827580482635, 47239816022566870910027, 113352946782741903901771, 151131878645699065611339, 188910810508656227320907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 66 (v := 16151193870418773067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 150 (v := 9460884159609709200459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 187 (v := 37795083056827580482635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 137 (v := 47239816022566870910027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 43 (v := 113352946782741903901771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 150 (v := 151131878645699065611339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 146 (v := 188910810508656227320907) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 11), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (3072, [(4, 5), (9, 10)]), (3584, [(0, 8), (2, 11), (4, 9), (5, 10), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 16151193870418773067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16151193870418773067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16151193870418773067 keys moves eq walked)
end EmberLeaf1x25
namespace EmberLeaf1x26
def keys : List Nat := [16727654622722196555, 1197319275340133499979, 2377910896057544803403, 9461460620362012623947, 10642052241079423927371, 11822643861796835230795, 37795659517579883906123, 40156842759014706512971, 47240392483319174333515, 49601575724753996940363, 75574591380537045615691, 76755183001254456919115, 85019324346276336043083, 86199915966993747346507, 113353523243494207325259, 151132455106451369034827, 153493638347886191641675, 226690318832365692453963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 82 (v := 16727654622722196555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 54 (v := 1197319275340133499979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 118 (v := 2377910896057544803403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 157 (v := 9461460620362012623947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 6 (v := 10642052241079423927371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 154 (v := 11822643861796835230795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 9 (v := 37795659517579883906123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 117 (v := 40156842759014706512971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 144 (v := 47240392483319174333515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 64 (v := 49601575724753996940363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 18 (v := 75574591380537045615691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 68 (v := 76755183001254456919115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 98 (v := 85019324346276336043083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 36 (v := 86199915966993747346507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 51 (v := 113353523243494207325259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 163 (v := 151132455106451369034827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 87 (v := 153493638347886191641675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 100 (v := 226690318832365692453963) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (240, [(11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (608, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 11), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (10, 12), (11, 12)]), (2560, [(0, 8), (2, 11), (4, 9), (5, 10), (10, 12)]), (2592, [(0, 8), (2, 11), (4, 9), (5, 10), (10, 12)]), (3584, [(0, 8), (2, 11), (4, 9), (5, 10), (10, 12)])]
theorem walked : RowMask.check 16727654622722196555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16727654622722196555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16727654622722196555 keys moves eq walked)
end EmberLeaf1x26
