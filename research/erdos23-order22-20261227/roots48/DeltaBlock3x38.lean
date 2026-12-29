import Batch010
import Batch017
import Batch024
import Batch028
import Batch035
import Batch039
import Batch053
import Batch056
import Batch061
import Batch066
import Batch067
import Batch077
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch099
import Batch101
import Batch104
import Batch117
import Batch118
import Batch131
import Batch150
import Batch154
import Batch170
import Batch174
import Batch176
import Batch177
import Batch182
import Batch184
import Batch199
import Batch200
import Batch201
import Batch202
import Batch204
import Batch205
import Batch215
import Batch220
import Batch225
import Batch226
import Batch238
import Batch244
import Batch249
import Batch258
import Batch260
import Batch262
import Batch286
import Batch287
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x35
def keys : List Nat := [46698118657188758603, 1227289739374600062027, 2407881360092011365451, 4769064601526833972299, 9491431084396479185995, 14213797567266124399691, 18936164050135769613387, 20116755670853180916811, 21297347291570592220235, 23658530533005414827083, 28380897015875060040779, 37825629981614350468171, 42547996464483995681867, 56715095913092931322955, 61437462395962576536651, 75604561844571512177739, 76785153465288923481163, 77965745086006334784587, 80326928327441157391435, 94494027776050093032523, 95674619396767504335947, 96855211017484915639371, 99216394258919738246219, 113383493707528673887307, 118105860190398319101003, 132272959639007254742091, 136995326121876899955787, 151162425570485835596875, 153523608811920658203723, 155884792053355480810571, 160607158536225126024267, 165329525019094771237963, 188941357433442997306443, 193663723916312642520139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 91 (v := 46698118657188758603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 140 (v := 1227289739374600062027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 159 (v := 2407881360092011365451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 112 (v := 4769064601526833972299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 71 (v := 9491431084396479185995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 48 (v := 14213797567266124399691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 129 (v := 18936164050135769613387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 4 (v := 20116755670853180916811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 0 (v := 21297347291570592220235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 6 (v := 23658530533005414827083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 40 (v := 28380897015875060040779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 189 (v := 37825629981614350468171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 30 (v := 42547996464483995681867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 118 (v := 56715095913092931322955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 95 (v := 61437462395962576536651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 82 (v := 75604561844571512177739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 30 (v := 76785153465288923481163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 129 (v := 77965745086006334784587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 148 (v := 80326928327441157391435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 62 (v := 94494027776050093032523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 149 (v := 95674619396767504335947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 176 (v := 96855211017484915639371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 72 (v := 99216394258919738246219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 148 (v := 113383493707528673887307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 20 (v := 118105860190398319101003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 34 (v := 132272959639007254742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 7 (v := 136995326121876899955787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 129 (v := 151162425570485835596875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 86 (v := 153523608811920658203723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 107 (v := 155884792053355480810571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 1 (v := 160607158536225126024267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 166 (v := 165329525019094771237963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 187 (v := 188941357433442997306443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 170 (v := 193663723916312642520139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 46698118657188758603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46698118657188758603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46698118657188758603 keys moves eq walked)
end DeltaLeaf3x35
namespace DeltaLeaf3x36
def keys : List Nat := [47851040161795605579, 1228442660879206909003, 3589625902314029515851, 4770217523031440819275, 5950809143748852122699, 9492584005901086032971, 10673175626618497336395, 14214950488770731246667, 15395542109488142550091, 18937316971640376460363, 20117908592357787763787, 22479091833792610370635, 23659683454510021674059, 24840275075227432977483, 28382049937379666887755, 29562641558097078191179, 37826782903118957315147, 42549149385988602528843, 56716248834597538169931, 61438615317467183383627, 75605714766076119024715, 76786306386793530328139, 79147489628228352934987, 80328081248945764238411, 81508672869663175541835, 94495180697554699879499, 95675772318272111182923, 98036955559706933789771, 99217547180424345093195, 100398138801141756396619, 113384646629033280734283, 118107013111902925947979, 132274112560511861589067, 136996479043381506802763, 151163578491990442443851, 155885944974860087657547, 160608311457729732871243, 165330677940599378084939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 113 (v := 47851040161795605579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 151 (v := 1228442660879206909003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 103 (v := 3589625902314029515851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 130 (v := 4770217523031440819275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 102 (v := 5950809143748852122699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 87 (v := 9492584005901086032971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 142 (v := 10673175626618497336395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 59 (v := 14214950488770731246667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 123 (v := 15395542109488142550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 148 (v := 18937316971640376460363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 11 (v := 20117908592357787763787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 46 (v := 22479091833792610370635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 18 (v := 23659683454510021674059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 108 (v := 24840275075227432977483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 55 (v := 28382049937379666887755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 59 (v := 29562641558097078191179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 12 (v := 37826782903118957315147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 42 (v := 42549149385988602528843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 120 (v := 56716248834597538169931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 97 (v := 61438615317467183383627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 93 (v := 75605714766076119024715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 36 (v := 76786306386793530328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 66 (v := 79147489628228352934987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 157 (v := 80328081248945764238411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 138 (v := 81508672869663175541835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 73 (v := 94495180697554699879499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 153 (v := 95675772318272111182923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 25 (v := 98036955559706933789771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 77 (v := 99217547180424345093195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 8 (v := 100398138801141756396619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 158 (v := 113384646629033280734283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 26 (v := 118107013111902925947979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 35 (v := 132274112560511861589067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 8 (v := 136996479043381506802763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 149 (v := 151163578491990442443851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 125 (v := 155885944974860087657547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 14 (v := 160608311457729732871243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 173 (v := 165330677940599378084939) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1312, [(4, 5)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 47851040161795605579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47851040161795605579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47851040161795605579 keys moves eq walked)
end DeltaLeaf3x36
namespace DeltaLeaf3x37
def keys : List Nat := [48427500914099029067, 9493160466653389456459, 18937893432392679883851, 28382626398131970311243, 37827359363871260738635, 56716825295349841593419, 75606291226828422448203, 94495757158307003302987, 113385223089785584157771, 132274689021264165012555, 151164154952742745867339, 160608887918482036294731, 188943086815699907576907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 122 (v := 48427500914099029067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 94 (v := 9493160466653389456459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 156 (v := 18937893432392679883851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 59 (v := 28382626398131970311243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 21 (v := 37827359363871260738635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 122 (v := 56716825295349841593419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 102 (v := 75606291226828422448203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 81 (v := 94495757158307003302987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 167 (v := 113385223089785584157771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 37 (v := 132274689021264165012555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 157 (v := 151164154952742745867339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 19 (v := 160608887918482036294731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 17 (v := 188943086815699907576907) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (832, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1856, [(11, 12)])]
theorem walked : RowMask.check 48427500914099029067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48427500914099029067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48427500914099029067 keys moves eq walked)
end DeltaLeaf3x37
namespace DeltaLeaf3x38
def keys : List Nat := [49003961666402452555, 1229595582383813755979, 2410187203101225059403, 9493736927405692879947, 10674328548123104183371, 11854920168840515486795, 18938469893144983307339, 20119061513862394610763, 21299653134579805914187, 28383202858884273734731, 29563794479601685038155, 30744386100319096341579, 37827935824623564162123, 56717401756102145016907, 75606867687580725871691, 76787459308298137175115, 77968050929015548478539, 94496333619059306726475, 95676925239776718029899, 96857516860494129333323, 113385799550537887581259, 132275265482016468436043, 151164731413495049290827, 153525914654929871897675, 160609464379234339718219, 162970647620669162325067, 188943663276452211000395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 138 (v := 49003961666402452555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 158 (v := 1229595582383813755979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 186 (v := 2410187203101225059403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 108 (v := 9493736927405692879947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 145 (v := 10674328548123104183371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 61 (v := 11854920168840515486795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 170 (v := 18938469893144983307339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 16 (v := 20119061513862394610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 20 (v := 21299653134579805914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 72 (v := 28383202858884273734731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 61 (v := 29563794479601685038155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 46 (v := 30744386100319096341579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 34 (v := 37827935824623564162123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 126 (v := 56717401756102145016907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 111 (v := 75606867687580725871691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 42 (v := 76787459308298137175115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 141 (v := 77968050929015548478539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 89 (v := 94496333619059306726475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 157 (v := 95676925239776718029899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 187 (v := 96857516860494129333323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 174 (v := 113385799550537887581259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 39 (v := 132275265482016468436043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 172 (v := 151164731413495049290827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 100 (v := 153525914654929871897675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 31 (v := 160609464379234339718219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 156 (v := 162970647620669162325067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 28 (v := 188943663276452211000395) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1072, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 49003961666402452555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49003961666402452555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49003961666402452555 keys moves eq walked)
end DeltaLeaf3x38
