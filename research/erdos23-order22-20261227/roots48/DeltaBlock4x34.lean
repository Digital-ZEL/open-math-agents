import Batch010
import Batch017
import Batch024
import Batch028
import Batch035
import Batch044
import Batch053
import Batch056
import Batch061
import Batch077
import Batch081
import Batch084
import Batch085
import Batch086
import Batch099
import Batch101
import Batch104
import Batch117
import Batch118
import Batch131
import Batch140
import Batch170
import Batch174
import Batch176
import Batch177
import Batch182
import Batch186
import Batch190
import Batch191
import Batch192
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
import Batch257
import Batch258
import Batch260
import Batch286
import Batch287
import Batch291
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x31
def keys : List Nat := [46117163101368288331, 18935583094579949143115, 37825049026058529997899, 75603980889015691707467, 94493446820494272562251, 113382912751972853417035, 151161844614930015126603, 188940776477887176836171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 62 (v := 46117163101368288331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 103 (v := 18935583094579949143115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 164 (v := 37825049026058529997899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 63 (v := 75603980889015691707467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 44 (v := 94493446820494272562251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 131 (v := 113382912751972853417035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 100 (v := 151161844614930015126603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 163 (v := 188940776477887176836171) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46117163101368288331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46117163101368288331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46117163101368288331 keys moves eq walked)
end DeltaLeaf4x31
namespace DeltaLeaf4x32
def keys : List Nat := [46693623853671711819, 1227285244571083015243, 2407876865288494318667, 4769060106723316925515, 7130243348158139532363, 9491426589592962139211, 11852609831027784746059, 18936159555332252566603, 20116751176049663870027, 21297342796767075173451, 28380892521071542993995, 30742075762506365600843, 37825625486810833421387, 42547991969680478635083, 47270358452550123848779, 75604557349767995130955, 76785148970485406434379, 77965740591202817737803, 80326923832637640344651, 82688107074072462951499, 85049290315507285558347, 87410473556942108165195, 94494023281246575985739, 95674614901963987289163, 96855206522681398592587, 103938756246985866413131, 106299939488420689019979, 113383489212725156840523, 122828222178464447267915, 151162421075682318550091, 153523604317117141156939, 155884787558551963763787, 158245970799986786370635, 160607154041421608977483, 162968337282856431584331, 188941352938639480259659, 198386085904378770687051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 87 (v := 46693623853671711819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 136 (v := 1227285244571083015243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 155 (v := 2407876865288494318667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 108 (v := 4769060106723316925515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 34 (v := 7130243348158139532363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 67 (v := 9491426589592962139211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 43 (v := 11852609831027784746059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 125 (v := 18936159555332252566603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 0 (v := 20116751176049663870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 189 (v := 21297342796767075173451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 37 (v := 28380892521071542993995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 36 (v := 30742075762506365600843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 185 (v := 37825625486810833421387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 26 (v := 42547991969680478635083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 95 (v := 47270358452550123848779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 78 (v := 75604557349767995130955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 26 (v := 76785148970485406434379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 127 (v := 77965740591202817737803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 144 (v := 80326923832637640344651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 37 (v := 82688107074072462951499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 14 (v := 85049290315507285558347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 86 (v := 87410473556942108165195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 58 (v := 94494023281246575985739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 145 (v := 95674614901963987289163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 175 (v := 96855206522681398592587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 181 (v := 103938756246985866413131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 30 (v := 106299939488420689019979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 144 (v := 113383489212725156840523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 158 (v := 122828222178464447267915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 125 (v := 151162421075682318550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 82 (v := 153523604317117141156939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 103 (v := 155884787558551963763787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 95 (v := 158245970799986786370635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 189 (v := 160607154041421608977483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 145 (v := 162968337282856431584331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 183 (v := 188941352938639480259659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 110 (v := 198386085904378770687051) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 46693623853671711819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46693623853671711819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46693623853671711819 keys moves eq walked)
end DeltaLeaf4x32
namespace DeltaLeaf4x33
def keys : List Nat := [47270084605975135307, 2408453326040797742155, 4769636567475620349003, 9492003050345265562699, 18936736016084555990091, 21297919257519378596939, 28381468981823846417483, 37826201947563136844875, 42548568430432782058571, 47270934913302427272267, 75605133810520298554443, 77966317051955121161291, 80327500293389943768139, 85049866776259588981835, 94494599741998879409227, 96855782983433702016075, 103939332707738169836619, 113384065673477460264011, 122828798639216750691403, 151162997536434621973579, 155885364019304267187275, 160607730502173912400971, 188941929399391783683147, 193664295882261428896843, 198386662365131074110539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 101 (v := 47270084605975135307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 169 (v := 2408453326040797742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 120 (v := 4769636567475620349003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 79 (v := 9492003050345265562699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 137 (v := 18936736016084555990091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 6 (v := 21297919257519378596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 47 (v := 28381468981823846417483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 5 (v := 37826201947563136844875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 36 (v := 42548568430432782058571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 104 (v := 47270934913302427272267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 87 (v := 75605133810520298554443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 132 (v := 77966317051955121161291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 152 (v := 80327500293389943768139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 19 (v := 85049866776259588981835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 66 (v := 94494599741998879409227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 179 (v := 96855782983433702016075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 185 (v := 103939332707738169836619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 153 (v := 113384065673477460264011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 162 (v := 122828798639216750691403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 138 (v := 151162997536434621973579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 115 (v := 155885364019304267187275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 8 (v := 160607730502173912400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 3 (v := 188941929399391783683147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 176 (v := 193664295882261428896843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 117 (v := 198386662365131074110539) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 47270084605975135307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47270084605975135307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47270084605975135307 keys moves eq walked)
end DeltaLeaf4x33
namespace DeltaLeaf4x34
def keys : List Nat := [47846545358278558795, 1228438166075689862219, 2409029786793101165643, 3589621407510512469067, 4770213028227923772491, 7131396269662746379339, 9492579511097568986187, 10673171131814980289611, 11853762752532391593035, 18937312476836859413579, 20117904097554270717003, 21298495718271682020427, 22479087338989093323851, 28382045442576149840971, 29562637063293561144395, 30743228684010972447819, 37826778408315440268363, 42549144891185085482059, 47271511374054730695755, 75605710271272601977931, 76786301891990013281355, 77966893512707424584779, 79147485133424835888203, 80328076754142247191627, 82689259995577069798475, 85050443237011892405323, 86231034857729303708747, 87411626478446715012171, 94495176202751182832715, 95675767823468594136139, 96856359444186005439563, 98036951064903416742987, 103939909168490473260107, 105120500789207884563531, 106301092409925295866955, 113384642134229763687499, 122829375099969054114891, 151163573997186925397067, 155885940480056570610763, 160608306962926215824459, 188942505860144087106635, 193664872343013732320331, 198387238825883377534027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 112 (v := 47846545358278558795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 150 (v := 1228438166075689862219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 179 (v := 2409029786793101165643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 102 (v := 3589621407510512469067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 129 (v := 4770213028227923772491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 45 (v := 7131396269662746379339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 86 (v := 9492579511097568986187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 141 (v := 10673171131814980289611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 55 (v := 11853762752532391593035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 147 (v := 18937312476836859413579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 10 (v := 20117904097554270717003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 15 (v := 21298495718271682020427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 45 (v := 22479087338989093323851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 54 (v := 28382045442576149840971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 58 (v := 29562637063293561144395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 43 (v := 30743228684010972447819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 11 (v := 37826778408315440268363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 41 (v := 42549144891185085482059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 109 (v := 47271511374054730695755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 92 (v := 75605710271272601977931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 35 (v := 76786301891990013281355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 137 (v := 77966893512707424584779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 65 (v := 79147485133424835888203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 156 (v := 80328076754142247191627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 40 (v := 82689259995577069798475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 21 (v := 85050443237011892405323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 96 (v := 86231034857729303708747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 89 (v := 87411626478446715012171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 72 (v := 94495176202751182832715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 152 (v := 95675767823468594136139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 185 (v := 96856359444186005439563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 24 (v := 98036951064903416742987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 187 (v := 103939909168490473260107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 134 (v := 105120500789207884563531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 32 (v := 106301092409925295866955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 157 (v := 113384642134229763687499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 164 (v := 122829375099969054114891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 148 (v := 151163573997186925397067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 124 (v := 155885940480056570610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 13 (v := 160608306962926215824459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 9 (v := 188942505860144087106635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 181 (v := 193664872343013732320331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 120 (v := 198387238825883377534027) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 47846545358278558795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47846545358278558795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47846545358278558795 keys moves eq walked)
end DeltaLeaf4x34
