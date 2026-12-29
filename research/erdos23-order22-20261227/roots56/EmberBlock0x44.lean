import Batch009
import Batch010
import Batch017
import Batch024
import Batch035
import Batch039
import Batch043
import Batch044
import Batch052
import Batch053
import Batch060
import Batch061
import Batch066
import Batch076
import Batch077
import Batch080
import Batch081
import Batch089
import Batch090
import Batch091
import Batch098
import Batch099
import Batch117
import Batch118
import Batch121
import Batch124
import Batch125
import Batch130
import Batch131
import Batch132
import Batch134
import Batch140
import Batch144
import Batch237
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch260
import Batch268
import Batch277
import Batch286
import Batch287
import Batch289
import Batch291
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x39
def keys : List Nat := [39223274405890557003, 4761589757275535770699, 9483956240145180984395, 18928689205884471411787, 28373422171623761839179, 37818155137363052266571, 47262888103102342693963, 151154950726234537395275, 160599683691973827822667, 170044416657713118250059, 179489149623452408677451, 188933882589191699104843, 198378615554930989532235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 128 (v := 39223274405890557003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 19 (v := 4761589757275535770699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 163 (v := 9483956240145180984395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 191 (v := 18928689205884471411787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 159 (v := 28373422171623761839179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 65 (v := 37818155137363052266571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 40 (v := 47262888103102342693963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 171 (v := 151154950726234537395275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 139 (v := 160599683691973827822667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 165 (v := 170044416657713118250059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 151 (v := 179489149623452408677451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 70 (v := 188933882589191699104843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 82 (v := 198378615554930989532235) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)])]
theorem walked : RowMask.check 39223274405890557003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39223274405890557003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39223274405890557003 keys moves eq walked)
end EmberLeaf0x39
namespace EmberLeaf0x40
def keys : List Nat := [39799735158193980491, 1220391355875605283915, 2400982976593016587339, 4762166218027839194187, 5942757838745250497611, 7123349459462661801035, 9484532700897484407883, 11845715942332307014731, 14206899183767129621579, 18929265666636774835275, 20109857287354186138699, 23651632149506420048971, 28373998632376065262667, 37818731598115355690059, 38999323218832766993483, 40179914839550178296907, 42541098080985000903755, 44902281322419823510603, 47263464563854646117451, 49624647805289468724299, 151155527186986840818763, 153516710428421663425611, 160600260152726131246155, 162961443394160953853003, 170044993118465421673547, 179489726084204712100939, 188934459049944002528331, 191295642291378825135179, 198379192015683292955723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 159 (v := 39799735158193980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 100 (v := 1220391355875605283915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 96 (v := 2400982976593016587339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 49 (v := 4762166218027839194187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 80 (v := 5942757838745250497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 186 (v := 7123349459462661801035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 190 (v := 9484532700897484407883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 189 (v := 11845715942332307014731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 18 (v := 14206899183767129621579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 23 (v := 18929265666636774835275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 165 (v := 20109857287354186138699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 156 (v := 23651632149506420048971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 181 (v := 28373998632376065262667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 92 (v := 37818731598115355690059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 14 (v := 38999323218832766993483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 165 (v := 40179914839550178296907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 176 (v := 42541098080985000903755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 170 (v := 44902281322419823510603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 58 (v := 47263464563854646117451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 29 (v := 49624647805289468724299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 9 (v := 151155527186986840818763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 59 (v := 153516710428421663425611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 163 (v := 160600260152726131246155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 139 (v := 162961443394160953853003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 188 (v := 170044993118465421673547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 169 (v := 179489726084204712100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 96 (v := 188934459049944002528331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 17 (v := 191295642291378825135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 98 (v := 198379192015683292955723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (1, 2), (3, 12), (5, 10), (8, 9)]), (336, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 12), (5, 10), (6, 9), (7, 11), (8, 10), (9, 11), (10, 12)])]
theorem walked : RowMask.check 39799735158193980491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39799735158193980491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39799735158193980491 keys moves eq walked)
end EmberLeaf0x40
namespace EmberLeaf0x41
def keys : List Nat := [46140803433531638859, 18935606734912112493643, 37825072666390693348427, 151161868255262178477131, 188940800118219340186699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 81 (v := 46140803433531638859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 119 (v := 18935606734912112493643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 180 (v := 37825072666390693348427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 119 (v := 151161868255262178477131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 178 (v := 188940800118219340186699) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46140803433531638859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46140803433531638859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46140803433531638859 keys moves eq walked)
end EmberLeaf0x41
namespace EmberLeaf0x42
def keys : List Nat := [46717264185835062347, 1227308884903246365771, 2407900505620657669195, 4769083747055480276043, 7130266988490302882891, 9491450229925125489739, 11852633471359948096587, 14213816712794770703435, 18936183195664415917131, 20116774816381827220555, 23658549678534061130827, 28380916161403706344523, 37825649127142996771915, 39006240747860408075339, 40186832368577819378763, 42548015610012641985611, 44909198851447464592459, 47270382092882287199307, 151162444716014481900619, 153523627957449304507467, 155884811198884127114315, 158245994440318949721163, 160607177681753772328011, 188941376578971643610187, 193663743061841288823883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 97 (v := 46717264185835062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 145 (v := 1227308884903246365771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 165 (v := 2407900505620657669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 117 (v := 4769083747055480276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 41 (v := 7130266988490302882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 75 (v := 9491450229925125489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 50 (v := 11852633471359948096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 52 (v := 14213816712794770703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 133 (v := 18936183195664415917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 7 (v := 20116774816381827220555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 9 (v := 23658549678534061130827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 43 (v := 28380916161403706344523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 2 (v := 37825649127142996771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 23 (v := 39006240747860408075339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 4 (v := 40186832368577819378763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 35 (v := 42548015610012641985611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 185 (v := 44909198851447464592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 101 (v := 47270382092882287199307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 134 (v := 151162444716014481900619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 92 (v := 153523627957449304507467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 112 (v := 155884811198884127114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 102 (v := 158245994440318949721163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 5 (v := 160607177681753772328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 0 (v := 188941376578971643610187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 175 (v := 193663743061841288823883) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (1, 2), (3, 12), (5, 10), (8, 9)]), (336, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (672, [(0, 10), (1, 5), (2, 9), (3, 7), (4, 11), (5, 7), (6, 12), (7, 8), (8, 10)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2208, [(0, 10), (1, 5), (2, 11), (3, 7), (4, 9), (5, 7), (6, 12), (7, 8), (8, 10)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2592, [(0, 10), (1, 5), (2, 9), (3, 11), (4, 11), (5, 7), (6, 8), (7, 12), (8, 10), (9, 12), (10, 12)]), (2656, [(0, 10), (1, 5), (2, 9), (3, 11), (4, 11), (5, 7), (6, 8), (7, 12), (8, 10), (9, 12), (10, 12)]), (2688, [(0, 10), (1, 9), (2, 11), (3, 5), (4, 7), (6, 8), (7, 12), (8, 11), (9, 10), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 12), (5, 10), (6, 9), (7, 11), (8, 10), (9, 11), (10, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 46717264185835062347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46717264185835062347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46717264185835062347 keys moves eq walked)
end EmberLeaf0x42
namespace EmberLeaf0x43
def keys : List Nat := [48446646442745332811, 4770813129312390546507, 9493179612182035760203, 18937912577921326187595, 23660279060790971401291, 28382645543660616614987, 37827378509399907042379, 42549744992269552256075, 47272111475139197469771, 151164174098271392171083, 160608907064010682598475, 188943105961228553880651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 131 (v := 48446646442745332811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 141 (v := 4770813129312390546507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 102 (v := 9493179612182035760203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 163 (v := 18937912577921326187595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 24 (v := 23660279060790971401291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 67 (v := 28382645543660616614987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 28 (v := 37827378509399907042379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 52 (v := 42549744992269552256075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 120 (v := 47272111475139197469771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 165 (v := 151164174098271392171083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 26 (v := 160608907064010682598475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 22 (v := 188943105961228553880651) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (2688, [(0, 10), (1, 9), (2, 11), (3, 5), (4, 7), (6, 8), (7, 12), (8, 11), (9, 10), (11, 12)])]
theorem walked : RowMask.check 48446646442745332811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48446646442745332811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48446646442745332811 keys moves eq walked)
end EmberLeaf0x43
namespace EmberLeaf0x44
def keys : List Nat := [49023107195048756299, 1229614727912460059723, 2410206348629871363147, 4771389590064693969995, 5951981210782105273419, 7132572831499516576843, 9493756072934339183691, 11854939314369161790539, 14216122555803984397387, 18938489038673629611083, 20119080659391040914507, 23660855521543274824779, 24841447142260686128203, 28383222004412920038475, 37827954970152210465867, 39008546590869621769291, 40189138211587033072715, 42550321453021855679563, 43730913073739266982987, 44911504694456678286411, 47272687935891500893259, 151164750559023695594571, 153525933800458518201419, 160609483524762986021963, 188943682421980857304139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 142 (v := 49023107195048756299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 162 (v := 1229614727912460059723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 190 (v := 2410206348629871363147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 148 (v := 4771389590064693969995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 109 (v := 5951981210782105273419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 52 (v := 7132572831499516576843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 112 (v := 9493756072934339183691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 65 (v := 11854939314369161790539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 64 (v := 14216122555803984397387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 172 (v := 18938489038673629611083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 18 (v := 20119080659391040914507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 28 (v := 23660855521543274824779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 111 (v := 24841447142260686128203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 74 (v := 28383222004412920038475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 38 (v := 37827954970152210465867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 28 (v := 39008546590869621769291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 16 (v := 40189138211587033072715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 58 (v := 42550321453021855679563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 113 (v := 43730913073739266982987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 189 (v := 44911504694456678286411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 126 (v := 47272687935891500893259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 176 (v := 151164750559023695594571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 104 (v := 153525933800458518201419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 34 (v := 160609483524762986021963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 32 (v := 188943682421980857304139) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (672, [(0, 10), (1, 5), (2, 9), (3, 7), (4, 11), (5, 7), (6, 12), (7, 8), (8, 10)]), (704, [(0, 6), (4, 12), (5, 11), (10, 12)]), (736, [(0, 6), (4, 12), (5, 11), (10, 12)]), (2208, [(0, 10), (1, 5), (2, 11), (3, 7), (4, 9), (5, 7), (6, 12), (7, 8), (8, 10)]), (2592, [(0, 10), (1, 5), (2, 9), (3, 11), (4, 11), (5, 7), (6, 8), (7, 12), (8, 10), (9, 12), (10, 12)]), (2688, [(0, 10), (1, 9), (2, 11), (3, 5), (4, 7), (6, 8), (7, 12), (8, 11), (9, 10), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 12), (5, 10), (6, 9), (7, 11), (8, 10), (9, 11), (10, 12)])]
theorem walked : RowMask.check 49023107195048756299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49023107195048756299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49023107195048756299 keys moves eq walked)
end EmberLeaf0x44
