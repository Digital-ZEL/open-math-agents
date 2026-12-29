import Batch003
import Batch015
import Batch020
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
import Batch096
import Batch100
import Batch102
import Batch106
import Batch107
import Batch108
import Batch112
import Batch122
import Batch128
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
import Batch165
import Batch179
import Batch187
import Batch193
import Batch196
import Batch203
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
import Batch311
import Batch318
import Batch319
import Batch323
import Batch325
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x18
def keys : List Nat := [6343040115790611531, 1186934660833201914955, 2367526281550613218379, 3548117902268024521803, 4728709522985435825227, 5909301143702847128651, 7089892764420258432075, 9451076005855081038923, 10631667626572492342347, 11812259247289903645771, 12992850868007314949195, 14173442488724726252619, 15354034109442137556043, 16534625730159548859467, 18895808971594371466315, 20076400592311782769739, 21256992213029194073163, 22437583833746605376587, 23618175454464016680011, 24798767075181427983435, 25979358695898839286859, 28340541937333661893707, 29521133558051073197131, 30701725178768484500555, 33062908420203307107403, 34243500040920718410827, 35424091661638129714251, 37785274903072952321099, 40146458144507774927947, 42507641385942597534795, 44868824627377420141643, 47230007868812242748491, 49591191110247065355339, 51952374351681887962187, 54313557593116710569035, 56674740834551533175883, 59035924075986355782731, 61397107317421178389579, 63758290558856000996427, 66119473800290823603275, 68480657041725646210123, 70841840283160468816971, 73203023524595291423819, 75564206766030114030667, 80286573248899759244363, 85008939731769404458059, 89731306214639049671755, 94453672697508694885451, 99176039180378340099147, 103898405663247985312843, 108620772146117630526539, 113343138628987275740235, 118065505111856920953931, 122787871594726566167627, 127510238077596211381323, 132232604560465856595019, 136954971043335501808715, 141677337526205147022411, 146399704009074792236107, 151122070491944437449803, 155844436974814082663499, 170011536423423018304587, 174733902906292663518283, 188901002354901599159371, 193623368837771244373067, 207790468286380180014155, 212512834769249825227851, 226679934217858760868939, 231402300700728406082635, 245569400149337341723723, 250291766632206986937419, 264458866080815922578507, 269181232563685567792203, 283348332012294503433291, 288070698495164148646987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 130 (v := 6343040115790611531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 26 (v := 1186934660833201914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 177 (v := 2367526281550613218379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 40 (v := 3548117902268024521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 104 (v := 4728709522985435825227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 20 (v := 5909301143702847128651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 146 (v := 7089892764420258432075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 20 (v := 9451076005855081038923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 97 (v := 10631667626572492342347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 140 (v := 11812259247289903645771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 39 (v := 12992850868007314949195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 74 (v := 14173442488724726252619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 14 (v := 15354034109442137556043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 125 (v := 16534625730159548859467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 17 (v := 18895808971594371466315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 144 (v := 20076400592311782769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 145 (v := 21256992213029194073163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 140 (v := 22437583833746605376587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 181 (v := 23618175454464016680011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 187 (v := 24798767075181427983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 108 (v := 25979358695898839286859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 0 (v := 28340541937333661893707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 101 (v := 29521133558051073197131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 122 (v := 30701725178768484500555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 40 (v := 33062908420203307107403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 164 (v := 34243500040920718410827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 166 (v := 35424091661638129714251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 125 (v := 37785274903072952321099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 114 (v := 40146458144507774927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 22 (v := 42507641385942597534795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 114 (v := 44868824627377420141643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 72 (v := 47230007868812242748491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 138 (v := 49591191110247065355339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 76 (v := 51952374351681887962187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 46 (v := 54313557593116710569035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 150 (v := 56674740834551533175883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 21 (v := 59035924075986355782731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 120 (v := 61397107317421178389579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 67 (v := 63758290558856000996427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 117 (v := 66119473800290823603275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 11 (v := 68480657041725646210123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 92 (v := 70841840283160468816971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 154 (v := 73203023524595291423819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 175 (v := 75564206766030114030667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 92 (v := 80286573248899759244363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 149 (v := 85008939731769404458059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 63 (v := 89731306214639049671755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 112 (v := 94453672697508694885451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 14 (v := 99176039180378340099147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 77 (v := 103898405663247985312843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 148 (v := 108620772146117630526539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 124 (v := 113343138628987275740235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 116 (v := 118065505111856920953931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 99 (v := 122787871594726566167627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 161 (v := 127510238077596211381323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 138 (v := 132232604560465856595019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 145 (v := 136954971043335501808715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 152 (v := 141677337526205147022411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 30 (v := 146399704009074792236107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 51 (v := 151122070491944437449803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 83 (v := 155844436974814082663499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 135 (v := 170011536423423018304587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 26 (v := 174733902906292663518283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 110 (v := 188901002354901599159371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 155 (v := 193623368837771244373067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 54 (v := 207790468286380180014155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 134 (v := 212512834769249825227851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 78 (v := 226679934217858760868939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 71 (v := 231402300700728406082635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 3 (v := 245569400149337341723723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 175 (v := 250291766632206986937419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 119 (v := 264458866080815922578507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 157 (v := 269181232563685567792203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 86 (v := 283348332012294503433291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 142 (v := 288070698495164148646987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (240, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)])]
theorem walked : RowMask.check 6343040115790611531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6343040115790611531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6343040115790611531 keys moves eq walked)
end FjordLeaf3x18
namespace FjordLeaf3x19
def keys : List Nat := [6919500868094035019, 4729285983737739248715, 9451652466607384462411, 14174018949477029676107, 18896385432346674889803, 23618751915216320103499, 28341118398085965317195, 37785851363825255744587, 42508217846694900958283, 47230584329564546171979, 56675317295303836599371, 66120050261043127026763, 75564783226782417454155, 80287149709652062667851, 85009516192521707881547, 94454249158260998308939, 103898982124000288736331, 113343715089739579163723, 118066081572609224377419, 122788448055478869591115, 132233181021218160018507, 141677913986957450445899, 151122646952696740873291, 170012112884175321728075, 188901578815653902582859, 207791044747132483437643, 226680510678611064292427, 245569976610089645147211, 264459442541568226001995, 283348908473046806856779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 153 (v := 6919500868094035019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 123 (v := 4729285983737739248715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 36 (v := 9451652466607384462411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 86 (v := 14174018949477029676107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 40 (v := 18896385432346674889803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 5 (v := 23618751915216320103499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 16 (v := 28341118398085965317195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 143 (v := 37785851363825255744587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 36 (v := 42508217846694900958283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 87 (v := 47230584329564546171979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 160 (v := 56675317295303836599371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 126 (v := 66120050261043127026763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 1 (v := 75564783226782417454155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 106 (v := 80287149709652062667851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 156 (v := 85009516192521707881547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 126 (v := 94454249158260998308939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 83 (v := 103898982124000288736331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 136 (v := 113343715089739579163723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 126 (v := 118066081572609224377419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 106 (v := 122788448055478869591115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 143 (v := 132233181021218160018507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 156 (v := 141677913986957450445899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 74 (v := 151122646952696740873291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 158 (v := 170012112884175321728075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 127 (v := 188901578815653902582859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 64 (v := 207791044747132483437643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 96 (v := 226680510678611064292427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 15 (v := 245569976610089645147211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 129 (v := 264459442541568226001995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 91 (v := 283348908473046806856779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1344, [(7, 8), (11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 6919500868094035019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6919500868094035019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6919500868094035019 keys moves eq walked)
end FjordLeaf3x19
namespace FjordLeaf3x20
def keys : List Nat := [7495961620397458507, 1188087582337808761931, 2368679203055220065355, 4729862444490042672203, 5910454065207453975627, 7091045685924865279051, 9452228927359687885899, 10632820548077099189323, 11813412168794510492747, 14174595410229333099595, 15355187030946744403019, 16535778651664155706443, 18896961893098978313291, 20077553513816389616715, 21258145134533800920139, 23619328375968623526987, 24799919996686034830411, 25980511617403446133835, 28341694858838268740683, 29522286479555680044107, 30702878100273091347531, 33064061341707913954379, 35425244583142736561227, 37786427824577559168075, 40147611066012381774923, 42508794307447204381771, 44869977548882026988619, 47231160790316849595467, 49592344031751672202315, 51953527273186494809163, 54314710514621317416011, 56675893756056140022859, 59037076997490962629707, 61398260238925785236555, 63759443480360607843403, 66120626721795430450251, 68481809963230253057099, 70842993204665075663947, 73204176446099898270795, 75565359687534720877643, 80287726170404366091339, 85010092653274011305035, 89732459136143656518731, 94454825619013301732427, 99177192101882946946123, 103899558584752592159819, 108621925067622237373515, 113344291550491882587211, 118066658033361527800907, 122789024516231173014603, 127511390999100818228299, 132233757481970463441995, 136956123964840108655691, 141678490447709753869387, 146400856930579399083083, 151123223413449044296779, 153484406654883866903627, 170012689344927625151563, 172373872586362447758411, 188902155276406206006347, 191263338517841028613195, 207791621207884786861131, 210152804449319609467979, 226681087139363367715915, 245570553070841948570699, 264460019002320529425483, 283349484933799110280267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 186 (v := 7495961620397458507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 46 (v := 1188087582337808761931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 2 (v := 2368679203055220065355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 138 (v := 4729862444490042672203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 33 (v := 5910454065207453975627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 158 (v := 7091045685924865279051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 48 (v := 9452228927359687885899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 111 (v := 10632820548077099189323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 151 (v := 11813412168794510492747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 92 (v := 14174595410229333099595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 24 (v := 15355187030946744403019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 132 (v := 16535778651664155706443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 72 (v := 18896961893098978313291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 160 (v := 20077553513816389616715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 162 (v := 21258145134533800920139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 17 (v := 23619328375968623526987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 4 (v := 24799919996686034830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 118 (v := 25980511617403446133835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 25 (v := 28341694858838268740683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 112 (v := 29522286479555680044107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 132 (v := 30702878100273091347531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 48 (v := 33064061341707913954379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 169 (v := 35425244583142736561227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 172 (v := 37786427824577559168075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 126 (v := 40147611066012381774923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 51 (v := 42508794307447204381771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 122 (v := 44869977548882026988619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 96 (v := 47231160790316849595467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 147 (v := 49592344031751672202315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 83 (v := 51953527273186494809163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 49 (v := 54314710514621317416011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 171 (v := 56675893756056140022859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 29 (v := 59037076997490962629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 130 (v := 61398260238925785236555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 72 (v := 63759443480360607843403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 131 (v := 66120626721795430450251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 17 (v := 68481809963230253057099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 98 (v := 70842993204665075663947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 157 (v := 73204176446099898270795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 28 (v := 75565359687534720877643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 119 (v := 80287726170404366091339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 163 (v := 85010092653274011305035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 68 (v := 89732459136143656518731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 145 (v := 94454825619013301732427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 27 (v := 99177192101882946946123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 88 (v := 103899558584752592159819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 153 (v := 108621925067622237373515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 156 (v := 113344291550491882587211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 133 (v := 118066658033361527800907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 111 (v := 122789024516231173014603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 165 (v := 127511390999100818228299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 148 (v := 132233757481970463441995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 150 (v := 136956123964840108655691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 160 (v := 141678490447709753869387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 34 (v := 146400856930579399083083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 106 (v := 151123223413449044296779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 154 (v := 153484406654883866903627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 190 (v := 170012689344927625151563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 16 (v := 172373872586362447758411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 156 (v := 188902155276406206006347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 96 (v := 191263338517841028613195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 75 (v := 207791621207884786861131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 48 (v := 210152804449319609467979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 123 (v := 226681087139363367715915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 34 (v := 245570553070841948570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 146 (v := 264460019002320529425483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 96 (v := 283349484933799110280267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)])]
theorem walked : RowMask.check 7495961620397458507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7495961620397458507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7495961620397458507 keys moves eq walked)
end FjordLeaf3x20
