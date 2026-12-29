import Batch001
import Batch012
import Batch013
import Batch014
import Batch019
import Batch025
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch045
import Batch047
import Batch057
import Batch063
import Batch068
import Batch071
import Batch079
import Batch081
import Batch085
import Batch086
import Batch087
import Batch090
import Batch092
import Batch093
import Batch094
import Batch101
import Batch105
import Batch108
import Batch110
import Batch118
import Batch119
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch133
import Batch135
import Batch136
import Batch142
import Batch144
import Batch145
import Batch146
import Batch147
import Batch148
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch178
import Batch186
import Batch187
import Batch192
import Batch193
import Batch195
import Batch202
import Batch205
import Batch209
import Batch230
import Batch240
import Batch246
import Batch250
import Batch254
import Batch261
import Batch264
import Batch265
import Batch269
import Batch272
import Batch274
import Batch275
import Batch279
import Batch280
import Batch281
import Batch287
import Batch290
import Batch292
import Batch293
import Batch296
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import Batch302
import Batch310
import Batch313
import Batch314
import Batch316
import Batch317
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x5
def keys : List Nat := [1461137020242920523, 591756947378948572235, 1182052757737654223947, 2362644378455065527371, 2952940188813771179083, 3543235999172476830795, 4723827619889888134219, 5314123430248593785931, 5904419240607299437643, 7085010861324710741067, 8265602482042122044491, 9446194102759533347915, 11807377344194355954763, 14168560585629178561611, 16529743827064001168459, 18890927068498823775307, 20071518689216235078731, 21252110309933646382155, 22432701930651057685579, 23613293551368468989003, 24793885172085880292427, 25974476792803291595851, 27155068413520702899275, 28335660034238114202699, 30696843275672936809547, 33058026517107759416395, 35419209758542582023243, 37780392999977404630091, 38370688810336110281803, 38960984620694815933515, 40141576241412227236939, 41322167862129638540363, 42502759482847049843787, 43093055293205755495499, 43683351103564461147211, 44863942724281872450635, 46044534344999283754059, 47225125965716695057483, 49586309207151517664331, 51947492448586340271179, 54308675690021162878027, 56669858931455985484875, 57850450552173396788299, 59031042172890808091723, 60211633793608219395147, 61392225414325630698571, 62572817035043042001995, 63753408655760453305419, 64934000276477864608843, 66114591897195275912267, 68475775138630098519115, 70836958380064921125963, 73198141621499743732811, 75559324862934566339659, 80281691345804211553355, 85004057828673856767051, 89726424311543501980747, 94448790794413147194443, 99171157277282792408139, 103893523760152437621835, 108615890243022082835531, 151117188588848889758795, 152297780209566301062219, 155839555071718534972491, 157020146692435946275915, 160561921554588180186187, 165284288037457825399883, 170006654520327470613579, 171187246141044881917003, 174729021003197115827275, 175909612623914527130699, 179451387486066761040971, 184173753968936406254667, 188896120451806051468363, 190076712072523462771787, 193618486934675696682059, 194799078555393107985483, 198340853417545341895755, 203063219900414987109451, 207785586383284632323147, 208966178004002043626571, 212507952866154277536843, 213688544486871688840267, 217230319349023922750539, 221952685831893567964235, 226675052314763213177931, 231397418797632858391627, 236119785280502503605323, 240842151763372148819019, 245564518246241794032715, 250286884729111439246411, 255009251211981084460107, 259731617694850729673803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 68 (v := 1461137020242920523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 13 (v := 591756947378948572235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 162 (v := 1182052757737654223947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 62 (v := 2362644378455065527371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 99 (v := 2952940188813771179083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 66 (v := 3543235999172476830795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 135 (v := 4723827619889888134219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 62 (v := 5314123430248593785931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 15 (v := 5904419240607299437643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 91 (v := 7085010861324710741067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 21 (v := 8265602482042122044491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 48 (v := 9446194102759533347915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 84 (v := 11807377344194355954763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 108 (v := 14168560585629178561611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 26 (v := 16529743827064001168459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 53 (v := 18890927068498823775307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 3 (v := 20071518689216235078731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 129 (v := 21252110309933646382155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 92 (v := 22432701930651057685579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 170 (v := 23613293551368468989003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 112 (v := 24793885172085880292427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 1 (v := 25974476792803291595851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 109 (v := 27155068413520702899275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 111 (v := 28335660034238114202699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 159 (v := 30696843275672936809547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 133 (v := 33058026517107759416395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 104 (v := 35419209758542582023243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 134 (v := 37780392999977404630091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 178 (v := 38370688810336110281803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 163 (v := 38960984620694815933515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 117 (v := 40141576241412227236939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 104 (v := 41322167862129638540363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 149 (v := 42502759482847049843787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 114 (v := 43093055293205755495499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 172 (v := 43683351103564461147211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 186 (v := 44863942724281872450635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 46 (v := 46044534344999283754059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 27 (v := 47225125965716695057483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 12 (v := 49586309207151517664331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 181 (v := 51947492448586340271179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 187 (v := 54308675690021162878027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 28 (v := 56669858931455985484875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 19 (v := 57850450552173396788299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 164 (v := 59031042172890808091723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 175 (v := 60211633793608219395147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 47 (v := 61392225414325630698571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 141 (v := 62572817035043042001995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 37 (v := 63753408655760453305419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 127 (v := 64934000276477864608843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 3 (v := 66114591897195275912267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 140 (v := 68475775138630098519115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 20 (v := 70836958380064921125963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 110 (v := 73198141621499743732811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 0 (v := 75559324862934566339659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 21 (v := 80281691345804211553355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 185 (v := 85004057828673856767051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 183 (v := 89726424311543501980747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 103 (v := 94448790794413147194443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 88 (v := 99171157277282792408139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 155 (v := 103893523760152437621835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 87 (v := 108615890243022082835531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 3 (v := 151117188588848889758795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 64 (v := 152297780209566301062219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 109 (v := 155839555071718534972491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 36 (v := 157020146692435946275915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 16 (v := 160561921554588180186187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 157 (v := 165284288037457825399883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 175 (v := 170006654520327470613579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 169 (v := 171187246141044881917003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 94 (v := 174729021003197115827275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 14 (v := 175909612623914527130699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 141 (v := 179451387486066761040971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 182 (v := 184173753968936406254667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 137 (v := 188896120451806051468363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 104 (v := 190076712072523462771787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 20 (v := 193618486934675696682059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 15 (v := 194799078555393107985483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 123 (v := 198340853417545341895755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 175 (v := 203063219900414987109451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 132 (v := 207785586383284632323147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 181 (v := 208966178004002043626571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 99 (v := 212507952866154277536843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 166 (v := 213688544486871688840267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 62 (v := 217230319349023922750539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 88 (v := 221952685831893567964235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 105 (v := 226675052314763213177931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 135 (v := 231397418797632858391627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 188 (v := 236119785280502503605323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 25 (v := 240842151763372148819019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 4 (v := 245564518246241794032715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 113 (v := 250286884729111439246411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 120 (v := 255009251211981084460107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 147 (v := 259731617694850729673803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 1461137020242920523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1461137020242920523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1461137020242920523 keys moves eq walked)
end FjordLeaf5x5
namespace FjordLeaf5x6
def keys : List Nat := [1749367396394632267, 1182340988113805935691, 2362932608831217239115, 3543524229548628542539, 4724115850266039845963, 5904707470983451149387, 7085299091700862452811, 9446482333135685059659, 11807665574570507666507, 14168848816005330273355, 16530032057440152880203, 18891215298874975487051, 20071806919592386790475, 21252398540309798093899, 23613581781744620700747, 24794173402462032004171, 25974765023179443307595, 28335948264614265914443, 30697131506049088521291, 33058314747483911128139, 35419497988918733734987, 37780681230353556341835, 38961272851070967645259, 40141864471788378948683, 42503047713223201555531, 43683639333940612858955, 44864230954658024162379, 47225414196092846769227, 49586597437527669376075, 51947780678962491982923, 54308963920397314589771, 56670147161832137196619, 57850738782549548500043, 59031330403266959803467, 61392513644701782410315, 62573105265419193713739, 63753696886136605017163, 66114880127571427624011, 68476063369006250230859, 70837246610441072837707, 73198429851875895444555, 75559613093310718051403, 80281979576180363265099, 85004346059050008478795, 89726712541919653692491, 94449079024789298906187, 99171445507658944119883, 103893811990528589333579, 108616178473398234547275, 151117476819225041470539, 155839843302094686684235, 160562209784964331897931, 165284576267833977111627, 170006942750703622325323, 174729309233573267539019, 179451675716442912752715, 184174042199312557966411, 188896408682182203180107, 193618775165051848393803, 198341141647921493607499, 203063508130791138821195, 207785874613660784034891, 212508241096530429248587, 217230607579400074462283, 221952974062269719675979, 226675340545139364889675, 231397707028009010103371, 236120073510878655317067, 240842439993748300530763, 245564806476617945744459, 250287172959487590958155, 255009539442357236171851, 259731905925226881385547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 119 (v := 1749367396394632267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 15 (v := 1182340988113805935691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 99 (v := 2362932608831217239115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 105 (v := 3543524229548628542539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 183 (v := 4724115850266039845963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 53 (v := 5904707470983451149387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 126 (v := 7085299091700862452811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 89 (v := 9446482333135685059659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 114 (v := 11807665574570507666507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 138 (v := 14168848816005330273355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 45 (v := 16530032057440152880203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 91 (v := 18891215298874975487051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 29 (v := 20071806919592386790475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 155 (v := 21252398540309798093899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 9 (v := 23613581781744620700747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 132 (v := 24794173402462032004171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 21 (v := 25974765023179443307595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 145 (v := 28335948264614265914443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 180 (v := 30697131506049088521291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 152 (v := 33058314747483911128139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 116 (v := 35419497988918733734987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 177 (v := 37780681230353556341835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 178 (v := 38961272851070967645259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 139 (v := 40141864471788378948683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 188 (v := 42503047713223201555531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 183 (v := 43683639333940612858955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 13 (v := 44864230954658024162379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 55 (v := 47225414196092846769227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 28 (v := 49586597437527669376075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 1 (v := 51947780678962491982923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 1 (v := 54308963920397314589771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 42 (v := 56670147161832137196619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 24 (v := 57850738782549548500043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 171 (v := 59031330403266959803467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 57 (v := 61392513644701782410315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 144 (v := 62573105265419193713739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 42 (v := 63753696886136605017163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 14 (v := 66114880127571427624011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 146 (v := 68476063369006250230859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 30 (v := 70837246610441072837707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 114 (v := 73198429851875895444555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 39 (v := 75559613093310718051403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 58 (v := 80281979576180363265099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 9 (v := 85004346059050008478795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 0 (v := 89726712541919653692491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 124 (v := 94449079024789298906187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 104 (v := 99171445507658944119883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 167 (v := 103893811990528589333579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 94 (v := 108616178473398234547275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 53 (v := 151117476819225041470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 156 (v := 155839843302094686684235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 56 (v := 160562209784964331897931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 187 (v := 165284576267833977111627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 20 (v := 170006942750703622325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 124 (v := 174729309233573267539019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 174 (v := 179451675716442912752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 9 (v := 184174042199312557966411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 176 (v := 188896408682182203180107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 55 (v := 193618775165051848393803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 149 (v := 198341141647921493607499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 186 (v := 203063508130791138821195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 144 (v := 207785874613660784034891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 107 (v := 212508241096530429248587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 73 (v := 217230607579400074462283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 96 (v := 221952974062269719675979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 144 (v := 226675340545139364889675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 172 (v := 231397707028009010103371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 12 (v := 236120073510878655317067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 34 (v := 240842439993748300530763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 23 (v := 245564806476617945744459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 128 (v := 250287172959487590958155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 132 (v := 255009539442357236171851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 152 (v := 259731905925226881385547) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (816, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 1749367396394632267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1749367396394632267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1749367396394632267 keys moves eq walked)
end FjordLeaf5x6
