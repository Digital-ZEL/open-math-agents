import Batch010
import Batch024
import Batch025
import Batch035
import Batch044
import Batch053
import Batch061
import Batch066
import Batch077
import Batch084
import Batch085
import Batch090
import Batch099
import Batch104
import Batch117
import Batch118
import Batch131
import Batch140
import Batch146
import Batch170
import Batch176
import Batch182
import Batch186
import Batch190
import Batch192
import Batch194
import Batch199
import Batch201
import Batch204
import Batch207
import Batch208
import Batch209
import Batch215
import Batch220
import Batch222
import Batch224
import Batch238
import Batch249
import Batch258
import Batch262
import Batch269
import Batch286
import Batch287
import Batch291
import Batch295
import Batch297
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x28
def keys : List Nat := [44964804546731115595, 2406148045981553722443, 4767331287416376329291, 7128514528851198936139, 18934430736025311970379, 21295613977460134577227, 37823896667503892825163, 42546263150373538038859, 75602828530461054534731, 77964011771895877141579, 80325195013330699748427, 82686378254765522355275, 94492294461939635389515, 96853477703374457996363, 113381760393418216244299, 118104126876287861457995, 151160692256375377953867, 170050158187853958808651, 188939624119332539663435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 53 (v := 44964804546731115595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 146 (v := 2406148045981553722443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 104 (v := 4767331287416376329291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 29 (v := 7128514528851198936139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 96 (v := 18934430736025311970379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 182 (v := 21295613977460134577227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 157 (v := 37823896667503892825163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 23 (v := 42546263150373538038859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 55 (v := 75602828530461054534731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 119 (v := 77964011771895877141579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 141 (v := 80325195013330699748427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 33 (v := 82686378254765522355275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 38 (v := 94492294461939635389515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 170 (v := 96853477703374457996363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 126 (v := 113381760393418216244299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 15 (v := 118104126876287861457995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 92 (v := 151160692256375377953867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 66 (v := 170050158187853958808651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 156 (v := 188939624119332539663435) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(128, [(3, 4), (6, 7)]), (160, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (416, [(3, 4), (6, 7)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (640, [(3, 4), (6, 7)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(3, 4), (6, 7)]), (1184, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1440, [(3, 4), (6, 7)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1664, [(3, 4), (6, 7)]), (1728, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 44964804546731115595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 44964804546731115595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 44964804546731115595 keys moves eq walked)
end CedarLeaf4x28
namespace CedarLeaf4x29
def keys : List Nat := [46117726051337962571, 18935583657529918817355, 37825049589008499672139, 75603981451965661381707, 94493447383444242236491, 113382913314922823091275, 151161845177879984800843, 188940777040837146510411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 64 (v := 46117726051337962571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 105 (v := 18935583657529918817355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 166 (v := 37825049589008499672139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 65 (v := 75603981451965661381707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 46 (v := 94493447383444242236491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 133 (v := 113382913314922823091275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 102 (v := 151161845177879984800843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 165 (v := 188940777040837146510411) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46117726051337962571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46117726051337962571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46117726051337962571 keys moves eq walked)
end CedarLeaf4x29
namespace CedarLeaf4x30
def keys : List Nat := [47270647555944809547, 2408453888990767416395, 4769637130425590023243, 14214370096164880450635, 18936736579034525664331, 21297919820469348271179, 23659103061904170878027, 37826202510513106519115, 42548568993382751732811, 51993301959122042160203, 75605134373470268228683, 77966317614905090835531, 80327500856339913442379, 89772233822079203869771, 94494600304948849083467, 96855783546383671690315, 99216966787818494297163, 113384066236427429938251, 118106432719297075151947, 127551165685036365579339, 151162998099384591647819, 155885364582254236861515, 165330097547993527288907, 188941929962341753357387, 193664296445211398571083, 203109029410950688998475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 102 (v := 47270647555944809547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 170 (v := 2408453888990767416395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 121 (v := 4769637130425590023243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 53 (v := 14214370096164880450635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 138 (v := 18936736579034525664331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 7 (v := 21297919820469348271179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 11 (v := 23659103061904170878027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 6 (v := 37826202510513106519115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 37 (v := 42548568993382751732811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 86 (v := 51993301959122042160203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 88 (v := 75605134373470268228683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 133 (v := 77966317614905090835531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 153 (v := 80327500856339913442379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 57 (v := 89772233822079203869771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 67 (v := 94494600304948849083467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 180 (v := 96855783546383671690315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 74 (v := 99216966787818494297163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 154 (v := 113384066236427429938251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 24 (v := 118106432719297075151947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 61 (v := 127551165685036365579339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 139 (v := 151162998099384591647819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 116 (v := 155885364582254236861515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 169 (v := 165330097547993527288907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 4 (v := 188941929962341753357387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 177 (v := 193664296445211398571083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 44 (v := 203109029410950688998475) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(3, 4), (6, 7)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(3, 4), (6, 7)]), (416, [(11, 12)]), (448, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (480, [(11, 12)]), (640, [(3, 4), (6, 7)]), (1120, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1408, [(3, 4), (6, 7)]), (1440, [(11, 12)]), (1472, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (1504, [(11, 12)]), (1664, [(3, 4), (6, 7)]), (2176, [(3, 4), (6, 7)]), (2688, [(3, 4), (6, 7)])]
theorem walked : RowMask.check 47270647555944809547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47270647555944809547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47270647555944809547 keys moves eq walked)
end CedarLeaf4x30
namespace CedarLeaf4x31
def keys : List Nat := [48423569060551656523, 4770790051930196870219, 9493156534799842083915, 18937889500539132511307, 28382622466278422938699, 37827355432017713366091, 42549721914887358579787, 47272088397757003793483, 75606287294974875075659, 80328653777844520289355, 85051020260714165503051, 94495753226453455930443, 103940486192192746357835, 113385219157932036785227, 118107585640801681998923, 122829952123671327212619, 151164151020889198494795, 160608883986628488922187, 188943082883846360204363, 198387815849585650631755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 117 (v := 48423569060551656523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 134 (v := 4770790051930196870219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 90 (v := 9493156534799842083915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 152 (v := 18937889500539132511307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 57 (v := 28382622466278422938699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 16 (v := 37827355432017713366091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 46 (v := 42549721914887358579787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 111 (v := 47272088397757003793483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 97 (v := 75606287294974875075659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 161 (v := 80328653777844520289355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 23 (v := 85051020260714165503051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 77 (v := 94495753226453455930443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 189 (v := 103940486192192746357835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 162 (v := 113385219157932036785227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 29 (v := 118107585640801681998923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 166 (v := 122829952123671327212619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 153 (v := 151164151020889198494795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 16 (v := 160608883986628488922187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 13 (v := 188943082883846360204363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 122 (v := 198387815849585650631755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1216, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 48423569060551656523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48423569060551656523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48423569060551656523 keys moves eq walked)
end CedarLeaf4x31
namespace CedarLeaf4x32
def keys : List Nat := [49576490565158503499, 2410759731999981110347, 4771942973434803717195, 7133126214869626324043, 9494309456304448930891, 11855492697739271537739, 18939042422043739358283, 21300225663478561965131, 28383775387783029785675, 30744958629217852392523, 37828508353522320213067, 42550874836391965426763, 47273241319261610640459, 75607440216479481922635, 77968623457914304529483, 80329806699349127136331, 82690989940783949743179, 85052173182218772350027, 87413356423653594956875, 94496906147958062777419, 96858089389392885384267, 103941639113697353204811, 106302822355132175811659, 113386372079436643632203, 118108738562306288845899, 122831105045175934059595, 151165303942393805341771, 160610036908133095769163, 188944235805350967051339, 198388968771090257478731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 144 (v := 49576490565158503499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 0 (v := 2410759731999981110347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 150 (v := 4771942973434803717195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 54 (v := 7133126214869626324043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 113 (v := 9494309456304448930891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 66 (v := 11855492697739271537739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 173 (v := 18939042422043739358283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 21 (v := 21300225663478561965131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 75 (v := 28383775387783029785675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 47 (v := 30744958629217852392523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 39 (v := 37828508353522320213067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 59 (v := 42550874836391965426763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 127 (v := 47273241319261610640459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 114 (v := 75607440216479481922635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 143 (v := 77968623457914304529483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 168 (v := 80329806699349127136331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 44 (v := 82690989940783949743179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 31 (v := 85052173182218772350027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 91 (v := 87413356423653594956875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 90 (v := 94496906147958062777419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 188 (v := 96858089389392885384267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 2 (v := 103941639113697353204811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 33 (v := 106302822355132175811659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 177 (v := 113386372079436643632203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 33 (v := 118108738562306288845899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 171 (v := 122831105045175934059595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 177 (v := 151165303942393805341771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 35 (v := 160610036908133095769163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 33 (v := 188944235805350967051339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 131 (v := 198388968771090257478731) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1728, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)])]
theorem walked : RowMask.check 49576490565158503499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49576490565158503499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49576490565158503499 keys moves eq walked)
end CedarLeaf4x32
