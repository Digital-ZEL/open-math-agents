import Batch008
import Batch009
import Batch010
import Batch023
import Batch034
import Batch035
import Batch043
import Batch052
import Batch053
import Batch076
import Batch077
import Batch084
import Batch089
import Batch090
import Batch093
import Batch098
import Batch099
import Batch116
import Batch117
import Batch118
import Batch124
import Batch130
import Batch131
import Batch134
import Batch140
import Batch150
import Batch152
import Batch154
import Batch157
import Batch158
import Batch169
import Batch170
import Batch182
import Batch189
import Batch190
import Batch198
import Batch199
import Batch204
import Batch207
import Batch237
import Batch238
import Batch239
import Batch257
import Batch258
import Batch268
import Batch269
import Batch277
import Batch286
import Batch287
import Batch295
import Batch298
import Batch300
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x61
def keys : List Nat := [35760551782296618059, 2396943793217119224907, 4758127034651941831755, 7119310276086764438603, 18925226483260877472843, 21286409724695700079691, 23647592966130522686539, 26008776207565345293387, 37814692414739458327627, 40175875656174280934475, 42537058897609103541323, 44898242139043926148171, 56704158346218039182411, 59065341587652861789259, 61426524829087684396107, 75593624277696620037195, 80315990760566265250891, 94483090209175200891979, 99205456692044846105675, 151151488003610943456331, 226709351729525266875467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 156 (v := 35760551782296618059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 186 (v := 2396943793217119224907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 105 (v := 4758127034651941831755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 114 (v := 7119310276086764438603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 103 (v := 18925226483260877472843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 108 (v := 21286409724695700079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 91 (v := 23647592966130522686539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 42 (v := 26008776207565345293387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 165 (v := 37814692414739458327627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 118 (v := 40175875656174280934475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 98 (v := 42537058897609103541323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 131 (v := 44898242139043926148171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 48 (v := 56704158346218039182411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 147 (v := 59065341587652861789259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 58 (v := 61426524829087684396107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 41 (v := 75593624277696620037195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 7 (v := 80315990760566265250891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 120 (v := 94483090209175200891979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 14 (v := 99205456692044846105675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 10 (v := 151151488003610943456331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 87 (v := 226709351729525266875467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (160, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (224, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (672, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (704, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 35760551782296618059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35760551782296618059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35760551782296618059 keys moves eq walked)
end FjordLeaf5x61
namespace FjordLeaf5x62
def keys : List Nat := [36913473286903465035, 75594777199201226884171, 151152640925115550303307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 1 (v := 36913473286903465035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 70 (v := 75594777199201226884171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 46 (v := 151152640925115550303307) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36913473286903465035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36913473286903465035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36913473286903465035 keys moves eq walked)
end FjordLeaf5x62
namespace FjordLeaf5x63
def keys : List Nat := [39219316296117158987, 4761585799165762372683, 9483952282035407586379, 18928685247774698013771, 28373418213513988441163, 37818151179253278868555, 47262884144992569295947, 56707617110731859723339, 66152350076471150150731, 75597083042210440578123, 80319449525080085791819, 85041816007949731005515, 94486548973689021432907, 103931281939428311860299, 151154946768124763997259, 160599679733864054424651, 170044412699603344852043, 179489145665342635279435, 188933878631081925706827, 198378611596821216134219, 207823344562560506561611, 217268077528299796989003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 124 (v := 39219316296117158987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 15 (v := 4761585799165762372683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 159 (v := 9483952282035407586379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 187 (v := 18928685247774698013771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 155 (v := 28373418213513988441163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 61 (v := 37818151179253278868555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 36 (v := 47262884144992569295947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 80 (v := 56707617110731859723339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 187 (v := 66152350076471150150731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 151 (v := 75597083042210440578123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 78 (v := 80319449525080085791819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 141 (v := 85041816007949731005515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 164 (v := 94486548973689021432907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 143 (v := 103931281939428311860299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 167 (v := 151154946768124763997259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 135 (v := 160599679733864054424651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 161 (v := 170044412699603344852043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 147 (v := 179489145665342635279435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 66 (v := 188933878631081925706827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 79 (v := 198378611596821216134219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 127 (v := 207823344562560506561611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 169 (v := 217268077528299796989003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 39219316296117158987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39219316296117158987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39219316296117158987 keys moves eq walked)
end FjordLeaf5x63
namespace FjordLeaf5x64
def keys : List Nat := [41525159305330852939, 9486258125044621280331, 18930991090783911707723, 37820457022262492562507, 56709922953741073417291, 75599388885219654272075, 94488854816698235126859, 151157252611133977691211, 170046718542612558545995, 188936184474091139400779, 207825650405569720255563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 15 (v := 41525159305330852939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 35 (v := 9486258125044621280331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 61 (v := 18930991090783911707723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 125 (v := 37820457022262492562507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 102 (v := 56709922953741073417291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 18 (v := 75599388885219654272075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 9 (v := 94488854816698235126859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 55 (v := 151157252611133977691211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 32 (v := 170046718542612558545995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 126 (v := 188936184474091139400779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 148 (v := 207825650405569720255563) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (896, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 41525159305330852939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41525159305330852939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41525159305330852939 keys moves eq walked)
end FjordLeaf5x64
namespace FjordLeaf5x65
def keys : List Nat := [43831002314544546891, 4766197485184189760587, 18933296933793125401675, 23655663416662770615371, 37822762865271706256459, 42545129348141351470155, 56712228796750287111243, 61434595279619932324939, 75601694728228867966027, 80324061211098513179723, 94491160659707448820811, 99213527142577094034507, 151159558454143191385163, 170049024385621772239947, 188938490317100353094731, 207827956248578933949515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 48 (v := 43831002314544546891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 100 (v := 4766197485184189760587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 92 (v := 18933296933793125401675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 189 (v := 23655663416662770615371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 153 (v := 37822762865271706256459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 20 (v := 42545129348141351470155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 112 (v := 56712228796750287111243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 90 (v := 61434595279619932324939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 50 (v := 75601694728228867966027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 137 (v := 80324061211098513179723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 34 (v := 94491160659707448820811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 64 (v := 99213527142577094034507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 87 (v := 151159558454143191385163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 62 (v := 170049024385621772239947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 152 (v := 188938490317100353094731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 158 (v := 207827956248578933949515) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (11, 12)]), (192, [(0, 7), (5, 11), (6, 12), (11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12)]), (1216, [(0, 7), (5, 11), (6, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 43831002314544546891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43831002314544546891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43831002314544546891 keys moves eq walked)
end FjordLeaf5x65
namespace FjordLeaf5x66
def keys : List Nat := [46136845323758240843, 18935602776802339095627, 37825068708280919950411, 75604000571238081659979, 94493466502716662514763, 151161864297152405079115, 188940796160109566788683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 77 (v := 46136845323758240843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 115 (v := 18935602776802339095627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 176 (v := 37825068708280919950411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 75 (v := 75604000571238081659979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 55 (v := 94493466502716662514763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 115 (v := 151161864297152405079115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 175 (v := 188940796160109566788683) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(768, [(11, 12)])]
theorem walked : RowMask.check 46136845323758240843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46136845323758240843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46136845323758240843 keys moves eq walked)
end FjordLeaf5x66
namespace FjordLeaf5x67
def keys : List Nat := [48442688332971934795, 4770809171202617148491, 9493175654072262362187, 18937908619811552789579, 23660275102681198003275, 28382641585550843216971, 37827374551290133644363, 42549741034159778858059, 47272107517029424071755, 56716840482768714499147, 66161573448508004926539, 75606306414247295353931, 80328672897116940567627, 85051039379986585781323, 94495772345725876208715, 99218138828595521422411, 103940505311465166636107, 151164170140161618773067, 160608903105900909200459, 188943102003118780482635, 198387834968858070910027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 127 (v := 48442688332971934795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 137 (v := 4770809171202617148491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 98 (v := 9493175654072262362187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 159 (v := 18937908619811552789579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 22 (v := 23660275102681198003275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 63 (v := 28382641585550843216971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 24 (v := 37827374551290133644363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 49 (v := 42549741034159778858059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 116 (v := 47272107517029424071755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 123 (v := 56716840482768714499147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 24 (v := 66161573448508004926539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 106 (v := 75606306414247295353931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 164 (v := 80328672897116940567627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 27 (v := 85051039379986585781323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 84 (v := 94495772345725876208715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 79 (v := 99218138828595521422411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 191 (v := 103940505311465166636107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 161 (v := 151164170140161618773067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 22 (v := 160608903105900909200459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 20 (v := 188943102003118780482635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 125 (v := 198387834968858070910027) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 48442688332971934795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48442688332971934795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48442688332971934795 keys moves eq walked)
end FjordLeaf5x67
namespace FjordLeaf5x68
def keys : List Nat := [50748531342185628747, 18940214462820766483531, 37829680394299347338315, 56719146325777928193099, 75608612257256509047883, 94498078188735089902667, 151166475983170832467019, 188945407846127994176587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 162 (v := 50748531342185628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 181 (v := 18940214462820766483531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 53 (v := 37829680394299347338315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 130 (v := 56719146325777928193099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 129 (v := 75608612257256509047883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 97 (v := 94498078188735089902667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 1 (v := 151166475983170832467019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 45 (v := 188945407846127994176587) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 50748531342185628747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50748531342185628747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50748531342185628747 keys moves eq walked)
end FjordLeaf5x68
