import Batch000
import Batch011
import Batch013
import Batch026
import Batch028
import Batch036
import Batch044
import Batch046
import Batch054
import Batch061
import Batch063
import Batch066
import Batch069
import Batch093
import Batch099
import Batch104
import Batch105
import Batch107
import Batch109
import Batch110
import Batch119
import Batch125
import Batch126
import Batch131
import Batch135
import Batch141
import Batch144
import Batch146
import Batch147
import Batch155
import Batch158
import Batch159
import Batch161
import Batch162
import Batch177
import Batch186
import Batch192
import Batch205
import Batch209
import Batch228
import Batch229
import Batch240
import Batch244
import Batch245
import Batch250
import Batch252
import Batch253
import Batch258
import Batch260
import Batch261
import Batch263
import Batch264
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import Batch310
import Batch313
import Batch315
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x0
def keys : List Nat := [19985139450807371, 151115747436968097645643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 46 (v := 19985139450807371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 175 (v := 151115747436968097645643) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 19985139450807371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19985139450807371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19985139450807371 keys moves eq walked)
end EmberLeaf7x0
namespace EmberLeaf7x1
def keys : List Nat := [308215515602519115, 590604025874308170827, 1180899836233013822539, 3542083077667836429387, 4722674698385247732811, 5903266319102659036235, 8264449560537481643083, 9445041181254892946507, 10625632801972304249931, 12986816043407126856779, 14167407664124538160203, 15347999284841949463627, 17709182526276772070475, 28334507112733473801291, 29515098733450885104715, 31876281974885707711563, 33056873595603119014987, 34237465216320530318411, 36598648457755352925259, 37779240078472764228683, 38959831699190175532107, 41321014940624998138955, 42501606561342409442379, 43682198182059820745803, 46043381423494643352651, 47223973044212054656075, 48404564664929465959499, 50765747906364288566347, 51946339527081699869771, 53126931147799111173195, 55488114389233933780043, 66113438975690635510859, 67294030596408046814283, 69655213837842869421131, 70835805458560280724555, 72016397079277692027979, 74377580320712514634827, 75558171941429925938251, 80280538424299571151947, 85002904907169216365643, 89725271390038861579339, 103892370838647797220427, 108614737321517442434123, 151116035667344249357387, 152296627288061660660811, 154657810529496483267659, 155838402150213894571083, 157018993770931305874507, 159380177012366128481355, 160560768633083539784779, 161741360253800951088203, 164102543495235773695051, 165283135115953184998475, 166463726736670596301899, 168824909978105418908747, 179450234564562120639563, 180630826185279531942987, 182992009426714354549835, 184172601047431765853259, 185353192668149177156683, 187714375909583999763531, 188894967530301411066955, 190075559151018822370379, 192436742392453644977227, 193617334013171056280651, 194797925633888467584075, 197159108875323290190923, 198339700496040701494347, 199520292116758112797771, 201881475358192935404619, 203062066978910346708043, 204242658599627758011467, 206603841841062580618315, 217229166427519282349131, 218409758048236693652555, 221951532910388927562827, 226673899393258572776523, 231396265876128217990219, 236118632358997863203915, 240840998841867508417611, 255008098290476444058699, 259730464773346089272395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 96 (v := 308215515602519115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 164 (v := 590604025874308170827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 60 (v := 1180899836233013822539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 14 (v := 3542083077667836429387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 178 (v := 4722674698385247732811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 162 (v := 5903266319102659036235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 175 (v := 8264449560537481643083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 108 (v := 9445041181254892946507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 112 (v := 10625632801972304249931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 127 (v := 12986816043407126856779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 10 (v := 14167407664124538160203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 116 (v := 15347999284841949463627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 178 (v := 17709182526276772070475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 189 (v := 28334507112733473801291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 185 (v := 29515098733450885104715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 88 (v := 31876281974885707711563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 65 (v := 33056873595603119014987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 101 (v := 34237465216320530318411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 99 (v := 36598648457755352925259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 3 (v := 37779240078472764228683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 144 (v := 38959831699190175532107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 93 (v := 41321014940624998138955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 37 (v := 42501606561342409442379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 161 (v := 43682198182059820745803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 37 (v := 46043381423494643352651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 122 (v := 47223973044212054656075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 41 (v := 48404564664929465959499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 79 (v := 50765747906364288566347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 131 (v := 51946339527081699869771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 114 (v := 53126931147799111173195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 161 (v := 55488114389233933780043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 146 (v := 66113438975690635510859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 66 (v := 67294030596408046814283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 152 (v := 69655213837842869421131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 175 (v := 70835805458560280724555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 64 (v := 72016397079277692027979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 23 (v := 74377580320712514634827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 55 (v := 75558171941429925938251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 93 (v := 80280538424299571151947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 121 (v := 85002904907169216365643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 136 (v := 89725271390038861579339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 104 (v := 103892370838647797220427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 50 (v := 108614737321517442434123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 34 (v := 151116035667344249357387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 27 (v := 152296627288061660660811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 177 (v := 154657810529496483267659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 154 (v := 155838402150213894571083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 6 (v := 157018993770931305874507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 154 (v := 159380177012366128481355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 79 (v := 160560768633083539784779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 100 (v := 161741360253800951088203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 181 (v := 164102543495235773695051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 63 (v := 165283135115953184998475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 6 (v := 166463726736670596301899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 8 (v := 168824909978105418908747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 30 (v := 179450234564562120639563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 30 (v := 180630826185279531942987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 69 (v := 182992009426714354549835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 119 (v := 184172601047431765853259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 84 (v := 185353192668149177156683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 157 (v := 187714375909583999763531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 6 (v := 188894967530301411066955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 92 (v := 190075559151018822370379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 55 (v := 192436742392453644977227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 101 (v := 193617334013171056280651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 8 (v := 194797925633888467584075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 183 (v := 197159108875323290190923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 26 (v := 198339700496040701494347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 136 (v := 199520292116758112797771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 110 (v := 201881475358192935404619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 127 (v := 203062066978910346708043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 45 (v := 204242658599627758011467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 80 (v := 206603841841062580618315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 15 (v := 217229166427519282349131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 183 (v := 218409758048236693652555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 56 (v := 221951532910388927562827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 162 (v := 226673899393258572776523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 23 (v := 231396265876128217990219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 124 (v := 236118632358997863203915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 173 (v := 240840998841867508417611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 69 (v := 255008098290476444058699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 117 (v := 259730464773346089272395) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (480, [(4, 5)]), (520, [(11, 12)]), (536, [(11, 12)]), (544, [(4, 5)]), (552, [(11, 12)]), (568, [(11, 12)]), (584, [(11, 12)]), (600, [(11, 12)]), (608, [(4, 5)]), (616, [(11, 12)]), (632, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (928, [(4, 5)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2208, [(4, 5)]), (2272, [(4, 5)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2464, [(4, 5)]), (2528, [(4, 5)]), (2592, [(4, 5)]), (2656, [(4, 5)]), (2720, [(4, 5)]), (2784, [(4, 5)]), (2816, [(7, 8)]), (2832, [(7, 8)]), (2848, [(7, 8)]), (2864, [(7, 8)]), (2880, [(7, 8)]), (2896, [(7, 8)]), (2912, [(7, 8)]), (2928, [(7, 8)]), (2976, [(4, 5)]), (2992, [(0, 12), (1, 7), (2, 8), (3, 9), (6, 11), (10, 12)]), (3024, [(0, 12), (1, 7), (2, 8), (3, 9), (5, 6), (6, 11), (10, 12)]), (3040, [(4, 5)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 308215515602519115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 308215515602519115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 308215515602519115 keys moves eq walked)
end EmberLeaf7x1
