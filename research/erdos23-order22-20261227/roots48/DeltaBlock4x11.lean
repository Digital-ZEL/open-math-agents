import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch041
import Batch042
import Batch048
import Batch049
import Batch055
import Batch058
import Batch059
import Batch062
import Batch072
import Batch073
import Batch079
import Batch082
import Batch083
import Batch085
import Batch095
import Batch096
import Batch100
import Batch102
import Batch112
import Batch113
import Batch127
import Batch128
import Batch137
import Batch164
import Batch165
import Batch172
import Batch175
import Batch177
import Batch179
import Batch185
import Batch187
import Batch190
import Batch191
import Batch196
import Batch200
import Batch201
import Batch202
import Batch206
import Batch208
import Batch212
import Batch213
import Batch221
import Batch232
import Batch233
import Batch242
import Batch247
import Batch251
import Batch255
import Batch259
import Batch266
import Batch283
import Batch284
import Batch290
import Batch294
import Batch304
import Batch305
import Batch309
import Batch311
import Batch313
import Batch314
import Batch315
import Batch317
import Batch323
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x8
def keys : List Nat := [5764910440128644171, 2366948151874951251019, 4728131393309773857867, 9450497876179419071563, 11811681117614241678411, 18895230841918709498955, 21256414083353532105803, 28339963807657999926347, 37784696773397290353739, 42507063256266935567435, 47229429739136580781131, 75563628636354452063307, 77924811877789274670155, 80285995119224097277003, 85008361602093742490699, 94453094567833032918091, 96814277809267855524939, 103897827533572323345483, 113342560499311613772875, 122787293465050904200267, 151121492362268775482443, 155843858845138420696139, 170010958293747356337227, 188900424225225937192011, 193622790708095582405707, 226679356088183098901579, 231401722571052744115275, 245568822019661679756363, 264458287951140260611147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 78 (v := 5764910440128644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 127 (v := 2366948151874951251019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 54 (v := 4728131393309773857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 177 (v := 9450497876179419071563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 107 (v := 11811681117614241678411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 158 (v := 18895230841918709498955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 101 (v := 21256414083353532105803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 163 (v := 28339963807657999926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 77 (v := 37784696773397290353739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 171 (v := 42507063256266935567435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 43 (v := 47229429739136580781131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 132 (v := 75563628636354452063307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 18 (v := 77924811877789274670155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 52 (v := 80285995119224097277003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 131 (v := 85008361602093742490699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 78 (v := 94453094567833032918091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 45 (v := 96814277809267855524939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 64 (v := 103897827533572323345483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 94 (v := 113342560499311613772875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 82 (v := 122787293465050904200267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 0 (v := 151121492362268775482443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 35 (v := 155843858845138420696139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 84 (v := 170010958293747356337227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 63 (v := 188900424225225937192011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 113 (v := 193622790708095582405707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 40 (v := 226679356088183098901579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 36 (v := 231401722571052744115275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 165 (v := 245568822019661679756363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 94 (v := 264458287951140260611147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)])]
theorem walked : RowMask.check 5764910440128644171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5764910440128644171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5764910440128644171 keys moves eq walked)
end DeltaLeaf4x8
namespace DeltaLeaf4x9
def keys : List Nat := [6341371192432067659, 1186932991909843371083, 2367524612627254674507, 3548116233344665977931, 4728707854062077281355, 7089891095496899888203, 9451074336931722495051, 10631665957649133798475, 11812257578366545101899, 12992849199083956405323, 18895807302671012922443, 20076398923388424225867, 21256990544105835529291, 22437582164823246832715, 28340540268410303349835, 29521131889127714653259, 30701723509845125956683, 37785273234149593777227, 42507639717019238990923, 47230006199888884204619, 75564205097106755486795, 76744796717824166790219, 77925388338541578093643, 79105979959258989397067, 80286571579976400700491, 82647754821411223307339, 85008938062846045914187, 86189529683563457217611, 87370121304280868521035, 94453671028585336341579, 95634262649302747645003, 96814854270020158948427, 97995445890737570251851, 103898403994324626768971, 105078995615042038072395, 106259587235759449375819, 113343136960063917196363, 122787869925803207623755, 151122068823021078905931, 155844435305890724119627, 170011534754499659760715, 188901000685978240615499, 193623367168847885829195, 226679932548935402325067, 231402299031805047538763, 245569398480413983179851, 264458864411892564034635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 124 (v := 6341371192432067659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 20 (v := 1186932991909843371083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 173 (v := 2367524612627254674507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 34 (v := 3548116233344665977931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 98 (v := 4728707854062077281355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 142 (v := 7089891095496899888203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 14 (v := 9451074336931722495051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 92 (v := 10631665957649133798475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 136 (v := 11812257578366545101899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 34 (v := 12992849199083956405323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 11 (v := 18895807302671012922443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 138 (v := 20076398923388424225867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 141 (v := 21256990544105835529291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 134 (v := 22437582164823246832715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 187 (v := 28340540268410303349835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 96 (v := 29521131889127714653259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 119 (v := 30701723509845125956683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 119 (v := 37785273234149593777227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 16 (v := 42507639717019238990923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 67 (v := 47230006199888884204619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 171 (v := 75564205097106755486795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 114 (v := 76744796717824166790219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 32 (v := 77925388338541578093643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 15 (v := 79105979959258989397067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 88 (v := 80286571579976400700491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 71 (v := 82647754821411223307339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 145 (v := 85008938062846045914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 179 (v := 86189529683563457217611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 173 (v := 87370121304280868521035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 108 (v := 94453671028585336341579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 33 (v := 95634262649302747645003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 53 (v := 96814854270020158948427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 11 (v := 97995445890737570251851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 74 (v := 103898403994324626768971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 84 (v := 105078995615042038072395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 174 (v := 106259587235759449375819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 118 (v := 113343136960063917196363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 94 (v := 122787869925803207623755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 45 (v := 151122068823021078905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 77 (v := 155844435305890724119627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 129 (v := 170011534754499659760715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 104 (v := 188901000685978240615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 149 (v := 193623367168847885829195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 74 (v := 226679932548935402325067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 67 (v := 231402299031805047538763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 191 (v := 245569398480413983179851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 114 (v := 264458864411892564034635) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)])]
theorem walked : RowMask.check 6341371192432067659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6341371192432067659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6341371192432067659 keys moves eq walked)
end DeltaLeaf4x9
namespace DeltaLeaf4x10
def keys : List Nat := [9223674953949185099, 18898689606432530039883, 37788155537911110894667, 75567087400868272604235, 113346019263825434313803, 151124951126782596023371, 188903882989739757732939, 226682814852696919442507, 264461746715654081152075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 58 (v := 9223674953949185099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 132 (v := 18898689606432530039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 26 (v := 37788155537911110894667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 75 (v := 75567087400868272604235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 187 (v := 113346019263825434313803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 160 (v := 151124951126782596023371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 8 (v := 188903882989739757732939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 169 (v := 226682814852696919442507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 170 (v := 264461746715654081152075) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9223674953949185099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9223674953949185099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9223674953949185099 keys moves eq walked)
end DeltaLeaf4x10
namespace DeltaLeaf4x11
def keys : List Nat := [9800135706252608587, 1190391756423663912011, 2370983377141075215435, 4732166618575897822283, 7093349860010720429131, 9454533101445543035979, 11815716342880365642827, 18899266067184833463371, 20079857687902244766795, 21260449308619656070219, 28343999032924123890763, 30705182274358946497611, 37788731998663414318155, 42511098481533059531851, 47233464964402704745547, 75567663861620576027723, 76748255482337987331147, 77928847103055398634571, 80290030344490221241419, 82651213585925043848267, 85012396827359866455115, 87373580068794689061963, 94457129793099156882507, 96818313034533979489355, 103901862758838447309899, 106263046000273269916747, 113346595724577737737291, 122791328690317028164683, 151125527587534899446859, 153486710828969722053707, 155847894070404544660555, 158209077311839367267403, 160570260553274189874251, 162931443794709012481099, 188904459450492061156427, 198349192416231351583819, 226683391313449222865995, 229044574554884045472843, 231405757796318868079691, 233766941037753690686539, 236128124279188513293387, 238489307520623335900235, 264462323176406384575563, 273907056142145675002955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 125 (v := 9800135706252608587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 101 (v := 1190391756423663912011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 80 (v := 2370983377141075215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 178 (v := 4732166618575897822283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 10 (v := 7093349860010720429131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 95 (v := 9454533101445543035979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 2 (v := 11815716342880365642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 179 (v := 18899266067184833463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 190 (v := 20079857687902244766795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 31 (v := 21260449308619656070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 58 (v := 28343999032924123890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 157 (v := 30705182274358946497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 88 (v := 37788731998663414318155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 87 (v := 42511098481533059531851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 131 (v := 47233464964402704745547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 131 (v := 75567663861620576027723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 163 (v := 76748255482337987331147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 77 (v := 77928847103055398634571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 152 (v := 80290030344490221241419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 93 (v := 82651213585925043848267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 185 (v := 85012396827359866455115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 184 (v := 87373580068794689061963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 186 (v := 94457129793099156882507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 84 (v := 96818313034533979489355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 103 (v := 103901862758838447309899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 179 (v := 106263046000273269916747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 32 (v := 113346595724577737737291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 126 (v := 122791328690317028164683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 33 (v := 151125527587534899446859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 191 (v := 153486710828969722053707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 117 (v := 155847894070404544660555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 146 (v := 158209077311839367267403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 92 (v := 160570260553274189874251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 182 (v := 162931443794709012481099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 69 (v := 188904459450492061156427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 112 (v := 198349192416231351583819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 32 (v := 226683391313449222865995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 119 (v := 229044574554884045472843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 101 (v := 231405757796318868079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 68 (v := 233766941037753690686539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 115 (v := 236128124279188513293387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 143 (v := 238489307520623335900235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 10 (v := 264462323176406384575563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 152 (v := 273907056142145675002955) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3296, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)]), (3776, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9800135706252608587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9800135706252608587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9800135706252608587 keys moves eq walked)
end DeltaLeaf4x11
