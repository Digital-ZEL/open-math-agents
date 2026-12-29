import Batch009
import Batch010
import Batch013
import Batch017
import Batch028
import Batch035
import Batch039
import Batch046
import Batch053
import Batch054
import Batch056
import Batch062
import Batch066
import Batch067
import Batch070
import Batch077
import Batch080
import Batch086
import Batch089
import Batch091
import Batch093
import Batch099
import Batch101
import Batch105
import Batch107
import Batch108
import Batch109
import Batch117
import Batch119
import Batch130
import Batch131
import Batch140
import Batch170
import Batch171
import Batch174
import Batch177
import Batch182
import Batch184
import Batch186
import Batch189
import Batch190
import Batch191
import Batch192
import Batch215
import Batch216
import Batch220
import Batch222
import Batch238
import Batch241
import Batch245
import Batch249
import Batch250
import Batch253
import Batch257
import Batch269
import Batch270
import Batch271
import Batch277
import Batch286
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x40
def keys : List Nat := [40937882518582395979, 1221529503235993699403, 4763304365388227609675, 5943895986105638913099, 9485670848257872823371, 10666262468975284126795, 18930403813997163250763, 20110995434714574554187, 28375136779736453678155, 29555728400453864981579, 37819869745475744105547, 42542236228345389319243, 47264602711215034532939, 75598801608432905815115, 76779393229150317118539, 80321168091302551028811, 81501759712019962332235, 85043534574172196242507, 86224126194889607545931, 113377733471390067524683, 122822466437129357952075, 151156665334347229234251, 160601398300086519661643, 170046131265825810089035, 179490864231565100516427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 187 (v := 40937882518582395979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 111 (v := 1221529503235993699403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 73 (v := 4763304365388227609675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 91 (v := 5943895986105638913099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 19 (v := 9485670848257872823371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 119 (v := 10666262468975284126795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 44 (v := 18930403813997163250763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 173 (v := 20110995434714574554187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 7 (v := 28375136779736453678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 48 (v := 29555728400453864981579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 110 (v := 37819869745475744105547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 190 (v := 42542236228345389319243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 68 (v := 47264602711215034532939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 0 (v := 75598801608432905815115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 5 (v := 76779393229150317118539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 111 (v := 80321168091302551028811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 129 (v := 81501759712019962332235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 166 (v := 85043534574172196242507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 77 (v := 86224126194889607545931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 88 (v := 113377733471390067524683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 137 (v := 122822466437129357952075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 37 (v := 151156665334347229234251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 183 (v := 160601398300086519661643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 17 (v := 170046131265825810089035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 186 (v := 179490864231565100516427) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (480, [(4, 5)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1184, [(4, 5)]), (1200, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1600, [(0, 2), (1, 10), (2, 6), (3, 9), (4, 6), (5, 7), (6, 12), (7, 11), (9, 10), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2688, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 40937882518582395979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40937882518582395979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40937882518582395979 keys moves eq walked)
end EmberLeaf4x40
namespace EmberLeaf4x41
def keys : List Nat := [41514343270885819467, 9486247309010176246859, 18930980274749466674251, 37820446206228047529035, 75599378069185209238603, 85044111034924499665995, 113378309932142370948171, 151157241795099532657739, 170046707726578113512523, 188936173658056694367307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 11 (v := 41514343270885819467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 32 (v := 9486247309010176246859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 57 (v := 18930980274749466674251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 121 (v := 37820446206228047529035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 14 (v := 75599378069185209238603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 176 (v := 85044111034924499665995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 99 (v := 113378309932142370948171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 51 (v := 151157241795099532657739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 28 (v := 170046707726578113512523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 122 (v := 188936173658056694367307) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 41514343270885819467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41514343270885819467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41514343270885819467 keys moves eq walked)
end EmberLeaf4x41
namespace EmberLeaf4x42
def keys : List Nat := [41802573647037531211, 632098384005743182923, 1222394194364448834635, 3583577435799271441483, 4764169056516682744907, 5944760677234094048331, 8305943918668916655179, 9486535539386327958603, 10076831349745033610315, 10667127160103739262027, 13028310401538561868875, 14208902022255973172299, 15389493642973384475723, 17750676884408207082571, 18931268505125618385995, 20111860125843029689419, 22473043367277852296267, 23653634987995263599691, 24834226608712674903115, 27195409850147497509963, 28376001470864908813387, 29556593091582320116811, 31917776333017142723659, 33098367953734554027083, 34278959574451965330507, 36640142815886787937355, 37820734436604199240779, 38411030246962904892491, 42543100919473844454475, 47265467402343489668171, 75599666299561360950347, 76189962109920066602059, 76780257920278772253771, 79141441161713594860619, 80322032782431006164043, 81502624403148417467467, 83863807644583240074315, 85044399265300651377739, 85634695075659357029451, 86224990886018062681163, 88586174127452885288011, 113378598162518522659915, 113968893972877228311627, 118100964645388167873611, 122823331128257813087307, 151157530025475684369483, 152338121646193095672907, 154699304887627918279755, 155879896508345329583179, 157060488129062740886603, 159421671370497563493451, 170046995956954265224267, 171227587577671676527691, 173588770819106499134539, 188936461888432846079051, 193658828371302491292747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 18 (v := 41802573647037531211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 5 (v := 632098384005743182923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 116 (v := 1222394194364448834635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 95 (v := 3583577435799271441483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 79 (v := 4764169056516682744907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 96 (v := 5944760677234094048331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 64 (v := 8305943918668916655179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 38 (v := 9486535539386327958603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 87 (v := 10076831349745033610315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 123 (v := 10667127160103739262027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 159 (v := 13028310401538561868875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 28 (v := 14208902022255973172299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 117 (v := 15389493642973384475723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 93 (v := 17750676884408207082571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 64 (v := 18931268505125618385995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 175 (v := 20111860125843029689419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 40 (v := 22473043367277852296267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 173 (v := 23653634987995263599691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 103 (v := 24834226608712674903115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 157 (v := 27195409850147497509963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 10 (v := 28376001470864908813387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 50 (v := 29556593091582320116811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 37 (v := 31917776333017142723659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 54 (v := 33098367953734554027083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 36 (v := 34278959574451965330507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 163 (v := 36640142815886787937355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 128 (v := 37820734436604199240779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 131 (v := 38411030246962904892491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 2 (v := 42543100919473844454475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 71 (v := 47265467402343489668171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 21 (v := 75599666299561360950347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 102 (v := 76189962109920066602059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 8 (v := 76780257920278772253771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 61 (v := 79141441161713594860619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 116 (v := 80322032782431006164043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 133 (v := 81502624403148417467467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 101 (v := 83863807644583240074315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 181 (v := 85044399265300651377739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 114 (v := 85634695075659357029451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 80 (v := 86224990886018062681163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 119 (v := 88586174127452885288011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 102 (v := 113378598162518522659915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 104 (v := 113968893972877228311627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 1 (v := 118100964645388167873611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 140 (v := 122823331128257813087307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 58 (v := 151157530025475684369483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 80 (v := 152338121646193095672907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 105 (v := 154699304887627918279755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 86 (v := 155879896508345329583179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 163 (v := 157060488129062740886603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 42 (v := 159421671370497563493451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 35 (v := 170046995956954265224267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 54 (v := 171227587577671676527691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 169 (v := 173588770819106499134539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 129 (v := 188936461888432846079051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 155 (v := 193658828371302491292747) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (416, [(4, 5)]), (480, [(4, 5)]), (648, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2336, [(4, 5)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 41802573647037531211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41802573647037531211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41802573647037531211 keys moves eq walked)
end EmberLeaf4x42
