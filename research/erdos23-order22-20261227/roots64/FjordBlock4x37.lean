import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch093
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch109
import Batch114
import Batch115
import Batch119
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch167
import Batch171
import Batch173
import Batch180
import Batch184
import Batch188
import Batch191
import Batch197
import Batch200
import Batch203
import Batch204
import Batch206
import Batch208
import Batch214
import Batch219
import Batch222
import Batch234
import Batch235
import Batch240
import Batch243
import Batch245
import Batch248
import Batch250
import Batch251
import Batch253
import Batch256
import Batch258
import Batch260
import Batch261
import Batch262
import Batch263
import Batch267
import Batch270
import Batch271
import Batch273
import Batch274
import Batch276
import Batch278
import Batch279
import Batch280
import Batch285
import Batch306
import Batch308
import Batch312
import Batch314
import Batch315
import Batch318
import Batch319
import Batch321
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x33
def keys : List Nat := [16142186671164032075, 9460875152410454459467, 18905608118149744886859, 37795074049628325741643, 47239807015367616169035, 75574005912585487451211, 85018738878324777878603, 94463471844064068305995, 113352937775542649160779, 151131869638499810870347, 188910801501456972579915, 226689733364414134289483, 264468665227371295999051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 58 (v := 16142186671164032075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 144 (v := 9460875152410454459467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 171 (v := 18905608118149744886859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 179 (v := 37795074049628325741643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 131 (v := 47239807015367616169035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 2 (v := 75574005912585487451211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 88 (v := 85018738878324777878603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 128 (v := 94463471844064068305995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 36 (v := 113352937775542649160779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 142 (v := 151131869638499810870347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 138 (v := 188910801501456972579915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 86 (v := 226689733364414134289483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 170 (v := 264468665227371295999051) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (384, [(0, 8), (2, 3), (3, 11), (4, 9), (5, 12), (7, 8), (9, 11), (10, 11), (11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1408, [(0, 8), (2, 3), (3, 11), (4, 9), (5, 12), (7, 8), (9, 11), (10, 11), (11, 12)]), (1472, [(11, 12)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 6), (2, 7), (3, 7), (4, 9), (5, 10), (7, 11), (8, 11), (9, 12), (10, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 16142186671164032075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16142186671164032075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16142186671164032075 keys moves eq walked)
end FjordLeaf4x33
namespace FjordLeaf4x34
def keys : List Nat := [16718647423467455563, 1197310268140878758987, 2377901888858290062411, 18906184578902048310347, 21267367820336870917195, 76755173994055202178123, 153493629340686936900683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 76 (v := 16718647423467455563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 48 (v := 1197310268140878758987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 112 (v := 2377901888858290062411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 177 (v := 18906184578902048310347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 157 (v := 21267367820336870917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 64 (v := 76755173994055202178123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 81 (v := 153493629340686936900683) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (112, [(11, 12)]), (128, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (144, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (160, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (240, [(11, 12)]), (272, [(0, 8), (2, 11), (4, 9), (5, 12), (10, 11), (11, 12)]), (304, [(11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (336, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (352, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (368, [(11, 12)]), (384, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (400, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (416, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (496, [(11, 12)]), (512, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (544, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (608, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (640, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (672, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1024, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1152, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1168, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1296, [(0, 8), (2, 11), (4, 9), (5, 12), (10, 11), (11, 12)]), (1344, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1360, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1408, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1424, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1488, [(11, 12)]), (1536, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1664, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2048, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2560, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (2592, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (3072, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (3584, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : RowMask.check 16718647423467455563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16718647423467455563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16718647423467455563 keys moves eq walked)
end FjordLeaf4x34
namespace FjordLeaf4x35
def keys : List Nat := [17295108175770879051, 2378478349610593485899, 18906761039654351733835, 21267944281089174340683, 40157410212567755195467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 90 (v := 17295108175770879051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 126 (v := 2378478349610593485899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 179 (v := 18906761039654351733835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 159 (v := 21267944281089174340683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 123 (v := 40157410212567755195467) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (96, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (128, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (160, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (320, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (352, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (384, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (416, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (512, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (608, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (640, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (672, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1024, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1088, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1152, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1280, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1344, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1408, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1536, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (2048, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (2560, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (3072, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)]), (3584, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 11)])]
theorem walked : RowMask.check 17295108175770879051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17295108175770879051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17295108175770879051 keys moves eq walked)
end FjordLeaf4x35
namespace FjordLeaf4x36
def keys : List Nat := [18448029680377726027, 37797379892637539435595, 75576311755594701145163, 151134175481509024564299, 226692039207423347983435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 114 (v := 18448029680377726027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 33 (v := 37797379892637539435595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 41 (v := 75576311755594701145163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 185 (v := 151134175481509024564299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 118 (v := 226692039207423347983435) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18448029680377726027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18448029680377726027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18448029680377726027 keys moves eq walked)
end FjordLeaf4x36
namespace FjordLeaf4x37
def keys : List Nat := [18736260056529437771, 609032070415235089483, 1199327880773940741195, 2379919501491352044619, 3560511122208763348043, 4741102742926174651467, 5921694363643585954891, 7102285984360997258315, 8282877605078408561739, 9463469225795819865163, 10644060846513231168587, 11824652467230642472011, 13005244087948053775435, 14185835708665465078859, 15366427329382876382283, 16547018950100287685707, 18908202191535110292555, 20088793812252521595979, 21269385432969932899403, 22449977053687344202827, 23630568674404755506251, 24811160295122166809675, 25991751915839578113099, 27172343536556989416523, 28352935157274400719947, 29533526777991812023371, 30714118398709223326795, 31894710019426634630219, 33075301640144045933643, 34255893260861457237067, 35436484881578868540491, 37797668123013691147339, 38387963933372396799051, 40158851364448513754187, 42520034605883336361035, 44881217847318158967883, 47242401088752981574731, 49603584330187804181579, 75576599985970852856907, 76166895796329558508619, 76757191606688264160331, 80298966468840498070603, 81479558089557909374027, 85021332951710143284299, 86201924572427554587723, 94466065917449433711691, 95646657538166845015115, 99188432400319078925387, 100369024021036490228811, 103910798883188724139083, 105091390503906135442507, 113355531848928014566475, 118077898331797659780171, 122800264814667304993867, 151134463711885176276043, 152315055332602587579467, 153495646953319998882891, 154676238574037410186315, 155856830194754821489739, 157037421815472232793163, 158218013436189644096587, 159398605056907055400011, 160579196677624466703435, 161759788298341878006859, 162940379919059289310283, 164120971539776700613707, 165301563160494111917131, 166482154781211523220555, 167662746401928934523979, 170023929643363757130827, 171204521264081168434251, 172385112884798579737675, 173565704505515991041099, 174746296126233402344523, 175926887746950813647947, 177107479367668224951371, 179468662609103047558219, 180649254229820458861643, 181829845850537870165067, 183010437471255281468491, 184191029091972692771915, 226692327437799499695179, 227872919058516910998603, 231414693920669144908875, 232595285541386556212299, 236137060403538790122571, 237317652024256201425995, 245581793369278080549963, 246762384989995491853387, 250304159852147725763659, 255026526335017370977355, 256207117955734782280779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 161 (v := 18736260056529437771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 106 (v := 609032070415235089483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 68 (v := 1199327880773940741195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 144 (v := 2379919501491352044619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 159 (v := 3560511122208763348043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 34 (v := 4741102742926174651467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 138 (v := 5921694363643585954891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 155 (v := 7102285984360997258315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 174 (v := 8282877605078408561739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 172 (v := 9463469225795819865163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 16 (v := 10644060846513231168587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 165 (v := 11824652467230642472011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 93 (v := 13005244087948053775435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 28 (v := 14185835708665465078859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 67 (v := 15366427329382876382283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 24 (v := 16547018950100287685707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 186 (v := 18908202191535110292555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 65 (v := 20088793812252521595979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 165 (v := 21269385432969932899403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 190 (v := 22449977053687344202827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 141 (v := 23630568674404755506251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 45 (v := 24811160295122166809675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 177 (v := 25991751915839578113099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 137 (v := 27172343536556989416523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 41 (v := 28352935157274400719947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 167 (v := 29533526777991812023371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 60 (v := 30714118398709223326795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 181 (v := 31894710019426634630219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 116 (v := 33075301640144045933643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 189 (v := 34255893260861457237067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 15 (v := 35436484881578868540491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 65 (v := 37797668123013691147339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 68 (v := 38387963933372396799051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 138 (v := 40158851364448513754187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 103 (v := 42520034605883336361035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 38 (v := 44881217847318158967883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 159 (v := 47242401088752981574731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 75 (v := 49603584330187804181579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 87 (v := 75576599985970852856907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 69 (v := 76166895796329558508619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 76 (v := 76757191606688264160331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 156 (v := 80298966468840498070603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 58 (v := 81479558089557909374027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 110 (v := 85021332951710143284299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 40 (v := 86201924572427554587723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 135 (v := 94466065917449433711691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 83 (v := 95646657538166845015115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 111 (v := 99188432400319078925387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 168 (v := 100369024021036490228811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 172 (v := 103910798883188724139083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 108 (v := 105091390503906135442507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 66 (v := 113355531848928014566475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 85 (v := 118077898331797659780171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 37 (v := 122800264814667304993867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 40 (v := 151134463711885176276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 191 (v := 152315055332602587579467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 93 (v := 153495646953319998882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 56 (v := 154676238574037410186315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 73 (v := 155856830194754821489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 114 (v := 157037421815472232793163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 190 (v := 158218013436189644096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 12 (v := 159398605056907055400011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 66 (v := 160579196677624466703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 164 (v := 161759788298341878006859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 38 (v := 162940379919059289310283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 9 (v := 164120971539776700613707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 65 (v := 165301563160494111917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 32 (v := 166482154781211523220555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 138 (v := 167662746401928934523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 52 (v := 170023929643363757130827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 19 (v := 171204521264081168434251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 29 (v := 172385112884798579737675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 154 (v := 173565704505515991041099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 38 (v := 174746296126233402344523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 37 (v := 175926887746950813647947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 140 (v := 177107479367668224951371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 154 (v := 179468662609103047558219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 60 (v := 180649254229820458861643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 190 (v := 181829845850537870165067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 81 (v := 183010437471255281468491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 20 (v := 184191029091972692771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 164 (v := 226692327437799499695179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 188 (v := 227872919058516910998603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 25 (v := 231414693920669144908875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 187 (v := 232595285541386556212299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 171 (v := 236137060403538790122571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 103 (v := 237317652024256201425995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 58 (v := 245581793369278080549963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 11 (v := 246762384989995491853387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 179 (v := 250304159852147725763659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 16 (v := 255026526335017370977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 92 (v := 256207117955734782280779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2288, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2416, [(0, 12), (1, 8), (2, 6), (3, 11), (6, 11), (7, 8), (8, 9), (9, 12), (10, 11), (11, 12)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (9, 12), (10, 11), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (9, 12), (10, 11), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3408, [(0, 12), (1, 8), (2, 6), (3, 11), (5, 10), (6, 11), (7, 8), (8, 9), (9, 12), (10, 11)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 18736260056529437771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18736260056529437771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18736260056529437771 keys moves eq walked)
end FjordLeaf4x37
