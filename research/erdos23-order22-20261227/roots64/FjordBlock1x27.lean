import Batch007
import Batch012
import Batch016
import Batch023
import Batch028
import Batch033
import Batch036
import Batch038
import Batch043
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch075
import Batch097
import Batch100
import Batch103
import Batch105
import Batch106
import Batch108
import Batch109
import Batch115
import Batch116
import Batch119
import Batch124
import Batch129
import Batch131
import Batch134
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch168
import Batch171
import Batch173
import Batch181
import Batch183
import Batch184
import Batch188
import Batch189
import Batch191
import Batch193
import Batch194
import Batch198
import Batch207
import Batch208
import Batch210
import Batch214
import Batch216
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch235
import Batch236
import Batch241
import Batch243
import Batch245
import Batch256
import Batch258
import Batch260
import Batch261
import Batch267
import Batch277
import Batch278
import Batch279
import Batch307
import Batch309
import Batch315
import Batch318
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x25
def keys : List Nat := [20753925604678599755, 4743120408474323813451, 9465486891343969027147, 28354952822822549881931, 37799685788561840309323, 42522052271431485523019, 47244418754301130736715, 66133884685779711591499, 75578617651519002018891, 80300984134388647232587, 85023350617258292446283, 103912816548736873301067, 113357549514476163728459, 122802282480215454155851, 141691748411694035010635, 151136481377433325438027, 160581214343172615865419, 179470680274651196720203, 226694345103347648857163, 236139078069086939284555, 255028544000565520139339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 63 (v := 20753925604678599755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 115 (v := 4743120408474323813451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 58 (v := 9465486891343969027147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 113 (v := 28354952822822549881931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 140 (v := 37799685788561840309323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 167 (v := 42522052271431485523019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 27 (v := 47244418754301130736715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 63 (v := 66133884685779711591499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 172 (v := 75578617651519002018891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 39 (v := 80300984134388647232587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 153 (v := 85023350617258292446283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 13 (v := 103912816548736873301067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 93 (v := 113357549514476163728459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 52 (v := 122802282480215454155851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 19 (v := 141691748411694035010635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 129 (v := 151136481377433325438027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 139 (v := 160581214343172615865419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 29 (v := 179470680274651196720203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 48 (v := 226694345103347648857163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 19 (v := 236139078069086939284555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 48 (v := 255028544000565520139339) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 20753925604678599755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20753925604678599755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20753925604678599755 keys moves eq walked)
end FjordLeaf1x25
namespace FjordLeaf1x26
def keys : List Nat := [21042155980830311499, 611337966339535963211, 1201633776698241614923, 2382225397415652918347, 3562817018133064221771, 4743408638850475525195, 5333704449209181176907, 5924000259567886828619, 7104591880285298132043, 8285183501002709435467, 9465775121720120738891, 10646366742437532042315, 11826958363154943345739, 13007549983872354649163, 14188141604589765952587, 15368733225307177256011, 16549324846024588559435, 17729916466741999862859, 28355241053198701593675, 29535832673916112897099, 30716424294633524200523, 31897015915350935503947, 33077607536068346807371, 34258199156785758110795, 35438790777503169414219, 36619382398220580717643, 37799974018937992021067, 38390269829296697672779, 40161157260372814627915, 42522340501807637234763, 43112636312166342886475, 44883523743242459841611, 47244706984677282448459, 49605890226112105055307, 51967073467546927662155, 54328256708981750269003, 66134172916155863303243, 68495356157590685910091, 70856539399025508516939, 73217722640460331123787, 75578905881895153730635, 76169201692253859382347, 76759497502612565034059, 80301272364764798944331, 80891568175123504596043, 81481863985482210247755, 85023638847634444158027, 86204230468351855461451, 89746005330504089371723, 90926596951221500675147, 103913104779113025012811, 105093696399830436316235, 108635471261982670226507, 109816062882700081529931, 113357837744852315440203, 113948133555211021091915, 118080204227721960653899, 122802570710591605867595, 127524937193461251081291, 141692036642070186722379, 146414403124939831936075, 151136769607809477149771, 152317361228526888453195, 153497952849244299756619, 154678544469961711060043, 160581502573548767577163, 161762094194266178880587, 162942685814983590184011, 164123277435701001487435, 179470968505027348431947, 180651560125744759735371, 181832151746462171038795, 183012743367179582342219, 226694633333723800568907, 227875224954441211872331, 236139366299463090996299, 237319957920180502299723, 255028832230941671851083, 256209423851659083154507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 100 (v := 21042155980830311499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 140 (v := 611337966339535963211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 130 (v := 1201633776698241614923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 38 (v := 2382225397415652918347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 12 (v := 3562817018133064221771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 149 (v := 4743408638850475525195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 113 (v := 5333704449209181176907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 174 (v := 5924000259567886828619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 17 (v := 7104591880285298132043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 8 (v := 8285183501002709435467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 92 (v := 9465775121720120738891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 44 (v := 10646366742437532042315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 20 (v := 11826958363154943345739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 115 (v := 13007549983872354649163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 81 (v := 14188141604589765952587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 85 (v := 15368733225307177256011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 60 (v := 16549324846024588559435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 72 (v := 17729916466741999862859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 137 (v := 28355241053198701593675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 187 (v := 29535832673916112897099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 98 (v := 30716424294633524200523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 5 (v := 31897015915350935503947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 152 (v := 33077607536068346807371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 9 (v := 34258199156785758110795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 43 (v := 35438790777503169414219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 145 (v := 36619382398220580717643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 165 (v := 37799974018937992021067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 95 (v := 38390269829296697672779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 8 (v := 40161157260372814627915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 186 (v := 42522340501807637234763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 145 (v := 43112636312166342886475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 74 (v := 44883523743242459841611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 48 (v := 47244706984677282448459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 108 (v := 49605890226112105055307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 4 (v := 51967073467546927662155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 110 (v := 54328256708981750269003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 71 (v := 66134172916155863303243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 81 (v := 68495356157590685910091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 166 (v := 70856539399025508516939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 189 (v := 73217722640460331123787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 17 (v := 75578905881895153730635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 81 (v := 76169201692253859382347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 105 (v := 76759497502612565034059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 71 (v := 80301272364764798944331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 37 (v := 80891568175123504596043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 75 (v := 81481863985482210247755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 171 (v := 85023638847634444158027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 48 (v := 86204230468351855461451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 151 (v := 89746005330504089371723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 110 (v := 90926596951221500675147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 20 (v := 103913104779113025012811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 112 (v := 105093696399830436316235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 22 (v := 108635471261982670226507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 139 (v := 109816062882700081529931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 110 (v := 113357837744852315440203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 91 (v := 113948133555211021091915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 105 (v := 118080204227721960653899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 58 (v := 122802570710591605867595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 22 (v := 127524937193461251081291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 23 (v := 141692036642070186722379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 71 (v := 146414403124939831936075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 166 (v := 151136769607809477149771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 34 (v := 152317361228526888453195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 131 (v := 153497952849244299756619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 73 (v := 154678544469961711060043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 173 (v := 160581502573548767577163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 185 (v := 161762094194266178880587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 65 (v := 162942685814983590184011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 20 (v := 164123277435701001487435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 53 (v := 179470968505027348431947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 76 (v := 180651560125744759735371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 19 (v := 181832151746462171038795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 90 (v := 183012743367179582342219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 85 (v := 226694633333723800568907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 8 (v := 227875224954441211872331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 37 (v := 236139366299463090996299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 110 (v := 237319957920180502299723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 55 (v := 255028832230941671851083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 96 (v := 256209423851659083154507) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1048, [(11, 12)]), (1112, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)])]
theorem walked : RowMask.check 21042155980830311499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21042155980830311499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21042155980830311499 keys moves eq walked)
end FjordLeaf1x26
namespace FjordLeaf1x27
def keys : List Nat := [23059768613892293707, 9467792734353182721099, 18912525700092473148491, 37801991631571054003275, 47246724597310344430667, 56691457563049634858059, 75580923494528215712843, 85025656460267506140235, 94470389426006796567627, 113359855357485377422411, 151138787220442539131979, 170028253151921119986763, 226696650946356862551115, 245586116877835443405899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 154 (v := 23059768613892293707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 140 (v := 9467792734353182721099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 133 (v := 18912525700092473148491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 19 (v := 37801991631571054003275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 90 (v := 47246724597310344430667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 143 (v := 56691457563049634858059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 70 (v := 75580923494528215712843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 12 (v := 85025656460267506140235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 24 (v := 94470389426006796567627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 129 (v := 113359855357485377422411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 23 (v := 151138787220442539131979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 183 (v := 170028253151921119986763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 134 (v := 226696650946356862551115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 126 (v := 245586116877835443405899) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 23059768613892293707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23059768613892293707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23059768613892293707 keys moves eq walked)
end FjordLeaf1x27
