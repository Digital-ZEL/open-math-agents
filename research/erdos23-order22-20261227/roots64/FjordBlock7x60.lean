import Batch009
import Batch010
import Batch017
import Batch024
import Batch028
import Batch035
import Batch039
import Batch044
import Batch046
import Batch053
import Batch061
import Batch066
import Batch069
import Batch077
import Batch080
import Batch089
import Batch091
import Batch099
import Batch107
import Batch150
import Batch151
import Batch154
import Batch155
import Batch158
import Batch161
import Batch169
import Batch170
import Batch174
import Batch176
import Batch177
import Batch182
import Batch184
import Batch186
import Batch189
import Batch192
import Batch194
import Batch195
import Batch198
import Batch199
import Batch200
import Batch204
import Batch205
import Batch207
import Batch210
import Batch225
import Batch226
import Batch227
import Batch228
import Batch238
import Batch249
import Batch257
import Batch269
import Batch273
import Batch277
import Batch298
import Batch299
import Batch300
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x57
def keys : List Nat := [40929067878867567691, 1221520688596278871115, 2402112309313690174539, 3582703930031101477963, 4763295550748512781387, 5943887171465924084811, 7124478792183335388235, 8305070412900746691659, 9485662033618157995083, 11846845275052980601931, 14208028516487803208779, 16569211757922625815627, 18930394999357448422475, 20110986620074859725899, 23652761482227093636171, 24833353102944504939595, 28375127965096738849867, 33097494447966384063563, 56709326862314610132043, 57889918483032021435467, 61431693345184255345739, 62612284965901666649163, 66154059828053900559435, 70876426310923545773131, 75598792793793190986827, 76779384414510602290251, 77959976035228013593675, 79140567655945424897099, 80321159276662836200523, 81501750897380247503947, 82682342518097658807371, 83862934138815070110795, 85043525759532481414219, 87404709000967304021067, 89765892242402126627915, 92127075483836949234763, 94488258725271771841611, 95668850345989183145035, 99210625208141417055307, 100391216828858828358731, 103932991691011062269003, 108655358173880707482699, 132267190588228933551179, 133447782208946344854603, 136989557071098578764875, 138170148691815990068299, 141711923553968223978571, 146434290036837869192267, 151156656519707514405963, 160601389485446804833355, 170046122451186095260747, 179490855416925385688139, 207825054314143256970315, 217269787279882547397707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 183 (v := 40929067878867567691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 107 (v := 1221520688596278871115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 119 (v := 2402112309313690174539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 88 (v := 3582703930031101477963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 69 (v := 4763295550748512781387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 87 (v := 5943887171465924084811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 15 (v := 7124478792183335388235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 58 (v := 8305070412900746691659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 16 (v := 9485662033618157995083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 16 (v := 11846845275052980601931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 25 (v := 14208028516487803208779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 131 (v := 16569211757922625815627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 40 (v := 18930394999357448422475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 169 (v := 20110986620074859725899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 169 (v := 23652761482227093636171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 100 (v := 24833353102944504939595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 5 (v := 28375127965096738849867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 52 (v := 33097494447966384063563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 99 (v := 56709326862314610132043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 120 (v := 57889918483032021435467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 84 (v := 61431693345184255345739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 5 (v := 62612284965901666649163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 10 (v := 66154059828053900559435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 44 (v := 70876426310923545773131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 188 (v := 75598792793793190986827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 1 (v := 76779384414510602290251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 102 (v := 77959976035228013593675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 57 (v := 79140567655945424897099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 108 (v := 80321159276662836200523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 126 (v := 81501750897380247503947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 27 (v := 82682342518097658807371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 98 (v := 83862934138815070110795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 165 (v := 85043525759532481414219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 72 (v := 87404709000967304021067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 47 (v := 89765892242402126627915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 12 (v := 92127075483836949234763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 184 (v := 94488258725271771841611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 128 (v := 95668850345989183145035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 50 (v := 99210625208141417055307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 3 (v := 100391216828858828358731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 160 (v := 103932991691011062269003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 94 (v := 108655358173880707482699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 21 (v := 132267190588228933551179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 90 (v := 133447782208946344854603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 190 (v := 136989557071098578764875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 46 (v := 138170148691815990068299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 83 (v := 141711923553968223978571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 111 (v := 146434290036837869192267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 33 (v := 151156656519707514405963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 180 (v := 160601389485446804833355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 13 (v := 170046122451186095260747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 184 (v := 179490855416925385688139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 146 (v := 207825054314143256970315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 182 (v := 217269787279882547397707) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2688, [(8, 9)])]
theorem walked : RowMask.check 40929067878867567691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40929067878867567691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40929067878867567691 keys moves eq walked)
end FjordLeaf7x57
namespace FjordLeaf7x58
def keys : List Nat := [41505528631170991179, 9486238494370461418571, 18930971460109751845963, 56709903323066913555531, 75599369254545494410315, 94488835186024075265099, 132267767048981236974667, 151157232980459817829451, 170046698911938398684235, 207825630774895560393803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 2 (v := 41505528631170991179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 25 (v := 9486238494370461418571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 48 (v := 18930971460109751845963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 101 (v := 56709903323066913555531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 5 (v := 75599369254545494410315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 190 (v := 94488835186024075265099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 23 (v := 132267767048981236974667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 43 (v := 151157232980459817829451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 20 (v := 170046698911938398684235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 147 (v := 207825630774895560393803) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (512, [(8, 9)]), (640, [(11, 12)]), (896, [(11, 12)]), (1152, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1408, [(11, 12)]), (1536, [(8, 9)]), (1664, [(11, 12)]), (1920, [(11, 12)]), (2560, [(8, 9)])]
theorem walked : RowMask.check 41505528631170991179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41505528631170991179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41505528631170991179 keys moves eq walked)
end FjordLeaf7x58
namespace FjordLeaf7x59
def keys : List Nat := [42658450135777838155, 2403841691570600445003, 4765024933005423051851, 9487391415875068265547, 11848574657309890872395, 14209757898744713479243, 18932124381614358692939, 23654490864484003906635, 28376857347353649120331, 33099223830223294334027, 56711056244571520402507, 61433422727441165616203, 75600522176050101257291, 77961705417484923864139, 80322888658919746470987, 94489988107528682112075, 99212354590398327325771, 132268919970485843821643, 136991286453355489035339, 151158385901964424676427, 155880752384834069890123, 170047851833443005531211, 174770218316312650744907, 207826783696400167240779, 212549150179269812454475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 31 (v := 42658450135777838155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 136 (v := 2403841691570600445003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 88 (v := 4765024933005423051851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 50 (v := 9487391415875068265547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 31 (v := 11848574657309890872395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 35 (v := 14209757898744713479243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 76 (v := 18932124381614358692939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 180 (v := 23654490864484003906635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 22 (v := 28376857347353649120331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 61 (v := 33099223830223294334027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 106 (v := 56711056244571520402507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 88 (v := 61433422727441165616203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 33 (v := 75600522176050101257291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 111 (v := 77961705417484923864139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 125 (v := 80322888658919746470987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 21 (v := 94489988107528682112075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 56 (v := 99212354590398327325771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 26 (v := 132268919970485843821643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 1 (v := 136991286453355489035339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 71 (v := 151158385901964424676427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 95 (v := 155880752384834069890123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 47 (v := 170047851833443005531211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 159 (v := 174770218316312650744907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 152 (v := 207826783696400167240779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 153 (v := 212549150179269812454475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (896, [(0, 7), (5, 12), (6, 11), (11, 12)]), (960, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1120, [(11, 12)]), (1152, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1184, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1216, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1408, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1472, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1920, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1984, [(0, 7), (5, 12), (6, 11), (11, 12)]), (2560, [(8, 9)]), (2624, [(8, 9)])]
theorem walked : RowMask.check 42658450135777838155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42658450135777838155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42658450135777838155 keys moves eq walked)
end FjordLeaf7x59
namespace FjordLeaf7x60
def keys : List Nat := [43811371640384685131, 4766177854510029898827, 9488544337379675112523, 14210910820249320326219, 18933277303118965539915, 23655643785988610753611, 28378010268858255967307, 56712209166076127249483, 61434575648945772463179, 75601675097554708104267, 80324041580424353317963, 94491141029033288959051, 99213507511902934172747, 132270072891990450668619, 136992439374860095882315, 151159538823469031523403, 170049004754947612378187, 207827936617904774087755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 38 (v := 43811371640384685131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 94 (v := 4766177854510029898827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 57 (v := 9488544337379675112523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 38 (v := 14210910820249320326219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 83 (v := 18933277303118965539915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 185 (v := 23655643785988610753611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 27 (v := 28378010268858255967307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 108 (v := 56712209166076127249483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 89 (v := 61434575648945772463179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 40 (v := 75601675097554708104267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 131 (v := 80324041580424353317963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 27 (v := 94491141029033288959051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 60 (v := 99213507511902934172747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 27 (v := 132270072891990450668619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 2 (v := 136992439374860095882315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 78 (v := 151159538823469031523403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 54 (v := 170049004754947612378187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 154 (v := 207827936617904774087755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(11, 12)]), (896, [(0, 7), (5, 12), (6, 11), (11, 12)]), (960, [(11, 12)]), (1152, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1216, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1408, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1472, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(11, 12)]), (1920, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1984, [(11, 12)]), (2560, [(8, 9)])]
theorem walked : RowMask.check 43811371640384685131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43811371640384685131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43811371640384685131 keys moves eq walked)
end FjordLeaf7x60
