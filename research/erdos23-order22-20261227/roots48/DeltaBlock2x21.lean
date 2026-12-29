import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch049
import Batch050
import Batch059
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch113
import Batch114
import Batch123
import Batch128
import Batch133
import Batch137
import Batch138
import Batch142
import Batch143
import Batch149
import Batch152
import Batch153
import Batch165
import Batch166
import Batch172
import Batch173
import Batch180
import Batch184
import Batch213
import Batch218
import Batch219
import Batch233
import Batch240
import Batch243
import Batch247
import Batch250
import Batch255
import Batch256
import Batch260
import Batch284
import Batch285
import Batch288
import Batch291
import Batch294
import Batch295
import Batch296
import Batch305
import Batch324
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group08
import Group09
import Group10
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group21
import Group22
import Group23
import Group24
import Group25
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x18
def keys : List Nat := [10679443742303650891, 1191271064459714954315, 2371862685177126257739, 3552454305894537561163, 4733045926611948864587, 5913637547329360168011, 7094229168046771471435, 8274820788764182774859, 9455412409481594078283, 11816595650916416685131, 18900145375220884505675, 20080736995938295809099, 21261328616655707112523, 22441920237373118415947, 23622511858090529719371, 24803103478807941022795, 37789611306699465360459, 40150794548134287967307, 42511977789569110574155, 44873161031003933181003, 47234344272438755787851, 49595527513873578394699, 56679077238178046215243, 59040260479612868822091, 61401443721047691428939, 75568543169656627070027, 76749134790374038373451, 80290909652526272283723, 81471501273243683587147, 113347475032613788779595, 118069841515483433993291, 151126406895570950489163, 152306998516288361792587, 155848773378440595702859, 157029364999158007006283, 160571139861310240916555, 188905338758528112198731, 193627705241397757412427, 198350071724267402626123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 2 (v := 10679443742303650891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 133 (v := 1191271064459714954315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 147 (v := 2371862685177126257739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 93 (v := 3552454305894537561163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 46 (v := 4733045926611948864587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 62 (v := 5913637547329360168011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 35 (v := 7094229168046771471435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 149 (v := 8274820788764182774859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 151 (v := 9455412409481594078283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 30 (v := 11816595650916416685131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 32 (v := 18900145375220884505675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 16 (v := 20080736995938295809099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 72 (v := 21261328616655707112523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 167 (v := 22441920237373118415947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 79 (v := 23622511858090529719371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 21 (v := 24803103478807941022795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 152 (v := 37789611306699465360459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 16 (v := 40150794548134287967307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 141 (v := 42511977789569110574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 160 (v := 44873161031003933181003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 173 (v := 47234344272438755787851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 184 (v := 49595527513873578394699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 30 (v := 56679077238178046215243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 56 (v := 59040260479612868822091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 157 (v := 61401443721047691428939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 189 (v := 75568543169656627070027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 185 (v := 76749134790374038373451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 12 (v := 80290909652526272283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 14 (v := 81471501273243683587147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 77 (v := 113347475032613788779595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 185 (v := 118069841515483433993291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 100 (v := 151126406895570950489163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 165 (v := 152306998516288361792587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 177 (v := 155848773378440595702859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 97 (v := 157029364999158007006283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 147 (v := 160571139861310240916555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 129 (v := 188905338758528112198731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 42 (v := 193627705241397757412427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 152 (v := 198350071724267402626123) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (352, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (368, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (864, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 8), (4, 7), (5, 12), (6, 11), (7, 10), (9, 12)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 8), (4, 7), (5, 12), (6, 11), (7, 10), (9, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 10679443742303650891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10679443742303650891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10679443742303650891 keys moves eq walked)
end DeltaLeaf2x18
namespace DeltaLeaf2x19
def keys : List Nat := [10967674118455362635, 1191559294835866666059, 2372150915553277969483, 3552742536270689272907, 4733334156988100576331, 5913925777705511879755, 7094517398422923183179, 9455700639857745790027, 11816883881292568396875, 18900433605597036217419, 20081025226314447520843, 21261616847031858824267, 22442208467749270127691, 23622800088466681431115, 24803391709184092734539, 37789899537075617072203, 40151082778510439679051, 42512266019945262285899, 44873449261380084892747, 47234632502814907499595, 49595815744249730106443, 56679365468554197926987, 59040548709989020533835, 61401731951423843140683, 75568831400032778781771, 76749423020750190085195, 80291197882902423995467, 81471789503619835298891, 113347763262989940491339, 118070129745859585705035, 151126695125947102200907, 155849061608816747414603, 160571428091686392628299, 188905626988904263910475, 193627993471773909124171, 198350359954643554337867, 226684558851861425620043, 231406925334731070833739, 264463490714818587329611, 269185857197688232543307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 28 (v := 10967674118455362635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 37 (v := 1191559294835866666059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 18 (v := 2372150915553277969483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 7 (v := 3552742536270689272907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 64 (v := 4733334156988100576331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 33 (v := 5913925777705511879755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 87 (v := 7094517398422923183179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 89 (v := 9455700639857745790027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 82 (v := 11816883881292568396875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 61 (v := 18900433605597036217419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 12 (v := 20081025226314447520843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 50 (v := 21261616847031858824267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 86 (v := 22442208467749270127691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 14 (v := 23622800088466681431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 45 (v := 24803391709184092734539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 84 (v := 37789899537075617072203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 69 (v := 40151082778510439679051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 32 (v := 42512266019945262285899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 89 (v := 44873449261380084892747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 28 (v := 47234632502814907499595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 71 (v := 49595815744249730106443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 37 (v := 56679365468554197926987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 60 (v := 59040548709989020533835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 73 (v := 61401731951423843140683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 61 (v := 75568831400032778781771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 23 (v := 76749423020750190085195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 4 (v := 80291197882902423995467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 46 (v := 81471789503619835298891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 67 (v := 113347763262989940491339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 22 (v := 118070129745859585705035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 22 (v := 151126695125947102200907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 79 (v := 155849061608816747414603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 90 (v := 160571428091686392628299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 71 (v := 188905626988904263910475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 33 (v := 193627993471773909124171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 67 (v := 198350359954643554337867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 18 (v := 226684558851861425620043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 77 (v := 231406925334731070833739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 57 (v := 264463490714818587329611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 62 (v := 269185857197688232543307) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (352, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (864, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10967674118455362635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10967674118455362635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10967674118455362635 keys moves eq walked)
end DeltaLeaf2x19
namespace DeltaLeaf2x20
def keys : List Nat := [11544134870758786123, 4733910617740403999819, 9456277100610049213515, 18901010066349339640907, 37790475997827920495691, 42512842480697565709387, 47235208963567210923083, 56679941929306501350475, 75569407860785082205259, 80291774343654727418955, 113348339723742243914827, 118070706206611889128523, 151127271586699405624395, 160572004552438696051787, 188906203449656567333963, 198350936415395857761355, 226685135312613729043531, 264464067175570890753099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 57 (v := 11544134870758786123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 83 (v := 4733910617740403999819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 5 (v := 9456277100610049213515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 67 (v := 18901010066349339640907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 7 (v := 37790475997827920495691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 172 (v := 42512842480697565709387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 12 (v := 47235208963567210923083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 43 (v := 56679941929306501350475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 38 (v := 75569407860785082205259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 41 (v := 80291774343654727418955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 111 (v := 113348339723742243914827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 10 (v := 118070706206611889128523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 151 (v := 151127271586699405624395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 189 (v := 160572004552438696051787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 170 (v := 188906203449656567333963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 180 (v := 198350936415395857761355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 129 (v := 226685135312613729043531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 80 (v := 264464067175570890753099) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(11, 12)])]
theorem walked : RowMask.check 11544134870758786123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11544134870758786123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11544134870758786123 keys moves eq walked)
end DeltaLeaf2x20
namespace DeltaLeaf2x21
def keys : List Nat := [12120595623062209611, 1192712216340473513035, 2373303837057884816459, 4734487078492707423307, 5915078699210118726731, 7095670319927530030155, 9456853561362352637003, 11818036802797175243851, 18901586527101643064395, 20082178147819054367819, 21262769768536465671243, 37791052458580223919179, 40152235700015046526027, 42513418941449869132875, 44874602182884691739723, 47235785424319514346571, 49596968665754336953419, 56680518390058804773963, 59041701631493627380811, 75569984321537385628747, 76750575942254796932171, 80292350804407030842443, 81472942425124442145867, 113348916184494547338315, 118071282667364192552011, 151127848047451709047883, 153489031288886531654731, 160572581013190999475275, 162933764254625822082123, 188906779910408870757451, 191267963151843693364299, 198351512876148161184843, 200712696117582983791691, 226685711773366032467019, 264464643636323194176587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 84 (v := 12120595623062209611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 176 (v := 1192712216340473513035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 190 (v := 2373303837057884816459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 103 (v := 4734487078492707423307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 92 (v := 5915078699210118726731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 67 (v := 7095670319927530030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 30 (v := 9456853561362352637003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 68 (v := 11818036802797175243851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 86 (v := 18901586527101643064395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 39 (v := 20082178147819054367819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 101 (v := 21262769768536465671243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 32 (v := 37791052458580223919179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 39 (v := 40152235700015046526027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 190 (v := 42513418941449869132875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 174 (v := 44874602182884691739723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 31 (v := 47235785424319514346571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 10 (v := 49596968665754336953419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 51 (v := 56680518390058804773963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 64 (v := 59041701631493627380811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 64 (v := 75569984321537385628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 24 (v := 76750575942254796932171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 60 (v := 80292350804407030842443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 35 (v := 81472942425124442145867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 129 (v := 113348916184494547338315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 22 (v := 118071282667364192552011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 178 (v := 151127848047451709047883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 44 (v := 153489031288886531654731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 22 (v := 160572581013190999475275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 27 (v := 162933764254625822082123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 3 (v := 188906779910408870757451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 139 (v := 191267963151843693364299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 7 (v := 198351512876148161184843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 73 (v := 200712696117582983791691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 155 (v := 226685711773366032467019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 95 (v := 264464643636323194176587) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (736, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (832, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 12120595623062209611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12120595623062209611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12120595623062209611 keys moves eq walked)
end DeltaLeaf2x21
