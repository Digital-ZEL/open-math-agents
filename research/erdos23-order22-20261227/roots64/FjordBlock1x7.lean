import Batch001
import Batch002
import Batch012
import Batch014
import Batch026
import Batch030
import Batch036
import Batch037
import Batch045
import Batch047
import Batch054
import Batch061
import Batch063
import Batch066
import Batch070
import Batch094
import Batch095
import Batch100
import Batch104
import Batch105
import Batch107
import Batch109
import Batch111
import Batch119
import Batch127
import Batch136
import Batch145
import Batch156
import Batch160
import Batch172
import Batch183
import Batch190
import Batch194
import Batch208
import Batch210
import Batch211
import Batch216
import Batch218
import Batch221
import Batch223
import Batch226
import Batch227
import Batch230
import Batch240
import Batch245
import Batch254
import Batch258
import Batch260
import Batch276
import Batch278
import Batch279
import Batch282
import Batch293
import Batch294
import Batch300
import Batch308
import Batch315
import Batch321
import Batch322
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x6
def keys : List Nat := [2307181530969048139, 4724673664400614261835, 9447040147270259475531, 28336506078748840330315, 37781239044488130757707, 47225972010227421185099, 66115437941706002039883, 113339102770402454176843, 122783835736141744604235, 141673301667620325459019, 151118034633359615886411, 160562767599098906313803, 179452233530577487168587, 188896966496316777595979, 198341699462056068023371, 217231165393534648878155, 264454830222231101015115, 273899563187970391442507, 292789029119448972297291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 149 (v := 2307181530969048139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 18 (v := 4724673664400614261835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 115 (v := 9447040147270259475531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 170 (v := 28336506078748840330315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 9 (v := 37781239044488130757707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 74 (v := 47225972010227421185099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 29 (v := 66115437941706002039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 114 (v := 113339102770402454176843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 9 (v := 122783835736141744604235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 100 (v := 141673301667620325459019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 81 (v := 151118034633359615886411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 80 (v := 160562767599098906313803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 5 (v := 179452233530577487168587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 6 (v := 188896966496316777595979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 166 (v := 198341699462056068023371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 86 (v := 217231165393534648878155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 128 (v := 264454830222231101015115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 98 (v := 273899563187970391442507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 5 (v := 292789029119448972297291) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(11, 12)]), (1152, [(4, 5), (9, 10)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1408, [(4, 5), (9, 10)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3072, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3328, [(7, 8)]), (3456, [(4, 5), (9, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2307181530969048139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2307181530969048139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2307181530969048139 keys moves eq walked)
end FjordLeaf1x6
namespace FjordLeaf1x7
def keys : List Nat := [2595411907120759883, 592891222265826411595, 1183187032624532063307, 3544370274059354670155, 4724961894776765973579, 5315257705135471625291, 5905553515494177277003, 8266736756928999883851, 9447328377646411187275, 10627919998363822490699, 12989103239798645097547, 14169694860516056400971, 15350286481233467704395, 17711469722668290311243, 28336794309124992042059, 29517385929842403345483, 31878569171277225952331, 33059160791994637255755, 34239752412712048559179, 36600935654146871166027, 37781527274864282469451, 38371823085222988121163, 42503893757733927683147, 47226260240603572896843, 51948626723473218110539, 66115726172082153751627, 70838092654951798965323, 76741050758538855482443, 81463417241408500696139, 86185783724278145909835, 90908150207147791123531, 105075249655756726764619, 109797616138626371978315, 113339391000778605888587, 113929686811137311540299, 118061757483648251102283, 122784123966517896315979, 127506490449387541529675, 141673589897996477170763, 146395956380866122384459, 151118322863735767598155, 152298914484453178901579, 154660097725888001508427, 160563055829475058025547, 161743647450192469328971, 164104830691627291935819, 179452521760953638880331, 180633113381671050183755, 182994296623105872790603, 188897254726692929307723, 198341987692432219735115, 217231453623910800589899, 227856778210367502320715, 237301511176106792748107, 256190977107585373602891, 264455118452607252726859, 273899851418346543154251, 292789317349825124009035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 6 (v := 2595411907120759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 33 (v := 592891222265826411595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 41 (v := 1183187032624532063307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 128 (v := 3544370274059354670155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 60 (v := 4724961894776765973579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 77 (v := 5315257705135471625291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 75 (v := 5905553515494177277003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 40 (v := 8266736756928999883851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 160 (v := 9447328377646411187275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 183 (v := 10627919998363822490699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 169 (v := 12989103239798645097547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 159 (v := 14169694860516056400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 170 (v := 15350286481233467704395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 19 (v := 17711469722668290311243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 10 (v := 28336794309124992042059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 46 (v := 29517385929842403345483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 120 (v := 31878569171277225952331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 170 (v := 33059160791994637255755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 138 (v := 34239752412712048559179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 121 (v := 36600935654146871166027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 49 (v := 37781527274864282469451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 3 (v := 38371823085222988121163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 15 (v := 42503893757733927683147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 100 (v := 47226260240603572896843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 15 (v := 51948626723473218110539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 41 (v := 66115726172082153751627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 45 (v := 70838092654951798965323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 7 (v := 76741050758538855482443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 123 (v := 81463417241408500696139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 149 (v := 86185783724278145909835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 90 (v := 90908150207147791123531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 67 (v := 105075249655756726764619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 126 (v := 109797616138626371978315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 142 (v := 113339391000778605888587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 72 (v := 113929686811137311540299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 8 (v := 118061757483648251102283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 19 (v := 122784123966517896315979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 127 (v := 127506490449387541529675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 108 (v := 141673589897996477170763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 187 (v := 146395956380866122384459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 130 (v := 151118322863735767598155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 81 (v := 152298914484453178901579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 2 (v := 154660097725888001508427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 124 (v := 160563055829475058025547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 129 (v := 161743647450192469328971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 190 (v := 164104830691627291935819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 37 (v := 179452521760953638880331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 49 (v := 180633113381671050183755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 76 (v := 182994296623105872790603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 46 (v := 188897254726692929307723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 0 (v := 198341987692432219735115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 98 (v := 217231453623910800589899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 146 (v := 227856778210367502320715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 98 (v := 237301511176106792748107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 88 (v := 256190977107585373602891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 156 (v := 264455118452607252726859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 108 (v := 273899851418346543154251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 13 (v := 292789317349825124009035) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5), (9, 10)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (584, [(11, 12)]), (608, [(4, 5), (9, 10)]), (616, [(11, 12)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1096, [(11, 12)]), (1112, [(11, 12)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2080, [(4, 5), (9, 10)]), (2208, [(4, 5), (9, 10)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2464, [(4, 5), (9, 10)]), (2592, [(4, 5), (9, 10)]), (2720, [(4, 5), (9, 10)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2976, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3456, [(4, 5), (9, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2595411907120759883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2595411907120759883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2595411907120759883 keys moves eq walked)
end FjordLeaf1x7
