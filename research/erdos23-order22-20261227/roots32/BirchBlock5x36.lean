import Batch009
import Batch017
import Batch024
import Batch034
import Batch035
import Batch039
import Batch043
import Batch044
import Batch052
import Batch053
import Batch056
import Batch060
import Batch061
import Batch066
import Batch076
import Batch077
import Batch084
import Batch089
import Batch093
import Batch098
import Batch099
import Batch104
import Batch117
import Batch130
import Batch131
import Batch150
import Batch154
import Batch169
import Batch170
import Batch173
import Batch176
import Batch182
import Batch186
import Batch215
import Batch237
import Batch238
import Batch244
import Batch249
import Batch257
import Batch260
import Batch262
import Batch268
import Batch269
import Batch271
import Batch273
import Batch277
import Batch286
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf5x32
def keys : List Nat := [38636675327416796235, 4761003158197062009931, 9483369641066707223627, 14205736123936352437323, 18928102606805997651019, 23650469089675642864715, 28372835572545288078411, 37817568538284578505803, 42539935021154223719499, 56707034469763159360587, 61429400952632804574283, 75596500401241740215371, 80318866884111385429067, 113375432264198901924939, 151154364127156063634507, 155876730610025708848203, 160599097092895354061899, 165321463575764999275595, 170043830058634644489291, 174766196541504289702987, 179488563024373934916683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 93 (v := 38636675327416796235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 179 (v := 4761003158197062009931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 133 (v := 9483369641066707223627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 6 (v := 14205736123936352437323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 164 (v := 18928102606805997651019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 141 (v := 23650469089675642864715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 136 (v := 28372835572545288078411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 36 (v := 37817568538284578505803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 153 (v := 42539935021154223719499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 71 (v := 56707034469763159360587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 73 (v := 61429400952632804574283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 128 (v := 75596500401241740215371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 60 (v := 80318866884111385429067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 44 (v := 113375432264198901924939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 136 (v := 151154364127156063634507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 83 (v := 155876730610025708848203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 109 (v := 160599097092895354061899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 161 (v := 165321463575764999275595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 138 (v := 170043830058634644489291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 151 (v := 174766196541504289702987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 129 (v := 179488563024373934916683) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (32, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (80, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (96, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (112, [(11, 12)]), (144, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (160, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (176, [(11, 12)]), (208, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (224, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (240, [(11, 12)]), (288, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (352, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (416, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1040, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1056, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1072, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1104, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1120, [(1, 4), (2, 5), (6, 9), (7, 11), (9, 12), (10, 12)]), (1136, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2880, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 38636675327416796235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38636675327416796235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38636675327416796235 keys moves eq walked)
end BirchLeaf5x32
namespace BirchLeaf5x33
def keys : List Nat := [39213136079720219723, 4761579618949365433419, 9483946101819010647115, 18928679067558301074507, 28373412033297591501899, 37818144999036881929291, 56707610930515462784075, 75597076861994043638859, 80319443344863688852555, 113376008724951205348427, 151154940587908367057995, 160599673553647657485387, 170044406519386947912779, 179489139485126238340171, 188933872450865528767563, 207823338382344109622347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 115 (v := 39213136079720219723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 6 (v := 4761579618949365433419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 151 (v := 9483946101819010647115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 180 (v := 18928679067558301074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 150 (v := 28373412033297591501899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 53 (v := 37818144999036881929291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 76 (v := 56707610930515462784075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 149 (v := 75597076861994043638859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 75 (v := 80319443344863688852555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 60 (v := 113376008724951205348427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 158 (v := 151154940587908367057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 127 (v := 160599673553647657485387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 154 (v := 170044406519386947912779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 143 (v := 179489139485126238340171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 58 (v := 188933872450865528767563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 123 (v := 207823338382344109622347) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (832, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 39213136079720219723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39213136079720219723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39213136079720219723 keys moves eq walked)
end BirchLeaf5x33
namespace BirchLeaf5x34
def keys : List Nat := [39789596832023643211, 1220381217549434946635, 2400972838266846250059, 4762156079701668856907, 5942747700419080160331, 7123339321136491463755, 9484522562571314070603, 10665114183288725374027, 11845705804006136677451, 18929255528310604497995, 21290438769745427104843, 23651622011180249711691, 26012805252615072318539, 28373988494049894925387, 30735171735484717532235, 37818721459789185352779, 42541087942658830566475, 56708187391267766207563, 61430553874137411421259, 75597653322746347062347, 76778244943463758365771, 77958836564181169669195, 80320019805615992276043, 82681203047050814882891, 113376585185703508771915, 151155517048660670481483, 153516700290095493088331, 160600250014399960908875, 162961433255834783515723, 170044982980139251336267, 172406166221574073943115, 179489715945878541763659, 188934448911617832191051, 207823914843096413045835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 151 (v := 39789596832023643211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 92 (v := 1220381217549434946635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 88 (v := 2400972838266846250059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 41 (v := 4762156079701668856907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 72 (v := 5942747700419080160331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 178 (v := 7123339321136491463755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 184 (v := 9484522562571314070603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 112 (v := 10665114183288725374027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 183 (v := 11845705804006136677451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 16 (v := 18929255528310604497995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 144 (v := 21290438769745427104843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 149 (v := 23651622011180249711691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 62 (v := 26012805252615072318539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 176 (v := 28373988494049894925387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 11 (v := 30735171735484717532235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 85 (v := 37818721459789185352779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 169 (v := 42541087942658830566475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 88 (v := 56708187391267766207563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 76 (v := 61430553874137411421259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 171 (v := 75597653322746347062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 190 (v := 76778244943463758365771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 86 (v := 77958836564181169669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 94 (v := 80320019805615992276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 13 (v := 82681203047050814882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 77 (v := 113376585185703508771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 1 (v := 151155517048660670481483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 51 (v := 153516700290095493088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 158 (v := 160600250014399960908875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 134 (v := 162961433255834783515723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 181 (v := 170044982980139251336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 100 (v := 172406166221574073943115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 167 (v := 179489715945878541763659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 89 (v := 188934448911617832191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 135 (v := 207823914843096413045835) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1072, [(11, 12)]), (1104, [(0, 10), (1, 11), (2, 12), (4, 7), (5, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (1136, [(11, 12)]), (1600, [(0, 6), (1, 3), (2, 12), (3, 11), (4, 11), (5, 12), (6, 10), (7, 9), (8, 10), (9, 11), (10, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 39789596832023643211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39789596832023643211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39789596832023643211 keys moves eq walked)
end BirchLeaf5x34
namespace BirchLeaf5x35
def keys : List Nat := [40366057584327066699, 2401549299019149673547, 4762732540453972280395, 7123915781888794887243, 9485099023323617494091, 11846282264758440100939, 18929831989062907921483, 21291015230497730528331, 23652198471932553135179, 28374564954802198348875, 30735748196237020955723, 37819297920541488776267, 42541664403411133989963, 56708763852020069631051, 61431130334889714844747, 75598229783498650485835, 77959413024933473092683, 80320596266368295699531, 82681779507803118306379, 113377161646455812195403, 151156093509412973904971, 160600826475152264332363, 170045559440891554759755, 179490292406630845187147, 188935025372370135614539, 207824491303848716469323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 177 (v := 40366057584327066699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 114 (v := 2401549299019149673547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 65 (v := 4762732540453972280395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 10 (v := 7123915781888794887243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 11 (v := 9485099023323617494091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 11 (v := 11846282264758440100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 36 (v := 18929831989062907921483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 158 (v := 21291015230497730528331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 165 (v := 23652198471932553135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 0 (v := 28374564954802198348875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 19 (v := 30735748196237020955723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 104 (v := 37819297920541488776267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 186 (v := 42541664403411133989963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 97 (v := 56708763852020069631051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 82 (v := 61431130334889714844747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 185 (v := 75598229783498650485835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 99 (v := 77959413024933473092683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 106 (v := 80320596266368295699531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 24 (v := 82681779507803118306379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 85 (v := 113377161646455812195403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 27 (v := 151156093509412973904971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 175 (v := 160600826475152264332363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 9 (v := 170045559440891554759755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 179 (v := 179490292406630845187147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 108 (v := 188935025372370135614539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 144 (v := 207824491303848716469323) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1600, [(0, 6), (1, 3), (2, 12), (3, 11), (4, 11), (5, 12), (6, 10), (7, 9), (8, 10), (9, 11), (10, 12)])]
theorem walked : RowMask.check 40366057584327066699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40366057584327066699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40366057584327066699 keys moves eq walked)
end BirchLeaf5x35
namespace BirchLeaf5x36
def keys : List Nat := [40942518336630490187, 4763309001206275703883, 9485675484075920917579, 18930408449815211344971, 23652774932684856558667, 28375141415554501772363, 42542240864163437413451, 61431706795642018268235, 75598806244250953909323, 80321172727120599123019, 160601402935904567755851, 179490868867383148610635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 189 (v := 40942518336630490187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 75 (v := 4763309001206275703883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 21 (v := 9485675484075920917579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 45 (v := 18930408449815211344971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 171 (v := 23652774932684856558667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 8 (v := 28375141415554501772363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 0 (v := 42542240864163437413451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 85 (v := 61431706795642018268235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 2 (v := 75598806244250953909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 113 (v := 80321172727120599123019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 185 (v := 160601402935904567755851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 187 (v := 179490868867383148610635) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(16, [(1, 4), (2, 5), (6, 9), (7, 11)]), (32, [(1, 4), (2, 5), (6, 9), (7, 11)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11)]), (80, [(1, 4), (2, 5), (6, 9), (7, 11)]), (96, [(1, 4), (2, 5), (6, 9), (7, 11)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11)]), (144, [(1, 4), (2, 5), (6, 9), (7, 11)]), (160, [(1, 4), (2, 5), (6, 9), (7, 11)]), (176, [(1, 4), (2, 5), (6, 9), (7, 11)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(1, 4), (2, 5), (6, 9), (7, 11)]), (224, [(1, 4), (2, 5), (6, 9), (7, 11)]), (240, [(11, 12)]), (288, [(1, 4), (2, 5), (6, 9), (7, 11)]), (352, [(1, 4), (2, 5), (6, 9), (7, 11)]), (416, [(1, 4), (2, 5), (6, 9), (7, 11)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(1, 4), (2, 5), (6, 9), (7, 11)]), (512, [(1, 4), (2, 5), (6, 9), (7, 11)]), (768, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1040, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1056, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1072, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1104, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1120, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1136, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1536, [(1, 4), (2, 5), (6, 9), (7, 11)]), (1600, [(0, 6), (1, 3), (2, 12), (3, 11), (4, 11), (5, 12), (6, 10), (7, 9), (8, 10), (9, 11), (10, 12)]), (2048, [(1, 4), (2, 5), (6, 9), (7, 11)]), (2304, [(1, 4), (2, 5), (6, 9), (7, 11)]), (2560, [(1, 4), (2, 5), (6, 9), (7, 11)]), (2816, [(1, 4), (2, 5), (6, 9), (7, 11)])]
theorem walked : RowMask.check 40942518336630490187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40942518336630490187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40942518336630490187 keys moves eq walked)
end BirchLeaf5x36
