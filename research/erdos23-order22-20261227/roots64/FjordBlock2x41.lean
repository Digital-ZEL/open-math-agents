import Batch010
import Batch017
import Batch024
import Batch025
import Batch035
import Batch039
import Batch044
import Batch053
import Batch056
import Batch061
import Batch066
import Batch067
import Batch069
import Batch077
import Batch080
import Batch084
import Batch089
import Batch091
import Batch093
import Batch099
import Batch101
import Batch104
import Batch107
import Batch117
import Batch118
import Batch124
import Batch125
import Batch131
import Batch134
import Batch140
import Batch144
import Batch146
import Batch147
import Batch150
import Batch152
import Batch154
import Batch155
import Batch158
import Batch159
import Batch161
import Batch170
import Batch174
import Batch182
import Batch184
import Batch190
import Batch191
import Batch194
import Batch199
import Batch200
import Batch204
import Batch205
import Batch207
import Batch208
import Batch210
import Batch215
import Batch216
import Batch220
import Batch222
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch238
import Batch239
import Batch244
import Batch249
import Batch269
import Batch271
import Batch286
import Batch287
import Batch289
import Batch291
import Batch298
import Batch299
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x40
def keys : List Nat := [44388957186607318091, 1224980577904018621515, 2405572198621429924939, 4766755440056252531787, 5947347060773663835211, 7127938681491075138635, 9489121922925897745483, 10669713543643309048907, 11850305164360720352331, 14211488405795542959179, 15392080026512954262603, 16572671647230365566027, 18933854888665188172875, 20114446509382599476299, 21295038130100010779723, 23656221371534833386571, 24836812992252244689995, 26017404612969655993419, 28378587854404478600267, 29559179475121889903691, 30739771095839301207115, 33100954337274123813963, 37823320820143769027659, 40184504061578591634507, 42545687303013414241355, 44906870544448236848203, 47268053785883059455051, 49629237027317882061899, 51990420268752704668747, 54351603510187527275595, 56712786751622349882443, 59073969993057172489291, 61435153234491995096139, 63796336475926817702987, 66157519717361640309835, 68518702958796462916683, 70879886200231285523531, 75602252683100930737227, 76782844303818342040651, 80324619165970575950923, 81505210786687987254347, 85046985648840221164619, 86227577269557632468043, 89769352131709866378315, 90949943752427277681739, 94491718614579511592011, 95672310235296922895435, 99214085097449156805707, 100394676718166568109131, 103936451580318802019403, 105117043201036213322827, 108658818063188447233099, 113381184546058092446795, 118103551028927737660491, 122825917511797382874187, 127548283994667028087883, 132270650477536673301579, 136993016960406318515275, 141715383443275963728971, 146437749926145608942667, 151160116409015254156363, 153521299650450076763211, 170049582340493835011147, 172410765581928657617995, 188939048271972415865931, 191300231513407238472779, 207828514203450996720715, 210189697444885819327563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 50 (v := 44388957186607318091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 131 (v := 1224980577904018621515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 143 (v := 2405572198621429924939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 102 (v := 4766755440056252531787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 100 (v := 5947347060773663835211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 27 (v := 7127938681491075138635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 62 (v := 9489121922925897745483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 137 (v := 10669713543643309048907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 38 (v := 11850305164360720352331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 43 (v := 14211488405795542959179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 121 (v := 15392080026512954262603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 135 (v := 16572671647230365566027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 94 (v := 18933854888665188172875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 189 (v := 20114446509382599476299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 181 (v := 21295038130100010779723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 191 (v := 23656221371534833386571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 107 (v := 24836812992252244689995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 74 (v := 26017404612969655993419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 32 (v := 28378587854404478600267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 56 (v := 29559179475121889903691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 32 (v := 30739771095839301207115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 64 (v := 33100954337274123813963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 155 (v := 37823320820143769027659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 188 (v := 40184504061578591634507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 22 (v := 42545687303013414241355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 180 (v := 44906870544448236848203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 91 (v := 47268053785883059455051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 44 (v := 49629237027317882061899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 81 (v := 51990420268752704668747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 150 (v := 54351603510187527275595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 114 (v := 56712786751622349882443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 161 (v := 59073969993057172489291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 92 (v := 61435153234491995096139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 122 (v := 63796336475926817702987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 19 (v := 66157519717361640309835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 140 (v := 68518702958796462916683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 48 (v := 70879886200231285523531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 52 (v := 75602252683100930737227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 22 (v := 76782844303818342040651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 139 (v := 80324619165970575950923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 137 (v := 81505210786687987254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 11 (v := 85046985648840221164619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 94 (v := 86227577269557632468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 55 (v := 89769352131709866378315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 118 (v := 90949943752427277681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 36 (v := 94491718614579511592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 143 (v := 95672310235296922895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 66 (v := 99214085097449156805707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 7 (v := 100394676718166568109131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 178 (v := 103936451580318802019403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 132 (v := 105117043201036213322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 98 (v := 108658818063188447233099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 124 (v := 113381184546058092446795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 14 (v := 118103551028927737660491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 156 (v := 122825917511797382874187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 59 (v := 127548283994667028087883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 31 (v := 132270650477536673301579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 4 (v := 136993016960406318515275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 89 (v := 141715383443275963728971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 115 (v := 146437749926145608942667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 89 (v := 151160116409015254156363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 77 (v := 153521299650450076763211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 64 (v := 170049582340493835011147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 117 (v := 172410765581928657617995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 154 (v := 188939048271972415865931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 29 (v := 191300231513407238472779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 160 (v := 207828514203450996720715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 60 (v := 210189697444885819327563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1488, [(11, 12)])]
theorem walked : RowMask.check 44388957186607318091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 44388957186607318091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 44388957186607318091 keys moves eq walked)
end FjordLeaf2x40
namespace FjordLeaf2x41
def keys : List Nat := [51306486214248399947, 1231898106931659703371, 2412489727649071006795, 4773672969083893613643, 9496039451953538827339, 10676631072670950130763, 11857222693388361434187, 14218405934823184041035, 28385505383432119682123, 29566097004149530985547, 30746688624866942288971, 33107871866301764895819, 37830238349171410109515, 40191421590606232716363, 42552604832041055323211, 47274971314910700536907, 49636154556345523143755, 51997337797780345750603, 66164437246389281391691, 68525620487824103998539, 70886803729258926605387, 75609170212128571819083, 76789761832845983122507, 80331536694998217032779, 85053903177867862246475, 86234494798585273549899, 89776269660737507460171, 103943369109346443101259, 105123960730063854404683, 108665735592216088314955, 113388102075085733528651, 118110468557955378742347, 122832835040825023956043, 127555201523694669169739, 141722300972303604810827, 146444667455173250024523, 151167033938042895238219, 153528217179477717845067, 155889400420912540451915, 188945965801000056947787, 191307149042434879554635, 193668332283869702161483]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 168 (v := 51306486214248399947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 169 (v := 1231898106931659703371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 10 (v := 2412489727649071006795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 155 (v := 4773672969083893613643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 131 (v := 9496039451953538827339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 151 (v := 10676631072670950130763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 74 (v := 11857222693388361434187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 67 (v := 14218405934823184041035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 91 (v := 28385505383432119682123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 66 (v := 29566097004149530985547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 54 (v := 30746688624866942288971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 72 (v := 33107871866301764895819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 59 (v := 37830238349171410109515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 22 (v := 40191421590606232716363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 63 (v := 42552604832041055323211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 143 (v := 47274971314910700536907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 62 (v := 49636154556345523143755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 94 (v := 51997337797780345750603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 29 (v := 66164437246389281391691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 143 (v := 68525620487824103998539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 52 (v := 70886803729258926605387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 135 (v := 75609170212128571819083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 50 (v := 76789761832845983122507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 172 (v := 80331536694998217032779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 45 (v := 85053903177867862246475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 102 (v := 86234494798585273549899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 60 (v := 89776269660737507460171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 15 (v := 103943369109346443101259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 139 (v := 105123960730063854404683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 102 (v := 108665735592216088314955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 0 (v := 113388102075085733528651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 36 (v := 118110468557955378742347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 182 (v := 122832835040825023956043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 64 (v := 127555201523694669169739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 94 (v := 141722300972303604810827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 119 (v := 146444667455173250024523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 7 (v := 151167033938042895238219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 109 (v := 153528217179477717845067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 130 (v := 155889400420912540451915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 51 (v := 188945965801000056947787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 42 (v := 191307149042434879554635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 185 (v := 193668332283869702161483) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(2, 3), (4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(2, 3), (4, 5), (9, 10), (11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2144, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2656, [(2, 3), (4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 51306486214248399947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51306486214248399947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51306486214248399947 keys moves eq walked)
end FjordLeaf2x41
