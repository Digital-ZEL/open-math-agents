import Batch003
import Batch015
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch049
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch088
import Batch090
import Batch091
import Batch092
import Batch095
import Batch096
import Batch100
import Batch102
import Batch106
import Batch107
import Batch112
import Batch122
import Batch128
import Batch133
import Batch137
import Batch142
import Batch145
import Batch148
import Batch152
import Batch153
import Batch156
import Batch159
import Batch160
import Batch165
import Batch172
import Batch179
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch196
import Batch200
import Batch203
import Batch204
import Batch206
import Batch208
import Batch209
import Batch210
import Batch212
import Batch218
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch232
import Batch242
import Batch247
import Batch266
import Batch271
import Batch273
import Batch283
import Batch288
import Batch290
import Batch298
import Batch299
import Batch304
import Batch318
import Batch323
import Batch325
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x17
def keys : List Nat := [6342547534581367883, 1186934168251992671307, 3548117409686815278155, 4728709030404226581579, 5909300651121637885003, 9451075513273871795275, 10631667133991283098699, 12992850375426105705547, 14173441996143517008971, 15354033616860928312395, 18895808479013162222667, 20076400099730573526091, 22437583341165396132939, 23618174961882807436363, 24798766582600218739787, 28340541444752452650059, 29521133065469863953483, 33062907927622097863755, 34243499548339509167179, 37785274410491743077451, 42507640893361388291147, 47230007376231033504843, 51952373859100678718539, 56674740341970323932235, 61397106824839969145931, 66119473307709614359627, 70841839790579259573323, 76744797894166316090443, 81467164377035961304139, 86189530859905606517835, 90911897342775251731531, 95634263825644896945227, 100356630308514542158923, 105078996791384187372619, 109801363274253832586315, 113343138136406066496587, 118065504619275711710283, 122787871102145356923979, 127510237585015002137675, 132232604067884647351371, 136954970550754292565067, 141677337033623937778763, 146399703516493582992459, 151122069999363228206155, 155844436482232873419851, 170011535930841809060939, 174733902413711454274635, 188901001862320389915723, 193623368345190035129419, 207790467793798970770507, 212512834276668615984203, 264458865588234713334859, 269181232071104358548555, 283348331519713294189643, 288070698002582939403339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 128 (v := 6342547534581367883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 24 (v := 1186934168251992671307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 38 (v := 3548117409686815278155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 102 (v := 4728709030404226581579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 18 (v := 5909300651121637885003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 18 (v := 9451075513273871795275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 95 (v := 10631667133991283098699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 37 (v := 12992850375426105705547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 72 (v := 14173441996143517008971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 12 (v := 15354033616860928312395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 15 (v := 18895808479013162222667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 142 (v := 20076400099730573526091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 138 (v := 22437583341165396132939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 179 (v := 23618174961882807436363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 185 (v := 24798766582600218739787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 190 (v := 28340541444752452650059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 99 (v := 29521133065469863953483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 38 (v := 33062907927622097863755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 162 (v := 34243499548339509167179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 123 (v := 37785274410491743077451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 20 (v := 42507640893361388291147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 70 (v := 47230007376231033504843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 74 (v := 51952373859100678718539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 148 (v := 56674740341970323932235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 118 (v := 61397106824839969145931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 115 (v := 66119473307709614359627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 90 (v := 70841839790579259573323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 117 (v := 76744797894166316090443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 182 (v := 81467164377035961304139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 182 (v := 86189530859905606517835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 99 (v := 90911897342775251731531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 36 (v := 95634263825644896945227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 149 (v := 100356630308514542158923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 87 (v := 105078996791384187372619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 133 (v := 109801363274253832586315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 122 (v := 113343138136406066496587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 114 (v := 118065504619275711710283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 97 (v := 122787871102145356923979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 159 (v := 127510237585015002137675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 136 (v := 132232604067884647351371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 143 (v := 136954970550754292565067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 150 (v := 141677337033623937778763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 28 (v := 146399703516493582992459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 49 (v := 151122069999363228206155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 81 (v := 155844436482232873419851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 133 (v := 170011535930841809060939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 24 (v := 174733902413711454274635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 108 (v := 188901001862320389915723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 153 (v := 193623368345190035129419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 52 (v := 207790467793798970770507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 132 (v := 212512834276668615984203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 117 (v := 264458865588234713334859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 155 (v := 269181232071104358548555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 84 (v := 283348331519713294189643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 140 (v := 288070698002582939403339) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(2, 3), (4, 5), (9, 10)]), (96, [(2, 3), (4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(2, 3), (4, 5), (9, 10)]), (224, [(2, 3), (4, 5), (9, 10)]), (240, [(11, 12)]), (288, [(2, 3), (4, 5), (9, 10)]), (352, [(2, 3), (4, 5), (9, 10)]), (368, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10)]), (432, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (736, [(2, 3), (4, 5), (9, 10)]), (800, [(2, 3), (4, 5), (9, 10)]), (864, [(2, 3), (4, 5), (9, 10)]), (928, [(2, 3), (4, 5), (9, 10)]), (992, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(2, 3), (4, 5), (9, 10)]), (1344, [(2, 3), (4, 5), (9, 10)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3136, [(2, 3), (4, 5), (9, 10)]), (3328, [(2, 3), (4, 5), (9, 10)]), (3392, [(2, 3), (4, 5), (9, 10)])]
theorem walked : RowMask.check 6342547534581367883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6342547534581367883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6342547534581367883 keys moves eq walked)
end FjordLeaf2x17
namespace FjordLeaf2x18
def keys : List Nat := [6919008286884791371, 4729285491156530005067, 9451651974026175218763, 14174018456895820432459, 18896384939765465646155, 23618751422635110859851, 28341117905504756073547, 37785850871244046500939, 42508217354113691714635, 47230583836983336928331, 56675316802722627355723, 66120049768461917783115, 113343714597158369920075, 118066081080028015133771, 122788447562897660347467, 132233180528636950774859, 141677913494376241202251, 151122646460115531629643, 170012112391594112484427, 188901578323072693339211, 207791044254551274193995, 264459442048987016758347, 283348907980465597613131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 151 (v := 6919008286884791371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 121 (v := 4729285491156530005067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 34 (v := 9451651974026175218763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 84 (v := 14174018456895820432459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 38 (v := 18896384939765465646155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 3 (v := 23618751422635110859851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 14 (v := 28341117905504756073547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 141 (v := 37785850871244046500939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 34 (v := 42508217354113691714635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 85 (v := 47230583836983336928331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 158 (v := 56675316802722627355723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 124 (v := 66120049768461917783115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 134 (v := 113343714597158369920075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 124 (v := 118066081080028015133771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 104 (v := 122788447562897660347467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 141 (v := 132233180528636950774859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 154 (v := 141677913494376241202251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 72 (v := 151122646460115531629643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 156 (v := 170012112391594112484427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 125 (v := 188901578323072693339211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 62 (v := 207791044254551274193995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 127 (v := 264459442048987016758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 89 (v := 283348907980465597613131) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(11, 12)]), (1280, [(2, 3), (4, 5), (9, 10)]), (1344, [(7, 8), (11, 12)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3328, [(2, 3), (4, 5), (9, 10)])]
theorem walked : RowMask.check 6919008286884791371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6919008286884791371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6919008286884791371 keys moves eq walked)
end FjordLeaf2x18
namespace FjordLeaf2x19
def keys : List Nat := [7495469039188214859, 1188087089756599518283, 2368678710474010821707, 4729861951908833428555, 5910453572626244731979, 7091045193343656035403, 9452228434778478642251, 10632820055495889945675, 11813411676213301249099, 14174594917648123855947, 15355186538365535159371, 16535778159082946462795, 18896961400517769069643, 20077553021235180373067, 21258144641952591676491, 23619327883387414283339, 24799919504104825586763, 25980511124822236890187, 28341694366257059497035, 29522285986974470800459, 30702877607691882103883, 33064060849126704710731, 37786427331996349924427, 40147610573431172531275, 42508793814865995138123, 44869977056300817744971, 47231160297735640351819, 49592343539170462958667, 51953526780605285565515, 56675893263474930779211, 59037076504909753386059, 61398259746344575992907, 66120626229214221206603, 68481809470649043813451, 70842992712083866420299, 75565359194953511633995, 76745950815670922937419, 80287725677823156847691, 81468317298540568151115, 85010092160692802061387, 86190683781410213364811, 89732458643562447275083, 94454825126432092488779, 95635416747149503792203, 99177191609301737702475, 103899558092171382916171, 105080149712888794219595, 108621924575041028129867, 113344291057910673343563, 118066657540780318557259, 122789024023649963770955, 127511390506519608984651, 132233756989389254198347, 136956123472258899412043, 141678489955128544625739, 146400856437998189839435, 151123222920867835053131, 153484406162302657659979, 170012688852346415907915, 172373872093781238514763, 188902154783824996762699, 191263338025259819369547, 207791620715303577617483, 210152803956738400224331, 226681086646782158472267, 245570552578260739327051, 264460018509739320181835, 283349484441217901036619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 184 (v := 7495469039188214859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 44 (v := 1188087089756599518283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 0 (v := 2368678710474010821707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 136 (v := 4729861951908833428555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 31 (v := 5910453572626244731979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 156 (v := 7091045193343656035403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 46 (v := 9452228434778478642251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 109 (v := 10632820055495889945675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 149 (v := 11813411676213301249099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 90 (v := 14174594917648123855947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 22 (v := 15355186538365535159371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 130 (v := 16535778159082946462795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 70 (v := 18896961400517769069643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 158 (v := 20077553021235180373067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 160 (v := 21258144641952591676491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 15 (v := 23619327883387414283339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 2 (v := 24799919504104825586763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 116 (v := 25980511124822236890187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 23 (v := 28341694366257059497035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 110 (v := 29522285986974470800459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 130 (v := 30702877607691882103883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 46 (v := 33064060849126704710731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 170 (v := 37786427331996349924427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 124 (v := 40147610573431172531275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 49 (v := 42508793814865995138123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 120 (v := 44869977056300817744971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 94 (v := 47231160297735640351819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 145 (v := 49592343539170462958667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 81 (v := 51953526780605285565515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 169 (v := 56675893263474930779211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 27 (v := 59037076504909753386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 128 (v := 61398259746344575992907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 129 (v := 66120626229214221206603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 15 (v := 68481809470649043813451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 96 (v := 70842992712083866420299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 26 (v := 75565359194953511633995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 127 (v := 76745950815670922937419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 117 (v := 80287725677823156847691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 189 (v := 81468317298540568151115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 161 (v := 85010092160692802061387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 187 (v := 86190683781410213364811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 66 (v := 89732458643562447275083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 143 (v := 94454825126432092488779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 42 (v := 95635416747149503792203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 25 (v := 99177191609301737702475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 86 (v := 103899558092171382916171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 90 (v := 105080149712888794219595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 151 (v := 108621924575041028129867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 154 (v := 113344291057910673343563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 131 (v := 118066657540780318557259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 109 (v := 122789024023649963770955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 163 (v := 127511390506519608984651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 146 (v := 132233756989389254198347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 148 (v := 136956123472258899412043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 158 (v := 141678489955128544625739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 32 (v := 146400856437998189839435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 104 (v := 151123222920867835053131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 152 (v := 153484406162302657659979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 188 (v := 170012688852346415907915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 14 (v := 172373872093781238514763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 154 (v := 188902154783824996762699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 94 (v := 191263338025259819369547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 73 (v := 207791620715303577617483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 46 (v := 210152803956738400224331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 121 (v := 226681086646782158472267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 32 (v := 245570552578260739327051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 144 (v := 264460018509739320181835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 94 (v := 283349484441217901036619) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (864, [(2, 3), (4, 5), (7, 8), (9, 10), (11, 12)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1232, [(11, 12)]), (1360, [(7, 8), (11, 12)]), (1488, [(11, 12)])]
theorem walked : RowMask.check 7495469039188214859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7495469039188214859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7495469039188214859 keys moves eq walked)
end FjordLeaf2x19
