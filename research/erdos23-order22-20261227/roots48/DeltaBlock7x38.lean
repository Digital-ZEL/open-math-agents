import Batch010
import Batch017
import Batch024
import Batch025
import Batch044
import Batch053
import Batch056
import Batch061
import Batch069
import Batch077
import Batch080
import Batch084
import Batch093
import Batch099
import Batch101
import Batch104
import Batch109
import Batch117
import Batch118
import Batch124
import Batch125
import Batch134
import Batch140
import Batch144
import Batch147
import Batch150
import Batch152
import Batch155
import Batch158
import Batch159
import Batch162
import Batch170
import Batch174
import Batch189
import Batch190
import Batch191
import Batch199
import Batch200
import Batch207
import Batch208
import Batch238
import Batch239
import Batch244
import Batch252
import Batch269
import Batch271
import Batch274
import Batch286
import Batch287
import Batch289
import Batch292
import Batch298
import Batch299
import Batch300
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x35
def keys : List Nat := [41526849254669190219, 9486259814993959617611, 18930992780733250045003, 37820458712211830899787, 75599390575168992609355, 85044123540908283036747, 94488856506647573464139, 151157254301083316028491, 170046720232561896883275, 188936186164040477738059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 16 (v := 41526849254669190219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 36 (v := 9486259814993959617611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 62 (v := 18930992780733250045003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 126 (v := 37820458712211830899787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 19 (v := 75599390575168992609355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 179 (v := 85044123540908283036747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 10 (v := 94488856506647573464139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 56 (v := 151157254301083316028491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 33 (v := 170046720232561896883275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 127 (v := 188936186164040477738059) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (2816, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 41526849254669190219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41526849254669190219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41526849254669190219 keys moves eq walked)
end DeltaLeaf7x35
namespace DeltaLeaf7x36
def keys : List Nat := [42103310006972613707, 1222694930724383917131, 2403286551441795220555, 7125653034311440434251, 9486836275746263041099, 10667427896463674344523, 11848019517181085647947, 16570386000050730861643, 18931569241485553468491, 20112160862202964771915, 21292752482920376075339, 26015118965790021289035, 28376302207224843895883, 30737485448659666502731, 35459851931529311716427, 37821035172964134323275, 40182218414398956930123, 44904584897268602143819, 47265768138703424750667, 49626951380138247357515, 54349317863007892571211, 56710501104442715178059, 59071684345877537784907, 63794050828747182998603, 66155234070182005605451, 68516417311616828212299, 73238783794486473425995, 75599967035921296032843, 76780558656638707336267, 85044700001660586460235, 86225291622377997763659, 94489432967399876887627, 95670024588117288191051, 103934165933139167315019, 151157830761835619451979, 153519014003270442058827, 158241380486140087272523, 170047296693314200306763, 172408479934749022913611, 177130846417618668127307, 188936762624792781161547, 191297945866227603768395, 196020312349097248982091, 207826228556271362016331, 210187411797706184623179, 214909778280575829836875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 27 (v := 42103310006972613707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 125 (v := 1222694930724383917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 132 (v := 2403286551441795220555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 23 (v := 7125653034311440434251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 46 (v := 9486836275746263041099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 131 (v := 10667427896463674344523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 27 (v := 11848019517181085647947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 132 (v := 16570386000050730861643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 72 (v := 18931569241485553468491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 183 (v := 20112160862202964771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 171 (v := 21292752482920376075339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 71 (v := 26015118965790021289035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 18 (v := 28376302207224843895883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 27 (v := 30737485448659666502731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 81 (v := 35459851931529311716427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 136 (v := 37821035172964134323275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 181 (v := 40182218414398956930123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 177 (v := 44904584897268602143819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 79 (v := 47265768138703424750667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 40 (v := 49626951380138247357515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 148 (v := 54349317863007892571211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 105 (v := 56710501104442715178059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 159 (v := 59071684345877537784907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 120 (v := 63794050828747182998603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 13 (v := 66155234070182005605451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 138 (v := 68516417311616828212299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 20 (v := 73238783794486473425995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 29 (v := 75599967035921296032843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 16 (v := 76780558656638707336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 189 (v := 85044700001660586460235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 88 (v := 86225291622377997763659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 17 (v := 94489432967399876887627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 138 (v := 95670024588117288191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 167 (v := 103934165933139167315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 67 (v := 151157830761835619451979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 74 (v := 153519014003270442058827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 91 (v := 158241380486140087272523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 43 (v := 170047296693314200306763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 114 (v := 172408479934749022913611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 170 (v := 177130846417618668127307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 137 (v := 188936762624792781161547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 26 (v := 191297945866227603768395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 172 (v := 196020312349097248982091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 151 (v := 207826228556271362016331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 58 (v := 210187411797706184623179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 3 (v := 214909778280575829836875) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(5, 6)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(5, 6)]), (208, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(5, 6)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(5, 6)]), (464, [(11, 12)]), (496, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (832, [(5, 6)]), (960, [(5, 6)]), (1424, [(11, 12)]), (2112, [(5, 6)]), (2368, [(5, 6)]), (2624, [(5, 6)]), (2880, [(5, 6)])]
theorem walked : RowMask.check 42103310006972613707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42103310006972613707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42103310006972613707 keys moves eq walked)
end DeltaLeaf7x36
namespace DeltaLeaf7x37
def keys : List Nat := [50750221291523966027, 9495483187030814393419, 28384949118509395248203, 37829682084248685675595, 47274415049987976102987, 75608613947205847385163, 85053346912945137812555, 103942812844423718667339, 151166477673120170804299, 188945409536077332513867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 163 (v := 50750221291523966027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 126 (v := 9495483187030814393419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 86 (v := 28384949118509395248203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 54 (v := 37829682084248685675595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 138 (v := 47274415049987976102987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 130 (v := 75608613947205847385163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 40 (v := 85053346912945137812555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 10 (v := 103942812844423718667339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 2 (v := 151166477673120170804299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 46 (v := 188945409536077332513867) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)])]
theorem walked : RowMask.check 50750221291523966027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50750221291523966027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50750221291523966027 keys moves eq walked)
end DeltaLeaf7x37
namespace DeltaLeaf7x38
def keys : List Nat := [51326682043827389515, 1231918302761238692939, 2412509923478649996363, 7134876406348295210059, 9496059647783117816907, 10676651268500529120331, 11857242889217940423755, 16579609372087585637451, 28385525579261698671691, 29566117199979109975115, 30746708820696521278539, 35469075303566166492235, 37830258545000989099083, 40191441786435811705931, 44913808269305456919627, 47274991510740279526475, 49636174752175102133323, 54358541235044747347019, 66164457442218860381259, 68525640683653682988107, 75609190407958150808651, 76789782028675562112075, 85053923373697441236043, 86234514994414852539467, 103943389305176022090827, 105123980925893433394251, 151167054133872474227787, 153528237375307296834635, 158250603858176942048331, 188945985996829635937355, 191307169238264458544203, 196029535721134103757899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 169 (v := 51326682043827389515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 170 (v := 1231918302761238692939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 11 (v := 2412509923478649996363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 58 (v := 7134876406348295210059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 132 (v := 9496059647783117816907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 152 (v := 10676651268500529120331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 75 (v := 11857242889217940423755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 146 (v := 16579609372087585637451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 92 (v := 28385525579261698671691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 67 (v := 29566117199979109975115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 55 (v := 30746708820696521278539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 84 (v := 35469075303566166492235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 60 (v := 37830258545000989099083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 23 (v := 40191441786435811705931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 191 (v := 44913808269305456919627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 144 (v := 47274991510740279526475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 63 (v := 49636174752175102133323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 154 (v := 54358541235044747347019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 30 (v := 66164457442218860381259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 144 (v := 68525640683653682988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 136 (v := 75609190407958150808651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 51 (v := 76789782028675562112075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 46 (v := 85053923373697441236043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 103 (v := 86234514994414852539467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 16 (v := 103943389305176022090827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 140 (v := 105123980925893433394251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 8 (v := 151167054133872474227787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 110 (v := 153528237375307296834635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 107 (v := 158250603858176942048331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 52 (v := 188945985996829635937355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 43 (v := 191307169238264458544203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 178 (v := 196029535721134103757899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(5, 6)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(5, 6)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(5, 6)]), (464, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2112, [(5, 6)]), (2624, [(5, 6)])]
theorem walked : RowMask.check 51326682043827389515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51326682043827389515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51326682043827389515 keys moves eq walked)
end DeltaLeaf7x38
