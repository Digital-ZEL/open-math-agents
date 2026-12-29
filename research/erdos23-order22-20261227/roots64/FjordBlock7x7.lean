import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch026
import Batch029
import Batch036
import Batch040
import Batch044
import Batch046
import Batch057
import Batch063
import Batch067
import Batch070
import Batch078
import Batch086
import Batch090
import Batch094
import Batch105
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
import Batch159
import Batch160
import Batch162
import Batch171
import Batch174
import Batch176
import Batch177
import Batch183
import Batch184
import Batch186
import Batch191
import Batch192
import Batch194
import Batch195
import Batch199
import Batch202
import Batch204
import Batch205
import Batch209
import Batch224
import Batch225
import Batch226
import Batch227
import Batch229
import Batch242
import Batch246
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch272
import Batch275
import Batch279
import Batch297
import Batch299
import Batch300
import Batch301
import Batch302
import Batch309
import Batch310
import Batch313
import Batch315
import Batch316
import Batch319
import Batch320
import Batch321
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x6
def keys : List Nat := [865045593779635275, 591160855952485286987, 1181456666311190938699, 1771752476669896590411, 2362048287028602242123, 2952344097387307893835, 3542639907746013545547, 4723231528463424848971, 5313527338822130500683, 5903823149180836152395, 7084414769898247455819, 7674710580256953107531, 8265006390615658759243, 9445598011333070062667, 11806781252767892669515, 14167964494202715276363, 16529147735637537883211, 18890330977072360490059, 19480626787431066141771, 20070922597789771793483, 23612697459942005703755, 24202993270300711355467, 24793289080659417007179, 28335063942811650917451, 33057430425681296131147, 56669262840029522199627, 57259558650388227851339, 57849854460746933503051, 61391629322899167413323, 61981925133257873065035, 62572220943616578716747, 66113995805768812627019, 70836362288638457840715, 75558728771508103054411, 76739320392225514357835, 77919912012942925661259, 79100503633660336964683, 80281095254377748268107, 81461686875095159571531, 82642278495812570874955, 83822870116529982178379, 85003461737247393481803, 87364644978682216088651, 89725828220117038695499, 92087011461551861302347, 94448194702986683909195, 95628786323704095212619, 99170561185856329122891, 100351152806573740426315, 103892927668725974336587, 108615294151595619550283, 132227126565943845618763, 133407718186661256922187, 136949493048813490832459, 138130084669530902135883, 141671859531683136046155, 146394226014552781259851, 151116592497422426473547, 153477775738857249080395, 155838958980292071687243, 158200142221726894294091, 160561325463161716900939, 162922508704596539507787, 165283691946031362114635, 167644875187466184721483, 170006058428901007328331, 174728424911770652542027, 179450791394640297755723, 184173157877509942969419, 207784990291858169037899, 212507356774727814251595, 217229723257597459465291, 221952089740467104678987, 226674456223336749892683, 229035639464771572499531, 231396822706206395106379, 233758005947641217713227, 236119189189076040320075, 238480372430510862926923, 240841555671945685533771, 243202738913380508140619, 245563922154815330747467, 250286288637684975961163, 255008655120554621174859, 259731021603424266388555, 283342854017772492457035, 288065220500642137670731, 292787586983511782884427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 167 (v := 865045593779635275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 178 (v := 591160855952485286987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 126 (v := 1181456666311190938699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 15 (v := 1771752476669896590411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 164 (v := 2362048287028602242123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 76 (v := 2952344097387307893835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 31 (v := 3542639907746013545547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 50 (v := 4723231528463424848971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 46 (v := 5313527338822130500683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 176 (v := 5903823149180836152395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 51 (v := 7084414769898247455819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 99 (v := 7674710580256953107531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 189 (v := 8265006390615658759243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 166 (v := 9445598011333070062667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 49 (v := 11806781252767892669515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 49 (v := 14167964494202715276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 184 (v := 16529147735637537883211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 177 (v := 18890330977072360490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 76 (v := 19480626787431066141771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 176 (v := 20070922597789771793483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 114 (v := 23612697459942005703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 57 (v := 24202993270300711355467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 97 (v := 24793289080659417007179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 46 (v := 28335063942811650917451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 91 (v := 33057430425681296131147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 4 (v := 56669262840029522199627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 161 (v := 57259558650388227851339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 14 (v := 57849854460746933503051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 29 (v := 61391629322899167413323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 114 (v := 61981925133257873065035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 137 (v := 62572220943616578716747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 167 (v := 66113995805768812627019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 190 (v := 70836362288638457840715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 117 (v := 75558728771508103054411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 139 (v := 76739320392225514357835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 107 (v := 77919912012942925661259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 184 (v := 79100503633660336964683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 150 (v := 80281095254377748268107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 71 (v := 81461686875095159571531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 188 (v := 82642278495812570874955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 63 (v := 83822870116529982178379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 147 (v := 85003461737247393481803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 127 (v := 87364644978682216088651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 154 (v := 89725828220117038695499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 136 (v := 92087011461551861302347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 67 (v := 94448194702986683909195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 155 (v := 95628786323704095212619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 60 (v := 99170561185856329122891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 107 (v := 100351152806573740426315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 125 (v := 103892927668725974336587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 65 (v := 108615294151595619550283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 97 (v := 132227126565943845618763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 63 (v := 133407718186661256922187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 116 (v := 136949493048813490832459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 23 (v := 138130084669530902135883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 71 (v := 141671859531683136046155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 155 (v := 146394226014552781259851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 103 (v := 151116592497422426473547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 20 (v := 153477775738857249080395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 24 (v := 155838958980292071687243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 65 (v := 158200142221726894294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 135 (v := 160561325463161716900939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 93 (v := 162922508704596539507787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 98 (v := 165283691946031362114635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 103 (v := 167644875187466184721483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 107 (v := 170006058428901007328331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 38 (v := 174728424911770652542027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 77 (v := 179450791394640297755723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 142 (v := 184173157877509942969419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 108 (v := 207784990291858169037899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 81 (v := 212507356774727814251595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 34 (v := 217229723257597459465291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 68 (v := 221952089740467104678987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 32 (v := 226674456223336749892683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 52 (v := 229035639464771572499531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 77 (v := 231396822706206395106379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 39 (v := 233758005947641217713227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 150 (v := 236119189189076040320075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 127 (v := 238480372430510862926923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 189 (v := 240841555671945685533771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 104 (v := 243202738913380508140619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 163 (v := 245563922154815330747467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 87 (v := 250286288637684975961163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 90 (v := 255008655120554621174859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 130 (v := 259731021603424266388555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 49 (v := 283342854017772492457035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 124 (v := 288065220500642137670731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 168 (v := 292787586983511782884427) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (280, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(11, 12)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (792, [(11, 12)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 865045593779635275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 865045593779635275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 865045593779635275 keys moves eq walked)
end FjordLeaf7x6
namespace FjordLeaf7x7
def keys : List Nat := [1153275969931347019, 2362336517404753953867, 4723519758839576560715, 9445886241709221774411, 14168252724578866988107, 18890619207448512201803, 23612985690318157415499, 28335352173187802629195, 33057718656057447842891, 56669551070405673911371, 61391917553275319125067, 66114284036144964338763, 70836650519014609552459, 75559017001884254766155, 80281383484753899979851, 85003749967623545193547, 89726116450493190407243, 94448482933362835620939, 99170849416232480834635, 103893215899102126048331, 108615582381971771262027, 132227414796319997330507, 136949781279189642544203, 141672147762059287757899, 146394514244928932971595, 151116880727798578185291, 155839247210668223398987, 160561613693537868612683, 165283980176407513826379, 170006346659277159040075, 174728713142146804253771, 179451079625016449467467, 184173446107886094681163, 207785278522234320749643, 212507645005103965963339, 217230011487973611177035, 221952377970843256390731, 226674744453712901604427, 231397110936582546818123, 236119477419452192031819, 240841843902321837245515, 245564210385191482459211, 250286576868061127672907, 255008943350930772886603, 259731309833800418100299, 283343142248148644168779, 288065508731018289382475, 292787875213887934596171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 187 (v := 1153275969931347019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 184 (v := 2362336517404753953867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 66 (v := 4723519758839576560715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 184 (v := 9445886241709221774411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 63 (v := 14168252724578866988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 189 (v := 18890619207448512201803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 123 (v := 23612985690318157415499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 63 (v := 28335352173187802629195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 104 (v := 33057718656057447842891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 8 (v := 56669551070405673911371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 31 (v := 61391917553275319125067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 176 (v := 66114284036144964338763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 4 (v := 70836650519014609552459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 134 (v := 75559017001884254766155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 164 (v := 80281383484753899979851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 160 (v := 85003749967623545193547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 161 (v := 89726116450493190407243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 76 (v := 94448482933362835620939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 66 (v := 99170849416232480834635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 135 (v := 103893215899102126048331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 71 (v := 108615582381971771262027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 98 (v := 132227414796319997330507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 117 (v := 136949781279189642544203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 76 (v := 141672147762059287757899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 159 (v := 146394514244928932971595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 122 (v := 151116880727798578185291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 40 (v := 155839247210668223398987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 152 (v := 160561613693537868612683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 112 (v := 165283980176407513826379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 119 (v := 170006346659277159040075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 47 (v := 174728713142146804253771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 93 (v := 179451079625016449467467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 153 (v := 184173446107886094681163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 112 (v := 207785278522234320749643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 83 (v := 212507645005103965963339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 43 (v := 217230011487973611177035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 74 (v := 221952377970843256390731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 48 (v := 226674744453712901604427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 89 (v := 231397110936582546818123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 163 (v := 236119477419452192031819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 4 (v := 240841843902321837245515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 169 (v := 245564210385191482459211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 91 (v := 250286576868061127672907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 100 (v := 255008943350930772886603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 136 (v := 259731309833800418100299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 50 (v := 283343142248148644168779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 125 (v := 288065508731018289382475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 173 (v := 292787875213887934596171) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1153275969931347019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1153275969931347019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1153275969931347019 keys moves eq walked)
end FjordLeaf7x7
