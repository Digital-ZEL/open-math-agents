import Batch003
import Batch014
import Batch020
import Batch031
import Batch037
import Batch041
import Batch048
import Batch058
import Batch064
import Batch068
import Batch072
import Batch073
import Batch079
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch112
import Batch127
import Batch128
import Batch137
import Batch145
import Batch164
import Batch174
import Batch179
import Batch185
import Batch187
import Batch191
import Batch193
import Batch194
import Batch196
import Batch201
import Batch202
import Batch205
import Batch206
import Batch208
import Batch212
import Batch218
import Batch221
import Batch223
import Batch231
import Batch232
import Batch240
import Batch242
import Batch246
import Batch250
import Batch251
import Batch266
import Batch269
import Batch270
import Batch272
import Batch274
import Batch283
import Batch290
import Batch303
import Batch304
import Batch309
import Batch310
import Batch313
import Batch317
import Batch318
import Batch319
import Batch320
import Batch323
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
namespace CedarLeaf4x6
def keys : List Nat := [4900782261643183179, 1185492402979054486603, 2366084023696465790027, 4727267265131288396875, 5907858885848699700299, 7088450506566111003723, 9449633748000933610571, 11810816989435756217419, 14172000230870578824267, 16533183472305401431115, 18894366713740224037963, 20074958334457635341387, 21255549955175046644811, 23616733196609869251659, 25977916438044691858507, 28339099679479514465355, 30700282920914337072203, 37783832645218804892747, 42506199128088450106443, 47228565610958095320139, 51950932093827740533835, 75562764508175966602315, 77923947749610789209163, 80285130991045611816011, 82646314232480434422859, 85007497473915257029707, 87368680715350079636555, 89729863956784902243403, 92091047198219724850251, 94452230439654547457099, 96813413681089370063947, 99174596922524192670795, 101535780163959015277643, 103896963405393837884491, 106258146646828660491339, 113341696371133128311883, 118064062854002773525579, 122786429336872418739275, 127508795819742063952971, 151120628234090290021451, 152301219854807701324875, 153481811475525112628299, 155842994716959935235147, 157023586337677346538571, 158204177958394757841995, 170010094165568870876235, 171190685786286282179659, 172371277407003693483083, 174732460648438516089931, 177093643889873338696779, 188899560097047451731019, 193621926579917096944715, 226678491960004613440587, 229039675201439436047435, 231400858442874258654283, 233762041684309081261131, 245567957891483194295371, 247929141132918016902219, 250290324374352839509067, 252651507615787662115915, 264457423822961775150155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 21 (v := 4900782261643183179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 145 (v := 1185492402979054486603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 73 (v := 2366084023696465790027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 2 (v := 4727267265131288396875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 170 (v := 5907858885848699700299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 86 (v := 7088450506566111003723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 138 (v := 9449633748000933610571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 71 (v := 11810816989435756217419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 26 (v := 14172000230870578824267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 104 (v := 16533183472305401431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 104 (v := 18894366713740224037963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 90 (v := 20074958334457635341387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 54 (v := 21255549955175046644811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 91 (v := 23616733196609869251659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 63 (v := 25977916438044691858507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 129 (v := 28339099679479514465355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 88 (v := 30700282920914337072203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 24 (v := 37783832645218804892747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 123 (v := 42506199128088450106443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 8 (v := 47228565610958095320139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 57 (v := 51950932093827740533835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 81 (v := 75562764508175966602315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 187 (v := 77923947749610789209163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 6 (v := 80285130991045611816011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 50 (v := 82646314232480434422859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 106 (v := 85007497473915257029707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 162 (v := 87368680715350079636555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 49 (v := 89729863956784902243403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 157 (v := 92091047198219724850251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 46 (v := 94452230439654547457099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 31 (v := 96813413681089370063947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 154 (v := 99174596922524192670795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 40 (v := 101535780163959015277643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 50 (v := 103896963405393837884491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 170 (v := 106258146646828660491339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 61 (v := 113341696371133128311883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 66 (v := 118064062854002773525579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 62 (v := 122786429336872418739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 149 (v := 127508795819742063952971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 136 (v := 151120628234090290021451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 101 (v := 152301219854807701324875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 94 (v := 153481811475525112628299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 176 (v := 155842994716959935235147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 47 (v := 157023586337677346538571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 81 (v := 158204177958394757841995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 31 (v := 170010094165568870876235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 183 (v := 171190685786286282179659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 155 (v := 172371277407003693483083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 132 (v := 174732460648438516089931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 106 (v := 177093643889873338696779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 12 (v := 188899560097047451731019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 70 (v := 193621926579917096944715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 184 (v := 226678491960004613440587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 77 (v := 229039675201439436047435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 189 (v := 231400858442874258654283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 43 (v := 233762041684309081261131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 135 (v := 245567957891483194295371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 36 (v := 247929141132918016902219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 134 (v := 250290324374352839509067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 51 (v := 252651507615787662115915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 68 (v := 264457423822961775150155) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(3, 4), (6, 7), (11, 12)]), (112, [(3, 4), (6, 7), (11, 12)]), (304, [(3, 4), (6, 7), (11, 12)]), (336, [(3, 4), (6, 7), (11, 12)]), (368, [(3, 4), (6, 7), (11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (1504, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (2096, [(3, 4), (6, 7), (11, 12)]), (2160, [(3, 4), (6, 7), (11, 12)]), (2352, [(3, 4), (6, 7), (11, 12)]), (2384, [(3, 4), (6, 7), (11, 12)]), (2416, [(3, 4), (6, 7), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4900782261643183179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4900782261643183179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4900782261643183179 keys moves eq walked)
end CedarLeaf4x6
namespace CedarLeaf4x7
def keys : List Nat := [6053703766250030155, 1186645324483661333579, 2367236945201072637003, 3547828565918483940427, 4728420186635895243851, 5909011807353306547275, 7089603428070717850699, 8270195048788129154123, 9450786669505540457547, 11811969910940363064395, 14173153152375185671243, 16534336393810008278091, 18895519635244830884939, 20076111255962242188363, 21256702876679653491787, 22437294497397064795211, 23617886118114476098635, 24798477738831887402059, 25979069359549298705483, 28340252600984121312331, 30701435842418943919179, 37784985566723411739723, 42507352049593056953419, 47229718532462702167115, 51952085015332347380811, 75563917429680573449291, 77925100671115396056139, 80286283912550218662987, 82647467153985041269835, 85008650395419863876683, 87369833636854686483531, 89731016878289509090379, 92092200119724331697227, 94453383361159154304075, 96814566602593976910923, 99175749844028799517771, 101536933085463622124619, 103898116326898444731467, 106259299568333267338315, 113342849292637735158859, 118065215775507380372555, 122787582258377025586251, 127509948741246670799947, 151121781155594896868427, 152302372776312308171851, 155844147638464542082123, 157024739259181953385547, 170011247087073477723211, 171191838707790889026635, 174733613569943122936907, 175914205190660534240331, 188900713018552058577995, 193623079501421703791691, 226679644881509220287563, 231402011364378865501259, 245569110812987801142347, 250291477295857446356043, 264458576744466381997131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 16 (v := 6053703766250030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 25 (v := 1186645324483661333579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 8 (v := 2367236945201072637003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 92 (v := 3547828565918483940427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 54 (v := 4728420186635895243851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 23 (v := 5909011807353306547275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 77 (v := 7089603428070717850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 41 (v := 8270195048788129154123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 81 (v := 9450786669505540457547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 76 (v := 11811969910940363064395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 49 (v := 14173153152375185671243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 1 (v := 16534336393810008278091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 53 (v := 18895519635244830884939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 6 (v := 20076111255962242188363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 43 (v := 21256702876679653491787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 80 (v := 22437294497397064795211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 6 (v := 23617886118114476098635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 39 (v := 24798477738831887402059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 67 (v := 25979069359549298705483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 5 (v := 28340252600984121312331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 63 (v := 30701435842418943919179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 74 (v := 37784985566723411739723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 22 (v := 42507352049593056953419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 23 (v := 47229718532462702167115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 94 (v := 51952085015332347380811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 50 (v := 75563917429680573449291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 50 (v := 77925100671115396056139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 90 (v := 80286283912550218662987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 61 (v := 82647467153985041269835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 83 (v := 85008650395419863876683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 22 (v := 87369833636854686483531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 33 (v := 89731016878289509090379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 45 (v := 92092200119724331697227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 51 (v := 94453383361159154304075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 83 (v := 96814566602593976910923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 91 (v := 99175749844028799517771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 16 (v := 101536933085463622124619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 20 (v := 103898116326898444731467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 37 (v := 106259299568333267338315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 58 (v := 113342849292637735158859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 14 (v := 118065215775507380372555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 46 (v := 122787582258377025586251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 64 (v := 127509948741246670799947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 12 (v := 151121781155594896868427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 69 (v := 152302372776312308171851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 70 (v := 155844147638464542082123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 14 (v := 157024739259181953385547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 6 (v := 170011247087073477723211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 28 (v := 171191838707790889026635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 66 (v := 174733613569943122936907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 80 (v := 175914205190660534240331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 62 (v := 188900713018552058577995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 24 (v := 193623079501421703791691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 10 (v := 226679644881509220287563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 72 (v := 231402011364378865501259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 30 (v := 245569110812987801142347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 36 (v := 250291477295857446356043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 53 (v := 264458576744466381997131) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(368, [(3, 4), (6, 7), (11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (1504, [(0, 7), (3, 4), (4, 12), (5, 11), (6, 7), (9, 12), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6053703766250030155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6053703766250030155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6053703766250030155 keys moves eq walked)
end CedarLeaf4x7
namespace CedarLeaf4x8
def keys : List Nat := [6918394894705165387, 4729284877764350379083, 18896384326373286020171, 37785850257851866874955, 42508216740721512088651, 75564782120809028584523, 80287148603678673798219, 94454248052287609439307, 113343713983766190294091, 118066080466635835507787, 151122645846723352003659, 170012111778201932858443, 188901577709680513713227, 226680509572637675422795, 245569975504116256277579, 264459441435594837132363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 146 (v := 6918394894705165387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 119 (v := 4729284877764350379083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 33 (v := 18896384326373286020171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 137 (v := 37785850257851866874955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 32 (v := 42508216740721512088651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 188 (v := 75564782120809028584523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 104 (v := 80287148603678673798219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 121 (v := 94454248052287609439307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 130 (v := 113343713983766190294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 122 (v := 118066080466635835507787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 67 (v := 151122645846723352003659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 151 (v := 170012111778201932858443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 121 (v := 188901577709680513713227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 91 (v := 226680509572637675422795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 10 (v := 245569975504116256277579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 123 (v := 264459441435594837132363) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(128, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (448, [(11, 12)]), (640, [(3, 4), (6, 7)]), (704, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1216, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1472, [(11, 12)]), (1664, [(3, 4), (6, 7)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 6918394894705165387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6918394894705165387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6918394894705165387 keys moves eq walked)
end CedarLeaf4x8
