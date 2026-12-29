import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch027
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch058
import Batch072
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch093
import Batch095
import Batch102
import Batch111
import Batch112
import Batch122
import Batch127
import Batch128
import Batch133
import Batch163
import Batch164
import Batch172
import Batch178
import Batch179
import Batch183
import Batch196
import Batch200
import Batch202
import Batch203
import Batch204
import Batch231
import Batch232
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch265
import Batch266
import Batch270
import Batch271
import Batch272
import Batch273
import Batch274
import Batch275
import Batch276
import Batch282
import Batch283
import Batch288
import Batch290
import Batch292
import Batch303
import Batch304
import Batch311
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x8
def keys : List Nat := [3482708856147477579, 2364665950290970084427, 4725849191725792691275, 7087032433160615298123, 9448215674595437904971, 11809398916030260511819, 18892948640334728332363, 21254131881769550939211, 23615315123204373546059, 28337681606074018759755, 30698864847508841366603, 37782414571813309187147, 40143597813248131793995, 42504781054682954400843, 75561346434770470896715, 80283712917640116110411, 94450812366249051751499, 99173178849118696965195, 151119210160684794315851, 160563943126424084743243, 170008676092163375170635, 179453409057902665598027, 188898142023641956025419, 226677073886599117734987, 245566539818077698589771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 109 (v := 3482708856147477579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 29 (v := 2364665950290970084427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 144 (v := 4725849191725792691275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 43 (v := 7087032433160615298123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 60 (v := 9448215674595437904971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 30 (v := 11809398916030260511819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 21 (v := 18892948640334728332363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 28 (v := 21254131881769550939211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 67 (v := 23615315123204373546059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 87 (v := 28337681606074018759755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 60 (v := 30698864847508841366603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 130 (v := 37782414571813309187147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 19 (v := 40143597813248131793995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 84 (v := 42504781054682954400843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 188 (v := 75561346434770470896715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 155 (v := 80283712917640116110411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 6 (v := 94450812366249051751499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 139 (v := 99173178849118696965195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 35 (v := 151119210160684794315851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 20 (v := 160563943126424084743243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 141 (v := 170008676092163375170635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 111 (v := 179453409057902665598027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 123 (v := 188898142023641956025419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 100 (v := 226677073886599117734987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 96 (v := 245566539818077698589771) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 3482708856147477579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3482708856147477579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3482708856147477579 keys moves eq walked)
end BirchLeaf7x8
namespace BirchLeaf7x9
def keys : List Nat := [4059169608450901067, 1184650790325862204491, 2365242411043273507915, 3545834031760684811339, 4726425652478096114763, 5907017273195507418187, 7087608893912918721611, 8268200514630330025035, 9448792135347741328459, 11809975376782563935307, 18893525101087031755851, 20074116721804443059275, 21254708342521854362699, 22435299963239265666123, 23615891583956676969547, 24796483204674088272971, 25977074825391499576395, 28338258066826322183243, 30699441308261144790091, 37782991032565612610635, 40144174274000435217483, 42505357515435257824331, 44866540756870080431179, 75561922895522774320203, 76742514516240185623627, 80284289378392419533899, 81464880999109830837323, 94451388827001355174987, 95631980447718766478411, 99173755309871000388683, 100354346930588411692107, 151119786621437097739339, 160564519587176388166731, 170009252552915678594123, 179453985518654969021515, 188898718484394259448907, 226677650347351421158475, 245567116278830002013259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 163 (v := 4059169608450901067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 140 (v := 1184650790325862204491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 71 (v := 2365242411043273507915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 182 (v := 3545834031760684811339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 189 (v := 4726425652478096114763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 165 (v := 5907017273195507418187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 84 (v := 7087608893912918721611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 90 (v := 8268200514630330025035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 107 (v := 9448792135347741328459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 69 (v := 11809975376782563935307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 57 (v := 18893525101087031755851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 88 (v := 20074116721804443059275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 52 (v := 21254708342521854362699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 112 (v := 22435299963239265666123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 90 (v := 23615891583956676969547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 158 (v := 24796483204674088272971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 62 (v := 25977074825391499576395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 127 (v := 28338258066826322183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 87 (v := 30699441308261144790091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 172 (v := 37782991032565612610635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 45 (v := 40144174274000435217483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 120 (v := 42505357515435257824331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 76 (v := 44866540756870080431179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 40 (v := 75561922895522774320203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 69 (v := 76742514516240185623627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 2 (v := 80284289378392419533899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 153 (v := 81464880999109830837323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 28 (v := 94451388827001355174987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 12 (v := 95631980447718766478411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 153 (v := 99173755309871000388683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 135 (v := 100354346930588411692107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 87 (v := 151119786621437097739339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 67 (v := 160564519587176388166731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 176 (v := 170009252552915678594123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 151 (v := 179453985518654969021515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 160 (v := 188898718484394259448907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 143 (v := 226677650347351421158475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 117 (v := 245567116278830002013259) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 4059169608450901067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4059169608450901067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4059169608450901067 keys moves eq walked)
end BirchLeaf7x9
namespace BirchLeaf7x10
def keys : List Nat := [4635630360754324555, 18894101561839335179339, 37783567493317916034123, 75562499356275077743691, 94451965287753658598475, 151120363082189401162827, 170009829013667982017611, 188899294945146562872395, 226678226808103724581963, 245567692739582305436747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 17 (v := 4635630360754324555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 100 (v := 18894101561839335179339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 21 (v := 37783567493317916034123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 78 (v := 75562499356275077743691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 45 (v := 94451965287753658598475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 132 (v := 151120363082189401162827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 27 (v := 170009829013667982017611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 9 (v := 188899294945146562872395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 181 (v := 226678226808103724581963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 134 (v := 245567692739582305436747) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4635630360754324555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4635630360754324555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4635630360754324555 keys moves eq walked)
end BirchLeaf7x10
namespace BirchLeaf7x11
def keys : List Nat := [4923860736906036299, 1185515481454317339723, 2366107102171728643147, 3546698722889139946571, 4727290343606551249995, 5907881964323962553419, 7088473585041373856843, 8269065205758785160267, 18894389792215486891083, 20074981412932898194507, 21255573033650309497931, 22436164654367720801355, 23616756275085132104779, 24797347895802543408203, 25977939516519954711627, 27158531137237366015051, 37783855723694067745867, 40145038965128890352715, 42506222206563712959563, 44867405447998535566411, 75562787586651229455435, 76743379207368640758859, 80285154069520874669131, 81465745690238285972555, 94452253518129810310219, 95632845138847221613643, 151120651312565552874571, 152301242933282964177995, 153481834554000375481419, 154662426174717786784843, 155843017795435198088267, 157023609416152609391691, 158204201036870020695115, 159384792657587431998539, 170010117244044133729355, 171190708864761545032779, 172371300485478956336203, 173551892106196367639627, 174732483726913778943051, 175913075347631190246475, 177093666968348601549899, 178274258589066012853323, 188899583175522714584139, 191260766416957537190987, 193621949658392359797835, 195983132899827182404683, 226678515038479876293707, 231400881521349521507403, 245567980969958457148491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 44 (v := 4923860736906036299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 168 (v := 1185515481454317339723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 93 (v := 2366107102171728643147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 13 (v := 3546698722889139946571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 25 (v := 4727290343606551249995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 191 (v := 5907881964323962553419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 105 (v := 7088473585041373856843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 111 (v := 8269065205758785160267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 126 (v := 18894389792215486891083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 107 (v := 20074981412932898194507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 70 (v := 21255573033650309497931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 123 (v := 22436164654367720801355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 112 (v := 23616756275085132104779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 172 (v := 24797347895802543408203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 78 (v := 25977939516519954711627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 122 (v := 27158531137237366015051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 46 (v := 37783855723694067745867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 57 (v := 40145038965128890352715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 145 (v := 42506222206563712959563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 88 (v := 44867405447998535566411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 100 (v := 75562787586651229455435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 88 (v := 76743379207368640758859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 25 (v := 80285154069520874669131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 171 (v := 81465745690238285972555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 58 (v := 94452253518129810310219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 20 (v := 95632845138847221613643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 158 (v := 151120651312565552874571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 123 (v := 152301242933282964177995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 114 (v := 153481834554000375481419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 27 (v := 154662426174717786784843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 6 (v := 155843017795435198088267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 67 (v := 157023609416152609391691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 100 (v := 158204201036870020695115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 181 (v := 159384792657587431998539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 52 (v := 170010117244044133729355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 7 (v := 171190708864761545032779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 171 (v := 172371300485478956336203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 153 (v := 173551892106196367639627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 152 (v := 174732483726913778943051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 29 (v := 175913075347631190246475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 121 (v := 177093666968348601549899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 0 (v := 178274258589066012853323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 32 (v := 188899583175522714584139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 70 (v := 191260766416957537190987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 88 (v := 193621949658392359797835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 107 (v := 195983132899827182404683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 10 (v := 226678515038479876293707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 12 (v := 231400881521349521507403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 147 (v := 245567980969958457148491) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(1344, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (1360, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (3088, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 9), (9, 12)]), (3152, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 9), (9, 12)]), (3344, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 11), (6, 7), (7, 9), (8, 9), (9, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)]), (3408, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4923860736906036299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4923860736906036299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4923860736906036299 keys moves eq walked)
end BirchLeaf7x11
namespace BirchLeaf7x12
def keys : List Nat := [5788551865361171531, 2366971793300183778379, 4728155034735006385227, 18895254483343942026315, 21256437724778764633163, 23617620966213587240011, 37784720414822522881099, 40145903656257345487947, 42507086897692168094795, 75563652277779684590667, 80286018760649329804363, 94453118209258265445451, 99175484692127910659147, 151121516003694008009803, 155843882486563653223499, 170010981935172588864587, 174733348418042234078283, 188900447866651169719371, 193622814349520814933067, 226679379729608331428939, 231401746212477976642635, 245568845661086912283723, 250291212143956557497419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 109 (v := 5788551865361171531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 158 (v := 2366971793300183778379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 85 (v := 4728155034735006385227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 188 (v := 18895254483343942026315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 128 (v := 21256437724778764633163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 165 (v := 23617620966213587240011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 104 (v := 37784720414822522881099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 98 (v := 40145903656257345487947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 4 (v := 42507086897692168094795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 159 (v := 75563652277779684590667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 78 (v := 80286018760649329804363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 98 (v := 94453118209258265445451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 4 (v := 99175484692127910659147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 30 (v := 151121516003694008009803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 65 (v := 155843882486563653223499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 114 (v := 170010981935172588864587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 11 (v := 174733348418042234078283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 90 (v := 188900447866651169719371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 138 (v := 193622814349520814933067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 67 (v := 226679379729608331428939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 62 (v := 231401746212477976642635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 185 (v := 245568845661086912283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 169 (v := 250291212143956557497419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 5788551865361171531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5788551865361171531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5788551865361171531 keys moves eq walked)
end BirchLeaf7x12
