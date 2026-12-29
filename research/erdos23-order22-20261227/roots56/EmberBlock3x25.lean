import Batch004
import Batch005
import Batch015
import Batch021
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch049
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch074
import Batch083
import Batch088
import Batch096
import Batch106
import Batch113
import Batch114
import Batch123
import Batch128
import Batch129
import Batch133
import Batch137
import Batch138
import Batch142
import Batch143
import Batch145
import Batch147
import Batch149
import Batch152
import Batch153
import Batch156
import Batch165
import Batch166
import Batch172
import Batch179
import Batch180
import Batch213
import Batch218
import Batch219
import Batch233
import Batch234
import Batch240
import Batch247
import Batch255
import Batch256
import Batch258
import Batch262
import Batch284
import Batch285
import Batch291
import Batch294
import Batch295
import Batch297
import Batch305
import Batch311
import Batch324
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x22
def keys : List Nat := [10391213369339610187, 2371574454804162217035, 4732757696238984823883, 9455124179108630037579, 14177490661978275251275, 18899857144847920464971, 21261040386282743071819, 23622223627717565678667, 28344590110587210892363, 33066956593456856106059, 37789323076326501319755, 40150506317761323926603, 42511689559196146533451, 47234056042065791747147, 51956422524935436960843, 56678789007805082174539, 61401155490674727388235, 66123521973544372601931, 75568254939283663029323, 80290621422153308243019, 113347186802240824738891, 118069553285110469952587, 151126118665197986448459, 155848485148067631662155, 160570851630937276875851, 165293218113806922089547, 188905050528155148158027, 193627417011024793371723, 198349783493894438585419, 203072149976764083799115, 226683982391112309867595, 231406348873981955081291, 264462914254069471577163, 269185280736939116790859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 178 (v := 10391213369339610187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 131 (v := 2371574454804162217035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 31 (v := 4732757696238984823883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 136 (v := 9455124179108630037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 140 (v := 14177490661978275251275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 20 (v := 18899857144847920464971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 60 (v := 21261040386282743071819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 70 (v := 23622223627717565678667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 80 (v := 28344590110587210892363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 67 (v := 33066956593456856106059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 136 (v := 37789323076326501319755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 4 (v := 40150506317761323926603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 127 (v := 42511689559196146533451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 160 (v := 47234056042065791747147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 110 (v := 51956422524935436960843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 25 (v := 56678789007805082174539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 154 (v := 61401155490674727388235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 155 (v := 66123521973544372601931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 175 (v := 75568254939283663029323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 190 (v := 80290621422153308243019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 70 (v := 113347186802240824738891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 179 (v := 118069553285110469952587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 84 (v := 151126118665197986448459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 162 (v := 155848485148067631662155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 132 (v := 160570851630937276875851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 43 (v := 165293218113806922089547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 115 (v := 188905050528155148158027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 30 (v := 193627417011024793371723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 141 (v := 198349783493894438585419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 21 (v := 203072149976764083799115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 76 (v := 226683982391112309867595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 138 (v := 231406348873981955081291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 47 (v := 264462914254069471577163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 188 (v := 269185280736939116790859) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (10, 12), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 10391213369339610187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10391213369339610187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10391213369339610187 keys moves eq walked)
end EmberLeaf3x22
namespace EmberLeaf3x23
def keys : List Nat := [10679443745491321931, 1191271064462902625355, 2371862685180313928779, 3552454305897725232203, 4733045926615136535627, 5913637547332547839051, 7094229168049959142475, 8274820788767370445899, 9455412409484781749323, 10636004030202193052747, 11816595650919604356171, 12997187271637015659595, 14177778892354426963019, 15358370513071838266443, 16538962133789249569867, 17719553754506660873291, 18900145375224072176715, 21261328616658894783563, 23622511858093717390411, 28344878340963362604107, 33067244823833007817803, 37789611306702653031499, 40150794548137475638347, 42511977789572298245195, 44873161031007120852043, 47234344272441943458891, 49595527513876766065739, 51956710755311588672587, 54317893996746411279435, 56679077238181233886283, 59040260479616056493131, 61401443721050879099979, 66123810203920524313675, 75568543169659814741067, 76749134790377226044491, 151126406895574138160203, 152306998516291549463627, 160571139861313428587595, 161751731482030839891019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 3 (v := 10679443745491321931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 134 (v := 1191271064462902625355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 148 (v := 2371862685180313928779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 94 (v := 3552454305897725232203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 47 (v := 4733045926615136535627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 63 (v := 5913637547332547839051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 36 (v := 7094229168049959142475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 150 (v := 8274820788767370445899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 152 (v := 9455412409484781749323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 136 (v := 10636004030202193052747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 31 (v := 11816595650919604356171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 61 (v := 12997187271637015659595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 149 (v := 14177778892354426963019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 36 (v := 15358370513071838266443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 172 (v := 16538962133789249569867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 51 (v := 17719553754506660873291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 33 (v := 18900145375224072176715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 73 (v := 21261328616658894783563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 80 (v := 23622511858093717390411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 91 (v := 28344878340963362604107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 71 (v := 33067244823833007817803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 153 (v := 37789611306702653031499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 17 (v := 40150794548137475638347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 142 (v := 42511977789572298245195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 161 (v := 44873161031007120852043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 174 (v := 47234344272441943458891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 185 (v := 49595527513876766065739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 118 (v := 51956710755311588672587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 60 (v := 54317893996746411279435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 31 (v := 56679077238181233886283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 57 (v := 59040260479616056493131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 158 (v := 61401443721050879099979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 158 (v := 66123810203920524313675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 190 (v := 75568543169659814741067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 186 (v := 76749134790377226044491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 101 (v := 151126406895574138160203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 166 (v := 152306998516291549463627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 148 (v := 160571139861313428587595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 154 (v := 161751731482030839891019) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(352, [(0, 8), (1, 10), (2, 11), (3, 12), (4, 10), (5, 10), (6, 10), (7, 12), (8, 12), (9, 10), (10, 12)]), (416, [(0, 8), (1, 10), (2, 11), (3, 12), (4, 10), (5, 10), (6, 10), (7, 12), (8, 12), (9, 12), (10, 11)]), (480, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (9, 11), (10, 12), (11, 12)]), (864, [(0, 8), (1, 10), (2, 11), (3, 12), (4, 10), (5, 10), (6, 10), (7, 12), (8, 12), (9, 10), (10, 12)]), (928, [(0, 8), (1, 10), (2, 11), (3, 12), (4, 10), (5, 10), (6, 10), (7, 12), (8, 12), (9, 12), (10, 11)]), (960, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (10, 12), (11, 12)]), (992, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (9, 11), (10, 12), (11, 12)]), (1088, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (1104, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (1536, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8), (8, 12)]), (1600, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (2112, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 11)]), (2128, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 11)]), (2240, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 11)]), (2256, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 11)]), (2560, [(0, 3), (1, 11), (2, 10), (4, 9), (5, 6), (7, 8), (8, 12), (10, 11)]), (2624, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 11)]), (2688, [(0, 3), (1, 11), (2, 10), (4, 9), (5, 6), (7, 8), (8, 12), (10, 11)]), (2752, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 11)]), (3072, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3088, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 10679443745491321931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10679443745491321931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10679443745491321931 keys moves eq walked)
end EmberLeaf3x23
namespace EmberLeaf3x24
def keys : List Nat := [11544134873946457163, 4733910617743591670859, 9456277100613236884555, 18901010066352527311947, 28345743032091817739339, 37790475997831108166731, 42512842480700753380427, 47235208963570398594123, 56679941929309689021515, 66124674895048979448907, 75569407860788269876299, 80291774343657915089995, 113348339723745431585867, 118070706206615076799563, 151127271586702593295435, 160572004552441883722827, 188906203449659755005003, 198350936415399045432395, 226685135312616916714571, 264464067175574078424139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 58 (v := 11544134873946457163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 84 (v := 4733910617743591670859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 6 (v := 9456277100613236884555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 68 (v := 18901010066352527311947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 118 (v := 28345743032091817739339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 8 (v := 37790475997831108166731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 173 (v := 42512842480700753380427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 13 (v := 47235208963570398594123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 44 (v := 56679941929309689021515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 164 (v := 66124674895048979448907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 39 (v := 75569407860788269876299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 42 (v := 80291774343657915089995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 112 (v := 113348339723745431585867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 11 (v := 118070706206615076799563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 152 (v := 151127271586702593295435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 190 (v := 160572004552441883722827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 171 (v := 188906203449659755005003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 181 (v := 198350936415399045432395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 130 (v := 226685135312616916714571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 81 (v := 264464067175574078424139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)])]
theorem walked : RowMask.check 11544134873946457163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11544134873946457163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11544134873946457163 keys moves eq walked)
end EmberLeaf3x24
namespace EmberLeaf3x25
def keys : List Nat := [12697056378553304139, 2373880297813375910987, 4735063539248198517835, 7096246780683021124683, 9457430022117843731531, 11818613263552666338379, 18902162987857134158923, 21263346229291956765771, 28346895953596424586315, 37791628919335715013707, 40152812160770537620555, 42513995402205360227403, 44875178643640182834251, 47236361885075005441099, 49597545126509828047947, 56681094850814295868491, 59042278092249118475339, 66125827816553586295883, 75570560782292876723275, 80292927265162521936971, 113349492645250038432843, 118071859128119683646539, 151128424508207200142411, 160573157473946490569803, 188907356371164361851979, 198352089336903652279371, 226686288234121523561547, 264465220097078685271115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 111 (v := 12697056378553304139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 25 (v := 2373880297813375910987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 122 (v := 4735063539248198517835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 88 (v := 7096246780683021124683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 55 (v := 9457430022117843731531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 91 (v := 11818613263552666338379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 102 (v := 18902162987857134158923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 114 (v := 21263346229291956765771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 148 (v := 28346895953596424586315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 57 (v := 37791628919335715013707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 54 (v := 40152812160770537620555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 16 (v := 42513995402205360227403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 185 (v := 44875178643640182834251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 49 (v := 47236361885075005441099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 21 (v := 49597545126509828047947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 58 (v := 56681094850814295868491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 67 (v := 59042278092249118475339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 173 (v := 66125827816553586295883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 87 (v := 75570560782292876723275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 77 (v := 80292927265162521936971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 147 (v := 113349492645250038432843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 30 (v := 118071859128119683646539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 13 (v := 151128424508207200142411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 47 (v := 160573157473946490569803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 28 (v := 188907356371164361851979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 25 (v := 198352089336903652279371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 178 (v := 226686288234121523561547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 112 (v := 264465220097078685271115) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (416, [(0, 8), (1, 10), (2, 12), (3, 10), (5, 11), (6, 7), (7, 11), (9, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (864, [(11, 12)]), (928, [(0, 8), (1, 10), (2, 12), (3, 10), (5, 11), (6, 7), (7, 11), (9, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 12697056378553304139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12697056378553304139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12697056378553304139 keys moves eq walked)
end EmberLeaf3x25
