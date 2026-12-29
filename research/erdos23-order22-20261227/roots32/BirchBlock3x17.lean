import Batch003
import Batch004
import Batch005
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch032
import Batch041
import Batch042
import Batch049
import Batch055
import Batch058
import Batch059
import Batch062
import Batch073
import Batch074
import Batch079
import Batch080
import Batch082
import Batch083
import Batch085
import Batch096
import Batch100
import Batch102
import Batch112
import Batch113
import Batch122
import Batch123
import Batch137
import Batch142
import Batch143
import Batch164
import Batch165
import Batch166
import Batch172
import Batch173
import Batch179
import Batch180
import Batch196
import Batch197
import Batch200
import Batch232
import Batch233
import Batch243
import Batch247
import Batch248
import Batch251
import Batch255
import Batch260
import Batch266
import Batch283
import Batch284
import Batch288
import Batch294
import Batch296
import Batch304
import Batch305
import Batch311
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf3x13
def keys : List Nat := [6365012617631564875, 1186956633335042868299, 2367548254052454171723, 3548139874769865475147, 4728731495487276778571, 7089914736922099385419, 9451097978356921992267, 10631689599074333295691, 11812281219791744599115, 12992872840509155902539, 18895830944096212419659, 20076422564813623723083, 21257014185531035026507, 22437605806248446329931, 28340563909835502847051, 29521155530552914150475, 30701747151270325453899, 37785296875574793274443, 40146480117009615881291, 47230029841314083701835, 49591213082748906308683, 75564228738531954984011, 76744820359249366287435, 80286595221401600197707, 94453694670010535838795, 95634286290727947142219, 151122092464446278403147, 155844458947315923616843, 170011558395924859257931, 188901024327403440112715, 226679956190360601822283, 231402322673230247035979, 245569422121839182677067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 143 (v := 6365012617631564875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 37 (v := 1186956633335042868299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 185 (v := 2367548254052454171723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 50 (v := 3548139874769865475147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 117 (v := 4728731495487276778571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 154 (v := 7089914736922099385419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 29 (v := 9451097978356921992267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 106 (v := 10631689599074333295691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 146 (v := 11812281219791744599115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 45 (v := 12992872840509155902539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 30 (v := 18895830944096212419659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 151 (v := 20076422564813623723083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 153 (v := 21257014185531035026507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 146 (v := 22437605806248446329931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 9 (v := 28340563909835502847051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 107 (v := 29521155530552914150475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 127 (v := 30701747151270325453899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 135 (v := 37785296875574793274443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 119 (v := 40146480117009615881291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 81 (v := 47230029841314083701835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 142 (v := 49591213082748906308683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 186 (v := 75564228738531954984011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 124 (v := 76744820359249366287435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 102 (v := 80286595221401600197707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 119 (v := 94453694670010535838795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 39 (v := 95634286290727947142219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 64 (v := 151122092464446278403147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 96 (v := 155844458947315923616843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 148 (v := 170011558395924859257931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 119 (v := 188901024327403440112715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 89 (v := 226679956190360601822283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 81 (v := 231402322673230247035979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 8 (v := 245569422121839182677067) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 6365012617631564875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6365012617631564875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6365012617631564875 keys moves eq walked)
end BirchLeaf3x13
namespace BirchLeaf3x14
def keys : List Nat := [9247316379148682315, 18898713247857729537099, 37788179179336310391883, 75567111042293472101451, 151124974768207795520587, 188903906631164957230155, 226682838494122118939723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 95 (v := 9247316379148682315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 156 (v := 18898713247857729537099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 60 (v := 37788179179336310391883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 105 (v := 75567111042293472101451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 5 (v := 151124974768207795520587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 42 (v := 188903906631164957230155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 7 (v := 226682838494122118939723) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9247316379148682315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9247316379148682315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9247316379148682315 keys moves eq walked)
end BirchLeaf3x14
namespace BirchLeaf3x15
def keys : List Nat := [9823777131452105803, 1190415397848863409227, 2371007018566274712651, 4732190260001097319499, 7093373501435919926347, 9454556742870742533195, 11815739984305565140043, 18899289708610032960587, 20079881329327444264011, 21260472950044855567435, 28344022674349323387979, 30705205915784145994827, 37788755640088613815371, 40149938881523436422219, 47233488605827904242763, 49594671847262726849611, 75567687503045775524939, 76748279123763186828363, 80290053985915420738635, 94457153434524356379723, 151125551228960098944075, 153486734470394921550923, 155847917711829744157771, 158209100953264566764619, 160570284194699389371467, 162931467436134211978315, 188904483091917260653643, 191265666333352083260491, 198349216057656551081035, 200710399299091373687883, 226683414954874422363211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 150 (v := 9823777131452105803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 123 (v := 1190415397848863409227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 105 (v := 2371007018566274712651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 8 (v := 4732190260001097319499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 28 (v := 7093373501435919926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 117 (v := 9454556742870742533195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 20 (v := 11815739984305565140043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 0 (v := 18899289708610032960587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 10 (v := 20079881329327444264011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 41 (v := 21260472950044855567435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 68 (v := 28344022674349323387979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 163 (v := 30705205915784145994827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 111 (v := 37788755640088613815371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 183 (v := 40149938881523436422219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 148 (v := 47233488605827904242763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 179 (v := 49594671847262726849611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 154 (v := 75567687503045775524939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 181 (v := 76748279123763186828363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 173 (v := 80290053985915420738635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 5 (v := 94457153434524356379723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 57 (v := 151125551228960098944075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 23 (v := 153486734470394921550923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 139 (v := 155847917711829744157771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 164 (v := 158209100953264566764619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 114 (v := 160570284194699389371467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 8 (v := 162931467436134211978315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 91 (v := 188904483091917260653643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 129 (v := 191265666333352083260491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 129 (v := 198349216057656551081035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 65 (v := 200710399299091373687883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 55 (v := 226683414954874422363211) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2784, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3136, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 9823777131452105803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9823777131452105803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9823777131452105803 keys moves eq walked)
end BirchLeaf3x15
namespace BirchLeaf3x16
def keys : List Nat := [10400237883755529291, 2371583479318578136139, 4732766720753400742987, 9455133203623045956683, 18899866169362336384075, 21261049410797158990923, 28344599135101626811467, 37789332100840917238859, 40150515342275739845707, 47234065066580207666251, 75568263963798078948427, 80290630446667724162123, 94457729895276659803211, 151126127689712402367563, 155848494172582047581259, 160570860655451692794955, 188905059552669564077131, 198349792518408854504523, 226683991415626725786699, 231406357898496371000395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 186 (v := 10400237883755529291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 139 (v := 2371583479318578136139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 39 (v := 4732766720753400742987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 144 (v := 9455133203623045956683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 26 (v := 18899866169362336384075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 66 (v := 21261049410797158990923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 86 (v := 28344599135101626811467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 144 (v := 37789332100840917238859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 10 (v := 40150515342275739845707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 167 (v := 47234065066580207666251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 183 (v := 75568263963798078948427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 6 (v := 80290630446667724162123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 21 (v := 94457729895276659803211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 92 (v := 151126127689712402367563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 170 (v := 155848494172582047581259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 140 (v := 160570860655451692794955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 123 (v := 188905059552669564077131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 148 (v := 198349792518408854504523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 84 (v := 226683991415626725786699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 146 (v := 231406357898496371000395) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10400237883755529291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10400237883755529291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10400237883755529291 keys moves eq walked)
end BirchLeaf3x16
namespace BirchLeaf3x17
def keys : List Nat := [10976698636058952779, 1191568319353470256203, 2372159940070881559627, 3552751560788292863051, 4733343181505704166475, 7094526422940526773323, 9455709664375349380171, 10636301285092760683595, 11816892905810171987019, 18900442630114639807563, 20081034250832051110987, 21261625871549462414411, 22442217492266873717835, 28345175595853930234955, 29525767216571341538379, 30706358837288752841803, 37789908561593220662347, 40151091803028043269195, 47234641527332511089739, 49595824768767333696587, 75568840424550382371915, 76749432045267793675339, 80291206907420027585611, 94458306356028963226699, 95638897976746374530123, 151126704150464705791051, 155849070633334351004747, 160571437116203996218443, 188905636013421867500619, 198350368979161157928011, 226684567876379029210187, 231406934359248674423883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 31 (v := 10976698636058952779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 158 (v := 1191568319353470256203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 171 (v := 2372159940070881559627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 115 (v := 3552751560788292863051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 70 (v := 4733343181505704166475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 57 (v := 7094526422940526773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 176 (v := 9455709664375349380171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 149 (v := 10636301285092760683595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 51 (v := 11816892905810171987019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 50 (v := 18900442630114639807563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 28 (v := 20081034250832051110987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 90 (v := 21261625871549462414411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 177 (v := 22442217492266873717835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 106 (v := 28345175595853930234955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 131 (v := 29525767216571341538379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 179 (v := 30706358837288752841803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 175 (v := 37789908561593220662347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 29 (v := 40151091803028043269195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 190 (v := 47234641527332511089739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 2 (v := 49595824768767333696587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 19 (v := 75568840424550382371915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 10 (v := 76749432045267793675339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 31 (v := 80291206907420027585611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 38 (v := 94458306356028963226699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 60 (v := 95638897976746374530123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 126 (v := 151126704150464705791051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 7 (v := 155849070633334351004747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 169 (v := 160571437116203996218443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 147 (v := 188905636013421867500619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 166 (v := 198350368979161157928011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 110 (v := 226684567876379029210187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 170 (v := 231406934359248674423883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10976698636058952779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10976698636058952779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10976698636058952779 keys moves eq walked)
end BirchLeaf3x17
