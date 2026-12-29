import Batch009
import Batch017
import Batch024
import Batch034
import Batch035
import Batch039
import Batch043
import Batch052
import Batch056
import Batch060
import Batch066
import Batch067
import Batch076
import Batch077
import Batch080
import Batch084
import Batch089
import Batch091
import Batch098
import Batch101
import Batch104
import Batch107
import Batch108
import Batch117
import Batch130
import Batch140
import Batch169
import Batch173
import Batch176
import Batch182
import Batch184
import Batch186
import Batch189
import Batch191
import Batch192
import Batch215
import Batch219
import Batch222
import Batch237
import Batch244
import Batch249
import Batch257
import Batch260
import Batch262
import Batch268
import Batch271
import Batch273
import Batch277
import Batch279
import Batch280
import Batch286
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x37
def keys : List Nat := [38632039509368702027, 1219223660226780005451, 4760998522379013915723, 5941590143096425219147, 9483365005248659129419, 10663956625966070432843, 14205731488118304343115, 15386323108835715646539, 18928097970987949556811, 20108689591705360860235, 23650464453857594770507, 24831056074575006073931, 28372830936727239984203, 29553422557444651287627, 33095197419596885197899, 34275789040314296501323, 37817563902466530411595, 42539930385336175625291, 47262296868205820838987, 75596495765423692121163, 76777087386141103424587, 80318862248293337334859, 81499453869010748638283, 85041228731162982548555, 86221820351880393851979, 113375427628380853830731, 118097794111250499044427, 122820160594120144258123, 151154359491338015540299, 155876725974207660753995, 160599092457077305967691, 165321458939946951181387, 170043825422816596395083, 174766191905686241608779, 179488558388555886822475, 184210924871425532036171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 91 (v := 38632039509368702027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 70 (v := 1219223660226780005451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 177 (v := 4760998522379013915723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 50 (v := 5941590143096425219147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 132 (v := 9483365005248659129419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 100 (v := 10663956625966070432843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 4 (v := 14205731488118304343115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 110 (v := 15386323108835715646539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 163 (v := 18928097970987949556811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 148 (v := 20108689591705360860235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 140 (v := 23650464453857594770507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 97 (v := 24831056074575006073931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 135 (v := 28372830936727239984203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 36 (v := 29553422557444651287627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 41 (v := 33095197419596885197899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 31 (v := 34275789040314296501323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 34 (v := 37817563902466530411595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 151 (v := 42539930385336175625291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 22 (v := 47262296868205820838987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 126 (v := 75596495765423692121163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 171 (v := 76777087386141103424587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 58 (v := 80318862248293337334859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 111 (v := 81499453869010748638283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 125 (v := 85041228731162982548555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 67 (v := 86221820351880393851979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 42 (v := 113375427628380853830731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 175 (v := 118097794111250499044427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 116 (v := 122820160594120144258123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 134 (v := 151154359491338015540299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 81 (v := 155876725974207660753995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 108 (v := 160599092457077305967691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 159 (v := 165321458939946951181387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 137 (v := 170043825422816596395083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 150 (v := 174766191905686241608779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 128 (v := 179488558388555886822475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 75 (v := 184210924871425532036171) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(11, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1184, [(4, 5)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2688, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 38632039509368702027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38632039509368702027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38632039509368702027 keys moves eq walked)
end EmberLeaf4x37
namespace EmberLeaf4x38
def keys : List Nat := [39208500261672125515, 4761574983131317339211, 9483941466000962552907, 18928674431740252980299, 28373407397479543407691, 37818140363218833835083, 47262873328958124262475, 75597072226175995544651, 80319438709045640758347, 85041805191915285972043, 113376004089133157254219, 122820737054872447681611, 151154935952090318963787, 160599668917829609391179, 170044401883568899818571, 179489134849308190245963, 188933867815047480673355, 198378600780786771100747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 111 (v := 39208500261672125515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 3 (v := 4761574983131317339211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 147 (v := 9483941466000962552907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 177 (v := 18928674431740252980299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 148 (v := 28373407397479543407691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 49 (v := 37818140363218833835083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 29 (v := 47262873328958124262475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 145 (v := 75597072226175995544651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 72 (v := 80319438709045640758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 136 (v := 85041805191915285972043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 57 (v := 113376004089133157254219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 122 (v := 122820737054872447681611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 154 (v := 151154935952090318963787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 123 (v := 160599668917829609391179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 151 (v := 170044401883568899818571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 141 (v := 179489134849308190245963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 54 (v := 188933867815047480673355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 72 (v := 198378600780786771100747) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1216, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 39208500261672125515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39208500261672125515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39208500261672125515 keys moves eq walked)
end EmberLeaf4x38
namespace EmberLeaf4x39
def keys : List Nat := [39784961013975549003, 1220376581731386852427, 2400968202448798155851, 4762151443883620762699, 5942743064601032066123, 7123334685318443369547, 9484517926753265976395, 10665109547470677279819, 11845701168188088583243, 18929250892492556403787, 20109842513209967707211, 21290434133927379010635, 28373983858231846831179, 29554575478949258134603, 30735167099666669438027, 37818716823971137258571, 42541083306840782472267, 47263449789710427685963, 75597648686928298968139, 76778240307645710271563, 77958831928363121574987, 80320015169797944181835, 82681198411232766788683, 85042381652667589395531, 86222973273385000698955, 87403564894102412002379, 113376580549885460677707, 122821313515624751105099, 151155512412842622387275, 153516695654277444994123, 160600245378581912814667, 162961428620016735421515, 170044978344321203242059, 172406161585756025848907, 179489711310060493669451, 181850894551495316276299, 188934444275799784096843, 198379177241539074524235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 147 (v := 39784961013975549003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 88 (v := 1220376581731386852427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 84 (v := 2400968202448798155851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 37 (v := 4762151443883620762699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 68 (v := 5942743064601032066123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 174 (v := 7123334685318443369547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 180 (v := 9484517926753265976395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 108 (v := 10665109547470677279819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 179 (v := 11845701168188088583243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 13 (v := 18929250892492556403787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 158 (v := 20109842513209967707211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 141 (v := 21290434133927379010635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 173 (v := 28373983858231846831179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 44 (v := 29554575478949258134603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 9 (v := 30735167099666669438027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 81 (v := 37818716823971137258571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 165 (v := 42541083306840782472267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 50 (v := 47263449789710427685963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 167 (v := 75597648686928298968139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 186 (v := 76778240307645710271563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 84 (v := 77958831928363121574987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 92 (v := 80320015169797944181835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 11 (v := 82681198411232766788683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 151 (v := 85042381652667589395531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 72 (v := 86222973273385000698955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 61 (v := 87403564894102412002379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 73 (v := 113376580549885460677707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 129 (v := 122821313515624751105099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 189 (v := 151155512412842622387275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 47 (v := 153516695654277444994123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 154 (v := 160600245378581912814667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 130 (v := 162961428620016735421515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 178 (v := 170044978344321203242059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 97 (v := 172406161585756025848907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 164 (v := 179489711310060493669451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 51 (v := 181850894551495316276299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 85 (v := 188934444275799784096843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 91 (v := 198379177241539074524235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 10)]), (1136, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1600, [(0, 2), (1, 10), (2, 6), (3, 9), (4, 6), (5, 7), (6, 12), (7, 11), (9, 10), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 39784961013975549003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39784961013975549003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39784961013975549003 keys moves eq walked)
end EmberLeaf4x39
