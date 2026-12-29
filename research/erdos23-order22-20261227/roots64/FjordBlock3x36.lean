import Batch007
import Batch012
import Batch016
import Batch023
import Batch027
import Batch028
import Batch033
import Batch036
import Batch038
import Batch043
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch097
import Batch100
import Batch103
import Batch105
import Batch106
import Batch108
import Batch109
import Batch115
import Batch119
import Batch123
import Batch124
import Batch129
import Batch131
import Batch134
import Batch139
import Batch143
import Batch145
import Batch146
import Batch147
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch168
import Batch181
import Batch188
import Batch193
import Batch207
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch256
import Batch258
import Batch260
import Batch261
import Batch262
import Batch263
import Batch277
import Batch278
import Batch279
import Batch280
import Batch307
import Batch312
import Batch315
import Batch316
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x34
def keys : List Nat := [19889867794921063499, 610185678153626715211, 1200481488512332366923, 2381073109229743670347, 3561664729947154973771, 4742256350664566277195, 5332552161023271928907, 5922847971381977580619, 7103439592099388884043, 8284031212816800187467, 9464622833534211490891, 10645214454251622794315, 11825806074969034097739, 13006397695686445401163, 14186989316403856704587, 15367580937121268008011, 16548172557838679311435, 17728764178556090614859, 28354088765012792345675, 29534680385730203649099, 30715272006447614952523, 31895863627165026255947, 33076455247882437559371, 34257046868599848862795, 35437638489317260166219, 36618230110034671469643, 37798821730752082773067, 38389117541110788424779, 40160004972186905379915, 42521188213621727986763, 43111484023980433638475, 44882371455056550593611, 47243554696491373200459, 49604737937926195807307, 51965921179361018414155, 54327104420795841021003, 66133020627969954055243, 68494203869404776662091, 70855387110839599268939, 73216570352274421875787, 75577753593709244482635, 80300120076578889696331, 85022486559448534910027, 89744853042318180123723, 103911952490927115764811, 108634318973796760978507, 113356685456666406192203, 118079051939536051405899, 122801418422405696619595, 127523784905275341833291, 141690884353884277474379, 146413250836753922688075, 151135617319623567901771, 152316208940340979205195, 155857983802493213115467, 157038575423210624418891, 160580350285362858329163, 161760941906080269632587, 165302716768232503542859, 166483308388949914846283, 179469816216841439183947, 180650407837558850487371, 184192182699711084397643, 185372774320428495701067, 226693481045537891320907, 231415847528407536534603, 236138214011277181748299, 240860580494146826961995, 255027679942755762603083, 259750046425625407816779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 38 (v := 19889867794921063499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 131 (v := 610185678153626715211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 110 (v := 1200481488512332366923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 19 (v := 2381073109229743670347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 184 (v := 3561664729947154973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 94 (v := 4742256350664566277195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 107 (v := 5332552161023271928907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 157 (v := 5922847971381977580619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 1 (v := 7103439592099388884043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 0 (v := 8284031212816800187467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 37 (v := 9464622833534211490891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 35 (v := 10645214454251622794315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 4 (v := 11825806074969034097739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 110 (v := 13006397695686445401163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 67 (v := 14186989316403856704587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 79 (v := 15367580937121268008011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 48 (v := 16548172557838679311435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 70 (v := 17728764178556090614859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 93 (v := 28354088765012792345675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 181 (v := 29534680385730203649099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 86 (v := 30715272006447614952523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 1 (v := 31895863627165026255947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 142 (v := 33076455247882437559371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 5 (v := 34257046868599848862795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 35 (v := 35437638489317260166219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 144 (v := 36618230110034671469643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 121 (v := 37798821730752082773067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 89 (v := 38389117541110788424779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 185 (v := 40160004972186905379915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 151 (v := 42521188213621727986763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 142 (v := 43111484023980433638475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 62 (v := 44882371455056550593611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 11 (v := 47243554696491373200459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 98 (v := 49604737937926195807307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 186 (v := 51965921179361018414155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 103 (v := 54327104420795841021003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 52 (v := 66133020627969954055243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 74 (v := 68494203869404776662091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 159 (v := 70855387110839599268939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 185 (v := 73216570352274421875787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 150 (v := 75577753593709244482635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 19 (v := 80300120076578889696331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 142 (v := 85022486559448534910027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 144 (v := 89744853042318180123723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 3 (v := 103911952490927115764811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 15 (v := 108634318973796760978507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 90 (v := 113356685456666406192203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 104 (v := 118079051939536051405899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 50 (v := 122801418422405696619595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 21 (v := 127523784905275341833291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 18 (v := 141690884353884277474379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 70 (v := 146413250836753922688075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 108 (v := 151135617319623567901771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 23 (v := 152316208940340979205195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 133 (v := 155857983802493213115467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 131 (v := 157038575423210624418891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 121 (v := 160580350285362858329163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 180 (v := 161760941906080269632587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 101 (v := 165302716768232503542859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 43 (v := 166483308388949914846283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 12 (v := 179469816216841439183947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 73 (v := 180650407837558850487371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 44 (v := 184192182699711084397643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 95 (v := 185372774320428495701067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 32 (v := 226693481045537891320907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 76 (v := 231415847528407536534603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 9 (v := 236138214011277181748299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 73 (v := 240860580494146826961995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 39 (v := 255027679942755762603083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 172 (v := 259750046425625407816779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 19889867794921063499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19889867794921063499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19889867794921063499 keys moves eq walked)
end FjordLeaf3x34
namespace FjordLeaf3x35
def keys : List Nat := [20754558923376198731, 4743121041793021412427, 9465487524662666626123, 28354953456141247480907, 37799686421880537908299, 42522052904750183121995, 47244419387619828335691, 66133885319098409190475, 75578618284837699617867, 80300984767707344831563, 85023351250576990045259, 103912817182055570900043, 113357550147794861327435, 122802283113534151754827, 141691749045012732609611, 151136482010752023037003, 160581214976491313464395, 179470680907969894319179, 226694345736666346456139, 236139078702405636883531, 255028544633884217738315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 68 (v := 20754558923376198731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 119 (v := 4743121041793021412427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 63 (v := 9465487524662666626123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 117 (v := 28354953456141247480907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 144 (v := 37799686421880537908299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 170 (v := 42522052904750183121995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 31 (v := 47244419387619828335691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 66 (v := 66133885319098409190475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 177 (v := 75578618284837699617867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 43 (v := 80300984767707344831563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 158 (v := 85023351250576990045259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 17 (v := 103912817182055570900043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 97 (v := 113357550147794861327435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 56 (v := 122802283113534151754827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 22 (v := 141691749045012732609611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 134 (v := 151136482010752023037003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 144 (v := 160581214976491313464395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 33 (v := 179470680907969894319179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 53 (v := 226694345736666346456139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 24 (v := 236139078702405636883531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 52 (v := 255028544633884217738315) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 20754558923376198731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20754558923376198731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20754558923376198731 keys moves eq walked)
end FjordLeaf3x35
namespace FjordLeaf3x36
def keys : List Nat := [21042789299527910475, 611338599658233562187, 1201634410016939213899, 2382226030734350517323, 3562817651451761820747, 4743409272169173124171, 5333705082527878775883, 5924000892886584427595, 7104592513603995731019, 8285184134321407034443, 9465775755038818337867, 10646367375756229641291, 11826958996473640944715, 13007550617191052248139, 14188142237908463551563, 15368733858625874854987, 16549325479343286158411, 17729917100060697461835, 28355241686517399192651, 29535833307234810496075, 30716424927952221799499, 31897016548669633102923, 33077608169387044406347, 34258199790104455709771, 35438791410821867013195, 36619383031539278316619, 37799974652256689620043, 38390270462615395271755, 40161157893691512226891, 42522341135126334833739, 43112636945485040485451, 44883524376561157440587, 47244707617995980047435, 49605890859430802654283, 51967074100865625261131, 54328257342300447867979, 66134173549474560902219, 68495356790909383509067, 70856540032344206115915, 73217723273779028722763, 75578906515213851329611, 80301272998083496543307, 85023639480953141757003, 89746005963822786970699, 103913105412431722611787, 108635471895301367825483, 113357838378171013039179, 118080204861040658252875, 122802571343910303466571, 127524937826779948680267, 141692037275388884321355, 146414403758258529535051, 151136770241128174748747, 152317361861845586052171, 153497953482562997355595, 154678545103280408659019, 160581503206867465176139, 161762094827584876479563, 162942686448302287782987, 164123278069019699086411, 179470969138346046030923, 180651560759063457334347, 181832152379780868637771, 183012744000498279941195, 226694633967042498167883, 236139366932781788595275, 255028832864260369450059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 102 (v := 21042789299527910475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 142 (v := 611338599658233562187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 132 (v := 1201634410016939213899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 40 (v := 2382226030734350517323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 14 (v := 3562817651451761820747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 151 (v := 4743409272169173124171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 115 (v := 5333705082527878775883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 176 (v := 5924000892886584427595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 19 (v := 7104592513603995731019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 10 (v := 8285184134321407034443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 94 (v := 9465775755038818337867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 46 (v := 10646367375756229641291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 22 (v := 11826958996473640944715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 117 (v := 13007550617191052248139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 83 (v := 14188142237908463551563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 87 (v := 15368733858625874854987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 62 (v := 16549325479343286158411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 74 (v := 17729917100060697461835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 139 (v := 28355241686517399192651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 189 (v := 29535833307234810496075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 100 (v := 30716424927952221799499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 7 (v := 31897016548669633102923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 154 (v := 33077608169387044406347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 11 (v := 34258199790104455709771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 45 (v := 35438791410821867013195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 147 (v := 36619383031539278316619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 167 (v := 37799974652256689620043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 97 (v := 38390270462615395271755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 10 (v := 40161157893691512226891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 188 (v := 42522341135126334833739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 147 (v := 43112636945485040485451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 76 (v := 44883524376561157440587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 50 (v := 47244707617995980047435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 110 (v := 49605890859430802654283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 6 (v := 51967074100865625261131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 112 (v := 54328257342300447867979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 73 (v := 66134173549474560902219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 83 (v := 68495356790909383509067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 168 (v := 70856540032344206115915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 191 (v := 73217723273779028722763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 19 (v := 75578906515213851329611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 73 (v := 80301272998083496543307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 173 (v := 85023639480953141757003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 153 (v := 89746005963822786970699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 22 (v := 103913105412431722611787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 24 (v := 108635471895301367825483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 112 (v := 113357838378171013039179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 107 (v := 118080204861040658252875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 60 (v := 122802571343910303466571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 24 (v := 127524937826779948680267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 25 (v := 141692037275388884321355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 73 (v := 146414403758258529535051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 168 (v := 151136770241128174748747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 36 (v := 152317361861845586052171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 133 (v := 153497953482562997355595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 75 (v := 154678545103280408659019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 175 (v := 160581503206867465176139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 187 (v := 161762094827584876479563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 67 (v := 162942686448302287782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 22 (v := 164123278069019699086411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 55 (v := 179470969138346046030923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 78 (v := 180651560759063457334347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 21 (v := 181832152379780868637771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 92 (v := 183012744000498279941195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 87 (v := 226694633967042498167883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 39 (v := 236139366932781788595275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 57 (v := 255028832864260369450059) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21042789299527910475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21042789299527910475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21042789299527910475 keys moves eq walked)
end FjordLeaf3x36
