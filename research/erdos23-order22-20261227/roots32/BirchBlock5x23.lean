import Batch004
import Batch005
import Batch015
import Batch021
import Batch022
import Batch027
import Batch031
import Batch032
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch050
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
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch103
import Batch113
import Batch114
import Batch128
import Batch129
import Batch149
import Batch153
import Batch165
import Batch166
import Batch172
import Batch175
import Batch177
import Batch179
import Batch180
import Batch184
import Batch185
import Batch186
import Batch213
import Batch233
import Batch234
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch256
import Batch258
import Batch259
import Batch261
import Batch262
import Batch263
import Batch264
import Batch284
import Batch285
import Batch290
import Batch291
import Batch305
import Batch306
import Batch308
import Batch309
import Batch311
import Batch312
import Batch313
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf5x19
def keys : List Nat := [9525407336093910091, 1190117028053505213515, 2370708648770916516939, 3551300269488327820363, 4731891890205739123787, 5912483510923150427211, 7093075131640561730635, 8273666752357973034059, 9454258373075384337483, 10634849993792795640907, 11815441614510206944331, 12996033235227618247755, 14176624855945029551179, 15357216476662440854603, 16537808097379852158027, 17718399718097263461451, 18898991338814674764875, 21260174580249497371723, 23621357821684319978571, 25982541063119142585419, 28343724304553965192267, 30704907545988787799115, 37788457270293255619659, 42510823753162900833355, 56677923201771836474443, 61400289684641481688139, 75567389133250417329227, 76747980753967828632651, 77928572374685239936075, 79109163995402651239499, 80289755616120062542923, 81470347236837473846347, 82650938857554885149771, 83831530478272296453195, 113346320996207579038795, 151125252859164740748363, 152305844479882152051787, 153486436100599563355211, 154667027721316974658635, 155847619342034385962059, 157028210962751797265483, 158208802583469208568907, 159389394204186619872331, 160569985824904031175755, 161750577445621442479179, 162931169066338853782603, 164111760687056265086027, 165292352307773676389451, 166472943928491087692875, 167653535549208498996299, 168834127169925910299723, 188904184722121902457931, 193626551204991547671627, 226683116585079064167499, 227863708205796475470923, 229044299826513886774347, 230224891447231298077771, 231405483067948709381195, 232586074688666120684619, 233766666309383531988043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 111 (v := 9525407336093910091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 87 (v := 1190117028053505213515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 66 (v := 2370708648770916516939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 76 (v := 3551300269488327820363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 167 (v := 4731891890205739123787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 47 (v := 5912483510923150427211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 190 (v := 7093075131640561730635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 138 (v := 8273666752357973034059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 83 (v := 9454258373075384337483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 129 (v := 10634849993792795640907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 182 (v := 11815441614510206944331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 55 (v := 12996033235227618247755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 110 (v := 14176624855945029551179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 32 (v := 15357216476662440854603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 153 (v := 16537808097379852158027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 48 (v := 17718399718097263461451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 167 (v := 18898991338814674764875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 22 (v := 21260174580249497371723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 37 (v := 23621357821684319978571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 136 (v := 25982541063119142585419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 49 (v := 28343724304553965192267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 150 (v := 30704907545988787799115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 74 (v := 37788457270293255619659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 76 (v := 42510823753162900833355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 7 (v := 56677923201771836474443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 142 (v := 61400289684641481688139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 118 (v := 75567389133250417329227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 153 (v := 76747980753967828632651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 71 (v := 77928572374685239936075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 23 (v := 79109163995402651239499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 141 (v := 80289755616120062542923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 5 (v := 81470347236837473846347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 88 (v := 82650938857554885149771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 82 (v := 83831530478272296453195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 26 (v := 113346320996207579038795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 19 (v := 151125252859164740748363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 149 (v := 152305844479882152051787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 177 (v := 153486436100599563355211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 35 (v := 154667027721316974658635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 106 (v := 155847619342034385962059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 83 (v := 157028210962751797265483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 134 (v := 158208802583469208568907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 187 (v := 159389394204186619872331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 80 (v := 160569985824904031175755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 148 (v := 161750577445621442479179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 170 (v := 162931169066338853782603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 5 (v := 164111760687056265086027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 15 (v := 165292352307773676389451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 25 (v := 166472943928491087692875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 124 (v := 167653535549208498996299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 15 (v := 168834127169925910299723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 55 (v := 188904184722121902457931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 173 (v := 193626551204991547671627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 19 (v := 226683116585079064167499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 174 (v := 227863708205796475470923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 113 (v := 229044299826513886774347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 188 (v := 230224891447231298077771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 91 (v := 231405483067948709381195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 178 (v := 232586074688666120684619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 63 (v := 233766666309383531988043) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 12), (9, 11), (10, 11)]), (3184, [(1, 4), (2, 5), (6, 9), (7, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9525407336093910091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9525407336093910091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9525407336093910091 keys moves eq walked)
end BirchLeaf5x19
namespace BirchLeaf5x20
def keys : List Nat := [10390098464549045323, 2371573339899371652171, 4732756581334194259019, 9455123064203839472715, 14177489547073484686411, 18899856029943129900107, 21261039271377952506955, 23622222512812775113803, 28344588995682420327499, 37789321961421710754891, 42511688444291355968587, 56678787892900291609675, 61401154375769936823371, 75568253824378872464459, 77929437065813695071307, 80290620307248517678155, 113347185687336034174027, 151126117550293195883595, 155848484033162841097291, 160570850516032486310987, 165293216998902131524683, 188905049413250357593163, 193627415896120002806859, 226683981276207519302731, 231406347759077164516427, 264462913139164681012299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 176 (v := 10390098464549045323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 129 (v := 2371573339899371652171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 29 (v := 4732756581334194259019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 134 (v := 9455123064203839472715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 139 (v := 14177489547073484686411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 18 (v := 18899856029943129900107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 58 (v := 21261039271377952506955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 68 (v := 23622222512812775113803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 79 (v := 28344588995682420327499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 134 (v := 37789321961421710754891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 125 (v := 42511688444291355968587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 23 (v := 56678787892900291609675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 152 (v := 61401154375769936823371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 173 (v := 75568253824378872464459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 95 (v := 77929437065813695071307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 188 (v := 80290620307248517678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 68 (v := 113347185687336034174027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 82 (v := 151126117550293195883595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 160 (v := 155848484033162841097291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 130 (v := 160570850516032486310987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 42 (v := 165293216998902131524683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 113 (v := 188905049413250357593163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 28 (v := 193627415896120002806859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 74 (v := 226683981276207519302731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 136 (v := 231406347759077164516427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 45 (v := 264462913139164681012299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10390098464549045323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10390098464549045323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10390098464549045323 keys moves eq walked)
end BirchLeaf5x20
namespace BirchLeaf5x21
def keys : List Nat := [11543019969155892299, 4733909502838801105995, 9456275985708446319691, 18901008951447736747083, 28345741917187027174475, 37790474882926317601867, 42512841365795962815563, 56679940814404898456651, 75569406745883479311435, 80291773228753124525131, 113348338608840641021003, 151127270471797802730571, 160572003437537093157963, 188906202334754964440139, 226685134197712126149707, 264464066060669287859275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 56 (v := 11543019969155892299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 82 (v := 4733909502838801105995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 4 (v := 9456275985708446319691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 66 (v := 18901008951447736747083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 117 (v := 28345741917187027174475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 6 (v := 37790474882926317601867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 171 (v := 42512841365795962815563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 42 (v := 56679940814404898456651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 37 (v := 75569406745883479311435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 40 (v := 80291773228753124525131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 110 (v := 113348338608840641021003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 150 (v := 151127270471797802730571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 188 (v := 160572003437537093157963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 169 (v := 188906202334754964440139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 128 (v := 226685134197712126149707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 79 (v := 264464066060669287859275) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (832, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 11543019969155892299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11543019969155892299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11543019969155892299 keys moves eq walked)
end BirchLeaf5x21
namespace BirchLeaf5x22
def keys : List Nat := [12695941473762739275, 2373879182908585346123, 4735062424343407952971, 7096245665778230559819, 9457428907213053166667, 11818612148647875773515, 18902161872952343594059, 21263345114387166200907, 28346894838691634021451, 30708078080126456628299, 37791627804430924448843, 42513994287300569662539, 56681093735909505303627, 75570559667388086158411, 77931742908822908765259, 80292926150257731372107, 82654109391692553978955, 113349491530345247867979, 151128423393302409577547, 160573156359041700004939, 188907355256259571287115, 226686287119216732996683, 264465218982173894706251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 109 (v := 12695941473762739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 23 (v := 2373879182908585346123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 120 (v := 4735062424343407952971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 86 (v := 7096245665778230559819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 53 (v := 9457428907213053166667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 89 (v := 11818612148647875773515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 101 (v := 18902161872952343594059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 113 (v := 21263345114387166200907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 147 (v := 28346894838691634021451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 5 (v := 30708078080126456628299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 55 (v := 37791627804430924448843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 14 (v := 42513994287300569662539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 57 (v := 56681093735909505303627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 85 (v := 75570559667388086158411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 126 (v := 77931742908822908765259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 75 (v := 80292926150257731372107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 117 (v := 82654109391692553978955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 145 (v := 113349491530345247867979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 11 (v := 151128423393302409577547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 45 (v := 160573156359041700004939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 26 (v := 188907355256259571287115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 176 (v := 226686287119216732996683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 110 (v := 264465218982173894706251) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 12695941473762739275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12695941473762739275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12695941473762739275 keys moves eq walked)
end BirchLeaf5x22
namespace BirchLeaf5x23
def keys : List Nat := [13848862978369586251, 18903314794456950441035, 37792780725935531295819, 56682246657414112150603, 75571712588892693005387, 113350644451849854714955, 151129576314807016424523, 188908508177764178134091, 226687440040721339843659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 159 (v := 13848862978369586251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 124 (v := 18903314794456950441035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 96 (v := 37792780725935531295819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 66 (v := 56682246657414112150603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 120 (v := 75571712588892693005387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 180 (v := 113350644451849854714955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 54 (v := 151129576314807016424523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 62 (v := 188908508177764178134091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 19 (v := 226687440040721339843659) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(3584, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (9, 11)])]
theorem walked : RowMask.check 13848862978369586251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13848862978369586251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13848862978369586251 keys moves eq walked)
end BirchLeaf5x23
