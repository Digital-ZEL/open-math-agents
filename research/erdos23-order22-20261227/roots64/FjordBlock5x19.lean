import Batch003
import Batch004
import Batch020
import Batch021
import Batch031
import Batch041
import Batch048
import Batch049
import Batch058
import Batch064
import Batch068
import Batch072
import Batch073
import Batch082
import Batch083
import Batch087
import Batch088
import Batch092
import Batch112
import Batch113
import Batch122
import Batch127
import Batch128
import Batch133
import Batch148
import Batch152
import Batch153
import Batch155
import Batch164
import Batch165
import Batch179
import Batch187
import Batch193
import Batch196
import Batch202
import Batch203
import Batch231
import Batch232
import Batch233
import Batch247
import Batch266
import Batch267
import Batch273
import Batch283
import Batch284
import Batch290
import Batch298
import Batch299
import Batch303
import Batch304
import Batch305
import Batch311
import Batch317
import Batch318
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x15
def keys : List Nat := [4631671157911749707, 9449364636897202177099, 18894097602636492604491, 37783563534115073459275, 56673029465593654314059, 75562495397072235168843, 94451961328550816023627, 151120359122986558587979, 170009825054465139442763, 188899290985943720297547, 207788756917422301152331, 226678222848900882007115, 245567688780379462861899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 10 (v := 4631671157911749707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 131 (v := 9449364636897202177099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 93 (v := 18894097602636492604491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 14 (v := 37783563534115073459275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 113 (v := 56673029465593654314059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 71 (v := 75562495397072235168843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 39 (v := 94451961328550816023627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 125 (v := 151120359122986558587979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 20 (v := 170009825054465139442763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 2 (v := 188899290985943720297547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 21 (v := 207788756917422301152331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 174 (v := 226678222848900882007115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 128 (v := 245567688780379462861899) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (896, [(11, 12)]), (1152, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 4631671157911749707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4631671157911749707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4631671157911749707 keys moves eq walked)
end FjordLeaf5x15
namespace FjordLeaf5x16
def keys : List Nat := [5784592662518596683, 2366967834097341203531, 4728151075532163810379, 9450517558401809024075, 11811700799836631630923, 14172884041271454237771, 18895250524141099451467, 21256433765575922058315, 23617617007010744665163, 37784716455619680306251, 40145899697054502913099, 42507082938489325519947, 56674182387098261161035, 59035365628533083767883, 61396548869967906374731, 75563648318576842015819, 80286014801446487229515, 85008381284316132443211, 89730747767185777656907, 94453114250055422870603, 99175480732925068084299, 151121512044491165434955, 155843878527360810648651, 170010977975969746289739, 174733344458839391503435, 188900443907448327144523, 193622810390317972358219, 207789909838926907999307, 212512276321796553213003, 226679375770405488854091, 231401742253275134067787, 245568841701884069708875, 250291208184753714922571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 102 (v := 5784592662518596683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 151 (v := 2366967834097341203531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 78 (v := 4728151075532163810379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 191 (v := 9450517558401809024075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 121 (v := 11811700799836631630923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 61 (v := 14172884041271454237771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 181 (v := 18895250524141099451467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 123 (v := 21256433765575922058315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 159 (v := 23617617007010744665163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 97 (v := 37784716455619680306251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 92 (v := 40145899697054502913099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 190 (v := 42507082938489325519947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 141 (v := 56674182387098261161035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 17 (v := 59035365628533083767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 113 (v := 61396548869967906374731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 152 (v := 75563648318576842015819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 72 (v := 80286014801446487229515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 140 (v := 85008381284316132443211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 61 (v := 89730747767185777656907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 91 (v := 94453114250055422870603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 191 (v := 99175480732925068084299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 23 (v := 151121512044491165434955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 58 (v := 155843878527360810648651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 107 (v := 170010977975969746289739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 5 (v := 174733344458839391503435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 83 (v := 188900443907448327144523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 132 (v := 193622810390317972358219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 46 (v := 207789909838926907999307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 128 (v := 212512276321796553213003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 60 (v := 226679375770405488854091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 56 (v := 231401742253275134067787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 178 (v := 245568841701884069708875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 165 (v := 250291208184753714922571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(11, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (928, [(11, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (992, [(11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 5784592662518596683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5784592662518596683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5784592662518596683 keys moves eq walked)
end FjordLeaf5x16
namespace FjordLeaf5x17
def keys : List Nat := [6937514167125443659, 4729303997036770657355, 9451670479906415871051, 14174036962776061084747, 18896403445645706298443, 23618769928515351512139, 37785869377124287153227, 42508235859993932366923, 56675335308602868008011, 61397701791472513221707, 75564801240081448862795, 80287167722951094076491, 85009534205820739290187, 94454267171560029717579, 99176633654429674931275, 151122664965995772281931, 170012130897474353136715, 188901596828952933991499, 207791062760431514846283, 226680528691910095701067, 245569994623388676555851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 173 (v := 6937514167125443659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 131 (v := 4729303997036770657355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 42 (v := 9451670479906415871051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 88 (v := 14174036962776061084747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 59 (v := 18896403445645706298443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 10 (v := 23618769928515351512139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 161 (v := 37785869377124287153227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 44 (v := 42508235859993932366923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 166 (v := 56675335308602868008011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 126 (v := 61397701791472513221707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 17 (v := 75564801240081448862795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 112 (v := 80287167722951094076491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 159 (v := 85009534205820739290187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 135 (v := 94454267171560029717579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 21 (v := 99176633654429674931275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 94 (v := 151122664965995772281931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 177 (v := 170012130897474353136715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 145 (v := 188901596828952933991499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 70 (v := 207791062760431514846283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 112 (v := 226680528691910095701067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 24 (v := 245569994623388676555851) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 6937514167125443659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6937514167125443659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6937514167125443659 keys moves eq walked)
end FjordLeaf5x17
namespace FjordLeaf5x18
def keys : List Nat := [8090435671732290635, 2369273677106554897483, 4730456918541377504331, 7091640159976200111179, 9452823401411022718027, 11814006642845845324875, 14175189884280667931723, 16536373125715490538571, 18897556367150313145419, 21258739608585135752267, 23619922850019958359115, 25981106091454780965963, 37787022298628894000203, 40148205540063716607051, 42509388781498539213899, 44870572022933361820747, 56676488230107474854987, 59037671471542297461835, 61398854712977120068683, 63760037954411942675531, 75565954161586055709771, 80288320644455700923467, 85010687127325346137163, 89733053610194991350859, 94455420093064636564555, 99177786575934281778251, 151123817887500379128907, 170013283818978959983691, 188902749750457540838475, 207792215681936121693259, 226681681613414702548043, 245571147544893283402827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 29 (v := 8090435671732290635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 37 (v := 2369273677106554897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 148 (v := 4730456918541377504331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 172 (v := 7091640159976200111179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 62 (v := 9452823401411022718027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 165 (v := 11814006642845845324875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 97 (v := 14175189884280667931723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 141 (v := 16536373125715490538571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 105 (v := 18897556367150313145419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 2 (v := 21258739608585135752267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 23 (v := 23619922850019958359115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 127 (v := 25981106091454780965963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 7 (v := 37787022298628894000203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 143 (v := 40148205540063716607051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 60 (v := 42509388781498539213899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 130 (v := 44870572022933361820747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 186 (v := 56676488230107474854987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 40 (v := 59037671471542297461835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 135 (v := 61398854712977120068683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 74 (v := 63760037954411942675531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 56 (v := 75565954161586055709771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 128 (v := 80288320644455700923467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 171 (v := 85010687127325346137163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 73 (v := 89733053610194991350859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 161 (v := 94455420093064636564555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 33 (v := 99177786575934281778251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 139 (v := 151123817887500379128907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 30 (v := 170013283818978959983691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 183 (v := 188902749750457540838475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 89 (v := 207792215681936121693259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 150 (v := 226681681613414702548043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 48 (v := 245571147544893283402827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (480, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (672, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (704, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (928, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (992, [(11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 8090435671732290635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8090435671732290635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8090435671732290635 keys moves eq walked)
end FjordLeaf5x18
namespace FjordLeaf5x19
def keys : List Nat := [9243357176339137611, 18898709288654919992395, 37788175220133500847179, 75567107083090662556747, 151124970809004985975883, 188903902671962147685451, 226682834534919309395019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 90 (v := 9243357176339137611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 151 (v := 18898709288654919992395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 55 (v := 37788175220133500847179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 100 (v := 75567107083090662556747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 0 (v := 151124970809004985975883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 37 (v := 188903902671962147685451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 2 (v := 226682834534919309395019) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(768, [(11, 12)]), (1280, [(11, 12)])]
theorem walked : RowMask.check 9243357176339137611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9243357176339137611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9243357176339137611 keys moves eq walked)
end FjordLeaf5x19
