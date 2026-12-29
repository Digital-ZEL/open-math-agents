import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch062
import Batch064
import Batch066
import Batch068
import Batch072
import Batch079
import Batch082
import Batch087
import Batch092
import Batch095
import Batch100
import Batch102
import Batch104
import Batch106
import Batch107
import Batch108
import Batch111
import Batch112
import Batch122
import Batch127
import Batch133
import Batch136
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
import Batch178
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
import Batch242
import Batch247
import Batch251
import Batch255
import Batch265
import Batch266
import Batch270
import Batch272
import Batch274
import Batch276
import Batch282
import Batch283
import Batch288
import Batch290
import Batch292
import Batch294
import Batch298
import Batch299
import Batch300
import Batch303
import Batch304
import Batch311
import Batch314
import Batch317
import Batch319
import Batch321
import Batch323
import Batch325
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x21
def keys : List Nat := [4036986000344384587, 1184628606717755688011, 2365220227435166991435, 3545811848152578294859, 4726403468869989598283, 5906995089587400901707, 7087586710304812205131, 8268178331022223508555, 9448769951739634811979, 10629361572457046115403, 11809953193174457418827, 12990544813891868722251, 14171136434609280025675, 15351728055326691329099, 16532319676044102632523, 28338235883218215666763, 29518827503935626970187, 30699419124653038273611, 31880010745370449577035, 33060602366087860880459, 34241193986805272183883, 35421785607522683487307, 37782968848957506094155, 40144152090392328701003, 42505335331827151307851, 44866518573261973914699, 47227701814696796521547, 49588885056131619128395, 51950068297566441735243, 54311251539001264342091, 66117167746175377376331, 68478350987610199983179, 70839534229045022590027, 73200717470479845196875, 75561900711914667803723, 80284267194784313017419, 85006633677653958231115, 89729000160523603444811, 103896099609132539085899, 108618466092002184299595, 113340832574871829513291, 118063199057741474726987, 122785565540611119940683, 127507932023480765154379, 141675031472089700795467, 146397397954959346009163, 151119764437828991222859, 160564497403568281650251, 179453963335046862505035, 188898696300786152932427, 198343429266525443359819, 217232895198004024214603, 226677628163743314641995, 236122361129482605069387, 255011827060961185924171, 264456560026700476351563, 273901292992439766778955, 292790758923918347633739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 134 (v := 4036986000344384587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 116 (v := 1184628606717755688011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 51 (v := 2365220227435166991435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 161 (v := 3545811848152578294859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 162 (v := 4726403468869989598283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 142 (v := 5906995089587400901707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 64 (v := 7087586710304812205131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 72 (v := 8268178331022223508555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 83 (v := 9448769951739634811979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 37 (v := 10629361572457046115403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 51 (v := 11809953193174457418827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 1 (v := 12990544813891868722251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 15 (v := 14171136434609280025675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 185 (v := 15351728055326691329099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 96 (v := 16532319676044102632523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 108 (v := 28338235883218215666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 78 (v := 29518827503935626970187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 76 (v := 30699419124653038273611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 141 (v := 31880010745370449577035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 14 (v := 33060602366087860880459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 152 (v := 34241193986805272183883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 154 (v := 35421785607522683487307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 146 (v := 37782968848957506094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 32 (v := 40144152090392328701003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 96 (v := 42505335331827151307851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 63 (v := 44866518573261973914699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 180 (v := 47227701814696796521547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 101 (v := 49588885056131619128395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 51 (v := 51950068297566441735243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 36 (v := 54311251539001264342091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 89 (v := 66117167746175377376331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 0 (v := 68478350987610199983179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 77 (v := 70839534229045022590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 146 (v := 73200717470479845196875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 15 (v := 75561900711914667803723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 170 (v := 80284267194784313017419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 96 (v := 85006633677653958231115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 43 (v := 89729000160523603444811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 45 (v := 103896099609132539085899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 135 (v := 108618466092002184299595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 18 (v := 113340832574871829513291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 53 (v := 118063199057741474726987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 55 (v := 122785565540611119940683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 147 (v := 127507932023480765154379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 140 (v := 141675031472089700795467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 19 (v := 146397397954959346009163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 60 (v := 151119764437828991222859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 43 (v := 160564497403568281650251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 132 (v := 179453963335046862505035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 139 (v := 188898696300786152932427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 77 (v := 198343429266525443359819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 143 (v := 217232895198004024214603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 118 (v := 226677628163743314641995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 99 (v := 236122361129482605069387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 10 (v := 255011827060961185924171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 30 (v := 264456560026700476351563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 144 (v := 273901292992439766778955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 44 (v := 292790758923918347633739) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 4036986000344384587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4036986000344384587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4036986000344384587 keys moves eq walked)
end FjordLeaf6x21
namespace FjordLeaf6x22
def keys : List Nat := [4613446752647808075, 9449346412491938235467, 18894079378231228662859, 37783545309709809517643, 75562477172666971227211, 113341409035624132936779, 151120340898581294646347, 170009806830059875501131, 188899272761538456355915, 226678204624495618065483, 264457136487452779775051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 178 (v := 4613446752647808075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 121 (v := 9449346412491938235467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 70 (v := 18894079378231228662859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 184 (v := 37783545309709809517643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 51 (v := 75562477172666971227211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 44 (v := 113341409035624132936779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 102 (v := 151120340898581294646347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 189 (v := 170009806830059875501131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 172 (v := 188899272761538456355915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 154 (v := 226678204624495618065483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 53 (v := 264457136487452779775051) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1152, [(11, 12)]), (1280, [(7, 8), (11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (2816, [(7, 8), (11, 12)]), (3328, [(7, 8), (11, 12)]), (3840, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4613446752647808075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4613446752647808075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4613446752647808075 keys moves eq walked)
end FjordLeaf6x22
namespace FjordLeaf6x23
def keys : List Nat := [5189907504951231563, 1185781528222362534987, 2366373148939773838411, 4727556390374596445259, 7088739631809419052107, 9449922873244241658955, 10630514493961652962379, 11811106114679064265803, 14172289356113886872651, 16533472597548709479499, 18894655838983532086347, 20075247459700943389771, 21255839080418354693195, 23617022321853177300043, 25978205563287999906891, 28339388804722822513739, 30700572046157645120587, 33061755287592467727435, 35422938529027290334283, 37784121770462112941131, 40145305011896935547979, 42506488253331758154827, 44867671494766580761675, 47228854736201403368523, 49590037977636225975371, 51951221219071048582219, 54312404460505871189067, 56673587701940693795915, 59034770943375516402763, 61395954184810339009611, 63757137426245161616459, 66118320667679984223307, 68479503909114806830155, 70840687150549629437003, 73201870391984452043851, 75563053633419274650699, 80285420116288919864395, 85007786599158565078091, 89730153082028210291787, 94452519564897855505483, 99174886047767500719179, 103897252530637145932875, 108619619013506791146571, 113341985496376436360267, 118064351979246081573963, 122786718462115726787659, 127509084944985372001355, 132231451427855017215051, 136953817910724662428747, 141676184393594307642443, 146398550876463952856139, 151120917359333598069835, 153482100600768420676683, 155843283842203243283531, 158204467083638065890379, 170010383290812178924619, 172371566532247001531467, 174732749773681824138315, 177093933015116646745163, 188899849222290759779403, 191261032463725582386251, 193622215705160404993099, 195983398946595227599947, 207789315153769340634187, 210150498395204163241035, 212511681636638985847883, 214872864878073808454731, 226678781085247921488971, 231401147568117566702667, 245568247016726502343755, 250290613499596147557451, 264457712948205083198539, 269180079431074728412235, 283347178879683664053323, 288069545362553309267019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 54 (v := 5189907504951231563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 177 (v := 1185781528222362534987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 103 (v := 2366373148939773838411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 33 (v := 4727556390374596445259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 112 (v := 7088739631809419052107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 158 (v := 9449922873244241658955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 68 (v := 10630514493961652962379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 89 (v := 11811106114679064265803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 38 (v := 14172289356113886872651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 110 (v := 16533472597548709479499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 135 (v := 18894655838983532086347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 115 (v := 20075247459700943389771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 78 (v := 21255839080418354693195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 119 (v := 23617022321853177300043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 82 (v := 25978205563287999906891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 145 (v := 28339388804722822513739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 99 (v := 30700572046157645120587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 24 (v := 33061755287592467727435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 159 (v := 35422938529027290334283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 54 (v := 37784121770462112941131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 64 (v := 40145305011896935547979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 152 (v := 42506488253331758154827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 92 (v := 44867671494766580761675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 24 (v := 47228854736201403368523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 120 (v := 49590037977636225975371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 63 (v := 51951221219071048582219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 41 (v := 54312404460505871189067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 123 (v := 56673587701940693795915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 8 (v := 59034770943375516402763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 99 (v := 61395954184810339009611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 60 (v := 63757137426245161616459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 99 (v := 66118320667679984223307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 5 (v := 68479503909114806830155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 83 (v := 70840687150549629437003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 150 (v := 73201870391984452043851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 110 (v := 75563053633419274650699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 33 (v := 80285420116288919864395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 120 (v := 85007786599158565078091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 53 (v := 89730153082028210291787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 67 (v := 94452519564897855505483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 172 (v := 99174886047767500719179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 58 (v := 103897252530637145932875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 141 (v := 108619619013506791146571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 81 (v := 113341985496376436360267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 82 (v := 118064351979246081573963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 74 (v := 122786718462115726787659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 153 (v := 127509084944985372001355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 128 (v := 132231451427855017215051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 136 (v := 136953817910724662428747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 144 (v := 141676184393594307642443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 23 (v := 146398550876463952856139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 168 (v := 151120917359333598069835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 124 (v := 153482100600768420676683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 14 (v := 155843283842203243283531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 107 (v := 158204467083638065890379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 61 (v := 170010383290812178924619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 179 (v := 172371566532247001531467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 158 (v := 174732749773681824138315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 125 (v := 177093933015116646745163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 40 (v := 188899849222290759779403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 77 (v := 191261032463725582386251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 94 (v := 193622215705160404993099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 111 (v := 195983398946595227599947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 29 (v := 207789315153769340634187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 39 (v := 210150498395204163241035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 115 (v := 212511681636638985847883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 189 (v := 214872864878073808454731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 20 (v := 226678781085247921488971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 20 (v := 231401147568117566702667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 156 (v := 245568247016726502343755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 148 (v := 250290613499596147557451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 84 (v := 264457712948205083198539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 130 (v := 269180079431074728412235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 77 (v := 283347178879683664053323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 134 (v := 288069545362553309267019) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)])]
theorem walked : RowMask.check 5189907504951231563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5189907504951231563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5189907504951231563 keys moves eq walked)
end FjordLeaf6x23
