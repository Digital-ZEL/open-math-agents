import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch048
import Batch055
import Batch058
import Batch062
import Batch064
import Batch066
import Batch072
import Batch079
import Batch082
import Batch087
import Batch095
import Batch100
import Batch104
import Batch106
import Batch107
import Batch111
import Batch112
import Batch120
import Batch122
import Batch125
import Batch127
import Batch132
import Batch137
import Batch141
import Batch144
import Batch145
import Batch146
import Batch148
import Batch153
import Batch156
import Batch158
import Batch159
import Batch160
import Batch161
import Batch164
import Batch178
import Batch179
import Batch187
import Batch193
import Batch196
import Batch202
import Batch206
import Batch209
import Batch231
import Batch242
import Batch247
import Batch255
import Batch266
import Batch270
import Batch272
import Batch276
import Batch282
import Batch283
import Batch288
import Batch290
import Batch294
import Batch298
import Batch299
import Batch300
import Batch303
import Batch304
import Batch311
import Batch314
import Batch317
import Batch319
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x10
def keys : List Nat := [4055210405574771787, 1184646831122986075211, 3545830072557808682059, 4726421693275219985483, 5907013313992631288907, 9448788176144865199179, 10629379796862276502603, 12990563038297099109451, 14171154659014510412875, 15351746279731921716299, 28338254107623446053963, 29518845728340857357387, 31880028969775679964235, 33060620590493091267659, 34241212211210502571083, 37782987073362736481355, 38963578694080147784779, 41324761935514970391627, 42505353556232381695051, 43685945176949792998475, 47227720039102026908747, 48408311659819438212171, 50769494901254260819019, 51950086521971672122443, 53130678142689083425867, 66117185970580607763531, 67297777591298019066955, 69658960832732841673803, 70839552453450252977227, 72020144074167664280651, 75561918936319898190923, 80284285419189543404619, 85006651902059188618315, 89729018384928833832011, 103896117833537769473099, 108618484316407414686795, 151119782662234221610059, 160564515627973512037451, 179453981559452092892235, 188898714525191383319627, 198343447490930673747019, 217232913422409254601803, 226677646388148545029195, 236122379353887835456587, 255011845285366416311371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 156 (v := 4055210405574771787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 133 (v := 1184646831122986075211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 175 (v := 3545830072557808682059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 183 (v := 4726421693275219985483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 159 (v := 5907013313992631288907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 100 (v := 9448788176144865199179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 46 (v := 10629379796862276502603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 9 (v := 12990563038297099109451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 19 (v := 14171154659014510412875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 187 (v := 15351746279731921716299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 120 (v := 28338254107623446053963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 84 (v := 29518845728340857357387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 145 (v := 31880028969775679964235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 16 (v := 33060620590493091267659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 154 (v := 34241212211210502571083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 165 (v := 37782987073362736481355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 17 (v := 38963578694080147784779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 118 (v := 41324761935514970391627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 114 (v := 42505353556232381695051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 6 (v := 43685945176949792998475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 0 (v := 47227720039102026908747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 66 (v := 48408311659819438212171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 91 (v := 50769494901254260819019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 55 (v := 51950086521971672122443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 125 (v := 53130678142689083425867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 92 (v := 66117185970580607763531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 78 (v := 67297777591298019066955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 159 (v := 69658960832732841673803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 79 (v := 70839552453450252977227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 70 (v := 72020144074167664280651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 33 (v := 75561918936319898190923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 188 (v := 80284285419189543404619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 100 (v := 85006651902059188618315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 45 (v := 89729018384928833832011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 47 (v := 103896117833537769473099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 137 (v := 108618484316407414686795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 80 (v := 151119782662234221610059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 60 (v := 160564515627973512037451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 144 (v := 179453981559452092892235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 153 (v := 188898714525191383319627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 88 (v := 198343447490930673747019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 146 (v := 217232913422409254601803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 136 (v := 226677646388148545029195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 103 (v := 236122379353887835456587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 12 (v := 255011845285366416311371) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(11, 12)]), (928, [(4, 5)]), (992, [(4, 5)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 4055210405574771787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4055210405574771787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4055210405574771787 keys moves eq walked)
end EmberLeaf7x10
namespace EmberLeaf7x11
def keys : List Nat := [4631671157878195275, 9449364636897168622667, 18894097602636459050059, 37783563534115039904843, 75562495397072201614411, 151120359122986525033547, 170009825054465105888331, 188899290985943686743115, 226678222848900848452683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 9 (v := 4631671157878195275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 130 (v := 9449364636897168622667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 92 (v := 18894097602636459050059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 13 (v := 37783563534115039904843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 70 (v := 75562495397072201614411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 124 (v := 151120359122986525033547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 19 (v := 170009825054465105888331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 1 (v := 188899290985943686743115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 173 (v := 226678222848900848452683) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1152, [(11, 12)]), (1280, [(7, 8), (11, 12)]), (1408, [(11, 12)]), (2816, [(7, 8), (11, 12)]), (3328, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4631671157878195275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4631671157878195275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4631671157878195275 keys moves eq walked)
end EmberLeaf7x11
namespace EmberLeaf7x12
def keys : List Nat := [5208131910181618763, 1185799752627592922187, 2366391373345004225611, 4727574614779826832459, 9449941097649472046155, 10630532718366883349579, 11811124339084294653003, 14172307580519117259851, 18894674063388762473547, 20075265684106173776971, 21255857304823585080395, 23617040546258407687243, 28339407029128052900939, 33061773511997698114635, 37784139994867343328331, 38964731615584754631755, 40145323236302165935179, 42506506477736988542027, 47228872960606633755723, 51951239443476278969419, 56673605926345924183115, 61395972409215569396811, 66118338892085214610507, 70840705374954859824203, 75563071857824505037899, 80285438340694150251595, 85007804823563795465291, 89730171306433440678987, 94452537789303085892683, 99174904272172731106379, 103897270755042376320075, 108619637237912021533771, 151120935583738828457035, 153482118825173651063883, 155843302066608473670731, 170010401515217409311819, 172371584756652231918667, 174732767998087054525515, 188899867446695990166603, 191261050688130812773451, 193622233929565635380299, 207789333378174571021387, 212511699861044216235083, 226678799309653151876171, 231401165792522797089867, 245568265241131732730955, 250290631724001377944651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 65 (v := 5208131910181618763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 187 (v := 1185799752627592922187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 114 (v := 2366391373345004225611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 44 (v := 4727574614779826832459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 164 (v := 9449941097649472046155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 74 (v := 10630532718366883349579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 95 (v := 11811124339084294653003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 43 (v := 14172307580519117259851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 146 (v := 18894674063388762473547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 122 (v := 20075265684106173776971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 89 (v := 21255857304823585080395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 129 (v := 23617040546258407687243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 151 (v := 28339407029128052900939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 28 (v := 33061773511997698114635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 64 (v := 37784139994867343328331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 32 (v := 38964731615584754631755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 70 (v := 40145323236302165935179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 162 (v := 42506506477736988542027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 30 (v := 47228872960606633755723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 66 (v := 51951239443476278969419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 129 (v := 56673605926345924183115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 105 (v := 61395972409215569396811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 102 (v := 66118338892085214610507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 85 (v := 70840705374954859824203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 120 (v := 75563071857824505037899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 43 (v := 80285438340694150251595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 124 (v := 85007804823563795465291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 55 (v := 89730171306433440678987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 71 (v := 94452537789303085892683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 176 (v := 99174904272172731106379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 60 (v := 103897270755042376320075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 143 (v := 108619637237912021533771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 179 (v := 151120935583738828457035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 135 (v := 153482118825173651063883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 25 (v := 155843302066608473670731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 72 (v := 170010401515217409311819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 190 (v := 172371584756652231918667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 168 (v := 174732767998087054525515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 50 (v := 188899867446695990166603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 83 (v := 191261050688130812773451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 104 (v := 193622233929565635380299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 34 (v := 207789333378174571021387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 120 (v := 212511699861044216235083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 30 (v := 226678799309653151876171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 30 (v := 231401165792522797089867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 160 (v := 245568265241131732730955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 152 (v := 250290631724001377944651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (608, [(4, 5), (11, 12)]), (624, [(11, 12)]), (656, [(11, 12)]), (672, [(4, 5), (11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (784, [(7, 8), (11, 12)]), (800, [(4, 5), (7, 8), (11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (864, [(4, 5), (11, 12)]), (880, [(11, 12)]), (912, [(11, 12)]), (928, [(4, 5), (11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)]), (2656, [(4, 5), (11, 12)]), (2848, [(4, 5), (7, 8), (11, 12)]), (2912, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 5208131910181618763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5208131910181618763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5208131910181618763 keys moves eq walked)
end EmberLeaf7x12
