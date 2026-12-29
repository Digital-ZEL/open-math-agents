import Batch004
import Batch015
import Batch021
import Batch031
import Batch032
import Batch041
import Batch042
import Batch049
import Batch059
import Batch064
import Batch068
import Batch073
import Batch074
import Batch080
import Batch082
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch112
import Batch113
import Batch128
import Batch137
import Batch145
import Batch165
import Batch172
import Batch179
import Batch196
import Batch197
import Batch203
import Batch212
import Batch213
import Batch218
import Batch232
import Batch233
import Batch243
import Batch247
import Batch251
import Batch255
import Batch259
import Batch262
import Batch263
import Batch267
import Batch283
import Batch284
import Batch290
import Batch291
import Batch294
import Batch297
import Batch304
import Batch305
import Batch311
import Batch318
import Batch323
import Batch324
import Batch325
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
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group25
import Group26
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x13
def keys : List Nat := [8076382948892804171, 2369259624383715411019, 4730442865818538017867, 7091626107253360624715, 18897542314427473658955, 21258725555862296265803, 37787008245906054513739, 42509374728775699727435, 75565940108863216223307, 80288306591732861437003, 94455406040341797078091, 113344871971820377932875, 118067238454690023146571, 151123803834777539642443, 170013269766256120497227, 188902735697734701352011, 226681667560691863061579, 245571133492170443916363, 264460599423649024771147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 19 (v := 8076382948892804171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 27 (v := 2369259624383715411019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 145 (v := 4730442865818538017867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 167 (v := 7091626107253360624715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 96 (v := 18897542314427473658955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 185 (v := 21258725555862296265803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 190 (v := 37787008245906054513739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 57 (v := 42509374728775699727435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 49 (v := 75565940108863216223307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 126 (v := 80288306591732861437003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 159 (v := 94455406040341797078091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 171 (v := 113344871971820377932875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 138 (v := 118067238454690023146571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 129 (v := 151123803834777539642443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 21 (v := 170013269766256120497227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 174 (v := 188902735697734701352011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 144 (v := 226681667560691863061579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 46 (v := 245571133492170443916363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 158 (v := 264460599423649024771147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 8076382948892804171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8076382948892804171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8076382948892804171 keys moves eq walked)
end DeltaLeaf0x13
namespace DeltaLeaf0x14
def keys : List Nat := [9229304453499651147, 18898695235932080505931, 37788161167410661360715, 75567093030367823070283, 113346024893324984779851, 151124956756282146489419, 188903888619239308198987, 226682820482196469908555, 264461752345153631618123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 72 (v := 9229304453499651147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 144 (v := 18898695235932080505931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 38 (v := 37788161167410661360715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 87 (v := 75567093030367823070283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 5 (v := 113346024893324984779851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 174 (v := 151124956756282146489419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 20 (v := 188903888619239308198987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 181 (v := 226682820482196469908555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 180 (v := 264461752345153631618123) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9229304453499651147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9229304453499651147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9229304453499651147 keys moves eq walked)
end DeltaLeaf0x14
namespace DeltaLeaf0x15
def keys : List Nat := [9517534829651362891, 1190109155547062666315, 2370700776264473969739, 3551292396981885273163, 4731884017699296576587, 5912475638416707880011, 7093067259134119183435, 8273658879851530486859, 9454250500568941790283, 11815433742003764397131, 14176616983438587003979, 16537800224873409610827, 18898983466308232217675, 20079575087025643521099, 21260166707743054824523, 22440758328460466127947, 23621349949177877431371, 24801941569895288734795, 25982533190612700038219, 28343716432047522645067, 30704899673482345251915, 37788449397786813072459, 42510815880656458286155, 47233182363526103499851, 51955548846395748713547, 75567381260743974782027, 76747972881461386085451, 80289747743613619995723, 81470339364331031299147, 94456847192222555636811, 95637438812939966940235, 99179213675092200850507, 100359805295809612153931, 113346313123701136491595, 118068679606570781705291, 151125244986658298201163, 152305836607375709504587, 153486428228093120808011, 154667019848810532111435, 155847611469527943414859, 157028203090245354718283, 158208794710962766021707, 159389386331680177325131, 160569977952397588628555, 162931161193832411235403, 165292344435267233842251, 167653527676702056449099, 188904176849615459910731, 193626543332485105124427, 198348909815354750338123, 203071276298224395551819, 226683108712572621620299, 227863700333290032923723, 231405475195442266833995, 232586066816159678137419, 264462040575529783329867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 23 (v := 9517534829651362891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 32 (v := 1190109155547062666315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 13 (v := 2370700776264473969739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 2 (v := 3551292396981885273163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 59 (v := 4731884017699296576587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 29 (v := 5912475638416707880011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 82 (v := 7093067259134119183435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 46 (v := 8273658879851530486859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 84 (v := 9454250500568941790283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 78 (v := 11815433742003764397131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 52 (v := 14176616983438587003979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 3 (v := 16537800224873409610827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 58 (v := 18898983466308232217675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 11 (v := 20079575087025643521099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 47 (v := 21260166707743054824523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 85 (v := 22440758328460466127947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 11 (v := 23621349949177877431371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 44 (v := 24801941569895288734795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 71 (v := 25982533190612700038219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 8 (v := 28343716432047522645067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 65 (v := 30704899673482345251915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 79 (v := 37788449397786813072459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 27 (v := 42510815880656458286155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 25 (v := 47233182363526103499851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 0 (v := 51955548846395748713547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 56 (v := 75567381260743974782027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 18 (v := 76747972881461386085451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 95 (v := 80289747743613619995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 42 (v := 81470339364331031299147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 53 (v := 94456847192222555636811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 73 (v := 95637438812939966940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 93 (v := 99179213675092200850507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 9 (v := 100359805295809612153931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 62 (v := 113346313123701136491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 18 (v := 118068679606570781705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 18 (v := 151125244986658298201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 76 (v := 152305836607375709504587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 14 (v := 153486428228093120808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 50 (v := 154667019848810532111435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 75 (v := 155847611469527943414859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 19 (v := 157028203090245354718283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 47 (v := 158208794710962766021707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 71 (v := 159389386331680177325131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 86 (v := 160569977952397588628555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 33 (v := 162931161193832411235403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 56 (v := 165292344435267233842251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 78 (v := 167653527676702056449099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 67 (v := 188904176849615459910731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 29 (v := 193626543332485105124427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 64 (v := 198348909815354750338123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 75 (v := 203071276298224395551819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 14 (v := 226683108712572621620299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 45 (v := 227863700333290032923723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 75 (v := 231405475195442266833995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 1 (v := 232586066816159678137419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 55 (v := 264462040575529783329867) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(368, [(3, 4), (6, 7), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9517534829651362891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9517534829651362891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9517534829651362891 keys moves eq walked)
end DeltaLeaf0x15
namespace DeltaLeaf0x16
def keys : List Nat := [9805765205803074635, 1190397385923214378059, 2370989006640625681483, 4732172248075448288331, 7093355489510270895179, 9454538730945093502027, 11815721972379916108875, 14176905213814738715723, 16538088455249561322571, 18899271696684383929419, 20079863317401795232843, 21260454938119206536267, 23621638179554029143115, 25982821420988851749963, 28344004662423674356811, 30705187903858496963659, 37788737628162964784203, 42511104111032609997899, 47233470593902255211595, 51955837076771900425291, 75567669491120126493771, 76748261111837537797195, 80290035973989771707467, 94457135422598707348555, 99179501905468352562251, 113346601354077288203339, 118068967836946933417035, 151125533217034449912907, 153486716458469272519755, 155847899699904095126603, 158209082941338917733451, 160570266182773740340299, 162931449424208562947147, 165292632665643385553995, 167653815907078208160843, 188904465079991611622475, 193626831562861256836171, 198349198045730902049867, 203071564528600547263563, 226683396942948773332043, 231405763425818418545739, 264462328805905935041611, 269184695288775580255307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 135 (v := 9805765205803074635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 109 (v := 1190397385923214378059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 90 (v := 2370989006640625681483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 187 (v := 4732172248075448288331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 17 (v := 7093355489510270895179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 104 (v := 9454538730945093502027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 10 (v := 11815721972379916108875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 120 (v := 14176905213814738715723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 162 (v := 16538088455249561322571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 186 (v := 18899271696684383929419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 4 (v := 20079863317401795232843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 37 (v := 21260454938119206536267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 50 (v := 23621638179554029143115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 143 (v := 25982821420988851749963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 63 (v := 28344004662423674356811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 160 (v := 30705187903858496963659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 97 (v := 37788737628162964784203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 95 (v := 42511104111032609997899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 136 (v := 47233470593902255211595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 101 (v := 51955837076771900425291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 141 (v := 75567669491120126493771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 170 (v := 76748261111837537797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 161 (v := 80290035973989771707467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 1 (v := 94457135422598707348555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 53 (v := 99179501905468352562251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 41 (v := 113346601354077288203339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 160 (v := 118068967836946933417035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 42 (v := 151125533217034449912907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 8 (v := 153486716458469272519755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 126 (v := 155847899699904095126603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 153 (v := 158209082941338917733451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 101 (v := 160570266182773740340299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 190 (v := 162931449424208562947147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 25 (v := 165292632665643385553995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 133 (v := 167653815907078208160843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 77 (v := 188904465079991611622475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 190 (v := 193626831562861256836171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 117 (v := 198349198045730902049867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 12 (v := 203071564528600547263563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 42 (v := 226683396942948773332043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 110 (v := 231405763425818418545739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 19 (v := 264462328805905935041611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 171 (v := 269184695288775580255307) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 9805765205803074635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9805765205803074635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9805765205803074635 keys moves eq walked)
end DeltaLeaf0x16
namespace DeltaLeaf0x17
def keys : List Nat := [10382225958106498123, 2371565467392929104971, 4732748708827751711819, 9455115191697396925515, 14177481674567042139211, 18899848157436687352907, 21261031398871509959755, 23622214640306332566603, 28344581123175977780299, 37789314088915268207691, 42511680571784913421387, 47234047054654558635083, 51956413537524203848779, 75568245951872429917259, 80290612434742075130955, 94457711883351010772043, 99180078366220655985739, 113347177814829591626827, 118069544297699236840523, 151126109677786753336395, 155848476160656398550091, 160570842643526043763787, 165293209126395688977483, 188905041540743915045963, 193627408023613560259659, 198349774506483205473355, 203072140989352850687051, 226683973403701076755531, 231406339886570721969227, 264462905266658238465099, 269185271749527883678795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 168 (v := 10382225958106498123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 122 (v := 2371565467392929104971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 22 (v := 4732748708827751711819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 130 (v := 9455115191697396925515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 134 (v := 14177481674567042139211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 16 (v := 18899848157436687352907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 56 (v := 21261031398871509959755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 66 (v := 23622214640306332566603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 78 (v := 28344581123175977780299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 127 (v := 37789314088915268207691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 119 (v := 42511680571784913421387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 156 (v := 47234047054654558635083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 106 (v := 51956413537524203848779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 168 (v := 75568245951872429917259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 185 (v := 80290612434742075130955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 16 (v := 94457711883351010772043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 64 (v := 99180078366220655985739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 62 (v := 113347177814829591626827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 174 (v := 118069544297699236840523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 74 (v := 151126109677786753336395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 153 (v := 155848476160656398550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 126 (v := 160570842643526043763787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 37 (v := 165293209126395688977483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 106 (v := 188905041540743915045963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 22 (v := 193627408023613560259659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 137 (v := 198349774506483205473355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 17 (v := 203072140989352850687051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 69 (v := 226683973403701076755531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 133 (v := 231406339886570721969227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 39 (v := 264462905266658238465099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 183 (v := 269185271749527883678795) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(11, 12)])]
theorem walked : RowMask.check 10382225958106498123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10382225958106498123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10382225958106498123 keys moves eq walked)
end DeltaLeaf0x17
