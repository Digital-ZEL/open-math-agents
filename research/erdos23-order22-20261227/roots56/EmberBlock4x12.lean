import Batch003
import Batch015
import Batch031
import Batch038
import Batch049
import Batch055
import Batch064
import Batch067
import Batch073
import Batch079
import Batch087
import Batch090
import Batch096
import Batch100
import Batch106
import Batch107
import Batch112
import Batch128
import Batch137
import Batch164
import Batch172
import Batch179
import Batch183
import Batch187
import Batch190
import Batch212
import Batch218
import Batch221
import Batch232
import Batch247
import Batch266
import Batch273
import Batch304
import Batch311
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
import Group10
import Group11
import Group12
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
import Group25
import Group27
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x11
def keys : List Nat := [5485546251921851467, 595781356610627503179, 1186077166969333154891, 1776372977328038806603, 2366668787686744458315, 2956964598045450110027, 3547260408404155761739, 4727852029121567065163, 5908443649838978368587, 7089035270556389672011, 8269626891273800975435, 9450218511991212278859, 10040514322349917930571, 10630810132708623582283, 11221105943067329233995, 11811401753426034885707, 12401697563784740537419, 12991993374143446189131, 14172584994860857492555, 15353176615578268795979, 16533768236295680099403, 17714359857013091402827, 18894951477730502706251, 20075543098447914009675, 21256134719165325313099, 22436726339882736616523, 23617317960600147919947, 24797909581317559223371, 25978501202034970526795, 27159092822752381830219, 28339684443469793133643, 29520276064187204437067, 30700867684904615740491, 31881459305622027043915, 33062050926339438347339, 34242642547056849650763, 35423234167774260954187, 36603825788491672257611, 37784417409209083561035, 38374713219567789212747, 42506783892078728774731, 47229150374948373988427, 47819446185307079640139, 75563349272166245270603, 76153645082524950922315, 76743940892883656574027, 77334236703242362225739, 77924532513601067877451, 78514828323959773529163, 79105124134318479180875, 80285715755035890484299, 81466307375753301787723, 82646898996470713091147, 83827490617188124394571, 85008082237905535697995, 85598378048264241349707, 86188673858622947001419, 87369265479340358304843, 88549857100057769608267, 113342281135123406980171, 113932576945482112631883, 118064647617993052193867, 122787014100862697407563, 123377309911221403059275, 151121212998080568689739, 153482396239515391296587, 155843579480950213903435, 158204762722385036510283, 170010678929559149544523, 172371862170993972151371, 174733045412428794758219, 177094228653863617365067, 188900144861037730399307, 193622511343907375613003, 226679076723994892108875, 229040259965429714715723, 231401443206864537322571, 233762626448299359929419, 264458008586952053818443, 269180375069821699032139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 15 (v := 5485546251921851467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 84 (v := 595781356610627503179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 24 (v := 1186077166969333154891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 82 (v := 1776372977328038806603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 7 (v := 2366668787686744458315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 67 (v := 2956964598045450110027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 91 (v := 3547260408404155761739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 53 (v := 4727852029121567065163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 22 (v := 5908443649838978368587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 76 (v := 7089035270556389672011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 40 (v := 8269626891273800975435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 80 (v := 9450218511991212278859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 29 (v := 10040514322349917930571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 41 (v := 10630810132708623582283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 66 (v := 11221105943067329233995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 75 (v := 11811401753426034885707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 16 (v := 12401697563784740537419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 23 (v := 12991993374143446189131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 48 (v := 14172584994860857492555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 75 (v := 15353176615578268795979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 0 (v := 16533768236295680099403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 24 (v := 17714359857013091402827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 52 (v := 18894951477730502706251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 5 (v := 20075543098447914009675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 42 (v := 21256134719165325313099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 79 (v := 22436726339882736616523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 5 (v := 23617317960600147919947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 38 (v := 24797909581317559223371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 66 (v := 25978501202034970526795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 89 (v := 27159092822752381830219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 4 (v := 28339684443469793133643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 41 (v := 29520276064187204437067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 62 (v := 30700867684904615740491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 91 (v := 31881459305622027043915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 8 (v := 33062050926339438347339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 25 (v := 34242642547056849650763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 39 (v := 35423234167774260954187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 52 (v := 36603825788491672257611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 73 (v := 37784417409209083561035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 23 (v := 38374713219567789212747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 21 (v := 42506783892078728774731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 22 (v := 47229150374948373988427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 56 (v := 47819446185307079640139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 49 (v := 75563349272166245270603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 1 (v := 76153645082524950922315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 14 (v := 76743940892883656574027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 45 (v := 77334236703242362225739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 49 (v := 77924532513601067877451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 67 (v := 78514828323959773529163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 71 (v := 79105124134318479180875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 89 (v := 80285715755035890484299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 39 (v := 81466307375753301787723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 60 (v := 82646898996470713091147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 76 (v := 83827490617188124394571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 82 (v := 85008082237905535697995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 7 (v := 85598378048264241349707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 11 (v := 86188673858622947001419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 21 (v := 87369265479340358304843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 31 (v := 88549857100057769608267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 57 (v := 113342281135123406980171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 89 (v := 113932576945482112631883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 13 (v := 118064647617993052193867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 45 (v := 122787014100862697407563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 59 (v := 123377309911221403059275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 11 (v := 151121212998080568689739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 12 (v := 153482396239515391296587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 69 (v := 155843579480950213903435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 45 (v := 158204762722385036510283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 5 (v := 170010678929559149544523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 44 (v := 172371862170993972151371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 65 (v := 174733045412428794758219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 94 (v := 177094228653863617365067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 61 (v := 188900144861037730399307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 23 (v := 193622511343907375613003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 9 (v := 226679076723994892108875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 56 (v := 229040259965429714715723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 71 (v := 231401443206864537322571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 7 (v := 233762626448299359929419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 52 (v := 264458008586952053818443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 61 (v := 269180375069821699032139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (184, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1080, [(11, 12)]), (1176, [(11, 12)]), (1192, [(4, 5), (11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 5485546251921851467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5485546251921851467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5485546251921851467 keys moves eq walked)
end EmberLeaf4x11
namespace EmberLeaf4x12
def keys : List Nat := [6350237380376986699, 1186941858097788290123, 4728716720250022200395, 5909308340967433503819, 9451083203119667414091, 10631674823837078717515, 14173449685989312627787, 15354041306706723931211, 18895816168858957841483, 20076407789576369144907, 23618182651728603055179, 24798774272446014358603, 28340549134598248268875, 29521140755315659572299, 33062915617467893482571, 34243507238185304785995, 37785282100337538696267, 42507648583207183909963, 47230015066076829123659, 75564213963294700405835, 76744805584012111709259, 80286580446164345619531, 81467172066881756922955, 85008946929033990833227, 86189538549751402136651, 113343145826251862115403, 118065512309121507329099, 122787878791991152542795, 151122077689209023824971, 155844444172078669038667, 170011543620687604679755, 174733910103557249893451, 226679941415123347244107, 231402307897992992457803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 133 (v := 6350237380376986699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 28 (v := 1186941858097788290123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 107 (v := 4728716720250022200395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 22 (v := 5909308340967433503819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 21 (v := 9451083203119667414091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 98 (v := 10631674823837078717515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 75 (v := 14173449685989312627787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 15 (v := 15354041306706723931211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 20 (v := 18895816168858957841483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 146 (v := 20076407789576369144907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 184 (v := 23618182651728603055179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 189 (v := 24798774272446014358603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 1 (v := 28340549134598248268875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 102 (v := 29521140755315659572299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 41 (v := 33062915617467893482571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 165 (v := 34243507238185304785995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 126 (v := 37785282100337538696267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 23 (v := 42507648583207183909963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 73 (v := 47230015066076829123659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 178 (v := 75564213963294700405835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 119 (v := 76744805584012111709259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 95 (v := 80286580446164345619531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 184 (v := 81467172066881756922955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 150 (v := 85008946929033990833227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 183 (v := 86189538549751402136651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 125 (v := 113343145826251862115403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 117 (v := 118065512309121507329099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 100 (v := 122787878791991152542795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 54 (v := 151122077689209023824971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 86 (v := 155844444172078669038667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 138 (v := 170011543620687604679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 29 (v := 174733910103557249893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 81 (v := 226679941415123347244107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 74 (v := 231402307897992992457803) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1184, [(4, 5)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 6350237380376986699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6350237380376986699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6350237380376986699 keys moves eq walked)
end EmberLeaf4x12
