import Batch000
import Batch001
import Batch011
import Batch012
import Batch013
import Batch018
import Batch019
import Batch025
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch045
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch071
import Batch078
import Batch081
import Batch085
import Batch086
import Batch091
import Batch092
import Batch094
import Batch099
import Batch101
import Batch104
import Batch105
import Batch108
import Batch110
import Batch118
import Batch119
import Batch126
import Batch131
import Batch135
import Batch136
import Batch141
import Batch144
import Batch162
import Batch163
import Batch174
import Batch177
import Batch178
import Batch185
import Batch195
import Batch200
import Batch202
import Batch205
import Batch229
import Batch230
import Batch240
import Batch242
import Batch246
import Batch250
import Batch251
import Batch253
import Batch254
import Batch258
import Batch259
import Batch261
import Batch263
import Batch264
import Batch270
import Batch272
import Batch274
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch289
import Batch290
import Batch292
import Batch293
import Batch296
import Batch302
import Batch309
import Batch310
import Batch316
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x3
def keys : List Nat := [888073622454207563, 591183883981159859275, 1181479694339865510987, 2362071315057276814411, 2952367125415982466123, 3542662935774688117835, 4723254556492099421259, 5903846177209510724683, 7084437797926922028107, 8265029418644333331531, 9445621039361744634955, 10035916849720450286667, 10626212660079155938379, 11806804280796567241803, 12397100091155272893515, 12987395901513978545227, 14167987522231389848651, 15348579142948801152075, 16529170763666212455499, 17709762384383623758923, 18890354005101035062347, 19480649815459740714059, 21251537246535857669195, 21841833056894563320907, 23612720487970680276043, 25973903729405502882891, 28335086970840325489739, 28925382781199031141451, 30696270212275148096587, 31286566022633853748299, 33057453453709970703435, 35418636695144793310283, 37779819936579615917131, 38370115746938321568843, 38960411557297027220555, 42502186419449261130827, 43682778040166672434251, 47224552902318906344523, 47814848712677611996235, 51946919385188551558219, 75558751799536777626699, 77919935040971600233547, 80281118282406422840395, 82642301523841245447243, 94448217731015358481483, 96809400972450181088331, 99170584213885003695179, 101531767455319826302027, 151116615525451101045835, 153477798766885923652683, 155838982008320746259531, 158200165249755568866379, 160561348491190391473227, 162922531732625214080075, 165283714974060036686923, 167644898215494859293771, 170006081456929681900619, 172367264698364504507467, 174728447939799327114315, 177089631181234149721163, 179450814422668972328011, 181811997664103794934859, 184173180905538617541707, 186534364146973440148555, 188895547388408262755403, 193617913871277907969099, 198340280354147553182795, 203062646837017198396491, 226674479251365424464971, 229035662492800247071819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 181 (v := 888073622454207563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 190 (v := 591183883981159859275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 136 (v := 1181479694339865510987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 178 (v := 2362071315057276814411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 88 (v := 2952367125415982466123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 41 (v := 3542662935774688117835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 62 (v := 4723254556492099421259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 186 (v := 5903846177209510724683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 65 (v := 7084437797926922028107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 7 (v := 8265029418644333331531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 179 (v := 9445621039361744634955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 39 (v := 10035916849720450286667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 130 (v := 10626212660079155938379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 62 (v := 11806804280796567241803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 106 (v := 12397100091155272893515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 145 (v := 12987395901513978545227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 61 (v := 14167987522231389848651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 131 (v := 15348579142948801152075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 6 (v := 16529170763666212455499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 1 (v := 17709762384383623758923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 184 (v := 18890354005101035062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 79 (v := 19480649815459740714059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 111 (v := 21251537246535857669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 48 (v := 21841833056894563320907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 121 (v := 23612720487970680276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 177 (v := 25973903729405502882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 59 (v := 28335086970840325489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 159 (v := 28925382781199031141451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 141 (v := 30696270212275148096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 75 (v := 31286566022633853748299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 103 (v := 33057453453709970703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 89 (v := 35418636695144793310283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 73 (v := 37779819936579615917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 166 (v := 38370115746938321568843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 157 (v := 38960411557297027220555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 96 (v := 42502186419449261130827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 171 (v := 43682778040166672434251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 173 (v := 47224552902318906344523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 16 (v := 47814848712677611996235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 156 (v := 51946919385188551558219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 129 (v := 75558751799536777626699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 112 (v := 77919935040971600233547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 160 (v := 80281118282406422840395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 0 (v := 82642301523841245447243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 72 (v := 94448217731015358481483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 185 (v := 96809400972450181088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 64 (v := 99170584213885003695179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 25 (v := 101531767455319826302027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 116 (v := 151116615525451101045835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 33 (v := 153477798766885923652683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 36 (v := 155838982008320746259531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 79 (v := 158200165249755568866379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 147 (v := 160561348491190391473227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 105 (v := 162922531732625214080075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 110 (v := 165283714974060036686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 117 (v := 167644898215494859293771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 114 (v := 170006081456929681900619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 126 (v := 172367264698364504507467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 45 (v := 174728447939799327114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 105 (v := 177089631181234149721163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 89 (v := 179450814422668972328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 152 (v := 181811997664103794934859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 152 (v := 184173180905538617541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 130 (v := 186534364146973440148555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 76 (v := 188895547388408262755403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 159 (v := 193617913871277907969099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 77 (v := 198340280354147553182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 151 (v := 203062646837017198396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 43 (v := 226674479251365424464971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 56 (v := 229035662492800247071819) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (152, [(11, 12)]), (184, [(11, 12)]), (536, [(11, 12)]), (656, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (9, 10), (10, 12)]), (664, [(11, 12)]), (720, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (9, 10), (10, 12)]), (3136, [(0, 10), (1, 3), (2, 4), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (8, 11), (9, 12), (11, 12)]), (3168, [(0, 10), (1, 3), (2, 4), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (8, 11), (9, 12), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 3), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (9, 10), (10, 12), (11, 12)]), (3360, [(0, 10), (1, 4), (2, 3), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (9, 10), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 3), (2, 4), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (8, 11), (9, 12), (11, 12)]), (3424, [(0, 10), (1, 3), (2, 4), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (8, 11), (9, 12), (11, 12)])]
theorem walked : RowMask.check 888073622454207563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 888073622454207563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 888073622454207563 keys moves eq walked)
end EmberLeaf2x3
namespace EmberLeaf2x4
def keys : List Nat := [1176303998605919307, 2362359545433428526155, 4723542786868251133003, 9445909269737896346699, 14168275752607541560395, 18890642235477186774091, 23613008718346831987787, 28335375201216477201483, 33057741684086122415179, 37780108166955767628875, 42502474649825412842571, 47224841132695058056267, 51947207615564703269963, 75559040029912929338443, 80281406512782574552139, 94448505961391510193227, 99170872444261155406923, 151116903755827252757579, 155839270238696897971275, 160561636721566543184971, 165284003204436188398667, 170006369687305833612363, 174728736170175478826059, 179451102653045124039755, 184173469135914769253451, 188895835618784414467147, 193618202101654059680843, 198340568584523704894539, 226674767481741576176715, 231397133964611221390411, 245564233413220157031499, 250286599896089802245195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 35 (v := 1176303998605919307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 31 (v := 2362359545433428526155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 103 (v := 4723542786868251133003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 20 (v := 9445909269737896346699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 84 (v := 14168275752607541560395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 27 (v := 18890642235477186774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 148 (v := 23613008718346831987787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 86 (v := 28335375201216477201483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 116 (v := 33057741684086122415179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 107 (v := 37780108166955767628875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 124 (v := 42502474649825412842571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 5 (v := 47224841132695058056267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 168 (v := 51947207615564703269963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 166 (v := 75559040029912929338443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 189 (v := 80281406512782574552139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 91 (v := 94448505961391510193227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 78 (v := 99170872444261155406923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 162 (v := 151116903755827252757579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 77 (v := 155839270238696897971275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 180 (v := 160561636721566543184971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 133 (v := 165284003204436188398667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 149 (v := 170006369687305833612363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 72 (v := 174728736170175478826059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 116 (v := 179451102653045124039755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 165 (v := 184173469135914769253451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 110 (v := 188895835618784414467147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 187 (v := 193618202101654059680843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 101 (v := 198340568584523704894539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 80 (v := 226674767481741576176715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 114 (v := 231397133964611221390411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 184 (v := 245564233413220157031499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 103 (v := 250286599896089802245195) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (2752, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1176303998605919307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1176303998605919307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1176303998605919307 keys moves eq walked)
end EmberLeaf2x4
namespace EmberLeaf2x5
def keys : List Nat := [1464534374757631051, 591760344733463282763, 1182056155092168934475, 2362647775809580237899, 2952943586168285889611, 3543239396526991541323, 4723831017244402844747, 5904422637961814148171, 7085014258679225451595, 8265605879396636755019, 9446197500114048058443, 10036493310472753710155, 10626789120831459361867, 11807380741548870665291, 12987972362266281968715, 14168563982983693272139, 15349155603701104575563, 16529747224418515878987, 17710338845135927182411, 18890930465853338485835, 19481226276212044137547, 21252113707288161092683, 23613296948722983699531, 25974480190157806306379, 28335663431592628913227, 28925959241951334564939, 30696846673027451520075, 33058029914462274126923, 35419213155897096733771, 37780396397331919340619, 38370692207690624992331, 38960988018049330644043, 42502762880201564554315, 43683354500918975857739, 47225129363071209768011, 47815425173429915419723, 51947495845940854981707, 75559328260289081050187, 77920511501723903657035, 80281694743158726263883, 82642877984593548870731, 94448794191767661904971, 96809977433202484511819, 99171160674637307118667, 101532343916072129725515, 151117191986203404469323, 152297783606920815772747, 155839558469073049683019, 157020150089790460986443, 160561924951942694896715, 161742516572660106200139, 165284291434812340110411, 166464883055529751413835, 170006657917681985324107, 174729024400551630537803, 179451390883421275751499, 184173757366290920965195, 188896123849160566178891, 190076715469877977482315, 193618490332030211392587, 194799081952747622696011, 198340856814899856606283, 226675055712117727888459, 231397422194987373102155, 245564521643596308743243, 250286888126465953956939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 72 (v := 1464534374757631051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 16 (v := 591760344733463282763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 166 (v := 1182056155092168934475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 65 (v := 2362647775809580237899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 101 (v := 2952943586168285889611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 69 (v := 3543239396526991541323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 139 (v := 4723831017244402844747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 19 (v := 5904422637961814148171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 94 (v := 7085014258679225451595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 24 (v := 8265605879396636755019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 52 (v := 9446197500114048058443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 45 (v := 10036493310472753710155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 149 (v := 10626789120831459361867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 87 (v := 11807380741548870665291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 158 (v := 12987972362266281968715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 111 (v := 14168563982983693272139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 144 (v := 15349155603701104575563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 29 (v := 16529747224418515878987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 11 (v := 17710338845135927182411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 55 (v := 18890930465853338485835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 84 (v := 19481226276212044137547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 131 (v := 21252113707288161092683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 172 (v := 23613296948722983699531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 3 (v := 25974480190157806306379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 114 (v := 28335663431592628913227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 161 (v := 28925959241951334564939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 162 (v := 30696846673027451520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 136 (v := 33058029914462274126923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 107 (v := 35419213155897096733771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 138 (v := 37780396397331919340619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 181 (v := 38370692207690624992331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 166 (v := 38960988018049330644043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 153 (v := 42502762880201564554315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 174 (v := 43683354500918975857739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 30 (v := 47225129363071209768011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 21 (v := 47815425173429915419723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 184 (v := 51947495845940854981707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 3 (v := 75559328260289081050187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 122 (v := 77920511501723903657035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 23 (v := 80281694743158726263883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 9 (v := 82642877984593548870731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 105 (v := 94448794191767661904971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 191 (v := 96809977433202484511819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 90 (v := 99171160674637307118667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 30 (v := 101532343916072129725515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 7 (v := 151117191986203404469323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 68 (v := 152297783606920815772747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 113 (v := 155839558469073049683019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 40 (v := 157020150089790460986443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 20 (v := 160561924951942694896715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 123 (v := 161742516572660106200139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 160 (v := 165284291434812340110411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 22 (v := 166464883055529751413835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 177 (v := 170006657917681985324107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 96 (v := 174729024400551630537803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 144 (v := 179451390883421275751499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 185 (v := 184173757366290920965195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 141 (v := 188896123849160566178891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 107 (v := 190076715469877977482315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 24 (v := 193618490332030211392587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 17 (v := 194799081952747622696011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 126 (v := 198340856814899856606283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 108 (v := 226675055712117727888459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 137 (v := 231397422194987373102155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 6 (v := 245564521643596308743243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 115 (v := 250286888126465953956939) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (296, [(11, 12)]), (424, [(11, 12)]), (536, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (720, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)]), (2704, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 11), (10, 12), (11, 12)]), (2768, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1464534374757631051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1464534374757631051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1464534374757631051 keys moves eq walked)
end EmberLeaf2x5
