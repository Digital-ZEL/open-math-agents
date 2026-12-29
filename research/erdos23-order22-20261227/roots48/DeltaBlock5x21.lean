import Batch004
import Batch005
import Batch015
import Batch021
import Batch027
import Batch073
import Batch079
import Batch082
import Batch083
import Batch085
import Batch112
import Batch113
import Batch114
import Batch122
import Batch165
import Batch166
import Batch175
import Batch196
import Batch201
import Batch212
import Batch213
import Batch217
import Batch232
import Batch234
import Batch267
import Batch283
import Batch285
import Batch304
import Batch306
import Batch318
import Batch323
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group12
import Group13
import Group17
import Group18
import Group19
import Group23
import Group24
import Group25
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x18
def keys : List Nat := [8071322996348224587, 2369254564431170831435, 18897537254474929079371, 21258720495909751686219, 37787003185953509934155, 40148186427388332541003, 75565935048910671643723, 77927118290345494250571, 94455400980389252498507, 96816584221824075105355, 113344866911867833353291, 115706050153302655960139, 151123798774824995062859, 170013264706303575917643, 188902730637782156772427, 226681662500739318481995, 245571128432217899336779, 264460594363696480191563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 11 (v := 8071322996348224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 19 (v := 2369254564431170831435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 88 (v := 18897537254474929079371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 177 (v := 21258720495909751686219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 186 (v := 37787003185953509934155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 134 (v := 40148186427388332541003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 43 (v := 75565935048910671643723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 48 (v := 77927118290345494250571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 153 (v := 94455400980389252498507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 65 (v := 96816584221824075105355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 167 (v := 113344866911867833353291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 6 (v := 115706050153302655960139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 122 (v := 151123798774824995062859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 13 (v := 170013264706303575917643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 170 (v := 188902730637782156772427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 138 (v := 226681662500739318481995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 40 (v := 245571128432217899336779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 154 (v := 264460594363696480191563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(7, 8), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 8071322996348224587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8071322996348224587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8071322996348224587 keys moves eq walked)
end DeltaLeaf5x18
namespace DeltaLeaf5x19
def keys : List Nat := [8647783748651648075, 1189239404466062951499, 2369831025183474254923, 3550422645900885558347, 18898113715227232502859, 20078705335944643806283, 21259296956662055109707, 22439888577379466413131, 37787579646705813357643, 40148762888140635964491, 75566511509662975067211, 77927694751097797674059, 94455977441141555921995, 96817160682576378528843, 113345443372620136776779, 115706626614054959383627, 151124375235577298486347, 170013841167055879341131, 188903307098534460195915, 226682238961491621905483, 245571704892970202760267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 37 (v := 8647783748651648075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 59 (v := 1189239404466062951499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 45 (v := 2369831025183474254923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 53 (v := 3550422645900885558347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 113 (v := 18898113715227232502859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 167 (v := 20078705335944643806283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 8 (v := 21259296956662055109707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 149 (v := 22439888577379466413131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 12 (v := 37787579646705813357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 149 (v := 40148762888140635964491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 60 (v := 75566511509662975067211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 58 (v := 77927694751097797674059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 165 (v := 94455977441141555921995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 72 (v := 96817160682576378528843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 178 (v := 113345443372620136776779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 9 (v := 115706626614054959383627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 144 (v := 151124375235577298486347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 35 (v := 170013841167055879341131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 187 (v := 188903307098534460195915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 154 (v := 226682238961491621905483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 52 (v := 245571704892970202760267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (144, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (176, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 9), (5, 10), (6, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 9), (5, 10), (6, 10), (7, 10), (8, 10), (9, 11), (10, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 9), (5, 10), (6, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3584, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)])]
theorem walked : RowMask.check 8647783748651648075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8647783748651648075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8647783748651648075 keys moves eq walked)
end DeltaLeaf5x19
namespace DeltaLeaf5x20
def keys : List Nat := [13835930519382459467, 37792767793476544169035, 75571699656433705878603, 113350631519390867588171, 151129563382348029297739, 188908495245305191007307, 226687427108262352716875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 140 (v := 13835930519382459467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 79 (v := 37792767793476544169035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 108 (v := 75571699656433705878603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 163 (v := 113350631519390867588171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 35 (v := 151129563382348029297739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 45 (v := 188908495245305191007307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 7 (v := 226687427108262352716875) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (256, [(7, 8)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1280, [(7, 8)]), (1408, [(11, 12)]), (3584, [(0, 9), (1, 7), (2, 8), (3, 12), (4, 12), (5, 12), (6, 11), (9, 10), (11, 12)])]
theorem walked : RowMask.check 13835930519382459467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13835930519382459467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13835930519382459467 keys moves eq walked)
end DeltaLeaf5x20
namespace DeltaLeaf5x21
def keys : List Nat := [14124160895534171211, 1194715781612945474635, 2375307402330356778059, 3555899023047768081483, 4736490643765179384907, 5917082264482590688331, 7097673885200001991755, 8278265505917413295179, 37793056023852695880779, 40154239265287518487627, 75571987886809857590347, 77933171128244680197195, 80294354369679502804043, 82655537611114325410891, 151129851612724181009483, 152310443233441592312907, 153491034854159003616331, 154671626474876414919755, 155852218095593826223179, 157032809716311237526603, 158213401337028648830027, 159393992957746060133451, 226687715338638504428619, 229048898580073327035467, 231410081821508149642315, 233771265062942972249163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 31 (v := 14124160895534171211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 39 (v := 1194715781612945474635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 21 (v := 2375307402330356778059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 9 (v := 3555899023047768081483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 67 (v := 4736490643765179384907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 35 (v := 5917082264482590688331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 90 (v := 7097673885200001991755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 50 (v := 8278265505917413295179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 86 (v := 37793056023852695880779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 70 (v := 40154239265287518487627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 64 (v := 75571987886809857590347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 53 (v := 77933171128244680197195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 7 (v := 80294354369679502804043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 64 (v := 82655537611114325410891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 24 (v := 151129851612724181009483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 80 (v := 152310443233441592312907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 17 (v := 153491034854159003616331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 53 (v := 154671626474876414919755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 80 (v := 155852218095593826223179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 23 (v := 157032809716311237526603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 50 (v := 158213401337028648830027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 74 (v := 159393992957746060133451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 21 (v := 226687715338638504428619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 58 (v := 229048898580073327035467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 78 (v := 231410081821508149642315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 9 (v := 233771265062942972249163) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (144, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (176, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (208, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (224, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (240, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (464, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (496, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (576, [(0, 9), (1, 7), (2, 8), (5, 12), (6, 11)]), (608, [(0, 9), (1, 7), (2, 8), (5, 12), (6, 11)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1248, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 7), (2, 8), (5, 12), (6, 11), (11, 12)]), (1568, [(0, 9), (1, 7), (2, 8), (5, 12), (6, 11), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 7), (3, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (2592, [(0, 9), (1, 3), (2, 7), (3, 8), (5, 12), (6, 11), (7, 9), (10, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (10, 11), (11, 12)]), (2656, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3616, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3680, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 14124160895534171211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14124160895534171211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14124160895534171211 keys moves eq walked)
end DeltaLeaf5x21
