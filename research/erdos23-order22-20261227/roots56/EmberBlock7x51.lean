import Batch010
import Batch035
import Batch053
import Batch066
import Batch077
import Batch089
import Batch099
import Batch107
import Batch117
import Batch118
import Batch131
import Batch140
import Batch146
import Batch150
import Batch158
import Batch170
import Batch182
import Batch189
import Batch190
import Batch194
import Batch199
import Batch204
import Batch207
import Batch208
import Batch210
import Batch238
import Batch239
import Batch269
import Batch286
import Batch287
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x48
def keys : List Nat := [41525159305297298507, 9486258125044587725899, 18930991090783878153291, 37820457022262459008075, 75599388885219620717643, 85044121850958911145035, 94488854816698201572427, 151157252611133944136779, 170046718542612524991563, 188936184474091105846347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 14 (v := 41525159305297298507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 34 (v := 9486258125044587725899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 60 (v := 18930991090783878153291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 124 (v := 37820457022262459008075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 17 (v := 75599388885219620717643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 178 (v := 85044121850958911145035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 8 (v := 94488854816698201572427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 54 (v := 151157252611133944136779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 31 (v := 170046718542612524991563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 125 (v := 188936184474091105846347) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (2816, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 41525159305297298507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41525159305297298507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41525159305297298507 keys moves eq walked)
end EmberLeaf7x48
namespace EmberLeaf7x49
def keys : List Nat := [43831002314510992459, 4766197485184156206155, 9488563968053801419851, 14210930450923446633547, 18933296933793091847243, 23655663416662737060939, 28378029899532382274635, 37822762865271672702027, 42545129348141317915723, 47267495831010963129419, 56712228796750253556811, 66156961762489543984203, 75601694728228834411595, 80324061211098479625291, 85046427693968124838987, 89768794176837770052683, 94491160659707415266379, 99213527142577060480075, 103935893625446705693771, 151159558454143157830731, 170049024385621738685515, 188938490317100319540299, 207827956248578900395083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 47 (v := 43831002314510992459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 99 (v := 4766197485184156206155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 60 (v := 9488563968053801419851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 41 (v := 14210930450923446633547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 91 (v := 18933296933793091847243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 188 (v := 23655663416662737060939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 30 (v := 28378029899532382274635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 152 (v := 37822762865271672702027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 19 (v := 42545129348141317915723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 89 (v := 47267495831010963129419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 111 (v := 56712228796750253556811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 17 (v := 66156961762489543984203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 49 (v := 75601694728228834411595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 136 (v := 80324061211098479625291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 9 (v := 85046427693968124838987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 53 (v := 89768794176837770052683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 33 (v := 94491160659707415266379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 63 (v := 99213527142577060480075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 176 (v := 103935893625446705693771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 86 (v := 151159558454143157830731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 61 (v := 170049024385621738685515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 151 (v := 188938490317100319540299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 157 (v := 207827956248578900395083) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 43831002314510992459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43831002314510992459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43831002314510992459 keys moves eq walked)
end EmberLeaf7x49
namespace EmberLeaf7x50
def keys : List Nat := [50748531342152074315, 9495481497081442501707, 28384947428560023356491, 37829680394299313783883, 47274413360038604211275, 75608612257256475493451, 85053345222995765920843, 103942811154474346775627, 151166475983170798912587, 188945407846127960622155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 161 (v := 50748531342152074315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 125 (v := 9495481497081442501707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 85 (v := 28384947428560023356491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 52 (v := 37829680394299313783883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 137 (v := 47274413360038604211275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 128 (v := 75608612257256475493451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 39 (v := 85053345222995765920843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 9 (v := 103942811154474346775627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 0 (v := 151166475983170798912587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 44 (v := 188945407846127960622155) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)])]
theorem walked : RowMask.check 50748531342152074315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50748531342152074315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50748531342152074315 keys moves eq walked)
end EmberLeaf7x50
namespace EmberLeaf7x51
def keys : List Nat := [53054374351365768267, 4775420857221010981963, 9497787340090656195659, 14220153822960301409355, 28387253271569237050443, 33109619754438882264139, 37831986237308527477835, 42554352720178172691531, 47276719203047817905227, 51999085685917463118923, 66166185134526398760011, 75610918100265689187403, 80333284583135334401099, 85055651066004979614795, 89778017548874624828491, 103945116997483560469579, 108667483480353205683275, 151168781826180012606539, 188947713689137174316107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 181 (v := 53054374351365768267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 163 (v := 4775420857221010981963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 139 (v := 9497787340090656195659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 72 (v := 14220153822960301409355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 98 (v := 28387253271569237050443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 76 (v := 33109619754438882264139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 70 (v := 37831986237308527477835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 70 (v := 42554352720178172691531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 151 (v := 47276719203047817905227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 99 (v := 51999085685917463118923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 34 (v := 66166185134526398760011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 148 (v := 75610918100265689187403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 180 (v := 80333284583135334401099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 52 (v := 85055651066004979614795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 64 (v := 89778017548874624828491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 22 (v := 103945116997483560469579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 106 (v := 108667483480353205683275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 17 (v := 151168781826180012606539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 60 (v := 188947713689137174316107) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)])]
theorem walked : RowMask.check 53054374351365768267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53054374351365768267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53054374351365768267 keys moves eq walked)
end EmberLeaf7x51
