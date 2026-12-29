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
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch108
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
import Batch167
import Batch180
import Batch188
import Batch193
import Batch206
import Batch209
import Batch214
import Batch219
import Batch222
import Batch223
import Batch224
import Batch226
import Batch228
import Batch234
import Batch248
import Batch285
import Batch291
import Batch306
import Batch312
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x25
def keys : List Nat := [14989951400341963851, 2376173192835164570699, 4737356434269987177547, 9459722917139632391243, 11820906158574454998091, 14182089400009277604939, 28349188848618213246027, 30710372090053035852875, 33071555331487858459723, 37793921814357503673419, 40155105055792326280267, 42516288297227148887115, 47238654780096794100811, 49599838021531616707659, 51961021262966439314507, 66128120711575374955595, 70850487194445020169291, 75572853677314665382987, 80295220160184310596683, 85017586643053955810379, 89739953125923601024075, 103907052574532536665163, 108629419057402181878859, 113351785540271827092555, 118074152023141472306251, 122796518506011117519947, 127518884988880762733643, 141685984437489698374731, 146408350920359343588427, 151130717403228988802123, 155853083886098634015819, 188909649266186150511691, 193632015749055795725387, 226688581129143312221259, 231410947612012957434955, 264467512992100473930827, 269189879474970119144523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 19 (v := 14989951400341963851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 81 (v := 2376173192835164570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 170 (v := 4737356434269987177547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 120 (v := 9459722917139632391243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 132 (v := 11820906158574454998091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 187 (v := 14182089400009277604939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 2 (v := 28349188848618213246027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 33 (v := 30710372090053035852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 90 (v := 33071555331487858459723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 145 (v := 37793921814357503673419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 92 (v := 40155105055792326280267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 53 (v := 42516288297227148887115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 108 (v := 47238654780096794100811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 47 (v := 49599838021531616707659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 140 (v := 51961021262966439314507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 186 (v := 66128120711575374955595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 127 (v := 70850487194445020169291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 165 (v := 75572853677314665382987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 117 (v := 80295220160184310596683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 75 (v := 85017586643053955810379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 106 (v := 89739953125923601024075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 145 (v := 103907052574532536665163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 180 (v := 108629419057402181878859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 16 (v := 113351785540271827092555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 55 (v := 118074152023141472306251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 7 (v := 122796518506011117519947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 187 (v := 127518884988880762733643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 182 (v := 141685984437489698374731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 52 (v := 146408350920359343588427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 105 (v := 151130717403228988802123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 41 (v := 155853083886098634015819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 108 (v := 188909649266186150511691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 81 (v := 193632015749055795725387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 60 (v := 226688581129143312221259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 5 (v := 231410947612012957434955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 156 (v := 264467512992100473930827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 14 (v := 269189879474970119144523) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 14989951400341963851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14989951400341963851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14989951400341963851 keys moves eq walked)
end FjordLeaf3x25
namespace FjordLeaf3x26
def keys : List Nat := [15566412152645387339, 1196158032870056690763, 2376749653587467994187, 3557341274304879297611, 4737932895022290601035, 5918524515739701904459, 7099116136457113207883, 9460299377891935814731, 10640890998609347118155, 11821482619326758421579, 13002074240044169725003, 14182665860761581028427, 15363257481478992331851, 16543849102196403635275, 28349765309370516669515, 29530356930087927972939, 30710948550805339276363, 31891540171522750579787, 33072131792240161883211, 34252723412957573186635, 35433315033674984490059, 37794498275109807096907, 40155681516544629703755, 42516864757979452310603, 44878047999414274917451, 47239231240849097524299, 49600414482283920131147, 51961597723718742737995, 54322780965153565344843, 66128697172327678379083, 68489880413762500985931, 70851063655197323592779, 73212246896632146199627, 75573430138066968806475, 80295796620936614020171, 85018163103806259233867, 89740529586675904447563, 103907629035284840088651, 108629995518154485302347, 113352362001024130516043, 118074728483893775729739, 122797094966763420943435, 127519461449633066157131, 141686560898242001798219, 146408927381111647011915, 151131293863981292225611, 155853660346850937439307, 188910225726938453935179, 193632592209808099148875, 226689157589895615644747, 231411524072765260858443, 264468089452852777354315, 269190455935722422568011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 46 (v := 15566412152645387339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 40 (v := 1196158032870056690763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 106 (v := 2376749653587467994187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 144 (v := 3557341274304879297611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 3 (v := 4737932895022290601035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 121 (v := 5918524515739701904459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 132 (v := 7099116136457113207883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 137 (v := 9460299377891935814731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 187 (v := 10640890998609347118155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 146 (v := 11821482619326758421579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 82 (v := 13002074240044169725003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 4 (v := 14182665860761581028427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 52 (v := 15363257481478992331851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 7 (v := 16543849102196403635275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 15 (v := 28349765309370516669515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 152 (v := 29530356930087927972939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 43 (v := 30710948550805339276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 173 (v := 31891540171522750579787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 96 (v := 33072131792240161883211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 176 (v := 34252723412957573186635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 191 (v := 35433315033674984490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 171 (v := 37794498275109807096907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 109 (v := 40155681516544629703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 75 (v := 42516864757979452310603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 18 (v := 44878047999414274917451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 125 (v := 47239231240849097524299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 57 (v := 49600414482283920131147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 147 (v := 51961597723718742737995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 73 (v := 54322780965153565344843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 1 (v := 66128697172327678379083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 45 (v := 68489880413762500985931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 131 (v := 70851063655197323592779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 170 (v := 73212246896632146199627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 185 (v := 75573430138066968806475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 135 (v := 80295796620936614020171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 83 (v := 85018163103806259233867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 109 (v := 89740529586675904447563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 152 (v := 103907629035284840088651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 182 (v := 108629995518154485302347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 31 (v := 113352362001024130516043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 66 (v := 118074728483893775729739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 16 (v := 122797094966763420943435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 191 (v := 127519461449633066157131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 186 (v := 141686560898242001798219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 56 (v := 146408927381111647011915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 131 (v := 151131293863981292225611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 65 (v := 155853660346850937439307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 130 (v := 188910225726938453935179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 99 (v := 193632592209808099148875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 77 (v := 226689157589895615644747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 20 (v := 231411524072765260858443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 167 (v := 264468089452852777354315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 22 (v := 269190455935722422568011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 15566412152645387339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15566412152645387339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15566412152645387339 keys moves eq walked)
end FjordLeaf3x26
namespace FjordLeaf3x27
def keys : List Nat := [16142872904948810827, 4738509355774594024523, 9460875838644239238219, 14183242321513884451915, 28350341770122820093003, 33072708252992465306699, 37795074735862110520395, 42517441218731755734091, 47239807701601400947787, 51962174184471046161483, 66129273633079981802571, 75574006598819272229963, 80296373081688917443659, 85018739564558562657355, 89741106047428207871051, 103908205496037143512139, 113352938461776433939531, 118075304944646079153227, 122797671427515724366923, 127520037910385369580619, 141687137358994305221707, 151131870324733595649099, 188910802187690757358667, 226689734050647919068235, 264468665913605080777803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 62 (v := 16142872904948810827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 14 (v := 4738509355774594024523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 148 (v := 9460875838644239238219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 13 (v := 14183242321513884451915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 22 (v := 28350341770122820093003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 102 (v := 33072708252992465306699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 183 (v := 37795074735862110520395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 83 (v := 42517441218731755734091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 135 (v := 47239807701601400947787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 154 (v := 51962174184471046161483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 8 (v := 66129273633079981802571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 4 (v := 75574006598819272229963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 141 (v := 80296373081688917443659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 90 (v := 85018739564558562657355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 113 (v := 89741106047428207871051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 156 (v := 103908205496037143512139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 40 (v := 113352938461776433939531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 72 (v := 118075304944646079153227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 22 (v := 122797671427515724366923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 3 (v := 127520037910385369580619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 190 (v := 141687137358994305221707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 146 (v := 151131870324733595649099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 142 (v := 188910802187690757358667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 88 (v := 226689734050647919068235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 174 (v := 264468665913605080777803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1472, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 16142872904948810827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16142872904948810827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16142872904948810827 keys moves eq walked)
end FjordLeaf3x27
