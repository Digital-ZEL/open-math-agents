import Batch009
import Batch012
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch034
import Batch036
import Batch039
import Batch043
import Batch044
import Batch046
import Batch052
import Batch060
import Batch065
import Batch066
import Batch069
import Batch076
import Batch078
import Batch080
import Batch081
import Batch089
import Batch090
import Batch091
import Batch098
import Batch107
import Batch150
import Batch151
import Batch154
import Batch155
import Batch157
import Batch161
import Batch169
import Batch173
import Batch176
import Batch177
import Batch182
import Batch184
import Batch185
import Batch186
import Batch189
import Batch192
import Batch194
import Batch195
import Batch198
import Batch200
import Batch204
import Batch207
import Batch210
import Batch225
import Batch226
import Batch227
import Batch228
import Batch237
import Batch239
import Batch241
import Batch249
import Batch250
import Batch257
import Batch262
import Batch268
import Batch269
import Batch270
import Batch273
import Batch274
import Batch277
import Batch280
import Batch298
import Batch299
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x49
def keys : List Nat := [38046764117350450251, 2399230005552173057099, 4760413246986995663947, 9482779729856640877643, 14205146212726286091339, 18927512695595931305035, 23649879178465576518731, 28372245661335221732427, 33094612144204866946123, 56706444558553093014603, 61428811041422738228299, 66151177524292383441995, 70873544007162028655691, 75595910490031673869387, 77957093731466496476235, 80318276972901319083083, 85040643455770964296779, 89763009938640609510475, 94485376421510254724171, 99207742904379899937867, 103930109387249545151563, 108652475870119190365259, 132264308284467416433739, 136986674767337061647435, 141709041250206706861131, 146431407733076352074827, 151153774215945997288523, 155876140698815642502219, 160598507181685287715915, 165320873664554932929611, 170043240147424578143307, 174765606630294223357003, 179487973113163868570699, 184210339596033513784395, 207822172010381739852875, 212544538493251385066571, 217266904976121030280267, 221989271458990675493963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 61 (v := 38046764117350450251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 44 (v := 2399230005552173057099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 152 (v := 4760413246986995663947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 117 (v := 9482779729856640877643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 182 (v := 14205146212726286091339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 142 (v := 18927512695595931305035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 122 (v := 23649879178465576518731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 122 (v := 28372245661335221732427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 33 (v := 33094612144204866946123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 63 (v := 56706444558553093014603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 68 (v := 61428811041422738228299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 178 (v := 66151177524292383441995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 31 (v := 70873544007162028655691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 106 (v := 75595910490031673869387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 56 (v := 77957093731466496476235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 40 (v := 80318276972901319083083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 117 (v := 85040643455770964296779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 26 (v := 89763009938640609510475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 138 (v := 94485376421510254724171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 28 (v := 99207742904379899937867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 126 (v := 103930109387249545151563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 78 (v := 108652475870119190365259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 10 (v := 132264308284467416433739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 182 (v := 136986674767337061647435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 67 (v := 141709041250206706861131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 98 (v := 146431407733076352074827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 105 (v := 151153774215945997288523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 56 (v := 155876140698815642502219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 93 (v := 160598507181685287715915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 145 (v := 165320873664554932929611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 116 (v := 170043240147424578143307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 132 (v := 174765606630294223357003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 115 (v := 179487973113163868570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 67 (v := 184210339596033513784395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 112 (v := 207822172010381739852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 147 (v := 212544538493251385066571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 160 (v := 217266904976121030280267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 114 (v := 221989271458990675493963) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)])]
theorem walked : RowMask.check 38046764117350450251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38046764117350450251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38046764117350450251 keys moves eq walked)
end FjordLeaf7x49
namespace FjordLeaf7x50
def keys : List Nat := [38190879305426306123, 628486689664131957835, 1218782500022837609547, 1809078310381543261259, 2399374120740248912971, 2989669931098954564683, 3579965741457660216395, 4170261551816365868107, 4760557362175071519819, 5350853172533777171531, 5941148982892482823243, 6531444793251188474955, 7121740603609894126667, 7712036413968599778379, 8302332224327305430091, 9482923845044716733515, 11844107086479539340363, 14205290327914361947211, 16566473569349184554059, 18927656810784007160907, 19517952621142712812619, 20108248431501418464331, 20698544241860124116043, 23650023293653652374603, 24240319104012358026315, 24830614914371063678027, 25420910724729769329739, 28372389776523297588299, 33094756259392942801995, 56706588673741168870475, 57296884484099874522187, 57887180294458580173899, 58477476104817285825611, 61428955156610814084171, 62019250966969519735883, 62609546777328225387595, 63199842587686931039307, 66151321639480459297867, 70873688122350104511563, 75596054605219749725259, 76776646225937161028683, 77957237846654572332107, 79137829467371983635531, 80318421088089394938955, 81499012708806806242379, 82679604329524217545803, 83860195950241628849227, 85040787570959040152651, 87401970812393862759499, 89763154053828685366347, 92124337295263507973195, 94485520536698330580043, 95666112157415741883467, 99207887019567975793739, 100388478640285387097163, 103930253502437621007435, 108652619985307266221131, 132264452399655492289611, 133445044020372903593035, 136986818882525137503307, 138167410503242548806731, 141709185365394782717003, 146431551848264427930699, 151153918331134073144395, 151744214141492778796107, 152334509951851484447819, 152924805762210190099531, 155876284814003718358091, 156466580624362424009803, 157056876434721129661515, 157647172245079835313227, 160598651296873363571787, 165321017779743008785483, 170043384262612653999179, 170633680072971359650891, 171223975883330065302603, 171814271693688770954315, 174765750745482299212875, 175356046555841004864587, 175946342366199710516299, 176536638176558416168011, 179488117228351944426571, 184210483711221589640267, 207822316125569815708747, 208412611935928521360459, 209002907746287227012171, 209593203556645932663883, 212544682608439460922443, 213134978418798166574155, 213725274229156872225867, 214315570039515577877579, 217267049091309106136139, 221989415574178751349835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 80 (v := 38190879305426306123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 188 (v := 628486689664131957835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 60 (v := 1218782500022837609547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 60 (v := 1809078310381543261259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 61 (v := 2399374120740248912971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 169 (v := 2989669931098954564683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 73 (v := 3579965741457660216395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 142 (v := 4170261551816365868107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 168 (v := 4760557362175071519819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 128 (v := 5350853172533777171531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 43 (v := 5941148982892482823243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 157 (v := 6531444793251188474955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 152 (v := 7121740603609894126667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 144 (v := 7712036413968599778379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 51 (v := 8302332224327305430091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 125 (v := 9482923845044716733515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 161 (v := 11844107086479539340363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 0 (v := 14205290327914361947211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 120 (v := 16566473569349184554059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 154 (v := 18927656810784007160907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 151 (v := 19517952621142712812619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 141 (v := 20108248431501418464331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 47 (v := 20698544241860124116043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 133 (v := 23650023293653652374603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 76 (v := 24240319104012358026315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 91 (v := 24830614914371063678027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 127 (v := 25420910724729769329739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 130 (v := 28372389776523297588299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 39 (v := 33094756259392942801995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 66 (v := 56706588673741168870475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 5 (v := 57296884484099874522187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 112 (v := 57887180294458580173899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 137 (v := 58477476104817285825611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 70 (v := 61428955156610814084171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 129 (v := 62019250966969519735883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 1 (v := 62609546777328225387595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 16 (v := 63199842587686931039307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 180 (v := 66151321639480459297867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 32 (v := 70873688122350104511563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 118 (v := 75596054605219749725259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 163 (v := 76776646225937161028683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 70 (v := 77957237846654572332107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 46 (v := 79137829467371983635531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 51 (v := 80318421088089394938955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 105 (v := 81499012708806806242379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 191 (v := 82679604329524217545803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 95 (v := 83860195950241628849227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 121 (v := 85040787570959040152651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 55 (v := 87401970812393862759499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 32 (v := 89763154053828685366347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 6 (v := 92124337295263507973195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 144 (v := 94485520536698330580043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 111 (v := 95666112157415741883467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 33 (v := 99207887019567975793739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 188 (v := 100388478640285387097163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 130 (v := 103930253502437621007435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 82 (v := 108652619985307266221131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 11 (v := 132264452399655492289611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 85 (v := 133445044020372903593035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 183 (v := 136986818882525137503307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 42 (v := 138167410503242548806731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 68 (v := 141709185365394782717003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 99 (v := 146431551848264427930699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 124 (v := 151153918331134073144395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 180 (v := 151744214141492778796107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 72 (v := 152334509951851484447819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 111 (v := 152924805762210190099531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 72 (v := 155876284814003718358091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 173 (v := 156466580624362424009803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 161 (v := 157056876434721129661515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 177 (v := 157647172245079835313227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 101 (v := 160598651296873363571787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 155 (v := 165321017779743008785483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 128 (v := 170043384262612653999179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 132 (v := 170633680072971359650891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 50 (v := 171223975883330065302603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 62 (v := 171814271693688770954315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 143 (v := 174765750745482299212875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 178 (v := 175356046555841004864587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 51 (v := 175946342366199710516299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 57 (v := 176536638176558416168011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 123 (v := 179488117228351944426571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 73 (v := 184210483711221589640267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 115 (v := 207822316125569815708747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 171 (v := 208412611935928521360459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 1 (v := 209002907746287227012171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 9 (v := 209593203556645932663883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 149 (v := 212544682608439460922443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 159 (v := 213134978418798166574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 171 (v := 213725274229156872225867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 175 (v := 214315570039515577877579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 162 (v := 217267049091309106136139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 115 (v := 221989415574178751349835) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1028, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1060, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1076, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1124, [(11, 12)]), (1140, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2568, [(8, 9)]), (2576, [(8, 9)]), (2584, [(8, 9)]), (2624, [(8, 9)]), (2632, [(8, 9)]), (2640, [(8, 9)]), (2648, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)])]
theorem walked : RowMask.check 38190879305426306123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38190879305426306123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38190879305426306123 keys moves eq walked)
end FjordLeaf7x50
