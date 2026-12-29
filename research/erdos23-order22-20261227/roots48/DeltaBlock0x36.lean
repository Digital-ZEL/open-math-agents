import Batch009
import Batch010
import Batch017
import Batch024
import Batch035
import Batch039
import Batch043
import Batch044
import Batch052
import Batch053
import Batch060
import Batch061
import Batch066
import Batch069
import Batch076
import Batch077
import Batch080
import Batch081
import Batch084
import Batch085
import Batch089
import Batch090
import Batch093
import Batch098
import Batch099
import Batch104
import Batch117
import Batch118
import Batch130
import Batch131
import Batch140
import Batch146
import Batch169
import Batch170
import Batch173
import Batch174
import Batch182
import Batch184
import Batch198
import Batch199
import Batch200
import Batch204
import Batch215
import Batch219
import Batch220
import Batch237
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch260
import Batch262
import Batch263
import Batch268
import Batch271
import Batch277
import Batch279
import Batch286
import Batch287
import Batch291
import Batch295
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group11
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group26
import Group28
import Group29
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x31
def keys : List Nat := [39205263573277672523, 4761571746442922886219, 9483938229312568099915, 18928671195051858527307, 28373404160791148954699, 37818137126530439382091, 47262870092269729809483, 75597068989487601091659, 80319435472357246305355, 94486534920966181946443, 113376000852444762801227, 151154932715401924510795, 160599665681141214938187, 170044398646880505365579, 179489131612619795792971, 188933864578359086220363, 198378597544098376647755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 110 (v := 39205263573277672523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 2 (v := 4761571746442922886219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 146 (v := 9483938229312568099915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 176 (v := 18928671195051858527307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 147 (v := 28373404160791148954699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 48 (v := 37818137126530439382091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 28 (v := 47262870092269729809483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 144 (v := 75597068989487601091659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 71 (v := 80319435472357246305355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 163 (v := 94486534920966181946443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 56 (v := 113376000852444762801227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 153 (v := 151154932715401924510795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 122 (v := 160599665681141214938187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 150 (v := 170044398646880505365579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 140 (v := 179489131612619795792971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 53 (v := 188933864578359086220363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 71 (v := 198378597544098376647755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1344, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 39205263573277672523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39205263573277672523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39205263573277672523 keys moves eq walked)
end DeltaLeaf0x31
namespace DeltaLeaf0x32
def keys : List Nat := [39781724325581096011, 1220373345042992399435, 2400964965760403702859, 4762148207195226309707, 5942739827912637613131, 7123331448630048916555, 9484514690064871523403, 11845697931499694130251, 14206881172934516737099, 16568064414369339343947, 18929247655804161950795, 20109839276521573254219, 21290430897238984557643, 23651614138673807164491, 26012797380108629771339, 28373980621543452378187, 30735163862978274985035, 37818713587282742805579, 42541080070152388019275, 47263446553022033232971, 51985813035891678446667, 75597645450239904515147, 76778237070957315818571, 80320011933109549728843, 81500603553826961032267, 94487111381718485369931, 95667703002435896673355, 99209477864588130583627, 113376577313197066224715, 118098943796066711438411, 151155509176154227934283, 153516692417589050541131, 160600242141893518361675, 162961425383328340968523, 170044975107632808789067, 172406158349067631395915, 179489708073372099216459, 181850891314806921823307, 188934441039111389643851, 198379174004850680071243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 146 (v := 39781724325581096011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 87 (v := 1220373345042992399435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 83 (v := 2400964965760403702859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 36 (v := 4762148207195226309707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 67 (v := 5942739827912637613131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 173 (v := 7123331448630048916555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 179 (v := 9484514690064871523403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 178 (v := 11845697931499694130251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 16 (v := 14206881172934516737099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 128 (v := 16568064414369339343947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 12 (v := 18929247655804161950795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 157 (v := 20109839276521573254219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 140 (v := 21290430897238984557643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 148 (v := 23651614138673807164491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 61 (v := 26012797380108629771339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 172 (v := 28373980621543452378187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 8 (v := 30735163862978274985035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 80 (v := 37818713587282742805579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 164 (v := 42541080070152388019275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 49 (v := 47263446553022033232971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 74 (v := 51985813035891678446667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 166 (v := 75597645450239904515147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 185 (v := 76778237070957315818571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 91 (v := 80320011933109549728843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 122 (v := 81500603553826961032267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 174 (v := 94487111381718485369931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 126 (v := 95667703002435896673355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 44 (v := 99209477864588130583627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 72 (v := 113376577313197066224715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 185 (v := 118098943796066711438411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 188 (v := 151155509176154227934283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 46 (v := 153516692417589050541131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 153 (v := 160600242141893518361675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 129 (v := 162961425383328340968523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 177 (v := 170044975107632808789067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 96 (v := 172406158349067631395915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 163 (v := 179489708073372099216459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 50 (v := 181850891314806921823307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 84 (v := 188934441039111389643851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 90 (v := 198379174004850680071243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 39781724325581096011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39781724325581096011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39781724325581096011 keys moves eq walked)
end DeltaLeaf0x32
namespace DeltaLeaf0x33
def keys : List Nat := [46122792600918754379, 18935588724079499609163, 37825054655558080463947, 75603986518515242173515, 94493452449993823028299, 113382918381472403883083, 151161850244429565592651, 188940782107386727302219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 74 (v := 46122792600918754379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 113 (v := 18935588724079499609163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 174 (v := 37825054655558080463947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 74 (v := 75603986518515242173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 54 (v := 94493452449993823028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 141 (v := 113382918381472403883083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 112 (v := 151161850244429565592651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 173 (v := 188940782107386727302219) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46122792600918754379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46122792600918754379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46122792600918754379 keys moves eq walked)
end DeltaLeaf0x33
namespace DeltaLeaf0x34
def keys : List Nat := [46699253353222177867, 1227290874070633481291, 2407882494788044784715, 4769065736222867391563, 7130248977657689998411, 9491432219092512605259, 11852615460527335212107, 14213798701962157818955, 16574981943396980425803, 18936165184831803032651, 20116756805549214336075, 21297348426266625639499, 23658531667701448246347, 26019714909136270853195, 28380898150571093460043, 30742081392005916066891, 37825631116310383887435, 42547997599180029101131, 47270364082049674314827, 51992730564919319528523, 75604562979267545597003, 76785154599984956900427, 80326929462137190810699, 94494028910746126451787, 95674620531463537755211, 99216395393615771665483, 113383494842224707306571, 118105861325094352520267, 151162426705181869016139, 153523609946616691622987, 155884793188051514229835, 158245976429486336836683, 160607159670921159443531, 162968342912355982050379, 165329526153790804657227, 167690709395225627264075, 188941358568139030725707, 193663725051008675939403, 198386091533878321153099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 94 (v := 46699253353222177867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 143 (v := 1227290874070633481291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 162 (v := 2407882494788044784715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 115 (v := 4769065736222867391563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 39 (v := 7130248977657689998411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 73 (v := 9491432219092512605259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 48 (v := 11852615460527335212107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 50 (v := 14213798701962157818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 141 (v := 16574981943396980425803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 131 (v := 18936165184831803032651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 5 (v := 20116756805549214336075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 2 (v := 21297348426266625639499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 7 (v := 23658531667701448246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 78 (v := 26019714909136270853195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 41 (v := 28380898150571093460043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 38 (v := 30742081392005916066891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 0 (v := 37825631116310383887435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 33 (v := 42547997599180029101131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 99 (v := 47270364082049674314827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 85 (v := 51992730564919319528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 85 (v := 75604562979267545597003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 33 (v := 76785154599984956900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 151 (v := 80326929462137190810699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 64 (v := 94494028910746126451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 150 (v := 95674620531463537755211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 73 (v := 99216395393615771665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 151 (v := 113383494842224707306571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 23 (v := 118105861325094352520267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 132 (v := 151162426705181869016139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 89 (v := 153523609946616691622987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 110 (v := 155884793188051514229835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 100 (v := 158245976429486336836683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 3 (v := 160607159670921159443531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 150 (v := 162968342912355982050379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 168 (v := 165329526153790804657227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 181 (v := 167690709395225627264075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 190 (v := 188941358568139030725707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 173 (v := 193663725051008675939403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 114 (v := 198386091533878321153099) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1104, [(11, 12)]), (1360, [(11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 46699253353222177867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46699253353222177867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46699253353222177867 keys moves eq walked)
end DeltaLeaf0x34
namespace DeltaLeaf0x35
def keys : List Nat := [48428635610132448331, 4770795118479777662027, 9493161601349422875723, 18937894567088713303115, 28382627532828003730507, 37827360498567294157899, 42549726981436939371595, 47272093464306584585291, 75606292361524455867467, 80328658844394101081163, 94495758293003036722251, 113385224224481617577035, 118107590707351262790731, 151164156087438779286603, 160608889053178069713995, 188943087950395940996171, 198387820916135231423563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 126 (v := 48428635610132448331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 136 (v := 4770795118479777662027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 97 (v := 9493161601349422875723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 158 (v := 18937894567088713303115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 62 (v := 28382627532828003730507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 23 (v := 37827360498567294157899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 48 (v := 42549726981436939371595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 115 (v := 47272093464306584585291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 105 (v := 75606292361524455867467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 163 (v := 80328658844394101081163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 83 (v := 94495758293003036722251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 169 (v := 113385224224481617577035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 30 (v := 118107590707351262790731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 160 (v := 151164156087438779286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 21 (v := 160608889053178069713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 19 (v := 188943087950395940996171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 124 (v := 198387820916135231423563) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 48428635610132448331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48428635610132448331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48428635610132448331 keys moves eq walked)
end DeltaLeaf0x35
namespace DeltaLeaf0x36
def keys : List Nat := [49005096362435871819, 1229596717079847175243, 2410188337797258478667, 4771371579232081085515, 5951963199949492388939, 7132554820666903692363, 9493738062101726299211, 11854921303536548906059, 18938471027841016726603, 20119062648558428030027, 21299654269275839333451, 28383203993580307153995, 30744387235015129760843, 37827936959319597581387, 42550303442189242795083, 47272669925058888008779, 75606868822276759290955, 76787460442994170594379, 80329235305146404504651, 94496334753755340145739, 95676926374472751449163, 113385800685233921000523, 118108167168103566214219, 151164732548191082710091, 153525915789625905316939, 160609465513930373137483, 162970648755365195744331, 188943664411148244419659, 198388397376887534847051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 69 (v := 49005096362435871819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 71 (v := 1229596717079847175243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 53 (v := 2410188337797258478667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 95 (v := 4771371579232081085515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 56 (v := 5951963199949492388939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 19 (v := 7132554820666903692363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 19 (v := 9493738062101726299211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 8 (v := 11854921303536548906059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 83 (v := 18938471027841016726603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 26 (v := 20119062648558428030027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 64 (v := 21299654269275839333451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 30 (v := 28383203993580307153995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 82 (v := 30744387235015129760843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 16 (v := 37827936959319597581387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 56 (v := 42550303442189242795083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 48 (v := 47272669925058888008779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 92 (v := 75606868822276759290955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 40 (v := 76787460442994170594379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 29 (v := 80329235305146404504651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 68 (v := 94496334753755340145739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 79 (v := 95676926374472751449163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 82 (v := 113385800685233921000523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 34 (v := 118108167168103566214219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 52 (v := 151164732548191082710091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 33 (v := 153525915789625905316939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 9 (v := 160609465513930373137483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 42 (v := 162970648755365195744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 87 (v := 188943664411148244419659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 71 (v := 198388397376887534847051) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1104, [(0, 6), (3, 11), (4, 11), (5, 12), (6, 8), (7, 8), (9, 10), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 49005096362435871819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49005096362435871819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49005096362435871819 keys moves eq walked)
end DeltaLeaf0x36
