import Batch006
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch050
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch109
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
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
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
namespace FjordLeaf3x28
def keys : List Nat := [16719333657252234315, 1197310954374663537739, 2377902575092074841163, 4739085816526897448011, 5919677437244308751435, 7100269057961720054859, 9461452299396542661707, 10642043920113953965131, 11822635540831365268555, 14183818782266187875403, 15364410402983599178827, 16545002023701010482251, 28350918230875123516491, 29531509851592534819915, 30712101472309946123339, 33073284713744768730187, 34253876334462180033611, 35434467955179591337035, 37795651196614413943883, 40156834438049236550731, 42518017679484059157579, 44879200920918881764427, 47240384162353704371275, 49601567403788526978123, 51962750645223349584971, 54323933886658172191819, 66129850093832285226059, 68491033335267107832907, 70852216576701930439755, 73213399818136753046603, 75574583059571575653451, 80296949542441220867147, 85019316025310866080843, 89741682508180511294539, 103908781956789446935627, 108631148439659092149323, 113353514922528737363019, 118075881405398382576715, 122798247888268027790411, 127520614371137673004107, 141687713819746608645195, 146410080302616253858891, 151132446785485899072587, 153493630026920721679435, 188911378648443060782155, 191272561889877883389003, 226690310511400222491723, 264469242374357384201291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 80 (v := 16719333657252234315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 52 (v := 1197310954374663537739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 116 (v := 2377902575092074841163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 21 (v := 4739085816526897448011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 130 (v := 5919677437244308751435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 138 (v := 7100269057961720054859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 155 (v := 9461452299396542661707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 4 (v := 10642043920113953965131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 152 (v := 11822635540831365268555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 18 (v := 14183818782266187875403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 60 (v := 15364410402983599178827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 12 (v := 16545002023701010482251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 27 (v := 28350918230875123516491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 159 (v := 29531509851592534819915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 49 (v := 30712101472309946123339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 107 (v := 33073284713744768730187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 182 (v := 34253876334462180033611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 4 (v := 35434467955179591337035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 7 (v := 37795651196614413943883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 116 (v := 40156834438049236550731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 90 (v := 42518017679484059157579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 23 (v := 44879200920918881764427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 142 (v := 47240384162353704371275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 63 (v := 49601567403788526978123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 159 (v := 51962750645223349584971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 78 (v := 54323933886658172191819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 13 (v := 66129850093832285226059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 50 (v := 68491033335267107832907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 137 (v := 70852216576701930439755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 172 (v := 73213399818136753046603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 16 (v := 75574583059571575653451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 147 (v := 80296949542441220867147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 96 (v := 85019316025310866080843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 118 (v := 89741682508180511294539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 161 (v := 103908781956789446935627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 187 (v := 108631148439659092149323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 49 (v := 113353514922528737363019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 77 (v := 118075881405398382576715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 27 (v := 122798247888268027790411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 7 (v := 127520614371137673004107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 2 (v := 141687713819746608645195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 60 (v := 146410080302616253858891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 161 (v := 151132446785485899072587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 85 (v := 153493630026920721679435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 157 (v := 188911378648443060782155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 164 (v := 191272561889877883389003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 98 (v := 226690310511400222491723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 181 (v := 264469242374357384201291) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 16719333657252234315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16719333657252234315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16719333657252234315 keys moves eq walked)
end FjordLeaf3x28
namespace FjordLeaf3x29
def keys : List Nat := [17295794409555657803, 2378479035844378264651, 4739662277279200871499, 7100845518714023478347, 9462028760148846085195, 11823212001583668692043, 14184395243018491298891, 16545578484453313905739, 28351494691627426939979, 30712677933062249546827, 33073861174497072153675, 35435044415931894760523, 37796227657366717367371, 40157410898801539974219, 42518594140236362581067, 44879777381671185187915, 47240960623106007794763, 49602143864540830401611, 51963327105975653008459, 54324510347410475615307, 66130426554584588649547, 68491609796019411256395, 70852793037454233863243, 75575159520323879076939, 80297526003193524290635, 85019892486063169504331, 89742258968932814718027, 103909358417541750359115, 108631724900411395572811, 113354091383281040786507, 118076457866150686000203, 122798824349020331213899, 127521190831889976427595, 141688290280498912068683, 146410656763368557282379, 151133023246238202496075, 188911955109195364205643, 226690886972152525915211, 264469818835109687624779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 92 (v := 17295794409555657803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 128 (v := 2378479035844378264651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 24 (v := 4739662277279200871499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 143 (v := 7100845518714023478347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 161 (v := 9462028760148846085195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 158 (v := 11823212001583668692043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 21 (v := 14184395243018491298891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 17 (v := 16545578484453313905739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 31 (v := 28351494691627426939979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 53 (v := 30712677933062249546827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 110 (v := 33073861174497072153675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 9 (v := 35435044415931894760523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 17 (v := 37796227657366717367371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 125 (v := 40157410898801539974219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 93 (v := 42518594140236362581067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 28 (v := 44879777381671185187915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 148 (v := 47240960623106007794763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 68 (v := 49602143864540830401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 162 (v := 51963327105975653008459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 83 (v := 54324510347410475615307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 17 (v := 66130426554584588649547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 54 (v := 68491609796019411256395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 140 (v := 70852793037454233863243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 25 (v := 75575159520323879076939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 150 (v := 80297526003193524290635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 101 (v := 85019892486063169504331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 121 (v := 89742258968932814718027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 164 (v := 103909358417541750359115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 190 (v := 108631724900411395572811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 58 (v := 113354091383281040786507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 79 (v := 118076457866150686000203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 31 (v := 122798824349020331213899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 9 (v := 127521190831889976427595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 5 (v := 141688290280498912068683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 62 (v := 146410656763368557282379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 169 (v := 151133023246238202496075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 163 (v := 188911955109195364205643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 104 (v := 226690886972152525915211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 185 (v := 264469818835109687624779) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 17295794409555657803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17295794409555657803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17295794409555657803 keys moves eq walked)
end FjordLeaf3x29
namespace FjordLeaf3x30
def keys : List Nat := [17872255161859081291, 1198463875879270384715, 2379055496596681688139, 3559647117314092991563, 4740238738031504294987, 5920830358748915598411, 7101421979466326901835, 9462605220901149508683, 10643196841618560812107, 11823788462335972115531, 13004380083053383418955, 14184971703770794722379, 15365563324488206025803, 16546154945205617329227, 28352071152379730363467, 29532662773097141666891, 30713254393814552970315, 31893846014531964273739, 33074437635249375577163, 34255029255966786880587, 35435620876684198184011, 37796804118119020790859, 40157987359553843397707, 42519170600988666004555, 44880353842423488611403, 47241537083858311218251, 49602720325293133825099, 51963903566727956431947, 54325086808162779038795, 66131003015336892073035, 68492186256771714679883, 70853369498206537286731, 75575735981076182500427, 80298102463945827714123, 85020468946815472927819, 89742835429685118141515, 103909934878294053782603, 108632301361163698996299, 113354667844033344209995, 118077034326902989423691, 122799400809772634637387, 127521767292642279851083, 141688866741251215492171, 151133599706990505919563, 188912531569947667629131, 226691463432904829338699, 264470395295861991048267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 105 (v := 17872255161859081291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 60 (v := 1198463875879270384715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 139 (v := 2379055496596681688139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 153 (v := 3559647117314092991563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 30 (v := 4740238738031504294987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 135 (v := 5920830358748915598411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 150 (v := 7101421979466326901835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 167 (v := 9462605220901149508683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 11 (v := 10643196841618560812107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 162 (v := 11823788462335972115531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 90 (v := 13004380083053383418955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 25 (v := 14184971703770794722379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 65 (v := 15365563324488206025803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 21 (v := 16546154945205617329227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 37 (v := 28352071152379730363467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 164 (v := 29532662773097141666891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 57 (v := 30713254393814552970315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 179 (v := 31893846014531964273739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 114 (v := 33074437635249375577163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 187 (v := 34255029255966786880587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 13 (v := 35435620876684198184011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 29 (v := 37796804118119020790859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 134 (v := 40157987359553843397707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 99 (v := 42519170600988666004555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 34 (v := 44880353842423488611403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 154 (v := 47241537083858311218251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 72 (v := 49602720325293133825099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 166 (v := 51963903566727956431947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 87 (v := 54325086808162779038795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 23 (v := 66131003015336892073035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 58 (v := 68492186256771714679883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 144 (v := 70853369498206537286731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 33 (v := 75575735981076182500427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 153 (v := 80298102463945827714123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 105 (v := 85020468946815472927819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 123 (v := 89742835429685118141515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 168 (v := 103909934878294053782603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 0 (v := 108632301361163698996299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 64 (v := 113354667844033344209995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 84 (v := 118077034326902989423691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 35 (v := 122799400809772634637387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 13 (v := 127521767292642279851083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 9 (v := 141688866741251215492171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 178 (v := 151133599706990505919563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 172 (v := 188912531569947667629131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 111 (v := 226691463432904829338699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 189 (v := 264470395295861991048267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(1, 4), (2, 5), (3, 6), (4, 6), (5, 6), (7, 11), (8, 12), (9, 10)]), (240, [(1, 4), (2, 5), (3, 6), (4, 6), (5, 6), (7, 11), (8, 12), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 17872255161859081291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17872255161859081291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17872255161859081291 keys moves eq walked)
end FjordLeaf3x30
