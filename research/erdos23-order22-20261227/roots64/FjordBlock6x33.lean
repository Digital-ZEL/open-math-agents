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
import Batch180
import Batch188
import Batch193
import Batch206
import Batch209
import Batch213
import Batch214
import Batch219
import Batch221
import Batch222
import Batch223
import Batch226
import Batch228
import Batch234
import Batch243
import Batch248
import Batch251
import Batch285
import Batch288
import Batch291
import Batch292
import Batch306
import Batch311
import Batch312
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x30
def keys : List Nat := [13836818789502583883, 9458569784528793011275, 28348035716007373866059, 37792768681746664293451, 47237501647485954720843, 75571700544703826003019, 85016433510443116430411, 113350632407660987712587, 122795365373400278139979, 151129564270618149422155, 188908496133575311131723, 226687427996532472841291, 264466359859489634550859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 146 (v := 13836818789502583883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 81 (v := 9458569784528793011275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 167 (v := 28348035716007373866059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 84 (v := 37792768681746664293451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 69 (v := 47237501647485954720843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 112 (v := 75571700544703826003019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 52 (v := 85016433510443116430411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 168 (v := 113350632407660987712587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 177 (v := 122795365373400278139979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 41 (v := 151129564270618149422155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 50 (v := 188908496133575311131723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 11 (v := 226687427996532472841291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 126 (v := 264466359859489634550859) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)]), (1408, [(11, 12)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 13836818789502583883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13836818789502583883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13836818789502583883 keys moves eq walked)
end FjordLeaf6x30
namespace FjordLeaf6x31
def keys : List Nat := [14413279541806007371, 1195004900259217310795, 2375596520976628614219, 4736779762411451221067, 7097963003846273827915, 9459146245281096434763, 10639737865998507738187, 11820329486715919041611, 14181512728150741648459, 16542695969585564255307, 28348612176759677289547, 29529203797477088592971, 30709795418194499896395, 33070978659629322503243, 35432161901064145110091, 37793345142498967716939, 40154528383933790323787, 42515711625368612930635, 44876894866803435537483, 47238078108238258144331, 49599261349673080751179, 51960444591107903358027, 54321627832542725964875, 66127544039716838999115, 68488727281151661605963, 70849910522586484212811, 73211093764021306819659, 75572277005456129426507, 80294643488325774640203, 85017009971195419853899, 89739376454065065067595, 103906475902674000708683, 108628842385543645922379, 113351208868413291136075, 118073575351282936349771, 122795941834152581563467, 127518308317022226777163, 141685407765631162418251, 146407774248500807631947, 151130140731370452845643, 153491323972805275452491, 155852507214240098059339, 158213690455674920666187, 188909072594327614555211, 191270255835762437162059, 193631439077197259768907, 195992622318632082375755, 226688004457284776264779, 231410370940154421478475, 264466936320241937974347, 269189302803111583188043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 0 (v := 14413279541806007371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 20 (v := 1195004900259217310795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 62 (v := 2375596520976628614219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 154 (v := 4736779762411451221067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 119 (v := 7097963003846273827915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 106 (v := 9459146245281096434763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 172 (v := 10639737865998507738187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 118 (v := 11820329486715919041611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 179 (v := 14181512728150741648459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 3 (v := 16542695969585564255307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 183 (v := 28348612176759677289547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 141 (v := 29529203797477088592971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 22 (v := 30709795418194499896395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 85 (v := 33070978659629322503243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 187 (v := 35432161901064145110091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 128 (v := 37793345142498967716939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 79 (v := 40154528383933790323787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 40 (v := 42515711625368612930635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 11 (v := 44876894866803435537483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 94 (v := 47238078108238258144331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 36 (v := 49599261349673080751179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 135 (v := 51960444591107903358027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 69 (v := 54321627832542725964875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 179 (v := 66127544039716838999115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 40 (v := 68488727281151661605963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 123 (v := 70849910522586484212811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 166 (v := 73211093764021306819659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 149 (v := 75572277005456129426507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 103 (v := 80294643488325774640203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 65 (v := 85017009971195419853899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 102 (v := 89739376454065065067595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 137 (v := 103906475902674000708683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 176 (v := 108628842385543645922379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 3 (v := 113351208868413291136075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 44 (v := 118073575351282936349771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 189 (v := 122795941834152581563467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 184 (v := 127518308317022226777163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 178 (v := 141685407765631162418251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 49 (v := 146407774248500807631947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 86 (v := 151130140731370452845643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 69 (v := 153491323972805275452491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 25 (v := 155852507214240098059339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 180 (v := 158213690455674920666187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 92 (v := 188909072594327614555211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 154 (v := 191270255835762437162059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 69 (v := 193631439077197259768907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 146 (v := 195992622318632082375755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 44 (v := 226688004457284776264779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 184 (v := 231410370940154421478475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 147 (v := 264466936320241937974347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 8 (v := 269189302803111583188043) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 14413279541806007371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14413279541806007371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14413279541806007371 keys moves eq walked)
end FjordLeaf6x31
namespace FjordLeaf6x32
def keys : List Nat := [14989740294109430859, 2376172981728932037707, 4737356223163754644555, 9459722706033399858251, 11820905947468222465099, 14182089188903045071947, 28349188637511980713035, 30710371878946803319883, 33071555120381625926731, 37793921603251271140427, 40155104844686093747275, 42516288086120916354123, 47238654568990561567819, 49599837810425384174667, 51961021051860206781515, 66128120500469142422603, 70850486983338787636299, 75572853466208432849995, 80295219949078078063691, 85017586431947723277387, 89739952914817368491083, 103907052363426304132171, 108629418846295949345867, 113351785329165594559563, 118074151812035239773259, 122796518294904884986955, 127518884777774530200651, 141685984226383465841739, 146408350709253111055435, 151130717192122756269131, 155853083674992401482827, 188909649055079917978699, 193632015537949563192395, 226688580918037079688267, 231410947400906724901963, 264467512780994241397835, 269189879263863886611531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 18 (v := 14989740294109430859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 80 (v := 2376172981728932037707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 169 (v := 4737356223163754644555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 119 (v := 9459722706033399858251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 131 (v := 11820905947468222465099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 186 (v := 14182089188903045071947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 1 (v := 28349188637511980713035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 32 (v := 30710371878946803319883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 89 (v := 33071555120381625926731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 144 (v := 37793921603251271140427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 91 (v := 40155104844686093747275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 52 (v := 42516288086120916354123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 107 (v := 47238654568990561567819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 46 (v := 49599837810425384174667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 139 (v := 51961021051860206781515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 185 (v := 66128120500469142422603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 126 (v := 70850486983338787636299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 164 (v := 75572853466208432849995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 116 (v := 80295219949078078063691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 74 (v := 85017586431947723277387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 105 (v := 89739952914817368491083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 144 (v := 103907052363426304132171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 179 (v := 108629418846295949345867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 15 (v := 113351785329165594559563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 54 (v := 118074151812035239773259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 6 (v := 122796518294904884986955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 186 (v := 127518884777774530200651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 181 (v := 141685984226383465841739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 51 (v := 146408350709253111055435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 104 (v := 151130717192122756269131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 40 (v := 155853083674992401482827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 107 (v := 188909649055079917978699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 80 (v := 193632015537949563192395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 59 (v := 226688580918037079688267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 4 (v := 231410947400906724901963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 155 (v := 264467512780994241397835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 13 (v := 269189879263863886611531) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 14989740294109430859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14989740294109430859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14989740294109430859 keys moves eq walked)
end FjordLeaf6x32
namespace FjordLeaf6x33
def keys : List Nat := [15566201046412854347, 1196157821763824157771, 2376749442481235461195, 3557341063198646764619, 4737932683916058068043, 5918524304633469371467, 7099115925350880674891, 9460299166785703281739, 10640890787503114585163, 11821482408220525888587, 13002074028937937192011, 14182665649655348495435, 15363257270372759798859, 16543848891090171102283, 28349765098264284136523, 29530356718981695439947, 30710948339699106743371, 31891539960416518046795, 33072131581133929350219, 34252723201851340653643, 35433314822568751957067, 37794498064003574563915, 40155681305438397170763, 42516864546873219777611, 44878047788308042384459, 47239231029742864991307, 49600414271177687598155, 51961597512612510205003, 54322780754047332811851, 66128696961221445846091, 68489880202656268452939, 70851063444091091059787, 73212246685525913666635, 75573429926960736273483, 80295796409830381487179, 85018162892700026700875, 89740529375569671914571, 103907628824178607555659, 108629995307048252769355, 113352361789917897983051, 118074728272787543196747, 122797094755657188410443, 127519461238526833624139, 141686560687135769265227, 146408927170005414478923, 151131293652875059692619, 155853660135744704906315, 188910225515832221402187, 193632591998701866615883, 226689157378789383111755, 231411523861659028325451, 264468089241746544821323, 269190455724616190035019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 45 (v := 15566201046412854347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 39 (v := 1196157821763824157771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 105 (v := 2376749442481235461195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 143 (v := 3557341063198646764619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 2 (v := 4737932683916058068043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 120 (v := 5918524304633469371467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 131 (v := 7099115925350880674891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 136 (v := 9460299166785703281739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 186 (v := 10640890787503114585163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 145 (v := 11821482408220525888587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 81 (v := 13002074028937937192011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 3 (v := 14182665649655348495435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 51 (v := 15363257270372759798859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 6 (v := 16543848891090171102283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 14 (v := 28349765098264284136523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 151 (v := 29530356718981695439947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 42 (v := 30710948339699106743371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 172 (v := 31891539960416518046795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 95 (v := 33072131581133929350219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 175 (v := 34252723201851340653643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 190 (v := 35433314822568751957067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 170 (v := 37794498064003574563915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 108 (v := 40155681305438397170763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 74 (v := 42516864546873219777611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 17 (v := 44878047788308042384459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 124 (v := 47239231029742864991307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 56 (v := 49600414271177687598155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 146 (v := 51961597512612510205003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 72 (v := 54322780754047332811851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 0 (v := 66128696961221445846091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 44 (v := 68489880202656268452939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 130 (v := 70851063444091091059787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 169 (v := 73212246685525913666635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 184 (v := 75573429926960736273483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 134 (v := 80295796409830381487179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 82 (v := 85018162892700026700875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 108 (v := 89740529375569671914571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 151 (v := 103907628824178607555659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 181 (v := 108629995307048252769355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 30 (v := 113352361789917897983051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 65 (v := 118074728272787543196747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 15 (v := 122797094755657188410443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 190 (v := 127519461238526833624139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 185 (v := 141686560687135769265227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 55 (v := 146408927170005414478923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 130 (v := 151131293652875059692619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 64 (v := 155853660135744704906315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 129 (v := 188910225515832221402187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 98 (v := 193632591998701866615883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 76 (v := 226689157378789383111755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 19 (v := 231411523861659028325451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 166 (v := 264468089241746544821323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 21 (v := 269190455724616190035019) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 15566201046412854347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15566201046412854347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15566201046412854347 keys moves eq walked)
end FjordLeaf6x33
