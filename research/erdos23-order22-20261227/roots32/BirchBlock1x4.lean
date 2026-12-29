import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch028
import Batch029
import Batch039
import Batch040
import Batch046
import Batch047
import Batch054
import Batch063
import Batch070
import Batch071
import Batch078
import Batch081
import Batch085
import Batch086
import Batch091
import Batch093
import Batch094
import Batch099
import Batch100
import Batch109
import Batch110
import Batch121
import Batch126
import Batch132
import Batch162
import Batch171
import Batch177
import Batch178
import Batch186
import Batch190
import Batch192
import Batch210
import Batch211
import Batch217
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch246
import Batch251
import Batch253
import Batch254
import Batch258
import Batch261
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch274
import Batch275
import Batch278
import Batch281
import Batch287
import Batch289
import Batch290
import Batch292
import Batch301
import Batch302
import Batch308
import Batch310
import Batch313
import Batch315
import Batch316
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf1x0
def keys : List Nat := [10442613376091211, 151115737894442022929483]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 35 (v := 10442613376091211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 163 (v := 151115737894442022929483) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 10442613376091211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10442613376091211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10442613376091211 keys moves eq walked)
end BirchLeaf1x0
namespace BirchLeaf1x1
def keys : List Nat := [298672989527802955, 1180890293706939106379, 2361481914424350409803, 3542073535141761713227, 4722665155859173016651, 7083848397293995623499, 9445031638728818230347, 10625623259446229533771, 14167398121598463444043, 18889764604468108657739, 20070356225185519961163, 21250947845902931264587, 22431539466620342568011, 23612131087337753871435, 25973314328772576478283, 28334497570207399085131, 29515089190924810388555, 37779230535946689512523, 40140413777381512119371, 42501597018816334726219, 44862780260251157333067, 75558162398903851222091, 76738754019621262525515, 80280528881773496435787, 85002895364643141649483, 86183486985360552952907, 89725261847512786863179, 113337094261861012931659, 118059460744730658145355, 151116026124818174641227, 152296617745535585944651, 153477209366252997248075, 154657800986970408551499, 155838392607687819854923, 158199575849122642461771, 160560759090557465068619, 161741350711274876372043, 165283125573427110282315, 170005492056296755496011, 171186083677014166799435, 172366675297731578102859, 173547266918448989406283, 174727858539166400709707, 177089041780601223316555, 179450225022036045923403, 180630816642753457226827, 188894957987775336350795, 191256141229210158957643, 193617324470644981564491, 195978507712079804171339, 226673889850732498060363, 227854481471449909363787, 231396256333602143274059, 236118622816471788487755, 237299214437189199791179, 264452821713689659769931, 269175188196559304983627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 90 (v := 298672989527802955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 54 (v := 1180890293706939106379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 89 (v := 2361481914424350409803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 9 (v := 3542073535141761713227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 173 (v := 4722665155859173016651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 186 (v := 7083848397293995623499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 102 (v := 9445031638728818230347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 109 (v := 10625623259446229533771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 7 (v := 14167398121598463444043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 121 (v := 18889764604468108657739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 166 (v := 20070356225185519961163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 64 (v := 21250947845902931264587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 74 (v := 22431539466620342568011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 69 (v := 23612131087337753871435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 142 (v := 25973314328772576478283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 184 (v := 28334497570207399085131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 184 (v := 29515089190924810388555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 189 (v := 37779230535946689512523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 52 (v := 40140413777381512119371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 32 (v := 42501597018816334726219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 127 (v := 44862780260251157333067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 49 (v := 75558162398903851222091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 124 (v := 76738754019621262525515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 88 (v := 80280528881773496435787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 119 (v := 85002895364643141649483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 124 (v := 86183486985360552952907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 135 (v := 89725261847512786863179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 183 (v := 113337094261861012931659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 99 (v := 118059460744730658145355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 28 (v := 151116026124818174641227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 21 (v := 152296617745535585944651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 139 (v := 153477209366252997248075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 172 (v := 154657800986970408551499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 149 (v := 155838392607687819854923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 10 (v := 158199575849122642461771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 73 (v := 160560759090557465068619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 97 (v := 161741350711274876372043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 60 (v := 165283125573427110282315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 53 (v := 170005492056296755496011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 147 (v := 171186083677014166799435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 79 (v := 172366675297731578102859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 136 (v := 173547266918448989406283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 187 (v := 174727858539166400709707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 70 (v := 177089041780601223316555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 25 (v := 179450225022036045923403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 29 (v := 180630816642753457226827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 0 (v := 188894957987775336350795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 167 (v := 191256141229210158957643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 96 (v := 193617324470644981564491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 55 (v := 195978507712079804171339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 156 (v := 226673889850732498060363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 115 (v := 227854481471449909363787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 18 (v := 231396256333602143274059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 122 (v := 236118622816471788487755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 90 (v := 237299214437189199791179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 13 (v := 264452821713689659769931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 38 (v := 269175188196559304983627) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 298672989527802955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 298672989527802955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 298672989527802955 keys moves eq walked)
end BirchLeaf1x1
namespace BirchLeaf1x2
def keys : List Nat := [586903365679514699, 1181178524083090818123, 2361770144800502121547, 4722953386235324728395, 7084136627670147335243, 9445319869104969942091, 14167686351974615155787, 18890052834844260369483, 21251236076279082976331, 23612419317713905583179, 25973602559148728190027, 28334785800583550796875, 37779518766322841224267, 40140702007757663831115, 42501885249192486437963, 44863068490627309044811, 75558450629280002933835, 80280817112149648147531, 85003183595019293361227, 89725550077888938574923, 113337382492237164643403, 118059748975106809857099, 151116314355194326352971, 153477497596629148959819, 155838680838063971566667, 158199864079498794173515, 160561047320933616780363, 165283413803803261994059, 170005780286672907207755, 172366963528107729814603, 174728146769542552421451, 177089330010977375028299, 179450513252412197635147, 188895246218151488062539, 191256429459586310669387, 193617612701021133276235, 195978795942455955883083, 226674178081108649772107, 231396544563978294985803, 236118911046847940199499, 264453109944065811481675, 269175476426935456695371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 139 (v := 586903365679514699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 100 (v := 1181178524083090818123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 136 (v := 2361770144800502121547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 24 (v := 4722953386235324728395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 29 (v := 7084136627670147335243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 142 (v := 9445319869104969942091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 34 (v := 14167686351974615155787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 157 (v := 18890052834844260369483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 89 (v := 21251236076279082976331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 97 (v := 23612419317713905583179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 159 (v := 25973602559148728190027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 27 (v := 28334785800583550796875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 39 (v := 37779518766322841224267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 74 (v := 40140702007757663831115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 67 (v := 42501885249192486437963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 146 (v := 44863068490627309044811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 92 (v := 75558450629280002933835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 126 (v := 80280817112149648147531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 139 (v := 85003183595019293361227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 147 (v := 89725550077888938574923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 19 (v := 113337382492237164643403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 122 (v := 118059748975106809857099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 76 (v := 151116314355194326352971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 185 (v := 153477497596629148959819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 191 (v := 155838680838063971566667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 44 (v := 158199864079498794173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 112 (v := 160561047320933616780363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 86 (v := 165283413803803261994059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 88 (v := 170005780286672907207755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 104 (v := 172366963528107729814603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 22 (v := 174728146769542552421451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 87 (v := 177089330010977375028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 59 (v := 179450513252412197635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 42 (v := 188895246218151488062539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 189 (v := 191256429459586310669387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 130 (v := 193617612701021133276235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 74 (v := 195978795942455955883083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 7 (v := 226674178081108649772107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 55 (v := 231396544563978294985803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 142 (v := 236118911046847940199499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 40 (v := 264453109944065811481675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 57 (v := 269175476426935456695371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (448, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1168, [(11, 12)]), (2496, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 586903365679514699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 586903365679514699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 586903365679514699 keys moves eq walked)
end BirchLeaf1x2
namespace BirchLeaf1x3
def keys : List Nat := [1163364117982938187, 2362346605552805545035, 4723529846987628151883, 9445896329857273365579, 14168262812726918579275, 18890629295596563792971, 23612995778466209006667, 28335362261335854220363, 37780095227075144647755, 42502461709944789861451, 75559027090032306357323, 80281393572901951571019, 85003760055771596784715, 89726126538641241998411, 113337958952989468066891, 118060325435859113280587, 151116890815946629776459, 155839257298816274990155, 160561623781685920203851, 165283990264555565417547, 170006356747425210631243, 174728723230294855844939, 179451089713164501058635, 188895822678903791486027, 193618189161773436699723, 226674754541860953195595, 231397121024730598409291, 236119487507600243622987, 240841853990469888836683, 264453686404818114905163, 269176052887687760118859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 21 (v := 1163364117982938187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 17 (v := 2362346605552805545035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 90 (v := 4723529846987628151883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 7 (v := 9445896329857273365579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 78 (v := 14168262812726918579275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 16 (v := 18890629295596563792971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 138 (v := 23612995778466209006667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 76 (v := 28335362261335854220363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 94 (v := 37780095227075144647755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 114 (v := 42502461709944789861451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 153 (v := 75559027090032306357323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 179 (v := 80281393572901951571019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 168 (v := 85003760055771596784715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 169 (v := 89726126538641241998411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 51 (v := 113337958952989468066891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 149 (v := 118060325435859113280587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 148 (v := 151116890815946629776459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 64 (v := 155839257298816274990155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 167 (v := 160561623781685920203851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 127 (v := 165283990264555565417547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 138 (v := 170006356747425210631243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 62 (v := 174728723230294855844939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 106 (v := 179451089713164501058635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 97 (v := 188895822678903791486027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 177 (v := 193618189161773436699723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 67 (v := 226674754541860953195595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 104 (v := 231397121024730598409291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 171 (v := 236119487507600243622987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 12 (v := 240841853990469888836683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 72 (v := 264453686404818114905163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 83 (v := 269176052887687760118859) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (2496, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1163364117982938187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1163364117982938187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1163364117982938187 keys moves eq walked)
end BirchLeaf1x3
namespace BirchLeaf1x4
def keys : List Nat := [1451594494134649931, 1182043215211545953355, 2362634835928957256779, 3543226456646368560203, 4723818077363779863627, 7085001318798602470475, 9446184560233425077323, 10626776180950836380747, 14168551043103070291019, 18890917525972715504715, 20071509146690126808139, 21252100767407538111563, 22432692388124949414987, 23613284008842360718411, 25974467250277183325259, 28335650491712005932107, 29516242112429417235531, 37780383457451296359499, 40141566698886118966347, 42502749940320941573195, 44863933181755764180043, 75559315320408458069067, 76739906941125869372491, 80281681803278103282763, 85004048286147748496459, 86184639906865159799883, 89726414769017393710155, 113338247183365619778635, 118060613666235264992331, 151117179046322781488203, 152297770667040192791627, 155839545529192426701899, 160561912012062071915595, 161742503632779483219019, 165284278494931717129291, 170006644977801362342987, 171187236598518773646411, 174729011460671007556683, 179451377943540652770379, 180631969564258064073803, 188896110909279943197771, 193618477392149588411467, 226675042772237104907339, 227855634392954516210763, 231397409255106750121035, 236119775737976395334731, 237300367358693806638155, 240842142220846040548427, 264453974635194266616907, 269176341118063911830603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 61 (v := 1451594494134649931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 155 (v := 1182043215211545953355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 55 (v := 2362634835928957256779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 59 (v := 3543226456646368560203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 128 (v := 4723818077363779863627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 84 (v := 7085001318798602470475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 41 (v := 9446184560233425077323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 143 (v := 10626776180950836380747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 104 (v := 14168551043103070291019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 46 (v := 18890917525972715504715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 191 (v := 20071509146690126808139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 122 (v := 21252100767407538111563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 88 (v := 22432692388124949414987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 163 (v := 23613284008842360718411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 186 (v := 25974467250277183325259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 106 (v := 28335650491712005932107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 16 (v := 29516242112429417235531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 127 (v := 37780383457451296359499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 110 (v := 40141566698886118966347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 142 (v := 42502749940320941573195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 179 (v := 44863933181755764180043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 185 (v := 75559315320408458069067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 148 (v := 76739906941125869372491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 14 (v := 80281681803278103282763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 183 (v := 85004048286147748496459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 135 (v := 86184639906865159799883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 181 (v := 89726414769017393710155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 70 (v := 113338247183365619778635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 164 (v := 118060613666235264992331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 188 (v := 151117179046322781488203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 57 (v := 152297770667040192791627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 102 (v := 155839545529192426701899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 9 (v := 160561912012062071915595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 117 (v := 161742503632779483219019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 153 (v := 165284278494931717129291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 168 (v := 170006644977801362342987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 165 (v := 171187236598518773646411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 87 (v := 174729011460671007556683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 136 (v := 179451377943540652770379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 43 (v := 180631969564258064073803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 130 (v := 188896110909279943197771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 13 (v := 193618477392149588411467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 99 (v := 226675042772237104907339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 132 (v := 227855634392954516210763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 131 (v := 231397409255106750121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 186 (v := 236119775737976395334731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 95 (v := 237300367358693806638155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 23 (v := 240842142220846040548427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 90 (v := 264453974635194266616907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 95 (v := 269176341118063911830603) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1451594494134649931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1451594494134649931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1451594494134649931 keys moves eq walked)
end BirchLeaf1x4
