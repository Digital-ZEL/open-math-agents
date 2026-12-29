import Batch009
import Batch010
import Batch024
import Batch035
import Batch044
import Batch053
import Batch061
import Batch066
import Batch069
import Batch077
import Batch084
import Batch089
import Batch093
import Batch099
import Batch104
import Batch117
import Batch124
import Batch131
import Batch134
import Batch140
import Batch144
import Batch150
import Batch152
import Batch158
import Batch159
import Batch169
import Batch170
import Batch176
import Batch182
import Batch186
import Batch189
import Batch190
import Batch192
import Batch194
import Batch195
import Batch199
import Batch201
import Batch204
import Batch205
import Batch207
import Batch209
import Batch238
import Batch249
import Batch257
import Batch269
import Batch273
import Batch277
import Batch286
import Batch291
import Batch295
import Batch298
import Batch300
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x34
def keys : List Nat := [40371111902931092555, 2401554353337753699403, 7123920836207398913099, 9485104077642221519947, 11846287319077044126795, 28374570009120802374731, 30735753250555624981579, 37819302974860092802123, 40180486216294915408971, 47264035940599383229515, 49625219182034205836363, 66153501872077964084299, 68514685113512786691147, 75598234837817254511691, 77959418079252077118539, 82681784562121722332235, 85042967803556544939083, 87404151044991367545931, 103932433735035125793867, 106293616976469948400715, 151156098563731577930827, 160600831529470868358219, 179490297460949449213003, 188935030426688739640395, 198379763392428030067787, 217269229323906610922571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 178 (v := 40371111902931092555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 115 (v := 2401554353337753699403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 11 (v := 7123920836207398913099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 12 (v := 9485104077642221519947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 12 (v := 11846287319077044126795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 1 (v := 28374570009120802374731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 20 (v := 30735753250555624981579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 105 (v := 37819302974860092802123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 172 (v := 40180486216294915408971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 65 (v := 47264035940599383229515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 32 (v := 49625219182034205836363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 8 (v := 66153501872077964084299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 137 (v := 68514685113512786691147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 186 (v := 75598234837817254511691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 100 (v := 77959418079252077118539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 25 (v := 82681784562121722332235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 163 (v := 85042967803556544939083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 70 (v := 87404151044991367545931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 158 (v := 103932433735035125793867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 23 (v := 106293616976469948400715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 28 (v := 151156098563731577930827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 176 (v := 160600831529470868358219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 180 (v := 179490297460949449213003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 109 (v := 188935030426688739640395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 105 (v := 198379763392428030067787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 180 (v := 217269229323906610922571) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (352, [(11, 12)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (608, [(11, 12)]), (704, [(5, 6)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (864, [(11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(11, 12)]), (1472, [(5, 6)]), (1504, [(11, 12)]), (2304, [(3, 4), (7, 8)]), (2816, [(3, 4), (7, 8)])]
theorem walked : RowMask.check 40371111902931092555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40371111902931092555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40371111902931092555 keys moves eq walked)
end EmberLeaf5x34
namespace EmberLeaf5x35
def keys : List Nat := [41524033407537939531, 9486256999146828366923, 18930989964886118794315, 37820455896364699649099, 75599387759321861358667, 85044120725061151786059, 94488853690800442213451, 151157251485236184777803, 170046717416714765632587, 188936183348193346487371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 13 (v := 41524033407537939531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 33 (v := 9486256999146828366923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 59 (v := 18930989964886118794315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 123 (v := 37820455896364699649099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 16 (v := 75599387759321861358667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 177 (v := 85044120725061151786059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 7 (v := 94488853690800442213451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 53 (v := 151157251485236184777803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 30 (v := 170046717416714765632587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 124 (v := 188936183348193346487371) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(3, 4), (7, 8), (11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (2816, [(3, 4), (7, 8), (11, 12)])]
theorem walked : RowMask.check 41524033407537939531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41524033407537939531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41524033407537939531 keys moves eq walked)
end EmberLeaf5x35
namespace EmberLeaf5x36
def keys : List Nat := [42676954912144786507, 2403860196346967393355, 4765043437781790000203, 9487409920651435213899, 11848593162086257820747, 14209776403521080427595, 18932142886390725641291, 21293326127825548248139, 23654509369260370854987, 28376875852130016068683, 37821608817869306496075, 40182792059304129102923, 42543975300738951709771, 47266341783608596923467, 56711074749347887350859, 66155807715087177778251, 75600540680826468205643, 77961723922261290812491, 80322907163696113419339, 85045273646565758633035, 87406456888000581239883, 89767640129435403846731, 94490006612305049060427, 96851189853739871667275, 99212373095174694274123, 103934739578044339487819, 151158404406740791624779, 155880770889610436838475, 170047870338219372479563, 174770236821089017693259, 188937336269697953334347, 193659702752567598548043, 207826802201176534189131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 34 (v := 42676954912144786507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 139 (v := 2403860196346967393355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 91 (v := 4765043437781790000203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 53 (v := 9487409920651435213899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 34 (v := 11848593162086257820747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 36 (v := 14209776403521080427595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 79 (v := 18932142886390725641291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 177 (v := 21293326127825548248139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 183 (v := 23654509369260370854987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 23 (v := 28376875852130016068683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 141 (v := 37821608817869306496075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 185 (v := 40182792059304129102923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 12 (v := 42543975300738951709771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 83 (v := 47266341783608596923467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 107 (v := 56711074749347887350859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 14 (v := 66155807715087177778251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 36 (v := 75600540680826468205643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 114 (v := 77961723922261290812491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 128 (v := 80322907163696113419339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 3 (v := 85045273646565758633035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 81 (v := 87406456888000581239883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 50 (v := 89767640129435403846731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 24 (v := 94490006612305049060427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 167 (v := 96851189853739871667275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 59 (v := 99212373095174694274123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 171 (v := 103934739578044339487819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 74 (v := 151158404406740791624779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 98 (v := 155880770889610436838475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 50 (v := 170047870338219372479563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 162 (v := 174770236821089017693259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 142 (v := 188937336269697953334347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 164 (v := 193659702752567598548043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 153 (v := 207826802201176534189131) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (800, [(3, 4), (7, 8), (11, 12)]), (832, [(3, 4), (5, 6), (7, 8), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)]), (2880, [(3, 4), (5, 6), (7, 8), (11, 12)])]
theorem walked : RowMask.check 42676954912144786507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42676954912144786507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42676954912144786507 keys moves eq walked)
end EmberLeaf5x36
namespace EmberLeaf5x37
def keys : List Nat := [44982797921358480459, 2406166039356181087307, 7128532522225826301003, 9489715763660648907851, 11850899005095471514699, 16573265487965116728395, 18934448729399939335243, 21295631970834761942091, 26017998453704407155787, 28379181695139229762635, 30740364936574052369483, 37823914660878520190027, 40185097902313342796875, 44907464385182988010571, 47268647626617810617419, 49629830868052633224267, 56713380592357101044811, 59074563833791923651659, 66158113558096391472203, 68519296799531214079051, 75602846523835681899595, 77964029765270504506443, 82686396248140149720139, 85047579489574972326987, 87408762731009794933835, 92131129213879440147531, 94492312455314262754379, 96853495696749085361227, 101575862179618730574923, 103937045421053553181771, 106298228662488375788619, 151160710249750005318731, 170050176181228586173515, 188939642112707167028299, 207829108044185747883083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 58 (v := 44982797921358480459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 151 (v := 2406166039356181087307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 31 (v := 7128532522225826301003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 64 (v := 9489715763660648907851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 40 (v := 11850899005095471514699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 137 (v := 16573265487965116728395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 100 (v := 18934448729399939335243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 186 (v := 21295631970834761942091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 75 (v := 26017998453704407155787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 34 (v := 28379181695139229762635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 33 (v := 30740364936574052369483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 161 (v := 37823914660878520190027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 190 (v := 40185097902313342796875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 181 (v := 44907464385182988010571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 92 (v := 47268647626617810617419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 45 (v := 49629830868052633224267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 116 (v := 56713380592357101044811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 162 (v := 59074563833791923651659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 20 (v := 66158113558096391472203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 141 (v := 68519296799531214079051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 60 (v := 75602846523835681899595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 124 (v := 77964029765270504506443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 35 (v := 82686396248140149720139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 12 (v := 85047579489574972326987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 84 (v := 87408762731009794933835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 13 (v := 92131129213879440147531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 41 (v := 94492312455314262754379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 173 (v := 96853495696749085361227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 88 (v := 101575862179618730574923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 179 (v := 103937045421053553181771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 28 (v := 106298228662488375788619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 97 (v := 151160710249750005318731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 70 (v := 170050176181228586173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 160 (v := 188939642112707167028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 162 (v := 207829108044185747883083) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (736, [(11, 12)]), (832, [(5, 6)]), (864, [(3, 4), (7, 8), (11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 44982797921358480459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 44982797921358480459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 44982797921358480459 keys moves eq walked)
end EmberLeaf5x37
