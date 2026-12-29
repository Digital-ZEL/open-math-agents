import Batch004
import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch042
import Batch049
import Batch059
import Batch064
import Batch068
import Batch073
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch096
import Batch102
import Batch106
import Batch108
import Batch113
import Batch120
import Batch122
import Batch123
import Batch125
import Batch128
import Batch132
import Batch133
import Batch137
import Batch142
import Batch143
import Batch145
import Batch147
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch156
import Batch159
import Batch160
import Batch161
import Batch165
import Batch166
import Batch179
import Batch180
import Batch188
import Batch193
import Batch197
import Batch203
import Batch206
import Batch209
import Batch233
import Batch243
import Batch247
import Batch248
import Batch251
import Batch255
import Batch260
import Batch262
import Batch263
import Batch284
import Batch288
import Batch291
import Batch292
import Batch294
import Batch296
import Batch297
import Batch305
import Batch311
import Batch314
import Batch316
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x20
def keys : List Nat := [9819817928642561099, 1190411438646053864523, 2371003059363465167947, 4732186300798287774795, 7093369542233110381643, 9454552783667932988491, 11815736025102755595339, 14176919266537578202187, 16538102507972400809035, 18899285749407223415883, 20079877370124634719307, 21260468990842046022731, 23621652232276868629579, 25982835473711691236427, 28344018715146513843275, 30705201956581336450123, 33066385198016159056971, 35427568439450981663819, 37788751680885804270667, 38969343301603215574091, 40149934922320626877515, 42511118163755449484363, 44872301405190272091211, 47233484646625094698059, 49594667888059917304907, 51955851129494739911755, 54317034370929562518603, 56678217612364385125451, 59039400853799207732299, 61400584095234030339147, 63761767336668852945995, 66122950578103675552843, 68484133819538498159691, 70845317060973320766539, 73206500302408143373387, 75567683543842965980235, 80290050026712611193931, 85012416509582256407627, 89734782992451901621323, 94457149475321546835019, 99179515958191192048715, 103901882441060837262411, 108624248923930482476107, 151125547269757289399371, 153486730511192112006219, 155847913752626934613067, 158209096994061757219915, 160570280235496579826763, 162931463476931402433611, 165292646718366225040459, 167653829959801047647307, 188904479132714451108939, 191265662374149273715787, 193626845615584096322635, 195988028857018918929483, 198349212098453741536331, 200710395339888564143179, 203071578581323386750027, 205432761822758209356875, 226683410995671612818507, 231405777478541258032203, 236128143961410903245899, 240850510444280548459595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 147 (v := 9819817928642561099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 120 (v := 1190411438646053864523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 102 (v := 2371003059363465167947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 5 (v := 4732186300798287774795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 25 (v := 7093369542233110381643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 114 (v := 9454552783667932988491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 17 (v := 11815736025102755595339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 125 (v := 14176919266537578202187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 164 (v := 16538102507972400809035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 189 (v := 18899285749407223415883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 7 (v := 20079877370124634719307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 40 (v := 21260468990842046022731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 53 (v := 23621652232276868629579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 145 (v := 25982835473711691236427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 65 (v := 28344018715146513843275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 162 (v := 30705201956581336450123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 63 (v := 33066385198016159056971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 178 (v := 35427568439450981663819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 108 (v := 37788751680885804270667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 71 (v := 38969343301603215574091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 180 (v := 40149934922320626877515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 105 (v := 42511118163755449484363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 154 (v := 44872301405190272091211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 145 (v := 47233484646625094698059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 176 (v := 49594667888059917304907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 102 (v := 51955851129494739911755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 57 (v := 54317034370929562518603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 16 (v := 56678217612364385125451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 53 (v := 59039400853799207732299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 148 (v := 61400584095234030339147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 80 (v := 63761767336668852945995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 150 (v := 66122950578103675552843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 29 (v := 68484133819538498159691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 110 (v := 70845317060973320766539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 161 (v := 73206500302408143373387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 151 (v := 75567683543842965980235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 170 (v := 80290050026712611193931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 1 (v := 85012416509582256407627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 83 (v := 89734782992451901621323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 2 (v := 94457149475321546835019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 54 (v := 99179515958191192048715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 106 (v := 103901882441060837262411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 163 (v := 108624248923930482476107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 54 (v := 151125547269757289399371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 20 (v := 153486730511192112006219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 136 (v := 155847913752626934613067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 161 (v := 158209096994061757219915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 111 (v := 160570280235496579826763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 5 (v := 162931463476931402433611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 30 (v := 165292646718366225040459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 135 (v := 167653829959801047647307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 88 (v := 188904479132714451108939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 126 (v := 191265662374149273715787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 8 (v := 193626845615584096322635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 138 (v := 195988028857018918929483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 126 (v := 198349212098453741536331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 62 (v := 200710395339888564143179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 13 (v := 203071578581323386750027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 72 (v := 205432761822758209356875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 52 (v := 226683410995671612818507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 119 (v := 231405777478541258032203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 123 (v := 236128143961410903245899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 46 (v := 240850510444280548459595) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (784, [(11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 9819817928642561099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9819817928642561099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9819817928642561099 keys moves eq walked)
end FjordLeaf5x20
namespace FjordLeaf5x21
def keys : List Nat := [10396278680945984587, 2371579520115768591435, 4732762761550591198283, 9455129244420236411979, 14177495727289881625675, 18899862210159526839371, 21261045451594349446219, 23622228693029172053067, 28344595175898817266763, 33066961658768462480459, 37789328141638107694155, 40150511383072930301003, 42511694624507752907851, 47234061107377398121547, 51956427590247043335243, 56678794073116688548939, 61401160555986333762635, 66123527038855978976331, 70845893521725624190027, 75568260004595269403723, 80290626487464914617419, 85012992970334559831115, 89735359453204205044811, 94457725936073850258507, 99180092418943495472203, 103902458901813140685899, 108624825384682785899595, 151126123730509592822859, 155848490213379238036555, 160570856696248883250251, 165293223179118528463947, 188905055593466754532427, 193627422076336399746123, 198349788559206044959819, 203072155042075690173515, 226683987456423916241995, 231406353939293561455691, 236128720422163206669387, 240851086905032851883083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 183 (v := 10396278680945984587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 136 (v := 2371579520115768591435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 36 (v := 4732762761550591198283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 141 (v := 9455129244420236411979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 142 (v := 14177495727289881625675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 23 (v := 18899862210159526839371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 63 (v := 21261045451594349446219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 73 (v := 23622228693029172053067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 83 (v := 28344595175898817266763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 68 (v := 33066961658768462480459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 141 (v := 37789328141638107694155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 8 (v := 40150511383072930301003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 132 (v := 42511694624507752907851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 164 (v := 47234061107377398121547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 111 (v := 51956427590247043335243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 27 (v := 56678794073116688548939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 156 (v := 61401160555986333762635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 156 (v := 66123527038855978976331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 112 (v := 70845893521725624190027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 180 (v := 75568260004595269403723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 3 (v := 80290626487464914617419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 8 (v := 85012992970334559831115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 88 (v := 89735359453204205044811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 18 (v := 94457725936073850258507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 65 (v := 99180092418943495472203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 111 (v := 103902458901813140685899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 165 (v := 108624825384682785899595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 89 (v := 151126123730509592822859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 167 (v := 155848490213379238036555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 137 (v := 160570856696248883250251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 45 (v := 165293223179118528463947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 120 (v := 188905055593466754532427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 35 (v := 193627422076336399746123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 145 (v := 198349788559206044959819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 22 (v := 203072155042075690173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 81 (v := 226683987456423916241995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 143 (v := 231406353939293561455691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 130 (v := 236128720422163206669387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 51 (v := 240851086905032851883083) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 10396278680945984587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10396278680945984587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10396278680945984587 keys moves eq walked)
end FjordLeaf5x21
namespace FjordLeaf5x22
def keys : List Nat := [10972739433249408075, 1191564360150660711499, 2372155980868072014923, 3552747601585483318347, 4733339222302894621771, 5913930843020305925195, 7094522463737717228619, 9455705705172539835467, 11816888946607362442315, 14178072188042185049163, 16539255429477007656011, 18900438670911830262859, 20081030291629241566283, 21261621912346652869707, 22442213533064064173131, 23622805153781475476555, 24803396774498886779979, 25983988395216298083403, 28345171636651120690251, 30706354878085943297099, 33067538119520765903947, 35428721360955588510795, 37789904602390411117643, 38970496223107822421067, 40151087843825233724491, 41331679464542645027915, 42512271085260056331339, 43692862705977467634763, 44873454326694878938187, 47234637568129701545035, 49595820809564524151883, 51957004050999346758731, 54318187292434169365579, 56679370533868991972427, 57859962154586403275851, 59040553775303814579275, 61401737016738637186123, 62582328637456048489547, 63762920258173459792971, 66124103499608282399819, 68485286741043105006667, 70846469982477927613515, 73207653223912750220363, 75568836465347572827211, 80291202948217218040907, 85013569431086863254603, 89735935913956508468299, 94458302396826153681995, 99180668879695798895691, 103903035362565444109387, 108625401845435089323083, 151126700191261896246347, 155849066674131541460043, 160571433157001186673739, 165293799639870831887435, 188905632054219057955915, 193627998537088703169611, 198350365019958348383307, 203072731502827993597003, 226684563917176219665483, 231406930400045864879179, 236129296882915510092875, 240851663365785155306571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 30 (v := 10972739433249408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 157 (v := 1191564360150660711499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 170 (v := 2372155980868072014923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 114 (v := 3552747601585483318347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 69 (v := 4733339222302894621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 82 (v := 5913930843020305925195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 56 (v := 7094522463737717228619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 175 (v := 9455705705172539835467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 50 (v := 11816888946607362442315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 162 (v := 14178072188042185049163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 181 (v := 16539255429477007656011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 49 (v := 18900438670911830262859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 27 (v := 20081030291629241566283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 89 (v := 21261621912346652869707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 176 (v := 22442213533064064173131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 91 (v := 23622805153781475476555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 29 (v := 24803396774498886779979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 156 (v := 25983988395216298083403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 105 (v := 28345171636651120690251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 178 (v := 30706354878085943297099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 76 (v := 33067538119520765903947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 183 (v := 35428721360955588510795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 174 (v := 37789904602390411117643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 85 (v := 38970496223107822421067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 28 (v := 40151087843825233724491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 147 (v := 41331679464542645027915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 160 (v := 42512271085260056331339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 41 (v := 43692862705977467634763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 170 (v := 44873454326694878938187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 189 (v := 47234637568129701545035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 1 (v := 49595820809564524151883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 123 (v := 51957004050999346758731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 63 (v := 54318187292434169365579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 36 (v := 56679370533868991972427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 59 (v := 57859962154586403275851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 61 (v := 59040553775303814579275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 161 (v := 61401737016738637186123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 166 (v := 62582328637456048489547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 82 (v := 63762920258173459792971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 161 (v := 66124103499608282399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 34 (v := 68485286741043105006667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 114 (v := 70846469982477927613515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 163 (v := 73207653223912750220363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 18 (v := 75568836465347572827211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 30 (v := 80291202948217218040907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 18 (v := 85013569431086863254603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 93 (v := 89735935913956508468299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 37 (v := 94458302396826153681995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 80 (v := 99180668879695798895691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 117 (v := 103903035362565444109387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 167 (v := 108625401845435089323083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 125 (v := 151126700191261896246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 6 (v := 155849066674131541460043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 168 (v := 160571433157001186673739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 63 (v := 165293799639870831887435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 146 (v := 188905632054219057955915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 56 (v := 193627998537088703169611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 165 (v := 198350365019958348383307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 28 (v := 203072731502827993597003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 109 (v := 226684563917176219665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 169 (v := 231406930400045864879179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 140 (v := 236129296882915510092875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 55 (v := 240851663365785155306571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (368, [(11, 12)]), (624, [(11, 12)]), (816, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 10972739433249408075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10972739433249408075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10972739433249408075 keys moves eq walked)
end FjordLeaf5x22
