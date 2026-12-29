import Batch007
import Batch012
import Batch016
import Batch022
import Batch023
import Batch025
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch051
import Batch054
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch075
import Batch080
import Batch083
import Batch086
import Batch088
import Batch091
import Batch093
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch108
import Batch109
import Batch115
import Batch119
import Batch123
import Batch129
import Batch134
import Batch138
import Batch139
import Batch141
import Batch143
import Batch167
import Batch171
import Batch173
import Batch180
import Batch181
import Batch184
import Batch188
import Batch190
import Batch191
import Batch197
import Batch200
import Batch203
import Batch204
import Batch206
import Batch207
import Batch208
import Batch214
import Batch216
import Batch219
import Batch222
import Batch223
import Batch235
import Batch241
import Batch248
import Batch250
import Batch256
import Batch258
import Batch262
import Batch263
import Batch267
import Batch270
import Batch273
import Batch274
import Batch276
import Batch277
import Batch278
import Batch280
import Batch307
import Batch309
import Batch312
import Batch313
import Batch314
import Batch315
import Batch318
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x38
def keys : List Nat := [19600951184984573003, 2380784192619807179851, 4741967434054629786699, 9464333916924275000395, 14186700399793920214091, 18909066882663565427787, 23631433365533210641483, 28353799848402855855179, 33076166331272501068875, 37798532814142146282571, 40159716055576968889419, 42520899297011791496267, 47243265779881436709963, 75577464677099307992139, 80299831159968953205835, 85022197642838598419531, 94466930608577888846923, 99189297091447534060619, 103911663574317179274315, 113356396540056469701707, 118078763022926114915403, 122801129505795760129099, 151135328403013631411275, 155857694885883276624971, 160580061368752921838667, 165302427851622567052363, 170024794334492212266059, 174747160817361857479755, 179469527300231502693451, 184191893783101147907147, 226693192128927954830411, 231415558611797600044107, 236137925094667245257803, 245582658060406535685195, 250305024543276180898891, 255027391026145826112587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 12 (v := 19600951184984573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 185 (v := 2380784192619807179851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 69 (v := 4741967434054629786699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 14 (v := 9464333916924275000395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 52 (v := 14186700399793920214091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 25 (v := 18909066882663565427787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 162 (v := 23631433365533210641483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 73 (v := 28353799848402855855179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 133 (v := 33076166331272501068875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 99 (v := 37798532814142146282571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 164 (v := 40159716055576968889419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 130 (v := 42520899297011791496267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 185 (v := 47243265779881436709963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 125 (v := 75577464677099307992139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 188 (v := 80299831159968953205835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 130 (v := 85022197642838598419531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 153 (v := 94466930608577888846923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 124 (v := 99189297091447534060619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 185 (v := 103911663574317179274315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 77 (v := 113356396540056469701707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 92 (v := 118078763022926114915403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 43 (v := 122801129505795760129099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 82 (v := 151135328403013631411275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 108 (v := 155857694885883276624971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 99 (v := 160580061368752921838667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 87 (v := 165302427851622567052363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 83 (v := 170024794334492212266059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 56 (v := 174747160817361857479755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 185 (v := 179469527300231502693451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 35 (v := 184191893783101147907147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 7 (v := 226693192128927954830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 53 (v := 231415558611797600044107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 190 (v := 236137925094667245257803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 73 (v := 245582658060406535685195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 189 (v := 250305024543276180898891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 29 (v := 255027391026145826112587) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 19600951184984573003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19600951184984573003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19600951184984573003 keys moves eq walked)
end FjordLeaf4x38
namespace FjordLeaf4x39
def keys : List Nat := [19889181561136284747, 610184991919841936459, 1200480802278547588171, 2381072422995958891595, 2971368233354664543307, 3561664043713370195019, 4742255664430781498443, 5922847285148192801867, 7103438905865604105291, 8284030526583015408715, 9464622147300426712139, 10054917957659132363851, 10645213768017838015563, 11825805388735249318987, 13006397009452660622411, 14186988630170071925835, 15367580250887483229259, 16548171871604894532683, 18909355113039717139531, 20089946733757128442955, 21270538354474539746379, 22451129975191951049803, 23631721595909362353227, 24812313216626773656651, 25992904837344184960075, 27173496458061596263499, 28354088078779007566923, 29534679699496418870347, 30715271320213830173771, 31895862940931241477195, 33076454561648652780619, 34257046182366064084043, 35437637803083475387467, 37798821044518297994315, 38389116854877003646027, 40160004285953120601163, 42521187527387943208011, 44882370768822765814859, 47243554010257588421707, 47833849820616294073419, 49604737251692411028555, 75577752907475459703883, 76168048717834165355595, 76758344528192871007307, 80300119390345104917579, 81480711011062516221003, 85022485873214750131275, 85612781683573455782987, 86203077493932161434699, 94467218838954040558667, 95647810459671451862091, 99189585321823685772363, 100370176942541097075787, 103911951804693330986059, 105092543425410742289483, 113356684770432621413451, 113946980580791327065163, 118079051253302266627147, 122801417736171911840843, 123391713546530617492555, 151135616633389783123019, 152316208254107194426443, 155857983116259428336715, 157038574736976839640139, 160580349599129073550411, 161760941219846484853835, 165302716081998718764107, 166483307702716130067531, 170025082564868363977803, 171205674185585775281227, 174747449047738009191499, 175928040668455420494923, 179469815530607654405195, 180650407151325065708619, 184192182013477299618891, 226693480359304106542155, 227874071980021517845579, 231415846842173751755851, 232596438462891163059275, 236138213325043396969547, 237318804945760808272971, 245582946290782687396939, 246763537911500098700363, 250305312773652332610635, 255027679256521977824331, 256208270877239389127755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 36 (v := 19889181561136284747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 129 (v := 610184991919841936459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 108 (v := 1200480802278547588171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 17 (v := 2381072422995958891595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 147 (v := 2971368233354664543307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 182 (v := 3561664043713370195019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 92 (v := 4742255664430781498443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 155 (v := 5922847285148192801867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 191 (v := 7103438905865604105291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 190 (v := 8284030526583015408715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 35 (v := 9464622147300426712139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 73 (v := 10054917957659132363851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 33 (v := 10645213768017838015563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 2 (v := 11825805388735249318987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 108 (v := 13006397009452660622411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 65 (v := 14186988630170071925835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 77 (v := 15367580250887483229259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 46 (v := 16548171871604894532683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 43 (v := 18909355113039717139531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 78 (v := 20089946733757128442955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 189 (v := 21270538354474539746379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 7 (v := 22451129975191951049803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 177 (v := 23631721595909362353227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 53 (v := 24812313216626773656651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 0 (v := 25992904837344184960075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 142 (v := 27173496458061596263499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 91 (v := 28354088078779007566923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 179 (v := 29534679699496418870347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 84 (v := 30715271320213830173771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 191 (v := 31895862940931241477195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 140 (v := 33076454561648652780619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 3 (v := 34257046182366064084043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 33 (v := 35437637803083475387467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 119 (v := 37798821044518297994315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 87 (v := 38389116854877003646027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 183 (v := 40160004285953120601163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 149 (v := 42521187527387943208011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 60 (v := 44882370768822765814859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 9 (v := 47243554010257588421707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 33 (v := 47833849820616294073419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 96 (v := 49604737251692411028555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 148 (v := 75577752907475459703883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 79 (v := 76168048717834165355595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 96 (v := 76758344528192871007307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 17 (v := 80300119390345104917579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 67 (v := 81480711011062516221003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 140 (v := 85022485873214750131275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 105 (v := 85612781683573455782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 47 (v := 86203077493932161434699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 162 (v := 94467218838954040558667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 87 (v := 95647810459671451862091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 132 (v := 99189585321823685772363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 171 (v := 100370176942541097075787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 1 (v := 103911951804693330986059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 111 (v := 105092543425410742289483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 88 (v := 113356684770432621413451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 89 (v := 113946980580791327065163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 102 (v := 118079051253302266627147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 48 (v := 122801417736171911840843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 36 (v := 123391713546530617492555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 106 (v := 151135616633389783123019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 21 (v := 152316208254107194426443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 131 (v := 155857983116259428336715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 129 (v := 157038574736976839640139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 119 (v := 160580349599129073550411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 178 (v := 161760941219846484853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 99 (v := 165302716081998718764107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 41 (v := 166483307702716130067531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 101 (v := 170025082564868363977803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 30 (v := 171205674185585775281227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 71 (v := 174747449047738009191499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 41 (v := 175928040668455420494923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 10 (v := 179469815530607654405195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 71 (v := 180650407151325065708619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 42 (v := 184192182013477299618891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 30 (v := 226693480359304106542155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 6 (v := 227874071980021517845579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 74 (v := 231415846842173751755851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 2 (v := 232596438462891163059275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 7 (v := 236138213325043396969547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 109 (v := 237318804945760808272971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 81 (v := 245582946290782687396939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 13 (v := 246763537911500098700363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 3 (v := 250305312773652332610635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 37 (v := 255027679256521977824331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 95 (v := 256208270877239389127755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 8), (6, 8), (7, 9), (8, 11), (9, 12), (10, 11), (11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (9, 12), (10, 11), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3408, [(0, 12), (1, 8), (2, 6), (3, 11), (5, 10), (6, 11), (7, 8), (8, 9), (9, 12), (10, 11)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 19889181561136284747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19889181561136284747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19889181561136284747 keys moves eq walked)
end FjordLeaf4x39
