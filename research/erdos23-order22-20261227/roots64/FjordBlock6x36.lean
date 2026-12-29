import Batch006
import Batch016
import Batch022
import Batch033
import Batch038
import Batch042
import Batch050
import Batch056
import Batch059
import Batch065
import Batch067
import Batch069
import Batch097
import Batch100
import Batch103
import Batch106
import Batch107
import Batch109
import Batch114
import Batch115
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch145
import Batch147
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch180
import Batch188
import Batch193
import Batch206
import Batch209
import Batch214
import Batch219
import Batch222
import Batch224
import Batch226
import Batch227
import Batch228
import Batch234
import Batch243
import Batch285
import Batch288
import Batch306
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x34
def keys : List Nat := [16142661798716277835, 4738509144668361491531, 9460875627538006705227, 14183242110407651918923, 28350341559016587560011, 33072708041886232773707, 37795074524755877987403, 42517441007625523201099, 47239807490495168414795, 51962173973364813628491, 66129273421973749269579, 75574006387713039696971, 80296372870582684910667, 85018739353452330124363, 89741105836321975338059, 103908205284930910979147, 113352938250670201406539, 118075304733539846620235, 122797671216409491833931, 127520037699279137047627, 141687137147888072688715, 151131870113627363116107, 188910801976584524825675, 226689733839541686535243, 264468665702498848244811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 61 (v := 16142661798716277835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 13 (v := 4738509144668361491531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 147 (v := 9460875627538006705227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 12 (v := 14183242110407651918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 21 (v := 28350341559016587560011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 101 (v := 33072708041886232773707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 182 (v := 37795074524755877987403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 82 (v := 42517441007625523201099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 134 (v := 47239807490495168414795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 153 (v := 51962173973364813628491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 7 (v := 66129273421973749269579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 3 (v := 75574006387713039696971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 140 (v := 80296372870582684910667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 89 (v := 85018739353452330124363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 112 (v := 89741105836321975338059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 155 (v := 103908205284930910979147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 39 (v := 113352938250670201406539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 71 (v := 118075304733539846620235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 21 (v := 122797671216409491833931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 2 (v := 127520037699279137047627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 189 (v := 141687137147888072688715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 145 (v := 151131870113627363116107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 141 (v := 188910801976584524825675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 87 (v := 226689733839541686535243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 173 (v := 264468665702498848244811) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1472, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 16142661798716277835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16142661798716277835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16142661798716277835 keys moves eq walked)
end FjordLeaf6x34
namespace FjordLeaf6x35
def keys : List Nat := [16719122551019701323, 1197310743268431004747, 2377902363985842308171, 4739085605420664915019, 5919677226138076218443, 7100268846855487521867, 9461452088290310128715, 10642043709007721432139, 11822635329725132735563, 14183818571159955342411, 15364410191877366645835, 16545001812594777949259, 28350918019768890983499, 29531509640486302286923, 30712101261203713590347, 33073284502638536197195, 34253876123355947500619, 35434467744073358804043, 37795650985508181410891, 40156834226943004017739, 42518017468377826624587, 44879200709812649231435, 47240383951247471838283, 49601567192682294445131, 51962750434117117051979, 54323933675551939658827, 66129849882726052693067, 68491033124160875299915, 70852216365595697906763, 73213399607030520513611, 75574582848465343120459, 80296949331334988334155, 85019315814204633547851, 89741682297074278761547, 103908781745683214402635, 108631148228552859616331, 113353514711422504830027, 118075881194292150043723, 122798247677161795257419, 127520614160031440471115, 141687713608640376112203, 146410080091510021325899, 151132446574379666539595, 153493629815814489146443, 188911378437336828249163, 191272561678771650856011, 226690310300293989958731, 264469242163251151668299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 79 (v := 16719122551019701323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 51 (v := 1197310743268431004747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 115 (v := 2377902363985842308171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 20 (v := 4739085605420664915019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 129 (v := 5919677226138076218443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 137 (v := 7100268846855487521867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 154 (v := 9461452088290310128715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 3 (v := 10642043709007721432139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 151 (v := 11822635329725132735563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 17 (v := 14183818571159955342411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 59 (v := 15364410191877366645835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 11 (v := 16545001812594777949259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 26 (v := 28350918019768890983499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 158 (v := 29531509640486302286923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 48 (v := 30712101261203713590347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 106 (v := 33073284502638536197195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 181 (v := 34253876123355947500619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 3 (v := 35434467744073358804043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 6 (v := 37795650985508181410891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 115 (v := 40156834226943004017739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 89 (v := 42518017468377826624587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 22 (v := 44879200709812649231435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 141 (v := 47240383951247471838283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 62 (v := 49601567192682294445131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 158 (v := 51962750434117117051979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 77 (v := 54323933675551939658827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 12 (v := 66129849882726052693067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 49 (v := 68491033124160875299915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 136 (v := 70852216365595697906763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 171 (v := 73213399607030520513611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 15 (v := 75574582848465343120459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 146 (v := 80296949331334988334155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 95 (v := 85019315814204633547851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 117 (v := 89741682297074278761547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 160 (v := 103908781745683214402635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 186 (v := 108631148228552859616331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 48 (v := 113353514711422504830027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 76 (v := 118075881194292150043723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 26 (v := 122798247677161795257419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 6 (v := 127520614160031440471115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 1 (v := 141687713608640376112203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 59 (v := 146410080091510021325899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 160 (v := 151132446574379666539595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 84 (v := 153493629815814489146443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 156 (v := 188911378437336828249163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 163 (v := 191272561678771650856011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 97 (v := 226690310300293989958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 180 (v := 264469242163251151668299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 16719122551019701323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16719122551019701323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16719122551019701323 keys moves eq walked)
end FjordLeaf6x35
namespace FjordLeaf6x36
def keys : List Nat := [17295583303323124811, 2378478824738145731659, 4739662066172968338507, 7100845307607790945355, 9462028549042613552203, 11823211790477436159051, 14184395031912258765899, 16545578273347081372747, 28351494480521194406987, 30712677721956017013835, 33073860963390839620683, 35435044204825662227531, 37796227446260484834379, 40157410687695307441227, 42518593929130130048075, 44879777170564952654923, 47240960411999775261771, 49602143653434597868619, 51963326894869420475467, 54324510136304243082315, 66130426343478356116555, 68491609584913178723403, 70852792826348001330251, 75575159309217646543947, 80297525792087291757643, 85019892274956936971339, 89742258757826582185035, 103909358206435517826123, 108631724689305163039819, 113354091172174808253515, 118076457655044453467211, 122798824137914098680907, 127521190620783743894603, 141688290069392679535691, 146410656552262324749387, 151133023035131969963083, 188911954898089131672651, 226690886761046293382219, 264469818624003455091787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 91 (v := 17295583303323124811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 127 (v := 2378478824738145731659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 23 (v := 4739662066172968338507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 142 (v := 7100845307607790945355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 160 (v := 9462028549042613552203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 157 (v := 11823211790477436159051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 20 (v := 14184395031912258765899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 16 (v := 16545578273347081372747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 30 (v := 28351494480521194406987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 52 (v := 30712677721956017013835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 109 (v := 33073860963390839620683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 8 (v := 35435044204825662227531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 16 (v := 37796227446260484834379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 124 (v := 40157410687695307441227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 92 (v := 42518593929130130048075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 27 (v := 44879777170564952654923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 147 (v := 47240960411999775261771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 67 (v := 49602143653434597868619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 161 (v := 51963326894869420475467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 82 (v := 54324510136304243082315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 16 (v := 66130426343478356116555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 53 (v := 68491609584913178723403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 139 (v := 70852792826348001330251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 24 (v := 75575159309217646543947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 149 (v := 80297525792087291757643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 100 (v := 85019892274956936971339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 120 (v := 89742258757826582185035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 163 (v := 103909358206435517826123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 189 (v := 108631724689305163039819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 57 (v := 113354091172174808253515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 78 (v := 118076457655044453467211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 30 (v := 122798824137914098680907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 8 (v := 127521190620783743894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 4 (v := 141688290069392679535691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 61 (v := 146410656552262324749387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 168 (v := 151133023035131969963083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 162 (v := 188911954898089131672651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 103 (v := 226690886761046293382219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 184 (v := 264469818624003455091787) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 17295583303323124811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17295583303323124811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17295583303323124811 keys moves eq walked)
end FjordLeaf6x36
