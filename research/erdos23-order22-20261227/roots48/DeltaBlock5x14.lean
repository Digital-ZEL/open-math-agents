import Batch003
import Batch014
import Batch015
import Batch020
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch048
import Batch049
import Batch055
import Batch058
import Batch062
import Batch072
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch093
import Batch112
import Batch122
import Batch127
import Batch128
import Batch133
import Batch164
import Batch175
import Batch179
import Batch185
import Batch187
import Batch191
import Batch196
import Batch201
import Batch202
import Batch203
import Batch205
import Batch212
import Batch216
import Batch217
import Batch218
import Batch220
import Batch231
import Batch232
import Batch240
import Batch242
import Batch247
import Batch250
import Batch251
import Batch266
import Batch270
import Batch272
import Batch273
import Batch274
import Batch283
import Batch288
import Batch290
import Batch292
import Batch304
import Batch309
import Batch311
import Batch313
import Batch317
import Batch319
import Batch320
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x12
def keys : List Nat := [5189019234831107147, 1185780639952242410571, 2366372260669653713995, 4727555502104476320843, 7088738743539298927691, 9449921984974121534539, 11811105226408944141387, 18894654950713411961931, 20075246571430823265355, 21255838192148234568779, 23617021433583057175627, 25978204675017879782475, 37784120882191992816715, 40145304123626815423563, 42506487365061638030411, 44867670606496460637259, 75563052745149154526283, 77924235986583977133131, 80285419228018799739979, 82646602469453622346827, 85007785710888444953675, 87368968952323267560523, 94452518676627735381067, 96813701918062557987915, 99174885159497380594763, 101536068400932203201611, 113341984608106316235851, 115703167849541138842699, 118064351090975961449547, 120425534332410784056395, 151120916471063477945419, 153482099712498300552267, 155843282953933123159115, 158204466195367945765963, 170010382402542058800203, 172371565643976881407051, 174732748885411704013899, 177093932126846526620747, 188899848334020639654987, 191261031575455462261835, 193622214816890284868683, 195983398058325107475531, 226678780196977801364555, 229039963438412623971403, 231401146679847446578251, 233762329921282269185099, 245568246128456382219339, 247929429369891204826187, 250290612611326027433035, 252651795852760850039883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 48 (v := 5189019234831107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 172 (v := 1185780639952242410571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 97 (v := 2366372260669653713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 27 (v := 4727555502104476320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 108 (v := 7088738743539298927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 152 (v := 9449921984974121534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 83 (v := 11811105226408944141387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 129 (v := 18894654950713411961931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 110 (v := 20075246571430823265355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 73 (v := 21255838192148234568779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 113 (v := 23617021433583057175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 79 (v := 25978204675017879782475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 49 (v := 37784120882191992816715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 59 (v := 40145304123626815423563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 147 (v := 42506487365061638030411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 89 (v := 44867670606496460637259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 104 (v := 75563052745149154526283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 5 (v := 77924235986583977133131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 27 (v := 80285419228018799739979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 59 (v := 82646602469453622346827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 114 (v := 85007785710888444953675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 168 (v := 87368968952323267560523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 61 (v := 94452518676627735381067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 38 (v := 96813701918062557987915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 166 (v := 99174885159497380594763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 45 (v := 101536068400932203201611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 76 (v := 113341984608106316235851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 189 (v := 115703167849541138842699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 77 (v := 118064351090975961449547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 106 (v := 120425534332410784056395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 162 (v := 151120916471063477945419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 118 (v := 153482099712498300552267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 8 (v := 155843282953933123159115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 103 (v := 158204466195367945765963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 55 (v := 170010382402542058800203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 174 (v := 172371565643976881407051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 153 (v := 174732748885411704013899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 122 (v := 177093932126846526620747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 35 (v := 188899848334020639654987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 72 (v := 191261031575455462261835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 89 (v := 193622214816890284868683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 108 (v := 195983398058325107475531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 14 (v := 226678780196977801364555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 87 (v := 229039963438412623971403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 14 (v := 231401146679847446578251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 50 (v := 233762329921282269185099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 150 (v := 245568246128456382219339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 42 (v := 247929429369891204826187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 143 (v := 250290612611326027433035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 54 (v := 252651795852760850039883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (9, 11), (10, 11), (11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(11, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (496, [(11, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1248, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)]), (3616, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)]), (3680, [(0, 9), (1, 4), (2, 12), (4, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)])]
theorem walked : RowMask.check 5189019234831107147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5189019234831107147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5189019234831107147 keys moves eq walked)
end DeltaLeaf5x12
namespace DeltaLeaf5x13
def keys : List Nat := [5765479987134530635, 2366948721421957137483, 4728131962856779744331, 9450498445726424958027, 11811681687161247564875, 18895231411465715385419, 21256414652900537992267, 23617597894335360599115, 37784697342944296240203, 40145880584379118847051, 42507063825813941453899, 75563629205901457949771, 77924812447336280556619, 80285995688771103163467, 85008362171640748377163, 94453095137380038804555, 99175461620249684018251, 113342561068858619659339, 115703744310293442266187, 118064927551728264873035, 151121492931815781368907, 155843859414685426582603, 170010958863294362223691, 174733325346164007437387, 188900424794772943078475, 193622791277642588292171, 226679356657730104788043, 231401723140599750001739, 245568822589208685642827, 250291189072078330856523, 264458288520687266497611, 269180655003556911711307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 81 (v := 5765479987134530635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 130 (v := 2366948721421957137483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 57 (v := 4728131962856779744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 180 (v := 9450498445726424958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 110 (v := 11811681687161247564875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 161 (v := 18895231411465715385419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 103 (v := 21256414652900537992267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 139 (v := 23617597894335360599115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 79 (v := 37784697342944296240203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 80 (v := 40145880584379118847051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 173 (v := 42507063825813941453899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 134 (v := 75563629205901457949771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 20 (v := 77924812447336280556619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 54 (v := 80285995688771103163467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 133 (v := 85008362171640748377163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 80 (v := 94453095137380038804555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 181 (v := 99175461620249684018251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 96 (v := 113342561068858619659339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 191 (v := 115703744310293442266187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 93 (v := 118064927551728264873035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 3 (v := 151121492931815781368907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 38 (v := 155843859414685426582603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 87 (v := 170010958863294362223691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 178 (v := 174733325346164007437387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 65 (v := 188900424794772943078475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 115 (v := 193622791277642588292171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 42 (v := 226679356657730104788043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 38 (v := 231401723140599750001739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 167 (v := 245568822589208685642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 155 (v := 250291189072078330856523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 96 (v := 264458288520687266497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 138 (v := 269180655003556911711307) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1312, [(7, 8), (11, 12)]), (1376, [(11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(11, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(11, 12)]), (1632, [(11, 12)])]
theorem walked : RowMask.check 5765479987134530635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5765479987134530635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5765479987134530635 keys moves eq walked)
end DeltaLeaf5x13
namespace DeltaLeaf5x14
def keys : List Nat := [6053710363286242379, 1186645331080697545803, 2367236951798108849227, 3547828572515520152651, 4728420193232931456075, 5909011813950342759499, 7089603434667754062923, 8270195055385165366347, 9450786676102576669771, 10631378296819987973195, 11811969917537399276619, 12992561538254810580043, 18895519641841867097163, 20076111262559278400587, 21256702883276689704011, 22437294503994101007435, 23617886124711512310859, 24798477745428923614283, 25979069366146334917707, 27159660986863746221131, 37784985573320447951947, 40146168814755270558795, 42507352056190093165643, 44868535297624915772491, 75563917436277609661515, 77925100677712432268363, 80286283919147254875211, 82647467160582077482059, 85008650402016900088907, 87369833643451722695755, 94453383367756190516299, 96814566609191013123147, 99175749850625835729995, 101536933092060658336843, 113342849299234771371083, 115704032540669593977931, 151121781162191933080651, 152302372782909344384075, 155844147645061578294347, 157024739265778989597771, 170011247093670513935435, 171191838714387925238859, 174733613576540159149131, 175914205197257570452555, 188900713025149094790219, 193623079508018740003915, 226679644888106256499787, 231402011370975901713483, 245569110819584837354571, 250291477302454482568267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 111 (v := 6053710363286242379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 7 (v := 1186645331080697545803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 160 (v := 2367236951798108849227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 21 (v := 3547828572515520152651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 86 (v := 4728420193232931456075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 5 (v := 5909011813950342759499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 130 (v := 7089603434667754062923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 117 (v := 8270195055385165366347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 5 (v := 9450786676102576669771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 84 (v := 10631378296819987973195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 127 (v := 11811969917537399276619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 26 (v := 12992561538254810580043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 190 (v := 18895519641841867097163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 128 (v := 20076111262559278400587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 130 (v := 21256702883276689704011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 126 (v := 22437294503994101007435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 166 (v := 23617886124711512310859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 175 (v := 24798477745428923614283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 97 (v := 25979069366146334917707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 125 (v := 27159660986863746221131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 106 (v := 37784985573320447951947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 100 (v := 40146168814755270558795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 5 (v := 42507352056190093165643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 102 (v := 44868535297624915772491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 160 (v := 75563917436277609661515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 28 (v := 77925100677712432268363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 79 (v := 80286283919147254875211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 68 (v := 82647467160582077482059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 142 (v := 85008650402016900088907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 171 (v := 87369833643451722695755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 99 (v := 94453383367756190516299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 49 (v := 96814566609191013123147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 5 (v := 99175749850625835729995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 49 (v := 101536933092060658336843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 112 (v := 113342849299234771371083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 0 (v := 115704032540669593977931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 32 (v := 151121781162191933080651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 125 (v := 152302372782909344384075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 66 (v := 155844147645061578294347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 68 (v := 157024739265778989597771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 116 (v := 170011247093670513935435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 8 (v := 171191838714387925238859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 12 (v := 174733613576540159149131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 30 (v := 175914205197257570452555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 92 (v := 188900713025149094790219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 139 (v := 193623079508018740003915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 68 (v := 226679644888106256499787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 63 (v := 231402011370975901713483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 186 (v := 245569110819584837354571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 170 (v := 250291477302454482568267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (208, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (224, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (240, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (400, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (432, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (464, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (496, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1248, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6053710363286242379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6053710363286242379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6053710363286242379 keys moves eq walked)
end DeltaLeaf5x14
