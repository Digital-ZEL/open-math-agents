import Batch004
import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch049
import Batch050
import Batch059
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch096
import Batch113
import Batch114
import Batch123
import Batch128
import Batch133
import Batch137
import Batch138
import Batch142
import Batch165
import Batch166
import Batch173
import Batch180
import Batch184
import Batch213
import Batch218
import Batch219
import Batch233
import Batch247
import Batch248
import Batch255
import Batch256
import Batch284
import Batch291
import Batch294
import Batch305
import Batch311
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf7x17
def keys : List Nat := [10391230957264241739, 2371574472392086848587, 4732757713826909455435, 9455124196696554669131, 18899857162435845096523, 21261040403870667703371, 23622223645305490310219, 28344590128175135523915, 37789323093914425951307, 40150506335349248558155, 42511689576784071165003, 47234056059653716378699, 75568254956871587660875, 80290621439741232874571, 113347186819828749370443, 118069553302698394584139, 151126118682785911080011, 155848485165655556293707, 160570851648525201507403, 188905050545743072789579, 193627417028612718003275, 198349783511482363216971, 226683982408700234499147, 231406348891569879712843]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 180 (v := 10391230957264241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 133 (v := 2371574472392086848587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 33 (v := 4732757713826909455435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 138 (v := 9455124196696554669131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 22 (v := 18899857162435845096523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 62 (v := 21261040403870667703371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 72 (v := 23622223645305490310219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 82 (v := 28344590128175135523915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 138 (v := 37789323093914425951307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 6 (v := 40150506335349248558155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 129 (v := 42511689576784071165003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 161 (v := 47234056059653716378699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 177 (v := 75568254956871587660875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 0 (v := 80290621439741232874571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 72 (v := 113347186819828749370443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 181 (v := 118069553302698394584139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 86 (v := 151126118682785911080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 164 (v := 155848485165655556293707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 134 (v := 160570851648525201507403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 117 (v := 188905050545743072789579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 32 (v := 193627417028612718003275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 142 (v := 198349783511482363216971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 78 (v := 226683982408700234499147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 140 (v := 231406348891569879712843) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3584, [(0, 10), (1, 8), (2, 12), (4, 5), (5, 7), (6, 9), (7, 11), (9, 10), (10, 12)]), (3648, [(0, 10), (1, 8), (2, 12), (4, 5), (5, 7), (6, 9), (7, 11), (9, 10), (10, 12)])]
theorem walked : RowMask.check 10391230957264241739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10391230957264241739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10391230957264241739 keys moves eq walked)
end CedarLeaf7x17
namespace CedarLeaf7x18
def keys : List Nat := [10679461333415953483, 1191271082050827256907, 2371862702768238560331, 3552454323485649863755, 5913637564920472470603, 7094229185637883774027, 8274820806355295077451, 9455412427072706380875, 11816595668507528987723, 20080737013529408111691, 24803103496399053325387, 28344878358551287235659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 5 (v := 10679461333415953483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 136 (v := 1191271082050827256907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 150 (v := 2371862702768238560331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 96 (v := 3552454323485649863755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 65 (v := 5913637564920472470603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 38 (v := 7094229185637883774027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 152 (v := 8274820806355295077451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 154 (v := 9455412427072706380875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 33 (v := 11816595668507528987723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 17 (v := 20080737013529408111691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 22 (v := 24803103496399053325387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 93 (v := 28344878358551287235659) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(64, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (192, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (256, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (288, [(0, 8), (1, 10), (2, 11), (3, 9), (4, 12), (5, 10), (6, 9), (7, 10), (8, 10), (9, 10), (10, 11), (11, 12)]), (304, [(0, 8), (1, 10), (2, 11), (3, 9), (4, 12), (5, 10), (6, 9), (7, 10), (8, 10), (9, 10), (10, 11), (11, 12)]), (320, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (352, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (368, [(0, 8), (1, 10), (2, 11), (3, 9), (4, 12), (5, 10), (6, 9), (7, 10), (8, 10), (9, 10), (10, 11), (11, 12)]), (416, [(0, 8), (1, 10), (2, 11), (3, 9), (4, 12), (5, 10), (6, 9), (7, 10), (8, 10), (9, 10), (10, 11), (11, 12)]), (448, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (512, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (544, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (576, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (608, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (640, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (672, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (704, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (736, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1024, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1040, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1088, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1104, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1536, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 11), (5, 6), (6, 12), (7, 8), (8, 11), (11, 12)]), (2048, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2064, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2112, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2128, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2176, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2240, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2560, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2624, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (2688, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2752, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (3072, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (3088, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 10679461333415953483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10679461333415953483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10679461333415953483 keys moves eq walked)
end CedarLeaf7x18
namespace CedarLeaf7x19
def keys : List Nat := [10967691709567665227, 1191559312426978968651, 2372150933144390272075, 3552742553861801575499, 4733334174579212878923, 5913925795296624182347, 7094517416014035485771, 9455700657448858092619, 11816883898883680699467, 18900433623188148520011, 20081025243905559823435, 21261616864622971126859, 22442208485340382430283, 23622800106057793733707, 24803391726775205037131, 25983983347492616340555, 28345166588927438947403, 37789899554666729374795, 40151082796101551981643, 42512266037536374588491, 44873449278971197195339, 47234632520406019802187, 49595815761840842409035, 75568831417623891084363, 76749423038341302387787, 80291197900493536298059, 81471789521210947601483, 113347763280581052793931, 118070129763450698007627, 151126695143538214503499, 155849061626407859717195, 160571428109277504930891, 188905627006495376213067, 193627993489365021426763, 198350359972234666640459, 226684558869452537922635, 231406925352322183136331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 27 (v := 10967691709567665227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 154 (v := 1191559312426978968651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 167 (v := 2372150933144390272075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 112 (v := 3552742553861801575499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 66 (v := 4733334174579212878923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 79 (v := 5913925795296624182347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 53 (v := 7094517416014035485771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 172 (v := 9455700657448858092619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 47 (v := 11816883898883680699467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 48 (v := 18900433623188148520011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 26 (v := 20081025243905559823435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 88 (v := 21261616864622971126859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 175 (v := 22442208485340382430283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 90 (v := 23622800106057793733707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 28 (v := 24803391726775205037131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 155 (v := 25983983347492616340555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 104 (v := 28345166588927438947403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 171 (v := 37789899554666729374795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 26 (v := 40151082796101551981643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 157 (v := 42512266037536374588491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 168 (v := 44873449278971197195339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 186 (v := 47234632520406019802187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 191 (v := 49595815761840842409035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 15 (v := 75568831417623891084363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 7 (v := 76749423038341302387787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 27 (v := 80291197900493536298059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 25 (v := 81471789521210947601483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 90 (v := 113347763280581052793931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 3 (v := 118070129763450698007627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 122 (v := 151126695143538214503499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 3 (v := 155849061626407859717195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 165 (v := 160571428109277504930891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 144 (v := 188905627006495376213067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 54 (v := 193627993489365021426763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 163 (v := 198350359972234666640459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 106 (v := 226684558869452537922635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 166 (v := 231406925352322183136331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (368, [(11, 12)]), (416, [(0, 8), (1, 10), (2, 12), (3, 10), (4, 11), (5, 9), (6, 7), (7, 9), (8, 10), (9, 10), (10, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3584, [(0, 10), (1, 8), (2, 12), (4, 5), (5, 7), (6, 9), (7, 11), (9, 10), (10, 12)]), (3648, [(0, 10), (1, 8), (2, 12), (4, 5), (5, 7), (6, 9), (7, 11), (9, 10), (10, 12)])]
theorem walked : RowMask.check 10967691709567665227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10967691709567665227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10967691709567665227 keys moves eq walked)
end CedarLeaf7x19
namespace CedarLeaf7x20
def keys : List Nat := [11544152461871088715, 4733910635331516302411, 9456277118201161516107, 18901010083940451943499, 23623376566810097157195, 28345743049679742370891, 37790476015419032798283, 42512842498288678011979, 47235208981158323225675, 75569407878376194507851, 80291774361245839721547, 113348339741333356217419, 118070706224203001431115, 151127271604290517926987, 160572004570029808354379, 188906203467247679636555, 198350936432986970063947, 226685135330204841346123, 264464067193162003055691]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 60 (v := 11544152461871088715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 86 (v := 4733910635331516302411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 8 (v := 9456277118201161516107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 70 (v := 18901010083940451943499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 97 (v := 23623376566810097157195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 120 (v := 28345743049679742370891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 10 (v := 37790476015419032798283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 175 (v := 42512842498288678011979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 14 (v := 47235208981158323225675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 41 (v := 75569407878376194507851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 44 (v := 80291774361245839721547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 114 (v := 113348339741333356217419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 13 (v := 118070706224203001431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 154 (v := 151127271604290517926987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 0 (v := 160572004570029808354379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 173 (v := 188906203467247679636555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 182 (v := 198350936432986970063947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 132 (v := 226685135330204841346123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 83 (v := 264464067193162003055691) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)])]
theorem walked : RowMask.check 11544152461871088715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11544152461871088715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11544152461871088715 keys moves eq walked)
end CedarLeaf7x20
