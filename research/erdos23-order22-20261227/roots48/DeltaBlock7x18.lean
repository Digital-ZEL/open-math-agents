import Batch005
import Batch006
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch042
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch065
import Batch067
import Batch069
import Batch096
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch108
import Batch109
import Batch114
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch145
import Batch147
import Batch156
import Batch157
import Batch159
import Batch160
import Batch161
import Batch166
import Batch173
import Batch188
import Batch191
import Batch206
import Batch208
import Batch234
import Batch243
import Batch248
import Batch251
import Batch285
import Batch288
import Batch291
import Batch292
import Batch306
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x15
def keys : List Nat := [13856733144104862795, 9458589698883395290187, 28348055630361976144971, 37792788596101266572363, 47237521561840556999755, 75571720459058428281931, 85016453424797718709323, 151129584184972751701067, 188908516047929913410635, 226687447910887075120203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 166 (v := 13856733144104862795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 90 (v := 9458589698883395290187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 171 (v := 28348055630361976144971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 103 (v := 37792788596101266572363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 78 (v := 47237521561840556999755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 127 (v := 75571720459058428281931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 57 (v := 85016453424797718709323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 61 (v := 151129584184972751701067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 69 (v := 188908516047929913410635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 25 (v := 226687447910887075120203) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 13856733144104862795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13856733144104862795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13856733144104862795 keys moves eq walked)
end DeltaLeaf7x15
namespace DeltaLeaf7x16
def keys : List Nat := [14433193896408286283, 1195024814613819589707, 2375616435331230893131, 7097982918200876106827, 9459166159635698713675, 10639757780353110017099, 11820349401070521320523, 16542715883940166534219, 28348632091114279568459, 29529223711831690871883, 30709815332549102175307, 35432181815418747389003, 37793365056853569995851, 40154548298288392602699, 44876914781158037816395, 47238098022592860423243, 49599281264027683030091, 54321647746897328243787, 66127563954071441278027, 68488747195506263884875, 73211113678375909098571, 75572296919810731705419, 76752888540528143008843, 85017029885550022132811, 86197621506267433436235, 103906495817028602987595, 151130160645725055124555, 153491343887159877731403, 158213710370029522945099, 188909092508682216834123, 191270275750117039440971, 195992642232986684654667, 226688024371639378543691]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 9 (v := 14433193896408286283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 28 (v := 1195024814613819589707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 71 (v := 2375616435331230893131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 124 (v := 7097982918200876106827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 112 (v := 9459166159635698713675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 178 (v := 10639757780353110017099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 124 (v := 11820349401070521320523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 5 (v := 16542715883940166534219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 186 (v := 28348632091114279568459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 144 (v := 29529223711831690871883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 25 (v := 30709815332549102175307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 189 (v := 35432181815418747389003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 136 (v := 37793365056853569995851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 84 (v := 40154548298288392602699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 13 (v := 44876914781158037816395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 100 (v := 47238098022592860423243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 40 (v := 49599281264027683030091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 71 (v := 54321647746897328243787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 182 (v := 66127563954071441278027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 42 (v := 68488747195506263884875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 168 (v := 73211113678375909098571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 157 (v := 75572296919810731705419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 53 (v := 76752888540528143008843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 70 (v := 85017029885550022132811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 24 (v := 86197621506267433436235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 140 (v := 103906495817028602987595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 95 (v := 151130160645725055124555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 78 (v := 153491343887159877731403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 185 (v := 158213710370029522945099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 99 (v := 188909092508682216834123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 158 (v := 191270275750117039440971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 148 (v := 195992642232986684654667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 52 (v := 226688024371639378543691) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(5, 6)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(5, 6)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(5, 6)]), (464, [(11, 12)]), (496, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1424, [(11, 12)]), (2112, [(5, 6)]), (2624, [(5, 6)])]
theorem walked : RowMask.check 14433193896408286283 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14433193896408286283) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14433193896408286283 keys moves eq walked)
end DeltaLeaf7x16
namespace DeltaLeaf7x17
def keys : List Nat := [15009654648711709771, 2376192896083534316619, 4737376137518356923467, 9459742620388002137163, 11820925861822824744011, 14182109103257647350859, 28349208551866582991947, 30710391793301405598795, 33071575034736228205643, 37793941517605873419339, 40155124759040696026187, 42516308000475518633035, 47238674483345163846731, 49599857724779986453579, 51961040966214809060427, 66128140414823744701515, 75572873380563035128907, 85017606346302325556299, 103907072277780906411083, 151130737106477358548043, 155853103589347003761739, 188909668969434520257611, 193632035452304165471307, 226688600832391681967179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 31 (v := 15009654648711709771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 93 (v := 2376192896083534316619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 182 (v := 4737376137518356923467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 125 (v := 9459742620388002137163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 136 (v := 11820925861822824744011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 190 (v := 14182109103257647350859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 4 (v := 28349208551866582991947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 35 (v := 30710391793301405598795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 92 (v := 33071575034736228205643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 156 (v := 37793941517605873419339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 99 (v := 40155124759040696026187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 63 (v := 42516308000475518633035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 113 (v := 47238674483345163846731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 50 (v := 49599857724779986453579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 143 (v := 51961040966214809060427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 188 (v := 66128140414823744701515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 173 (v := 75572873380563035128907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 77 (v := 85017606346302325556299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 147 (v := 103907072277780906411083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 116 (v := 151130737106477358548043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 52 (v := 155853103589347003761739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 118 (v := 188909668969434520257611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 90 (v := 193632035452304165471307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 65 (v := 226688600832391681967179) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)])]
theorem walked : RowMask.check 15009654648711709771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15009654648711709771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15009654648711709771 keys moves eq walked)
end DeltaLeaf7x17
namespace DeltaLeaf7x18
def keys : List Nat := [15586115401015133259, 1196177736118426436683, 2376769356835837740107, 3557360977553249043531, 4737952598270660346955, 5918544218988071650379, 7099135839705482953803, 9460319081140305560651, 10640910701857716864075, 11821502322575128167499, 13002093943292539470923, 14182685564009950774347, 15363277184727362077771, 16543868805444773381195, 28349785012618886415435, 29530376633336297718859, 30710968254053709022283, 31891559874771120325707, 33072151495488531629131, 34252743116205942932555, 35433334736923354235979, 37794517978358176842827, 40155701219792999449675, 42516884461227822056523, 44878067702662644663371, 47239250944097467270219, 49600434185532289877067, 51961617426967112483915, 54322800668401935090763, 66128716875576048125003, 68489900117010870731851, 70851083358445693338699, 75573449841315338552395, 76754041462032749855819, 85018182807054628979787, 86198774427772040283211, 103907648738533209834571, 105088240359250621137995, 151131313567229661971531, 155853680050099307185227, 188910245430186823681099, 193632611913056468894795, 226689177293143985390667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 52 (v := 15586115401015133259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 45 (v := 1196177736118426436683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 108 (v := 2376769356835837740107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 148 (v := 3557360977553249043531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 9 (v := 4737952598270660346955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 126 (v := 5918544218988071650379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 134 (v := 7099135839705482953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 141 (v := 9460319081140305560651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 191 (v := 10640910701857716864075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 147 (v := 11821502322575128167499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 85 (v := 13002093943292539470923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 8 (v := 14182685564009950774347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 56 (v := 15363277184727362077771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 8 (v := 16543868805444773381195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 17 (v := 28349785012618886415435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 154 (v := 29530376633336297718859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 44 (v := 30710968254053709022283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 175 (v := 31891559874771120325707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 98 (v := 33072151495488531629131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 178 (v := 34252743116205942932555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 0 (v := 35433334736923354235979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 174 (v := 37794517978358176842827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 110 (v := 40155701219792999449675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 78 (v := 42516884461227822056523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 19 (v := 44878067702662644663371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 128 (v := 47239250944097467270219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 58 (v := 49600434185532289877067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 149 (v := 51961617426967112483915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 74 (v := 54322800668401935090763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 3 (v := 66128716875576048125003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 46 (v := 68489900117010870731851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 133 (v := 70851083358445693338699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 189 (v := 75573449841315338552395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 63 (v := 76754041462032749855819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 86 (v := 85018182807054628979787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 32 (v := 86198774427772040283211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 154 (v := 103907648738533209834571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 103 (v := 105088240359250621137995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 136 (v := 151131313567229661971531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 70 (v := 155853680050099307185227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 133 (v := 188910245430186823681099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 102 (v := 193632611913056468894795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 81 (v := 226689177293143985390667) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)])]
theorem walked : RowMask.check 15586115401015133259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15586115401015133259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15586115401015133259 keys moves eq walked)
end DeltaLeaf7x18
