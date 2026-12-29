import Batch004
import Batch005
import Batch012
import Batch015
import Batch021
import Batch025
import Batch027
import Batch031
import Batch032
import Batch038
import Batch042
import Batch045
import Batch049
import Batch054
import Batch055
import Batch058
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch073
import Batch074
import Batch078
import Batch083
import Batch085
import Batch088
import Batch092
import Batch096
import Batch099
import Batch102
import Batch106
import Batch108
import Batch113
import Batch119
import Batch120
import Batch122
import Batch123
import Batch125
import Batch128
import Batch132
import Batch133
import Batch135
import Batch137
import Batch141
import Batch142
import Batch144
import Batch145
import Batch146
import Batch147
import Batch165
import Batch166
import Batch175
import Batch179
import Batch180
import Batch185
import Batch196
import Batch197
import Batch201
import Batch203
import Batch205
import Batch233
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch253
import Batch255
import Batch258
import Batch259
import Batch261
import Batch262
import Batch263
import Batch264
import Batch284
import Batch287
import Batch288
import Batch289
import Batch290
import Batch291
import Batch292
import Batch294
import Batch295
import Batch296
import Batch297
import Batch305
import Batch309
import Batch311
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x22
def keys : List Nat := [9246752331830592587, 18898712683810411447371, 37788178615288992302155, 75567110478246154011723, 151124974204160477430859, 188903906067117639140427, 226682837930074800849995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 91 (v := 9246752331830592587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 152 (v := 18898712683810411447371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 56 (v := 37788178615288992302155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 101 (v := 75567110478246154011723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 1 (v := 151124974204160477430859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 38 (v := 188903906067117639140427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 3 (v := 226682837930074800849995) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9246752331830592587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9246752331830592587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9246752331830592587 keys moves eq walked)
end FjordLeaf0x22
namespace FjordLeaf0x23
def keys : List Nat := [9534982707982304331, 599830793066687956043, 1190126603425393607755, 2370718224142804911179, 3551309844860216214603, 4731901465577627518027, 5912493086295038821451, 7093084707012450124875, 8273676327729861428299, 9454267948447272731723, 10634859569164684035147, 11815451189882095338571, 12996042810599506641995, 14176634431316917945419, 15357226052034329248843, 16537817672751740552267, 17718409293469151855691, 18899000914186563159115, 19489296724545268810827, 21260184155621385765963, 23621367397056208372811, 25982550638491030979659, 28343733879925853586507, 30704917121360676193355, 33066100362795498800203, 35427283604230321407051, 37788466845665144013899, 38378762656023849665611, 38969058466382555317323, 40149650087099966620747, 41330241707817377924171, 42510833328534789227595, 43691424949252200531019, 44872016569969611834443, 46052608190687023137867, 47233199811404434441291, 48413791432121845744715, 49594383052839257048139, 50774974673556668351563, 51955566294274079654987, 53136157914991490958411, 54316749535708902261835, 75567398708622305723467, 77928581950057128330315, 80289765191491950937163, 82650948432926773544011, 94456864640100886578251, 96818047881535709185099, 99179231122970531791947, 101540414364405354398795, 151125262434536629142603, 152305854055254040446027, 153486445675971451749451, 154667037296688863052875, 155847628917406274356299, 157028220538123685659723, 158208812158841096963147, 159389403779558508266571, 160569995400275919569995, 161750587020993330873419, 162931178641710742176843, 164111770262428153480267, 165292361883145564783691, 166472953503862976087115, 167653545124580387390539, 168834136745297798693963, 188904194297493790852171, 190084785918211202155595, 191265377538928613459019, 192445969159646024762443, 193626560780363436065867, 194807152401080847369291, 195987744021798258672715, 198348927263233081279563, 199529518883950492582987, 200710110504667903886411, 203071293746102726493259, 226683126160450952561739, 229044309401885775168587, 231405492643320597775435, 233766675884755420382283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 117 (v := 9534982707982304331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 88 (v := 599830793066687956043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 93 (v := 1190126603425393607755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 72 (v := 2370718224142804911179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 81 (v := 3551309844860216214603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 172 (v := 4731901465577627518027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 52 (v := 5912493086295038821451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 4 (v := 7093084707012450124875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 143 (v := 8273676327729861428299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 89 (v := 9454267948447272731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 131 (v := 10634859569164684035147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 188 (v := 11815451189882095338571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 56 (v := 12996042810599506641995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 111 (v := 14176634431316917945419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 33 (v := 15357226052034329248843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 155 (v := 16537817672751740552267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 49 (v := 17718409293469151855691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 171 (v := 18899000914186563159115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 110 (v := 19489296724545268810827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 26 (v := 21260184155621385765963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 40 (v := 23621367397056208372811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 139 (v := 25982550638491030979659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 52 (v := 28343733879925853586507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 153 (v := 30704917121360676193355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 59 (v := 33066100362795498800203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 175 (v := 35427283604230321407051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 80 (v := 37788466845665144013899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 51 (v := 38378762656023849665611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 61 (v := 38969058466382555317323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 164 (v := 40149650087099966620747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 136 (v := 41330241707817377924171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 81 (v := 42510833328534789227595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 29 (v := 43691424949252200531019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 143 (v := 44872016569969611834443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 64 (v := 46052608190687023137867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 125 (v := 47233199811404434441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 80 (v := 48413791432121845744715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 166 (v := 49594383052839257048139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 94 (v := 50774974673556668351563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 97 (v := 51955566294274079654987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 128 (v := 53136157914991490958411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 56 (v := 54316749535708902261835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 124 (v := 75567398708622305723467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 73 (v := 77928581950057128330315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 146 (v := 80289765191491950937163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 90 (v := 82650948432926773544011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 180 (v := 94456864640100886578251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 81 (v := 96818047881535709185099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 43 (v := 99179231122970531791947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 59 (v := 101540414364405354398795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 25 (v := 151125262434536629142603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 155 (v := 152305854055254040446027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 183 (v := 153486445675971451749451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 40 (v := 154667037296688863052875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 111 (v := 155847628917406274356299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 88 (v := 157028220538123685659723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 140 (v := 158208812158841096963147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 0 (v := 159389403779558508266571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 86 (v := 160569995400275919569995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 150 (v := 161750587020993330873419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 176 (v := 162931178641710742176843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 6 (v := 164111770262428153480267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 16 (v := 165292361883145564783691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 26 (v := 166472953503862976087115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 126 (v := 167653545124580387390539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 16 (v := 168834136745297798693963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 61 (v := 188904194297493790852171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 134 (v := 190084785918211202155595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 110 (v := 191265377538928613459019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 68 (v := 192445969159646024762443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 177 (v := 193626560780363436065867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 32 (v := 194807152401080847369291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 127 (v := 195987744021798258672715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 106 (v := 198348927263233081279563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 149 (v := 199529518883950492582987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 52 (v := 200710110504667903886411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 8 (v := 203071293746102726493259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 25 (v := 226683126160450952561739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 115 (v := 229044309401885775168587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 95 (v := 231405492643320597775435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 65 (v := 233766675884755420382283) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (664, [(11, 12)]), (680, [(11, 12)]), (696, [(11, 12)]), (752, [(0, 12), (1, 4), (2, 9), (3, 7), (4, 5), (5, 6), (6, 10), (7, 8), (8, 12), (11, 12)]), (2672, [(0, 12), (1, 4), (2, 9), (3, 11), (4, 5), (5, 6), (6, 8), (7, 10), (8, 12), (10, 12)]), (2736, [(0, 12), (1, 4), (2, 9), (3, 7), (4, 5), (5, 11), (6, 10), (7, 8), (8, 12), (9, 11), (10, 11), (11, 12)]), (2768, [(0, 12), (1, 4), (2, 9), (3, 7), (4, 6), (5, 11), (6, 10), (7, 8), (8, 12), (9, 10), (11, 12)]), (2784, [(0, 12), (1, 6), (2, 7), (3, 9), (4, 11), (6, 7), (8, 9), (9, 10), (10, 12)])]
theorem walked : RowMask.check 9534982707982304331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9534982707982304331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9534982707982304331 keys moves eq walked)
end FjordLeaf0x23
namespace FjordLeaf0x24
def keys : List Nat := [10399673836437439563, 2371582915271260046411, 4732766156706082653259, 9455132639575727866955, 14177499122445373080651, 18899865605315018294347, 21261048846749840901195, 23622232088184663508043, 28344598571054308721739, 33066965053923953935435, 37789331536793599149131, 40150514778228421755979, 42511698019663244362827, 47234064502532889576523, 51956430985402534790219, 75568263399750760858699, 77929446641185583465547, 80290629882620406072395, 94457729331229341713483, 99180095814098986927179, 151126127125665084277835, 155848493608534729491531, 160570860091404374705227, 165293226574274019918923, 188905058988622245987403, 193627425471491891201099, 198349791954361536414795, 203072158437231181628491, 226683990851579407696971, 231406357334449052910667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 184 (v := 10399673836437439563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 137 (v := 2371582915271260046411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 37 (v := 4732766156706082653259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 142 (v := 9455132639575727866955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 143 (v := 14177499122445373080651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 24 (v := 18899865605315018294347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 64 (v := 21261048846749840901195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 74 (v := 23622232088184663508043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 84 (v := 28344598571054308721739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 69 (v := 33066965053923953935435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 142 (v := 37789331536793599149131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 9 (v := 40150514778228421755979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 133 (v := 42511698019663244362827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 165 (v := 47234064502532889576523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 112 (v := 51956430985402534790219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 181 (v := 75568263399750760858699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 96 (v := 77929446641185583465547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 4 (v := 80290629882620406072395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 19 (v := 94457729331229341713483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 66 (v := 99180095814098986927179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 90 (v := 151126127125665084277835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 168 (v := 155848493608534729491531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 138 (v := 160570860091404374705227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 46 (v := 165293226574274019918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 121 (v := 188905058988622245987403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 36 (v := 193627425471491891201099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 146 (v := 198349791954361536414795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 23 (v := 203072158437231181628491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 82 (v := 226683990851579407696971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 144 (v := 231406357334449052910667) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 10399673836437439563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10399673836437439563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10399673836437439563 keys moves eq walked)
end FjordLeaf0x24
namespace FjordLeaf0x25
def keys : List Nat := [10687904212589151307, 600983714571294803019, 1191279524930000454731, 2371871145647411758155, 2962166956006117409867, 3552462766364823061579, 4733054387082234365003, 5913646007799645668427, 7094237628517056971851, 8274829249234468275275, 9455420869951879578699, 10045716680310585230411, 10636012490669290882123, 11816604111386702185547, 12997195732104113488971, 14177787352821524792395, 15358378973538936095819, 16538970594256347399243, 17719562214973758702667, 18900153835691170006091, 19490449646049875657803, 21261337077125992612939, 21851632887484698264651, 23622520318560815219787, 25983703559995637826635, 28344886801430460433483, 28935182611789166085195, 30706070042865283040331, 33067253284300105647179, 35428436525734928254027, 37789619767169750860875, 38379915577528456512587, 38970211387887162164299, 40150803008604573467723, 40741098818963279119435, 41331394629321984771147, 42511986250039396074571, 43692577870756807377995, 44873169491474218681419, 46053761112191629984843, 47234352732909041288267, 47824648543267746939979, 48414944353626452591691, 49595535974343863895115, 50776127595061275198539, 51956719215778686501963, 53137310836496097805387, 54317902457213509108811, 75568551630126912570443, 77929734871561735177291, 80290918112996557784139, 82652101354431380390987, 94458017561605493425227, 96819200803040316032075, 99180384044475138638923, 101541567285909961245771, 151126415356041235989579, 152307006976758647293003, 155848781838910881203275, 157029373459628292506699, 160571148321780526416971, 161751739942497937720395, 165293514804650171630667, 166474106425367582934091, 188905347218998397699147, 190085938839715809002571, 193627713701868042912843, 194808305322585454216267, 198350080184737688126539, 199530671805455099429963, 203072446667607333340235, 226684279081955559408715, 231406645564825204622411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 7 (v := 10687904212589151307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 95 (v := 600983714571294803019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 138 (v := 1191279524930000454731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 152 (v := 2371871145647411758155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 136 (v := 2962166956006117409867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 98 (v := 3552462766364823061579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 49 (v := 4733054387082234365003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 67 (v := 5913646007799645668427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 40 (v := 7094237628517056971851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 153 (v := 8274829249234468275275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 156 (v := 9455420869951879578699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 66 (v := 10045716680310585230411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 139 (v := 10636012490669290882123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 35 (v := 11816604111386702185547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 64 (v := 12997195732104113488971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 151 (v := 14177787352821524792395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 39 (v := 15358378973538936095819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 175 (v := 16538970594256347399243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 53 (v := 17719562214973758702667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 35 (v := 18900153835691170006091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 117 (v := 19490449646049875657803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 76 (v := 21261337077125992612939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 56 (v := 21851632887484698264651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 82 (v := 23622520318560815219787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 150 (v := 25983703559995637826635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 95 (v := 28344886801430460433483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 166 (v := 28935182611789166085195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 170 (v := 30706070042865283040331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 73 (v := 33067253284300105647179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 180 (v := 35428436525734928254027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 155 (v := 37789619767169750860875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 58 (v := 38379915577528456512587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 79 (v := 38970211387887162164299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 19 (v := 40150803008604573467723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 68 (v := 40741098818963279119435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 144 (v := 41331394629321984771147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 144 (v := 42511986250039396074571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 37 (v := 43692577870756807377995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 163 (v := 44873169491474218681419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 68 (v := 46053761112191629984843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 176 (v := 47234352732909041288267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 30 (v := 47824648543267746939979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 85 (v := 48414944353626452591691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 187 (v := 49595535974343863895115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 97 (v := 50776127595061275198539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 120 (v := 51956719215778686501963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 130 (v := 53137310836496097805387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 62 (v := 54317902457213509108811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 0 (v := 75568551630126912570443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 102 (v := 77929734871561735177291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 14 (v := 80290918112996557784139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 102 (v := 82652101354431380390987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 26 (v := 94458017561605493425227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 90 (v := 96819200803040316032075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 72 (v := 99180384044475138638923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 65 (v := 101541567285909961245771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 103 (v := 151126415356041235989579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 168 (v := 152307006976758647293003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 179 (v := 155848781838910881203275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 99 (v := 157029373459628292506699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 150 (v := 160571148321780526416971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 156 (v := 161751739942497937720395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 53 (v := 165293514804650171630667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 30 (v := 166474106425367582934091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 131 (v := 188905347218998397699147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 142 (v := 190085938839715809002571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 44 (v := 193627713701868042912843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 39 (v := 194808305322585454216267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 154 (v := 198350080184737688126539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 153 (v := 199530671805455099429963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 27 (v := 203072446667607333340235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 91 (v := 226684279081955559408715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 153 (v := 231406645564825204622411) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (424, [(11, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (664, [(11, 12)]), (680, [(11, 12)]), (696, [(11, 12)]), (752, [(0, 12), (1, 4), (2, 9), (3, 7), (4, 5), (5, 6), (6, 10), (7, 8), (8, 12), (11, 12)]), (2768, [(0, 12), (1, 4), (2, 9), (3, 7), (4, 6), (5, 11), (6, 10), (7, 8), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 10687904212589151307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10687904212589151307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10687904212589151307 keys moves eq walked)
end FjordLeaf0x25
