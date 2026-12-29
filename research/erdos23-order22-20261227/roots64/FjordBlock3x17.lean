import Batch002
import Batch003
import Batch014
import Batch020
import Batch031
import Batch041
import Batch048
import Batch055
import Batch058
import Batch064
import Batch068
import Batch072
import Batch079
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch106
import Batch108
import Batch111
import Batch112
import Batch122
import Batch127
import Batch133
import Batch137
import Batch142
import Batch145
import Batch147
import Batch148
import Batch152
import Batch153
import Batch155
import Batch156
import Batch159
import Batch160
import Batch161
import Batch164
import Batch179
import Batch187
import Batch193
import Batch196
import Batch202
import Batch206
import Batch209
import Batch212
import Batch218
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch231
import Batch232
import Batch242
import Batch247
import Batch251
import Batch265
import Batch266
import Batch270
import Batch272
import Batch274
import Batch282
import Batch283
import Batch288
import Batch290
import Batch292
import Batch298
import Batch299
import Batch303
import Batch304
import Batch311
import Batch317
import Batch319
import Batch323
import Batch325
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x15
def keys : List Nat := [4613657858880341067, 9449346623598170768459, 18894079589337461195851, 37783545520816042050635, 75562477383773203760203, 113341409246730365469771, 151120341109687527179339, 170009807041166108034123, 188899272972644688888907, 226678204835601850598475, 264457136698559012308043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 179 (v := 4613657858880341067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 122 (v := 9449346623598170768459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 71 (v := 18894079589337461195851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 185 (v := 37783545520816042050635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 52 (v := 75562477383773203760203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 45 (v := 113341409246730365469771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 103 (v := 151120341109687527179339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 190 (v := 170009807041166108034123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 173 (v := 188899272972644688888907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 155 (v := 226678204835601850598475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 54 (v := 264457136698559012308043) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1152, [(11, 12)]), (1280, [(7, 8), (11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (2816, [(7, 8), (11, 12)]), (3328, [(7, 8), (11, 12)]), (3840, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4613657858880341067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4613657858880341067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4613657858880341067 keys moves eq walked)
end FjordLeaf3x15
namespace FjordLeaf3x16
def keys : List Nat := [5190118611183764555, 1185781739328595067979, 2366373360046006371403, 4727556601480828978251, 7088739842915651585099, 9449923084350474191947, 10630514705067885495371, 11811106325785296798795, 14172289567220119405643, 16533472808654942012491, 18894656050089764619339, 20075247670807175922763, 21255839291524587226187, 23617022532959409833035, 25978205774394232439883, 28339389015829055046731, 30700572257263877653579, 33061755498698700260427, 35422938740133522867275, 37784121981568345474123, 40145305223003168080971, 42506488464437990687819, 44867671705872813294667, 47228854947307635901515, 49590038188742458508363, 51951221430177281115211, 54312404671612103722059, 56673587913046926328907, 59034771154481748935755, 61395954395916571542603, 63757137637351394149451, 66118320878786216756299, 68479504120221039363147, 70840687361655861969995, 73201870603090684576843, 75563053844525507183691, 80285420327395152397387, 85007786810264797611083, 89730153293134442824779, 94452519776004088038475, 99174886258873733252171, 103897252741743378465867, 108619619224613023679563, 113341985707482668893259, 118064352190352314106955, 122786718673221959320651, 127509085156091604534347, 132231451638961249748043, 136953818121830894961739, 141676184604700540175435, 146398551087570185389131, 151120917570439830602827, 153482100811874653209675, 155843284053309475816523, 158204467294744298423371, 170010383501918411457611, 172371566743353234064459, 174732749984788056671307, 177093933226222879278155, 188899849433396992312395, 191261032674831814919243, 193622215916266637526091, 195983399157701460132939, 207789315364875573167179, 210150498606310395774027, 212511681847745218380875, 214872865089180040987723, 226678781296354154021963, 231401147779223799235659, 245568247227832734876747, 250290613710702380090443, 264457713159311315731531, 269180079642180960945227, 283347179090789896586315, 288069545573659541800011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 55 (v := 5190118611183764555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 178 (v := 1185781739328595067979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 104 (v := 2366373360046006371403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 34 (v := 4727556601480828978251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 113 (v := 7088739842915651585099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 159 (v := 9449923084350474191947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 69 (v := 10630514705067885495371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 90 (v := 11811106325785296798795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 39 (v := 14172289567220119405643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 111 (v := 16533472808654942012491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 136 (v := 18894656050089764619339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 116 (v := 20075247670807175922763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 79 (v := 21255839291524587226187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 120 (v := 23617022532959409833035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 83 (v := 25978205774394232439883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 146 (v := 28339389015829055046731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 100 (v := 30700572257263877653579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 25 (v := 33061755498698700260427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 160 (v := 35422938740133522867275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 55 (v := 37784121981568345474123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 65 (v := 40145305223003168080971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 153 (v := 42506488464437990687819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 93 (v := 44867671705872813294667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 25 (v := 47228854947307635901515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 121 (v := 49590038188742458508363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 64 (v := 51951221430177281115211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 42 (v := 54312404671612103722059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 124 (v := 56673587913046926328907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 9 (v := 59034771154481748935755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 100 (v := 61395954395916571542603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 61 (v := 63757137637351394149451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 100 (v := 66118320878786216756299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 6 (v := 68479504120221039363147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 84 (v := 70840687361655861969995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 151 (v := 73201870603090684576843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 111 (v := 75563053844525507183691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 34 (v := 80285420327395152397387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 121 (v := 85007786810264797611083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 54 (v := 89730153293134442824779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 68 (v := 94452519776004088038475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 173 (v := 99174886258873733252171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 59 (v := 103897252741743378465867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 142 (v := 108619619224613023679563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 82 (v := 113341985707482668893259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 83 (v := 118064352190352314106955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 75 (v := 122786718673221959320651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 154 (v := 127509085156091604534347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 129 (v := 132231451638961249748043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 137 (v := 136953818121830894961739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 145 (v := 141676184604700540175435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 24 (v := 146398551087570185389131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 169 (v := 151120917570439830602827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 125 (v := 153482100811874653209675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 15 (v := 155843284053309475816523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 108 (v := 158204467294744298423371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 62 (v := 170010383501918411457611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 180 (v := 172371566743353234064459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 159 (v := 174732749984788056671307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 126 (v := 177093933226222879278155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 41 (v := 188899849433396992312395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 78 (v := 191261032674831814919243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 95 (v := 193622215916266637526091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 112 (v := 195983399157701460132939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 30 (v := 207789315364875573167179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 40 (v := 210150498606310395774027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 116 (v := 212511681847745218380875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 190 (v := 214872865089180040987723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 21 (v := 226678781296354154021963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 21 (v := 231401147779223799235659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 157 (v := 245568247227832734876747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 149 (v := 250290613710702380090443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 85 (v := 264457713159311315731531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 131 (v := 269180079642180960945227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 78 (v := 283347179090789896586315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 135 (v := 288069545573659541800011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)])]
theorem walked : RowMask.check 5190118611183764555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5190118611183764555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5190118611183764555 keys moves eq walked)
end FjordLeaf3x16
namespace FjordLeaf3x17
def keys : List Nat := [5766579363487188043, 2366949820798309794891, 4728133062233132401739, 9450499545102777615435, 11811682786537600222283, 14172866027972422829131, 18895232510842068042827, 21256415752276890649675, 23617598993711713256523, 28339965476581358470219, 33062331959451003683915, 37784698442320648897611, 40145881683755471504459, 42507064925190294111307, 47229431408059939325003, 51951797890929584538699, 56674164373799229752395, 61396530856668874966091, 66118897339538520179787, 70841263822408165393483, 75563630305277810607179, 80285996788147455820875, 85008363271017101034571, 89730729753886746248267, 94453096236756391461963, 99175462719626036675659, 103897829202495681889355, 108620195685365327103051, 113342562168234972316747, 118064928651104617530443, 122787295133974262744139, 127509661616843907957835, 132232028099713553171531, 136954394582583198385227, 141676761065452843598923, 146399127548322488812619, 151121494031192134026315, 155843860514061779240011, 170010959962670714881099, 174733326445540360094795, 188900425894149295735883, 193622792377018940949579, 207789891825627876590667, 212512258308497521804363, 226679357757106457445451, 231401724239976102659147, 245568823688585038300235, 250291190171454683513931, 264458289620063619155019, 269180656102933264368715, 283347755551542200009803, 288070122034411845223499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 87 (v := 5766579363487188043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 136 (v := 2366949820798309794891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 63 (v := 4728133062233132401739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 185 (v := 9450499545102777615435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 115 (v := 11811682786537600222283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 56 (v := 14172866027972422829131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 167 (v := 18895232510842068042827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 108 (v := 21256415752276890649675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 145 (v := 23617598993711713256523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 169 (v := 28339965476581358470219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 34 (v := 33062331959451003683915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 84 (v := 37784698442320648897611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 84 (v := 40145881683755471504459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 178 (v := 42507064925190294111307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 48 (v := 47229431408059939325003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 68 (v := 51951797890929584538699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 135 (v := 56674164373799229752395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 108 (v := 61396530856668874966091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 108 (v := 66118897339538520179787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 88 (v := 70841263822408165393483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 140 (v := 75563630305277810607179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 60 (v := 80285996788147455820875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 138 (v := 85008363271017101034571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 60 (v := 89730729753886746248267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 86 (v := 94453096236756391461963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 187 (v := 99175462719626036675659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 69 (v := 103897829202495681889355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 146 (v := 108620195685365327103051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 101 (v := 113342562168234972316747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 98 (v := 118064928651104617530443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 87 (v := 122787295133974262744139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 156 (v := 127509661616843907957835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 134 (v := 132232028099713553171531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 141 (v := 136954394582583198385227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 148 (v := 141676761065452843598923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 26 (v := 146399127548322488812619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 9 (v := 151121494031192134026315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 44 (v := 155843860514061779240011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 93 (v := 170010959962670714881099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 184 (v := 174733326445540360094795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 70 (v := 188900425894149295735883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 120 (v := 193622792377018940949579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 40 (v := 207789891825627876590667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 123 (v := 212512258308497521804363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 48 (v := 226679357757106457445451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 44 (v := 231401724239976102659147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 173 (v := 245568823688585038300235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 161 (v := 250291190171454683513931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 101 (v := 264458289620063619155019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 143 (v := 269180656102933264368715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 82 (v := 283347755551542200009803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 138 (v := 288070122034411845223499) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(7, 8), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 5766579363487188043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5766579363487188043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5766579363487188043 keys moves eq walked)
end FjordLeaf3x17
