import Batch008
import Batch009
import Batch012
import Batch017
import Batch023
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch098
import Batch101
import Batch103
import Batch105
import Batch107
import Batch108
import Batch109
import Batch116
import Batch119
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch146
import Batch147
import Batch157
import Batch159
import Batch161
import Batch162
import Batch169
import Batch173
import Batch181
import Batch182
import Batch184
import Batch189
import Batch191
import Batch194
import Batch207
import Batch208
import Batch210
import Batch214
import Batch215
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch236
import Batch237
import Batch239
import Batch241
import Batch243
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch277
import Batch278
import Batch279
import Batch280
import Batch285
import Batch287
import Batch288
import Batch291
import Batch292
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x31
def keys : List Nat := [32283281388235424843, 9477016247127525852235, 28366482178606106707019, 37811215144345397134411, 47255948110084687561803, 66145414041563268416587, 75590147007302558843979, 85034879973041849271371, 103924345904520430126155, 113369078870259720553547, 122813811835999010980939, 151148010733216882263115, 226705874459131205682251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 121 (v := 32283281388235424843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 49 (v := 9477016247127525852235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 62 (v := 28366482178606106707019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 132 (v := 37811215144345397134411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 156 (v := 47255948110084687561803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 144 (v := 66145414041563268416587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 8 (v := 75590147007302558843979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 68 (v := 85034879973041849271371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 84 (v := 103924345904520430126155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 178 (v := 113369078870259720553547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 82 (v := 122813811835999010980939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 170 (v := 151148010733216882263115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 59 (v := 226705874459131205682251) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 32283281388235424843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32283281388235424843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32283281388235424843 keys moves eq walked)
end FjordLeaf2x31
namespace FjordLeaf2x32
def keys : List Nat := [34589124397449118795, 4756955607267094332491, 9479322090136739546187, 14201688573006384759883, 28368788021615320400971, 33091154504484965614667, 37813520987354610828363, 42535887470224256042059, 47258253953093901255755, 51980620435963546469451, 66147719884572482110539, 70870086367442127324235, 75592452850311772537931, 80314819333181417751627, 85037185816051062965323, 89759552298920708179019, 103926651747529643820107, 108649018230399289033803, 113371384713268934247499, 118093751196138579461195, 122816117679008224674891, 127538484161877869888587, 141705583610486805529675, 151150316576226095957067, 226708180302140419376203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 144 (v := 34589124397449118795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 97 (v := 4756955607267094332491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 67 (v := 9479322090136739546187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 147 (v := 14201688573006384759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 78 (v := 28368788021615320400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 6 (v := 33091154504484965614667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 154 (v := 37813520987354610828363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 90 (v := 42535887470224256042059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 171 (v := 47258253953093901255755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 48 (v := 51980620435963546469451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 156 (v := 66147719884572482110539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 13 (v := 70870086367442127324235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 29 (v := 75592452850311772537931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 191 (v := 80314819333181417751627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 82 (v := 85037185816051062965323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 7 (v := 89759552298920708179019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 98 (v := 103926651747529643820107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 61 (v := 108649018230399289033803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 187 (v := 113371384713268934247499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 139 (v := 118093751196138579461195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 89 (v := 122816117679008224674891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 36 (v := 127538484161877869888587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 51 (v := 141705583610486805529675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 0 (v := 151150316576226095957067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 77 (v := 226708180302140419376203) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 34589124397449118795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34589124397449118795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34589124397449118795 keys moves eq walked)
end FjordLeaf2x32
namespace FjordLeaf2x33
def keys : List Nat := [37039082594738668619, 627334892953444320331, 1217630703312149972043, 2398222324029561275467, 3578813944746972578891, 4759405565464383882315, 5939997186181795185739, 7120588806899206489163, 8301180427616617792587, 9481772048334029096011, 10662363669051440399435, 11842955289768851702859, 13023546910486263006283, 14204138531203674309707, 15384730151921085613131, 16565321772638496916555, 17745913393355908219979, 28371237979812609950795, 29551829600530021254219, 30732421221247432557643, 31913012841964843861067, 33093604462682255164491, 34274196083399666467915, 35454787704117077771339, 36635379324834489074763, 37815970945551900378187, 38406266755910606029899, 40177154186986722985035, 42538337428421545591883, 44899520669856368198731, 47260703911291190805579, 49621887152726013412427, 51983070394160836019275, 54344253635595658626123, 66150169842769771660363, 68511353084204594267211, 70872536325639416874059, 73233719567074239480907, 75594902808509062087755, 76775494429226473391179, 80317269291378707301451, 81497860912096118604875, 85039635774248352515147, 86220227394965763818571, 89762002257117997728843, 90942593877835409032267, 103929101705726933369931, 105109693326444344673355, 108651468188596578583627, 109832059809313989887051, 113373834671466223797323, 118096201154335869011019, 122818567637205514224715, 127540934120075159438411, 141708033568684095079499, 146430400051553740293195, 151152766534423385506891, 151743062344782091158603, 152333358155140796810315, 153513949775858208113739, 154694541396575619417163, 155875133017293030720587, 157055724638010442024011, 158236316258727853327435, 159416907879445264630859, 160597499500162675934283, 161778091120880087237707, 162958682741597498541131, 164139274362314909844555, 165319865983032321147979, 166500457603749732451403, 167681049224467143754827, 168861640845184555058251, 179486965431641256789067, 180667557052358668092491, 181848148673076079395915, 183028740293793490699339, 184209331914510902002763, 185389923535228313306187, 186570515155945724609611, 187751106776663135913035, 188931698397380547216459, 189521994207739252868171, 191292881638815369823307, 193654064880250192430155, 196015248121685015037003, 198376431363119837643851, 200737614604554660250699, 203098797845989482857547, 205459981087424305464395, 217265897294598418498635, 219627080536033241105483, 221988263777468063712331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 13 (v := 37039082594738668619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 175 (v := 627334892953444320331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 17 (v := 1217630703312149972043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 189 (v := 2398222324029561275467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 61 (v := 3578813944746972578891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 108 (v := 4759405565464383882315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 32 (v := 5939997186181795185739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 117 (v := 7120588806899206489163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 40 (v := 8301180427616617792587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 78 (v := 9481772048334029096011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 86 (v := 10662363669051440399435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 132 (v := 11842955289768851702859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 143 (v := 13023546910486263006283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 155 (v := 14204138531203674309707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 99 (v := 15384730151921085613131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 102 (v := 16565321772638496916555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 81 (v := 17745913393355908219979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 89 (v := 28371237979812609950795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 23 (v := 29551829600530021254219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 173 (v := 30732421221247432557643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 22 (v := 31913012841964843861067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 14 (v := 33093604462682255164491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 21 (v := 34274196083399666467915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 66 (v := 35454787704117077771339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 151 (v := 36635379324834489074763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 167 (v := 37815970945551900378187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 118 (v := 38406266755910606029899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 119 (v := 40177154186986722985035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 99 (v := 42538337428421545591883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 132 (v := 44899520669856368198731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 180 (v := 47260703911291190805579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 189 (v := 49621887152726013412427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 55 (v := 51983070394160836019275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 137 (v := 54344253635595658626123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 166 (v := 66150169842769771660363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 125 (v := 68511353084204594267211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 21 (v := 70872536325639416874059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 10 (v := 73233719567074239480907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 73 (v := 75594902808509062087755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 136 (v := 76775494429226473391179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 10 (v := 80317269291378707301451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 97 (v := 81497860912096118604875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 93 (v := 85039635774248352515147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 57 (v := 86220227394965763818571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 15 (v := 89762002257117997728843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 111 (v := 90942593877835409032267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 109 (v := 103929101705726933369931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 115 (v := 105109693326444344673355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 69 (v := 108651468188596578583627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 140 (v := 109832059809313989887051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 2 (v := 113373834671466223797323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 144 (v := 118096201154335869011019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 95 (v := 122818567637205514224715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 41 (v := 127540934120075159438411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 58 (v := 141708033568684095079499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 89 (v := 146430400051553740293195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 58 (v := 151152766534423385506891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 176 (v := 151743062344782091158603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 65 (v := 152333358155140796810315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 181 (v := 153513949775858208113739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 93 (v := 154694541396575619417163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 13 (v := 155875133017293030720587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 155 (v := 157055724638010442024011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 53 (v := 158236316258727853327435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 35 (v := 159416907879445264630859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 59 (v := 160597499500162675934283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 5 (v := 161778091120880087237707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 94 (v := 162958682741597498541131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 25 (v := 164139274362314909844555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 121 (v := 165319865983032321147979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 47 (v := 166500457603749732451403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 163 (v := 167681049224467143754827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 25 (v := 168861640845184555058251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 87 (v := 179486965431641256789067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 82 (v := 180667557052358668092491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 28 (v := 181848148673076079395915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 94 (v := 183028740293793490699339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 53 (v := 184209331914510902002763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 96 (v := 185389923535228313306187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 144 (v := 186570515155945724609611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 164 (v := 187751106776663135913035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 175 (v := 188931698397380547216459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 83 (v := 189521994207739252868171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 166 (v := 191292881638815369823307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 103 (v := 193654064880250192430155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 149 (v := 196015248121685015037003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 35 (v := 198376431363119837643851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 79 (v := 200737614604554660250699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 29 (v := 203098797845989482857547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 73 (v := 205459981087424305464395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 151 (v := 217265897294598418498635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 37 (v := 219627080536033241105483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 106 (v := 221988263777468063712331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (24, [(2, 3), (4, 5), (9, 10), (11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (40, [(2, 3), (4, 5), (9, 10), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(11, 12)]), (72, [(2, 3), (4, 5), (9, 10), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (88, [(2, 3), (4, 5), (9, 10), (11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(2, 3), (4, 5), (9, 10), (11, 12)]), (584, [(2, 3), (4, 5), (9, 10), (11, 12)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1092, [(11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2072, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2088, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2136, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2152, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2168, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2600, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2632, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2664, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 37039082594738668619 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37039082594738668619) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37039082594738668619 keys moves eq walked)
end FjordLeaf2x33
