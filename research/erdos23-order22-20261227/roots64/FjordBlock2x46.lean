import Batch010
import Batch011
import Batch017
import Batch025
import Batch035
import Batch036
import Batch039
import Batch044
import Batch053
import Batch054
import Batch056
import Batch061
import Batch066
import Batch067
import Batch069
import Batch078
import Batch090
import Batch099
import Batch101
import Batch104
import Batch107
import Batch108
import Batch109
import Batch118
import Batch125
import Batch131
import Batch135
import Batch140
import Batch144
import Batch146
import Batch147
import Batch150
import Batch154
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
import Batch208
import Batch210
import Batch216
import Batch220
import Batch222
import Batch223
import Batch224
import Batch225
import Batch226
import Batch227
import Batch239
import Batch244
import Batch258
import Batch269
import Batch278
import Batch287
import Batch289
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x42
def keys : List Nat := [53612329223462093899, 1234203949940873397323, 2414795570658284700747, 4775978812093107307595, 5956570432810518611019, 7137162053527929914443, 9498345294962752521291, 10678936915680163824715, 11859528536397575128139, 14220711777832397734987, 15401303398549809038411, 16581895019267220341835, 28387811226441333376075, 29568402847158744679499, 30748994467876155982923, 33110177709310978589771, 34290769330028389893195, 35471360950745801196619, 37832544192180623803467, 40193727433615446410315, 42554910675050269017163, 44916093916485091624011, 47277277157919914230859, 49638460399354736837707, 51999643640789559444555, 54360826882224382051403, 66166743089398495085643, 68527926330833317692491, 70889109572268140299339, 75611476055137785513035, 76792067675855196816459, 80333842538007430726731, 81514434158724842030155, 85056209020877075940427, 86236800641594487243851, 89778575503746721154123, 90959167124464132457547, 103945674952355656795211, 105126266573073068098635, 108668041435225302008907, 113390407918094947222603, 118112774400964592436299, 122835140883834237649995, 127557507366703882863691, 141724606815312818504779, 151169339781052108932171, 153530523022486931539019, 188948271644009270641739, 191309454885444093248587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 184 (v := 53612329223462093899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 172 (v := 1234203949940873397323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 18 (v := 2414795570658284700747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 166 (v := 4775978812093107307595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 112 (v := 5956570432810518611019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 60 (v := 7137162053527929914443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 141 (v := 9498345294962752521291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 154 (v := 10678936915680163824715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 80 (v := 11859528536397575128139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 74 (v := 14220711777832397734987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 126 (v := 15401303398549809038411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 148 (v := 16581895019267220341835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 100 (v := 28387811226441333376075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 69 (v := 29568402847158744679499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 60 (v := 30748994467876155982923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 78 (v := 33110177709310978589771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 40 (v := 34290769330028389893195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 86 (v := 35471360950745801196619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 73 (v := 37832544192180623803467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 28 (v := 40193727433615446410315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 73 (v := 42554910675050269017163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 1 (v := 44916093916485091624011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 153 (v := 47277277157919914230859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 67 (v := 49638460399354736837707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 101 (v := 51999643640789559444555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 156 (v := 54360826882224382051403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 36 (v := 66166743089398495085643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 146 (v := 68527926330833317692491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 54 (v := 70889109572268140299339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 151 (v := 75611476055137785513035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 53 (v := 76792067675855196816459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 183 (v := 80333842538007430726731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 144 (v := 81514434158724842030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 54 (v := 85056209020877075940427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 105 (v := 86236800641594487243851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 66 (v := 89778575503746721154123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 120 (v := 90959167124464132457547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 24 (v := 103945674952355656795211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 142 (v := 105126266573073068098635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 108 (v := 108668041435225302008907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 10 (v := 113390407918094947222603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 42 (v := 118112774400964592436299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 188 (v := 122835140883834237649995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 68 (v := 127557507366703882863691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 98 (v := 141724606815312818504779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 20 (v := 151169339781052108932171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 112 (v := 153530523022486931539019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 63 (v := 188948271644009270641739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 45 (v := 191309454885444093248587) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 53612329223462093899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53612329223462093899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53612329223462093899 keys moves eq walked)
end FjordLeaf2x42
namespace FjordLeaf2x43
def keys : List Nat := [55341711480372364363, 37834273574437534073931, 113392137300351857493067, 151171069163309019202635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 1 (v := 55341711480372364363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 78 (v := 37834273574437534073931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 14 (v := 113392137300351857493067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 29 (v := 151171069163309019202635) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(1024, [(2, 3), (4, 5), (9, 10)])]
theorem walked : RowMask.check 55341711480372364363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55341711480372364363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55341711480372364363 keys moves eq walked)
end FjordLeaf2x43
namespace FjordLeaf2x44
def keys : List Nat := [57647554489586058315, 4780014037359231272011, 9502380520228876485707, 28391846451707457340491, 37836579417446747767883, 42558945900316392981579, 47281312383186038195275, 66170778314664619050059, 113394443143361071187019, 118116809626230716400715, 122839176109100361614411, 141728642040578942469195, 151173375006318232896587, 160618107972057523323979, 179507573903536104178763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 48 (v := 57647554489586058315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 185 (v := 4780014037359231272011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 158 (v := 9502380520228876485707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 115 (v := 28391846451707457340491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 106 (v := 37836579417446747767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 83 (v := 42558945900316392981579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 165 (v := 47281312383186038195275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 42 (v := 66170778314664619050059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 27 (v := 113394443143361071187019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 47 (v := 118116809626230716400715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 3 (v := 122839176109100361614411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 103 (v := 141728642040578942469195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 76 (v := 151173375006318232896587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 53 (v := 160618107972057523323979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 4 (v := 179507573903536104178763) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)])]
theorem walked : RowMask.check 57647554489586058315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57647554489586058315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57647554489586058315 keys moves eq walked)
end FjordLeaf2x44
namespace FjordLeaf2x45
def keys : List Nat := [59953397498799752267, 9504686363238090179659, 18949419328977380607051, 37838885260455961461835, 47283618226195251889227, 56728351191934542316619, 113396748986370284880971, 122841481952109575308363, 132286214917848865735755, 151175680849327446590539, 170065146780806027445323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 80 (v := 59953397498799752267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 185 (v := 9504686363238090179659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 35 (v := 18949419328977380607051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 126 (v := 37838885260455961461835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 182 (v := 47283618226195251889227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 140 (v := 56728351191934542316619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 36 (v := 113396748986370284880971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 10 (v := 122841481952109575308363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 44 (v := 132286214917848865735755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 105 (v := 151175680849327446590539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 103 (v := 170065146780806027445323) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1280, [(2, 3), (4, 5), (9, 10)]), (1408, [(11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 59953397498799752267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59953397498799752267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59953397498799752267 keys moves eq walked)
end FjordLeaf2x45
namespace FjordLeaf2x46
def keys : List Nat := [62259240508013446219, 4784625723377658659915, 9506992206247303873611, 14229358689116949087307, 18951725171986594301003, 23674091654856239514699, 28396458137725884728395, 37841191103465175155787, 42563557586334820369483, 47285924069204465583179, 52008290552074110796875, 56730657034943756010571, 61453023517813401224267, 66175390000683046437963, 113399054829379498574923, 118121421312249143788619, 122843787795118789002315, 127566154277988434216011, 132288520760858079429707, 137010887243727724643403, 141733253726597369857099, 151177986692336660284491, 170067452623815241139275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 96 (v := 62259240508013446219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 19 (v := 4784625723377658659915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 8 (v := 9506992206247303873611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 86 (v := 14229358689116949087307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 50 (v := 18951725171986594301003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 46 (v := 23674091654856239514699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 138 (v := 28396458137725884728395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 135 (v := 37841191103465175155787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 94 (v := 42563557586334820369483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 189 (v := 47285924069204465583179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 105 (v := 52008290552074110796875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 144 (v := 56730657034943756010571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 103 (v := 61453023517813401224267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 48 (v := 66175390000683046437963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 43 (v := 113399054829379498574923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 51 (v := 118121421312249143788619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 16 (v := 122843787795118789002315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 72 (v := 127566154277988434216011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 48 (v := 132288520760858079429707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 12 (v := 137010887243727724643403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 108 (v := 141733253726597369857099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 119 (v := 151177986692336660284491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 116 (v := 170067452623815241139275) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(2, 3), (4, 5), (9, 10)]), (1344, [(2, 3), (4, 5), (9, 10)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 62259240508013446219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 62259240508013446219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 62259240508013446219 keys moves eq walked)
end FjordLeaf2x46
