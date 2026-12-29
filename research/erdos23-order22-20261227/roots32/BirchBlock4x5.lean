import Batch001
import Batch013
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch047
import Batch054
import Batch057
import Batch063
import Batch066
import Batch068
import Batch071
import Batch081
import Batch086
import Batch091
import Batch094
import Batch101
import Batch105
import Batch108
import Batch135
import Batch136
import Batch141
import Batch142
import Batch144
import Batch146
import Batch195
import Batch200
import Batch202
import Batch205
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch258
import Batch261
import Batch263
import Batch264
import Batch272
import Batch275
import Batch276
import Batch279
import Batch293
import Batch295
import Batch296
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x3
def keys : List Nat := [1158147213348766795, 2362341388648171373643, 4723524630082993980491, 9445891112952639194187, 14168257595822284407883, 28335357044431220048971, 33057723527300865262667, 47224822975909800903755, 51947189458779446117451, 151116885599041995605067, 155839252081911640818763, 160561618564781286032459, 165283985047650931246155, 179451084496259866887243, 184173450979129512100939, 198340550427738447742027, 203062916910608092955723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 10 (v := 1158147213348766795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 7 (v := 2362341388648171373643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 80 (v := 4723524630082993980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 2 (v := 9445891112952639194187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 70 (v := 14168257595822284407883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 71 (v := 28335357044431220048971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 111 (v := 33057723527300865262667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 183 (v := 47224822975909800903755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 160 (v := 51947189458779446117451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 137 (v := 151116885599041995605067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 54 (v := 155839252081911640818763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 162 (v := 160561618564781286032459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 119 (v := 165283985047650931246155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 101 (v := 179451084496259866887243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 160 (v := 184173450979129512100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 87 (v := 198340550427738447742027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 155 (v := 203062916910608092955723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8), (9, 10)]), (288, [(11, 12)]), (320, [(3, 4), (7, 8), (9, 10)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (544, [(11, 12)]), (576, [(1, 2), (7, 9), (8, 10)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1056, [(11, 12)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1120, [(11, 12)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1312, [(11, 12)]), (1344, [(3, 4), (7, 8), (9, 10)]), (1376, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(11, 12)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(11, 12)]), (2304, [(3, 4), (7, 8), (9, 10)]), (2368, [(3, 4), (7, 8), (9, 10)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2624, [(1, 2), (7, 9), (8, 10)]), (3072, [(3, 4), (7, 8), (9, 10)]), (3136, [(3, 4), (7, 8), (9, 10)]), (3328, [(3, 4), (7, 8), (9, 10)]), (3392, [(3, 4), (7, 8), (9, 10)]), (3584, [(1, 2), (7, 9), (8, 10)]), (3648, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 1158147213348766795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1158147213348766795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1158147213348766795 keys moves eq walked)
end BirchLeaf4x3
namespace BirchLeaf4x4
def keys : List Nat := [1446377589500478539, 1182037998306911781963, 2362629619024323085387, 3543221239741734388811, 4723812860459145692235, 5904404481176556995659, 7084996101893968299083, 9446179343328790905931, 10626770964046202209355, 11807362584763613512779, 14168545826198436119627, 15349137446915847423051, 16529729067633258726475, 18890912309068081333323, 21252095550502903940171, 23613278791937726547019, 25974462033372549153867, 28335645274807371760715, 30696828516242194367563, 33058011757677016974411, 35419194999111839581259, 47225111206285952615499, 48405702827003363918923, 49586294447720775222347, 51947477689155597829195, 53128069309873009132619, 54308660930590420436043, 94448776034982404752459, 96809959276417227359307, 99171142517852049966155, 101532325759286872573003, 151117173829418147316811, 152297765450135558620235, 155839540312287792530507, 157020131933005203833931, 160561906795157437744203, 161742498415874849047627, 165284273278027082957899, 166464864898744494261323, 170006639760896728171595, 174729006243766373385291, 179451372726636018598987, 184173739209505663812683, 198340838658114599453771, 199521430278832010757195, 203063205140984244667467, 245564503486811051590731, 250286869969680696804427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 56 (v := 1446377589500478539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 150 (v := 1182037998306911781963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 50 (v := 2362629619024323085387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 54 (v := 3543221239741734388811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 123 (v := 4723812860459145692235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 5 (v := 5904404481176556995659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 79 (v := 7084996101893968299083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 37 (v := 9446179343328790905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 141 (v := 10626770964046202209355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 74 (v := 11807362584763613512779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 100 (v := 14168545826198436119627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 138 (v := 15349137446915847423051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 19 (v := 16529729067633258726475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 41 (v := 18890912309068081333323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 117 (v := 21252095550502903940171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 159 (v := 23613278791937726547019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 182 (v := 25974462033372549153867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 102 (v := 28335645274807371760715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 151 (v := 30696828516242194367563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 129 (v := 33058011757677016974411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 100 (v := 35419194999111839581259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 18 (v := 47225111206285952615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 47 (v := 48405702827003363918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 5 (v := 49586294447720775222347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 175 (v := 51947477689155597829195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 117 (v := 53128069309873009132619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 182 (v := 54308660930590420436043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 100 (v := 94448776034982404752459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 187 (v := 96809959276417227359307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 86 (v := 99171142517852049966155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 27 (v := 101532325759286872573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 183 (v := 151117173829418147316811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 52 (v := 152297765450135558620235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 97 (v := 155839540312287792530507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 26 (v := 157020131933005203833931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 5 (v := 160561906795157437744203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 115 (v := 161742498415874849047627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 149 (v := 165284273278027082957899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 16 (v := 166464864898744494261323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 163 (v := 170006639760896728171595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 83 (v := 174729006243766373385291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 132 (v := 179451372726636018598987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 178 (v := 184173739209505663812683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 114 (v := 198340838658114599453771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 140 (v := 199521430278832010757195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 169 (v := 203063205140984244667467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 1 (v := 245564503486811051590731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 111 (v := 250286869969680696804427) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (56, [(11, 12)]), (72, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (9, 10), (11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (296, [(11, 12)]), (328, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (360, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(3, 4), (7, 8), (9, 10), (11, 12)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(1, 2), (7, 9), (8, 10)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (688, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1032, [(1, 2), (7, 9), (8, 10)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1064, [(11, 12)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1096, [(1, 2), (7, 9), (8, 10)]), (1120, [(1, 2), (7, 9), (8, 10)]), (1128, [(11, 12)]), (1288, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1320, [(11, 12)]), (1352, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1384, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2576, [(1, 2), (7, 9), (8, 10)]), (2624, [(1, 2), (7, 9), (8, 10)]), (2640, [(1, 2), (7, 9), (8, 10)]), (2768, [(0, 12), (1, 7), (2, 4), (3, 6), (4, 9), (5, 11), (6, 10), (8, 10), (9, 12), (10, 12)]), (3072, [(1, 2), (7, 9), (8, 10)]), (3136, [(1, 2), (7, 9), (8, 10)]), (3584, [(1, 2), (7, 9), (8, 10)]), (3648, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 1446377589500478539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1446377589500478539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1446377589500478539 keys moves eq walked)
end BirchLeaf4x4
namespace BirchLeaf4x5
def keys : List Nat := [2311068717955613771, 4724677551587600827467, 9447044034457246041163, 28336509965935826895947, 47225975897414407750731, 151118038520546602452043, 160562771486285892879435, 179452237417764473734219, 198341703349243054589003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 160 (v := 2311068717955613771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 28 (v := 4724677551587600827467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 124 (v := 9447044034457246041163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 176 (v := 28336509965935826895947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 79 (v := 47225975897414407750731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 92 (v := 151118038520546602452043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 88 (v := 160562771486285892879435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 11 (v := 179452237417764473734219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 171 (v := 198341703349243054589003) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(3, 4), (7, 8), (9, 10)]), (320, [(11, 12)]), (448, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (576, [(11, 12)]), (704, [(11, 12)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1088, [(11, 12)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1344, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1600, [(11, 12)]), (2304, [(3, 4), (7, 8), (9, 10)]), (2560, [(1, 2), (7, 9), (8, 10)]), (3072, [(3, 4), (7, 8), (9, 10)]), (3328, [(3, 4), (7, 8), (9, 10)]), (3584, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 2311068717955613771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2311068717955613771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2311068717955613771 keys moves eq walked)
end BirchLeaf4x5
