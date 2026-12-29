import Batch010
import Batch017
import Batch024
import Batch028
import Batch035
import Batch044
import Batch053
import Batch056
import Batch061
import Batch062
import Batch077
import Batch080
import Batch084
import Batch086
import Batch099
import Batch101
import Batch104
import Batch117
import Batch131
import Batch140
import Batch170
import Batch174
import Batch176
import Batch177
import Batch182
import Batch186
import Batch189
import Batch190
import Batch191
import Batch192
import Batch198
import Batch199
import Batch200
import Batch201
import Batch202
import Batch207
import Batch208
import Batch209
import Batch215
import Batch222
import Batch238
import Batch244
import Batch249
import Batch252
import Batch269
import Batch271
import Batch286
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x27
def keys : List Nat := [41505477082940900427, 9486238442822231327819, 18930971408561521755211, 37820437340040102609995, 75599369202997264319563, 85044102168736554746955, 94488835134475845174347, 113378301065954426029131, 151157232928911587738699, 170046698860390168593483, 188936164791868749448267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 1 (v := 41505477082940900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 24 (v := 9486238442822231327819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 47 (v := 18930971408561521755211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 113 (v := 37820437340040102609995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 4 (v := 75599369202997264319563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 169 (v := 85044102168736554746955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 189 (v := 94488835134475845174347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 91 (v := 113378301065954426029131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 42 (v := 151157232928911587738699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 19 (v := 170046698860390168593483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 115 (v := 188936164791868749448267) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 41505477082940900427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41505477082940900427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41505477082940900427 keys moves eq walked)
end DeltaLeaf4x27
namespace DeltaLeaf4x28
def keys : List Nat := [42081937835244323915, 1222673558552655627339, 2403265179270066930763, 4764448420704889537611, 7125631662139712144459, 9486814903574534751307, 10667406524291946054731, 11847998145009357358155, 18931547869313825178699, 20112139490031236482123, 21292731110748647785547, 28376280835053115606091, 30737464076487938212939, 37821013800792406033483, 42543380283662051247179, 47265746766531696460875, 75599945663749567743051, 76780537284466979046475, 77961128905184390349899, 80322312146619212956747, 82683495388054035563595, 85044678629488858170443, 86225270250206269473867, 87405861870923680777291, 94489411595228148597835, 95670003215945559901259, 96850594836662971204683, 103934144560967439025227, 106295327802402261632075, 113378877526706729452619, 122823610492446019880011, 151157809389663891162187, 153518992631098713769035, 155880175872533536375883, 158241359113968358982731, 170047275321142472016971, 172408458562577294623819, 188936741252621052871755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 21 (v := 42081937835244323915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 119 (v := 1222673558552655627339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 126 (v := 2403265179270066930763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 80 (v := 4764448420704889537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 21 (v := 7125631662139712144459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 40 (v := 9486814903574534751307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 125 (v := 10667406524291946054731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 21 (v := 11847998145009357358155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 66 (v := 18931547869313825178699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 177 (v := 20112139490031236482123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 165 (v := 21292731110748647785547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 12 (v := 28376280835053115606091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 25 (v := 30737464076487938212939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 130 (v := 37821013800792406033483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 3 (v := 42543380283662051247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 73 (v := 47265746766531696460875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 23 (v := 75599945663749567743051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 10 (v := 76780537284466979046475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 107 (v := 77961128905184390349899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 117 (v := 80322312146619212956747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 30 (v := 82683495388054035563595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 183 (v := 85044678629488858170443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 82 (v := 86225270250206269473867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 75 (v := 87405861870923680777291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 13 (v := 94489411595228148597835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 134 (v := 95670003215945559901259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 162 (v := 96850594836662971204683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 163 (v := 103934144560967439025227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 25 (v := 106295327802402261632075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 104 (v := 113378877526706729452619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 142 (v := 122823610492446019880011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 61 (v := 151157809389663891162187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 68 (v := 153518992631098713769035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 87 (v := 155880175872533536375883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 89 (v := 158241359113968358982731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 37 (v := 170047275321142472016971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 108 (v := 172408458562577294623819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 131 (v := 188936741252621052871755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 42081937835244323915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42081937835244323915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42081937835244323915 keys moves eq walked)
end DeltaLeaf4x28
namespace DeltaLeaf4x29
def keys : List Nat := [42658398587547747403, 2403841640022370354251, 4765024881457192961099, 9487391364326838174795, 11848574605761660781643, 18932124330066128602187, 21293307571500951209035, 28376857295805419029579, 37821590261544709456971, 42543956744414354670667, 47266323227283999884363, 75600522124501871166539, 77961705365936693773387, 80322888607371516380235, 85045255090241161593931, 87406438331675984200779, 94489988055980452021323, 96851171297415274628171, 103934721021719742448715, 113379453987459032876107, 122824186953198323303499, 151158385850416194585675, 155880752333285839799371, 170047851781894775440459, 188937317713373356295243, 193659684196243001508939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 30 (v := 42658398587547747403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 135 (v := 2403841640022370354251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 87 (v := 4765024881457192961099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 49 (v := 9487391364326838174795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 30 (v := 11848574605761660781643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 75 (v := 18932124330066128602187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 174 (v := 21293307571500951209035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 21 (v := 28376857295805419029579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 139 (v := 37821590261544709456971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 10 (v := 42543956744414354670667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 82 (v := 47266323227283999884363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 32 (v := 75600522124501871166539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 110 (v := 77961705365936693773387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 124 (v := 80322888607371516380235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 0 (v := 85045255090241161593931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 78 (v := 87406438331675984200779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 20 (v := 94489988055980452021323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 164 (v := 96851171297415274628171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 170 (v := 103934721021719742448715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 112 (v := 113379453987459032876107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 149 (v := 122824186953198323303499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 70 (v := 151158385850416194585675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 94 (v := 155880752333285839799371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 46 (v := 170047851781894775440459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 140 (v := 188937317713373356295243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 162 (v := 193659684196243001508939) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1120, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 42658398587547747403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42658398587547747403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42658398587547747403 keys moves eq walked)
end DeltaLeaf4x29
namespace DeltaLeaf4x30
def keys : List Nat := [43234859339851170891, 1223826480057262474315, 2404418100774673777739, 3585009721492085081163, 4765601342209496384587, 7126784583644318991435, 9487967825079141598283, 10668559445796552901707, 11849151066513964205131, 13029742687231375508555, 18932700790818432025675, 20113292411535843329099, 21293884032253254632523, 22474475652970665935947, 28377433756557722453067, 29558025377275133756491, 30738616997992545059915, 37822166722297012880459, 42544533205166658094155, 47266899688036303307851, 75601098585254174590027, 76781690205971585893451, 77962281826688997196875, 79142873447406408500299, 80323465068123819803723, 82684648309558642410571, 85045831550993465017419, 86226423171710876320843, 87407014792428287624267, 88587606413145698927691, 94490564516732755444811, 95671156137450166748235, 96851747758167578051659, 98032339378884989355083, 103935297482472045872203, 105115889103189457175627, 106296480723906868479051, 113380030448211336299595, 122824763413950626726987, 151158962311168498009163, 155881328794038143222859, 170048428242647078863947, 188937894174125659718731, 193660260656995304932427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 36 (v := 43234859339851170891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 128 (v := 1223826480057262474315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 141 (v := 2404418100774673777739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 99 (v := 3585009721492085081163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 92 (v := 4765601342209496384587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 25 (v := 7126784583644318991435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 55 (v := 9487967825079141598283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 134 (v := 10668559445796552901707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 36 (v := 11849151066513964205131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 162 (v := 13029742687231375508555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 81 (v := 18932700790818432025675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 186 (v := 20113292411535843329099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 179 (v := 21293884032253254632523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 43 (v := 22474475652970665935947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 25 (v := 28377433756557722453067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 53 (v := 29558025377275133756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 30 (v := 30738616997992545059915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 143 (v := 37822166722297012880459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 13 (v := 42544533205166658094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 85 (v := 47266899688036303307851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 38 (v := 75601098585254174590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 19 (v := 76781690205971585893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 116 (v := 77962281826688997196875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 63 (v := 79142873447406408500299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 129 (v := 80323465068123819803723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 31 (v := 82684648309558642410571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 5 (v := 85045831550993465017419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 91 (v := 86226423171710876320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 83 (v := 87407014792428287624267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 121 (v := 88587606413145698927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 26 (v := 94490564516732755444811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 141 (v := 95671156137450166748235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 169 (v := 96851747758167578051659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 22 (v := 98032339378884989355083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 173 (v := 103935297482472045872203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 130 (v := 105115889103189457175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 27 (v := 106296480723906868479051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 115 (v := 113380030448211336299595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 151 (v := 122824763413950626726987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 76 (v := 151158962311168498009163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 99 (v := 155881328794038143222859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 52 (v := 170048428242647078863947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 144 (v := 188937894174125659718731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 165 (v := 193660260656995304932427) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 43234859339851170891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43234859339851170891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43234859339851170891 keys moves eq walked)
end DeltaLeaf4x30
