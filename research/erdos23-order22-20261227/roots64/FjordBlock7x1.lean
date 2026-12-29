import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch028
import Batch036
import Batch039
import Batch044
import Batch046
import Batch056
import Batch062
import Batch067
import Batch070
import Batch078
import Batch081
import Batch086
import Batch090
import Batch091
import Batch093
import Batch105
import Batch147
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
import Batch159
import Batch162
import Batch171
import Batch174
import Batch176
import Batch177
import Batch183
import Batch184
import Batch186
import Batch191
import Batch192
import Batch194
import Batch195
import Batch199
import Batch202
import Batch204
import Batch205
import Batch209
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch269
import Batch270
import Batch271
import Batch273
import Batch274
import Batch275
import Batch279
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import Batch308
import Batch309
import Batch310
import Batch312
import Batch313
import Batch315
import Batch316
import Batch318
import Batch319
import Batch320
import Batch321
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x0
def keys : List Nat := [354465324500043, 151115727806293971338315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 3 (v := 354465324500043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 129 (v := 151115727806293971338315) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 354465324500043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 354465324500043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 354465324500043 keys moves eq walked)
end FjordLeaf7x0
namespace FjordLeaf7x1
def keys : List Nat := [144469653400355915, 590440280012106007627, 1180736090370811659339, 1771031900729517311051, 2361327711088222962763, 2951623521446928614475, 3541919331805634266187, 4132215142164339917899, 4722510952523045569611, 5312806762881751221323, 5903102573240456873035, 6493398383599162524747, 7083694193957868176459, 7673990004316573828171, 8264285814675279479883, 9444877435392690783307, 11806060676827513390155, 14167243918262335997003, 16528427159697158603851, 18889610401131981210699, 19479906211490686862411, 20070202021849392514123, 20660497832208098165835, 23611976884001626424395, 24202272694360332076107, 24792568504719037727819, 25382864315077743379531, 28334343366871271638091, 33056709849740916851787, 56668542264089142920267, 57258838074447848571979, 57849133884806554223691, 58439429695165259875403, 61390908746958788133963, 61981204557317493785675, 62571500367676199437387, 63161796178034905089099, 66113275229828433347659, 70835641712698078561355, 75558008195567723775051, 76738599816285135078475, 77919191437002546381899, 79099783057719957685323, 80280374678437368988747, 81460966299154780292171, 82641557919872191595595, 83822149540589602899019, 85002741161307014202443, 87363924402741836809291, 89725107644176659416139, 92086290885611482022987, 94447474127046304629835, 95628065747763715933259, 99169840609915949843531, 100350432230633361146955, 103892207092785595057227, 108614573575655240270923, 132226405990003466339403, 133406997610720877642827, 136948772472873111553099, 138129364093590522856523, 141671138955742756766795, 146393505438612401980491, 151115871921482047194187, 151706167731840752845899, 152296463542199458497611, 152886759352558164149323, 153477055162916869801035, 154067350973275575452747, 154657646783634281104459, 155247942593992986756171, 155838238404351692407883, 156428534214710398059595, 157018830025069103711307, 157609125835427809363019, 158199421645786515014731, 158789717456145220666443, 159380013266503926318155, 160560604887221337621579, 162921788128656160228427, 165282971370090982835275, 167644154611525805442123, 170005337852960628048971, 170595633663319333700683, 171185929473678039352395, 171776225284036745004107, 174727704335830273262667, 175318000146188978914379, 175908295956547684566091, 176498591766906390217803, 179450070818699918476363, 184172437301569563690059, 207784269715917789758539, 208374565526276495410251, 208964861336635201061963, 209555157146993906713675, 212506636198787434972235, 213096932009146140623947, 213687227819504846275659, 214277523629863551927371, 217229002681657080185931, 221951369164526725399627, 226673735647396370613323, 227854327268113781916747, 229034918888831193220171, 230215510509548604523595, 231396102130266015827019, 232576693750983427130443, 233757285371700838433867, 234937876992418249737291, 236118468613135661040715, 238479651854570483647563, 240840835096005306254411, 243202018337440128861259, 245563201578874951468107, 246743793199592362771531, 250285568061744596681803, 251466159682462007985227, 255007934544614241895499, 259730301027483887109195, 283342133441832113177675, 284522725062549524481099, 288064499924701758391371, 289245091545419169694795, 292786866407571403605067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 61 (v := 144469653400355915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 145 (v := 590440280012106007627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 26 (v := 1180736090370811659339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 6 (v := 1771031900729517311051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 66 (v := 2361327711088222962763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 67 (v := 2951623521446928614475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 179 (v := 3541919331805634266187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 119 (v := 4132215142164339917899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 146 (v := 4722510952523045569611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 39 (v := 5312806762881751221323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 138 (v := 5903102573240456873035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 127 (v := 6493398383599162524747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 163 (v := 7083694193957868176459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 93 (v := 7673990004316573828171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 151 (v := 8264285814675279479883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 77 (v := 9444877435392690783307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 173 (v := 11806060676827513390155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 177 (v := 14167243918262335997003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 135 (v := 16528427159697158603851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 101 (v := 18889610401131981210699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 71 (v := 19479906211490686862411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 154 (v := 20070202021849392514123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 34 (v := 20660497832208098165835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 54 (v := 23611976884001626424395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 54 (v := 24202272694360332076107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 79 (v := 24792568504719037727819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 118 (v := 25382864315077743379531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 163 (v := 28334343366871271638091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 49 (v := 33056709849740916851787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 168 (v := 56668542264089142920267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 157 (v := 57258838074447848571979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 8 (v := 57849133884806554223691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 125 (v := 58439429695165259875403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 10 (v := 61390908746958788133963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 111 (v := 61981204557317493785675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 132 (v := 62571500367676199437387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 7 (v := 63161796178034905089099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 136 (v := 66113275229828433347659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 167 (v := 70835641712698078561355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 28 (v := 75558008195567723775051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 109 (v := 76738599816285135078475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 73 (v := 77919191437002546381899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 175 (v := 79099783057719957685323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 69 (v := 80280374678437368988747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 45 (v := 81460966299154780292171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 158 (v := 82641557919872191595595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 54 (v := 83822149540589602899019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 104 (v := 85002741161307014202443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 112 (v := 87363924402741836809291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 123 (v := 89725107644176659416139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 122 (v := 92086290885611482022987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 24 (v := 94447474127046304629835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 141 (v := 95628065747763715933259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 26 (v := 99169840609915949843531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 95 (v := 100350432230633361146955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 93 (v := 103892207092785595057227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 41 (v := 108614573575655240270923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 89 (v := 132226405990003466339403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 60 (v := 133406997610720877642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 109 (v := 136948772472873111553099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 20 (v := 138129364093590522856523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 53 (v := 141671138955742756766795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 138 (v := 146393505438612401980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 191 (v := 151115871921482047194187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 144 (v := 151706167731840752845899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 185 (v := 152296463542199458497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 93 (v := 152886759352558164149323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 116 (v := 153477055162916869801035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 129 (v := 154067350973275575452747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 150 (v := 154657646783634281104459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 114 (v := 155247942593992986756171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 122 (v := 155838238404351692407883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 155 (v := 156428534214710398059595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 174 (v := 157018830025069103711307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 170 (v := 157609125835427809363019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 179 (v := 158199421645786515014731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 121 (v := 158789717456145220666443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 130 (v := 159380013266503926318155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 48 (v := 160560604887221337621579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 27 (v := 162921788128656160228427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 38 (v := 165282971370090982835275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 58 (v := 167644154611525805442123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 33 (v := 170005337852960628048971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 119 (v := 170595633663319333700683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 135 (v := 171185929473678039352395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 57 (v := 171776225284036745004107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 172 (v := 174727704335830273262667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 171 (v := 175318000146188978914379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 179 (v := 175908295956547684566091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 54 (v := 176498591766906390217803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 4 (v := 179450070818699918476363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 105 (v := 184172437301569563690059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 82 (v := 207784269715917789758539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 163 (v := 208374565526276495410251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 174 (v := 208964861336635201061963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 4 (v := 209555157146993906713675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 64 (v := 212506636198787434972235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 154 (v := 213096932009146140623947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 160 (v := 213687227819504846275659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 172 (v := 214277523629863551927371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 5 (v := 217229002681657080185931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 49 (v := 221951369164526725399627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 135 (v := 226673735647396370613323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 100 (v := 227854327268113781916747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 18 (v := 229034918888831193220171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 171 (v := 230215510509548604523595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 0 (v := 231396102130266015827019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 131 (v := 232576693750983427130443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 10 (v := 233757285371700838433867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 95 (v := 234937876992418249737291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 107 (v := 236118468613135661040715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 112 (v := 238479651854570483647563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 162 (v := 240840835096005306254411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 91 (v := 243202018337440128861259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 120 (v := 245563201578874951468107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 172 (v := 246743793199592362771531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 56 (v := 250285568061744596681803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 20 (v := 251466159682462007985227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 58 (v := 255007934544614241895499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 111 (v := 259730301027483887109195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 41 (v := 283342133441832113177675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 107 (v := 284522725062549524481099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 118 (v := 288064499924701758391371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 143 (v := 289245091545419169694795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 150 (v := 292786866407571403605067) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1028, [(11, 12)]), (1044, [(11, 12)]), (1060, [(11, 12)]), (1076, [(11, 12)]), (1092, [(11, 12)]), (1108, [(11, 12)]), (1124, [(11, 12)]), (1140, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2168, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (2560, [(8, 9)]), (2568, [(8, 9)]), (2576, [(8, 9)]), (2584, [(8, 9)]), (2624, [(8, 9)]), (2632, [(8, 9)]), (2640, [(8, 9)]), (2648, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3600, [(8, 9)]), (3648, [(8, 9)]), (3664, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 144469653400355915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 144469653400355915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 144469653400355915 keys moves eq walked)
end FjordLeaf7x1
