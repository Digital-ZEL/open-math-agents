import Batch010
import Batch017
import Batch025
import Batch035
import Batch044
import Batch053
import Batch056
import Batch061
import Batch077
import Batch081
import Batch085
import Batch099
import Batch101
import Batch104
import Batch118
import Batch131
import Batch140
import Batch170
import Batch174
import Batch176
import Batch182
import Batch186
import Batch190
import Batch191
import Batch192
import Batch199
import Batch200
import Batch201
import Batch202
import Batch208
import Batch209
import Batch215
import Batch216
import Batch222
import Batch238
import Batch239
import Batch244
import Batch249
import Batch252
import Batch287
import Batch291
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
import Group11
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x35
def keys : List Nat := [50728849119795676235, 9495461814859086103627, 18940194780598376531019, 28384927746337666958411, 37829660712076957385803, 47274393677816247813195, 75608592575034119095371, 85053325540773409522763, 94498058506512699950155, 103942791472251990377547, 113387524437991280804939, 122832257403730571232331, 151166456300948442514507, 188945388163905604224075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 152 (v := 50728849119795676235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 118 (v := 9495461814859086103627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 178 (v := 18940194780598376531019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 80 (v := 28384927746337666958411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 44 (v := 37829660712076957385803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 130 (v := 47274393677816247813195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 119 (v := 75608592575034119095371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 33 (v := 85053325540773409522763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 94 (v := 94498058506512699950155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 4 (v := 103942791472251990377547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 181 (v := 113387524437991280804939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 173 (v := 122832257403730571232331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 183 (v := 151166456300948442514507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 36 (v := 188945388163905604224075) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 50728849119795676235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50728849119795676235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50728849119795676235 keys moves eq walked)
end DeltaLeaf4x35
namespace DeltaLeaf4x36
def keys : List Nat := [51305309872099099723, 1231896930589510403147, 2412488551306921706571, 4773671792741744313419, 7134855034176566920267, 9496038275611389527115, 10676629896328800830539, 11857221517046212133963, 18940771241350679954507, 20121362862068091257931, 21301954482785502561355, 28385504207089970381899, 29566095827807381685323, 30746687448524792988747, 37830237172829260809291, 42552603655698906022987, 47274970138568551236683, 75609169035786422518859, 76789760656503833822283, 77970352277221245125707, 80331535518656067732555, 82692718760090890339403, 85053902001525712946251, 86234493622243124249675, 87415085242960535553099, 94498634967265003373643, 95679226587982414677067, 96859818208699825980491, 103943367933004293801035, 105123959553721705104459, 106304551174439116407883, 113388100898743584228427, 122832833864482874655819, 151167032761700745937995, 153528216003135568544843, 155889399244570391151691, 158250582486005213758539, 188945964624657907647563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 165 (v := 51305309872099099723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 166 (v := 1231896930589510403147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 7 (v := 2412488551306921706571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 152 (v := 4773671792741744313419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 56 (v := 7134855034176566920267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 128 (v := 9496038275611389527115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 148 (v := 10676629896328800830539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 71 (v := 11857221517046212133963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 183 (v := 18940771241350679954507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 21 (v := 20121362862068091257931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 25 (v := 21301954482785502561355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 88 (v := 28385504207089970381899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 64 (v := 29566095827807381685323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 51 (v := 30746687448524792988747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 56 (v := 37830237172829260809291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 60 (v := 42552603655698906022987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 140 (v := 47274970138568551236683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 132 (v := 75609169035786422518859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 47 (v := 76789760656503833822283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 148 (v := 77970352277221245125707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 169 (v := 80331535518656067732555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 45 (v := 82692718760090890339403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 42 (v := 85053902001525712946251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 99 (v := 86234493622243124249675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 93 (v := 87415085242960535553099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 99 (v := 94498634967265003373643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 160 (v := 95679226587982414677067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 191 (v := 96859818208699825980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 12 (v := 103943367933004293801035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 137 (v := 105123959553721705104459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 35 (v := 106304551174439116407883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 189 (v := 113388100898743584228427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 179 (v := 122832833864482874655819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 4 (v := 151167032761700745937995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 106 (v := 153528216003135568544843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 127 (v := 155889399244570391151691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 105 (v := 158250582486005213758539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 48 (v := 188945964624657907647563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 51305309872099099723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51305309872099099723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51305309872099099723 keys moves eq walked)
end DeltaLeaf4x36
namespace DeltaLeaf4x37
def keys : List Nat := [51881770624402523211, 2413065012059225130059, 4774248253494047736907, 9496614736363692950603, 11857797977798515557451, 18941347702102983377995, 21302530943537805984843, 28386080667842273805387, 30747263909277096412235, 37830813633581564232779, 42553180116451209446475, 47275546599320854660171, 75609745496538725942347, 77970928737973548549195, 80332111979408371156043, 85054478462278016369739, 87415661703712838976587, 94499211428017306797131, 96860394669452129403979, 103943944393756597224523, 106305127635191419831371, 113388677359495887651915, 122833410325235178079307, 151167609222453049361483, 155889975705322694575179, 188946541085410211071051, 193668907568279856284747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 171 (v := 51881770624402523211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 13 (v := 2413065012059225130059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 156 (v := 4774248253494047736907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 134 (v := 9496614736363692950603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 77 (v := 11857797977798515557451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 186 (v := 18941347702102983377995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 28 (v := 21302530943537805984843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 94 (v := 28386080667842273805387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 57 (v := 30747263909277096412235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 62 (v := 37830813633581564232779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 64 (v := 42553180116451209446475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 146 (v := 47275546599320854660171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 138 (v := 75609745496538725942347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 150 (v := 77970928737973548549195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 173 (v := 80332111979408371156043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 48 (v := 85054478462278016369739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 95 (v := 87415661703712838976587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 102 (v := 94499211428017306797131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 1 (v := 96860394669452129403979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 18 (v := 103943944393756597224523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 37 (v := 106305127635191419831371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 2 (v := 113388677359495887651915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 184 (v := 122833410325235178079307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 10 (v := 151167609222453049361483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 131 (v := 155889975705322694575179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 54 (v := 188946541085410211071051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 186 (v := 193668907568279856284747) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1120, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 51881770624402523211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51881770624402523211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51881770624402523211 keys moves eq walked)
end DeltaLeaf4x37
namespace DeltaLeaf4x38
def keys : List Nat := [52458231376705946699, 1233049852094117250123, 2413641472811528553547, 3594233093528939856971, 4774824714246351160395, 7136007955681173767243, 9497191197115996374091, 10677782817833407677515, 11858374438550818980939, 13038966059268230284363, 18941924162855286801483, 20122515783572698104907, 21303107404290109408331, 22483699025007520711755, 28386657128594577228875, 29567248749311988532299, 30747840370029399835723, 37831390094333867656267, 42553756577203512869963, 47276123060073158083659, 75610321957291029365835, 76790913578008440669259, 77971505198725851972683, 79152096819443263276107, 80332688440160674579531, 82693871681595497186379, 85055054923030319793227, 86235646543747731096651, 87416238164465142400075, 94499787888769610220619, 95680379509487021524043, 96860971130204432827467, 103944520854508900648011, 113389253820248191075403, 122833986785987481502795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 75 (v := 52458231376705946699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 76 (v := 1233049852094117250123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 59 (v := 2413641472811528553547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 37 (v := 3594233093528939856971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 0 (v := 4774824714246351160395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 20 (v := 7136007955681173767243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 24 (v := 9497191197115996374091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 62 (v := 10677782817833407677515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 12 (v := 11858374438550818980939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 41 (v := 13038966059268230284363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 85 (v := 18941924162855286801483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 28 (v := 20122515783572698104907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 67 (v := 21303107404290109408331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 92 (v := 22483699025007520711755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 33 (v := 28386657128594577228875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 54 (v := 29567248749311988532299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 84 (v := 30747840370029399835723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 19 (v := 37831390094333867656267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 57 (v := 42553756577203512869963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 52 (v := 47276123060073158083659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 95 (v := 75610321957291029365835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 43 (v := 76790913578008440669259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 66 (v := 77971505198725851972683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 79 (v := 79152096819443263276107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 30 (v := 80332688440160674579531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 73 (v := 82693871681595497186379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 5 (v := 85055054923030319793227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 19 (v := 86235646543747731096651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 29 (v := 87416238164465142400075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 70 (v := 94499787888769610220619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 81 (v := 95680379509487021524043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 88 (v := 96860971130204432827467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 31 (v := 103944520854508900648011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 85 (v := 113389253820248191075403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 55 (v := 122833986785987481502795) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)])]
theorem walked : RowMask.check 52458231376705946699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 52458231376705946699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 52458231376705946699 keys moves eq walked)
end DeltaLeaf4x38
