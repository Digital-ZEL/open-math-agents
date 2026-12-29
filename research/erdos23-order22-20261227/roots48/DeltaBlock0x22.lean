import Batch005
import Batch015
import Batch021
import Batch022
import Batch032
import Batch038
import Batch042
import Batch049
import Batch050
import Batch059
import Batch064
import Batch068
import Batch074
import Batch080
import Batch083
import Batch088
import Batch091
import Batch092
import Batch096
import Batch102
import Batch103
import Batch113
import Batch114
import Batch128
import Batch129
import Batch137
import Batch138
import Batch145
import Batch166
import Batch173
import Batch180
import Batch184
import Batch197
import Batch200
import Batch203
import Batch204
import Batch213
import Batch218
import Batch219
import Batch233
import Batch234
import Batch243
import Batch247
import Batch255
import Batch256
import Batch260
import Batch262
import Batch284
import Batch285
import Batch294
import Batch295
import Batch305
import Batch306
import Batch311
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x18
def keys : List Nat := [10958686710409921611, 1191550307427821225035, 2372141928145232528459, 4733325169580055135307, 5913916790297466438731, 7094508411014877742155, 9455691652449700349003, 11816874893884522955851, 14178058135319345562699, 16539241376754168169547, 18900424618188990776395, 20081016238906402079819, 21261607859623813383243, 23622791101058635990091, 24803382721776047293515, 25983974342493458596939, 28345157583928281203787, 30706340825363103810635, 37789890549667571631179, 42512257032537216844875, 47234623515406862058571, 51956989998276507272267, 75568822412624733340747, 76749414033342144644171, 80291188895494378554443, 81471780516211789857867, 94458288344103314195531, 95638879964820725498955, 99180654826972959409227, 100361246447690370712651, 113347754275581895050315, 118070120758451540264011, 151126686138539056759883, 155849052621408701973579, 160571419104278347187275, 165293785587147992400971, 226684549864453380179019, 231406916347323025392715]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 19 (v := 10958686710409921611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 149 (v := 1191550307427821225035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 163 (v := 2372141928145232528459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 59 (v := 4733325169580055135307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 75 (v := 5913916790297466438731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 49 (v := 7094508411014877742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 166 (v := 9455691652449700349003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 44 (v := 11816874893884522955851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 156 (v := 14178058135319345562699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 179 (v := 16539241376754168169547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 47 (v := 18900424618188990776395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 25 (v := 20081016238906402079819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 87 (v := 21261607859623813383243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 89 (v := 23622791101058635990091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 27 (v := 24803382721776047293515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 154 (v := 25983974342493458596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 103 (v := 28345157583928281203787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 177 (v := 30706340825363103810635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 165 (v := 37789890549667571631179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 152 (v := 42512257032537216844875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 182 (v := 47234623515406862058571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 122 (v := 51956989998276507272267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 11 (v := 75568822412624733340747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 3 (v := 76749414033342144644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 24 (v := 80291188895494378554443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 21 (v := 81471780516211789857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 36 (v := 94458288344103314195531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 59 (v := 95638879964820725498955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 79 (v := 99180654826972959409227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 162 (v := 100361246447690370712651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 84 (v := 113347754275581895050315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 190 (v := 118070120758451540264011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 115 (v := 151126686138539056759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 189 (v := 155849052621408701973579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 160 (v := 160571419104278347187275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 58 (v := 165293785587147992400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 102 (v := 226684549864453380179019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 163 (v := 231406916347323025392715) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(0, 4), (1, 4), (2, 9), (3, 11), (4, 7), (5, 12), (6, 12), (8, 9), (9, 11), (10, 12)]), (112, [(11, 12)]), (304, [(0, 4), (1, 4), (2, 9), (3, 11), (4, 7), (5, 12), (6, 12), (8, 9), (9, 11), (10, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2688, [(0, 9), (1, 4), (2, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2752, [(0, 9), (1, 4), (2, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 10958686710409921611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10958686710409921611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10958686710409921611 keys moves eq walked)
end DeltaLeaf0x18
namespace DeltaLeaf0x19
def keys : List Nat := [11535147462713345099, 4733901630332358558795, 9456268113202003772491, 18901001078941294199883, 28345734044680584627275, 37790467010419875054667, 42512833493289520268363, 47235199976159165482059, 75569398873377036764235, 80291765356246681977931, 94458864804855617619019, 113348330736334198473803, 118070697219203843687499, 151127262599291360183371, 160571995565030650610763, 188906194462248521892939, 198350927427987812320331, 226685126325205683602507, 264464058188162845312075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 48 (v := 11535147462713345099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 79 (v := 4733901630332358558795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 188 (v := 9456268113202003772491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 64 (v := 18901001078941294199883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 115 (v := 28345734044680584627275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 190 (v := 37790467010419875054667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 168 (v := 42512833493289520268363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 5 (v := 47235199976159165482059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 32 (v := 75569398873377036764235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 38 (v := 80291765356246681977931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 49 (v := 94458864804855617619019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 103 (v := 113348330736334198473803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 8 (v := 118070697219203843687499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 142 (v := 151127262599291360183371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 180 (v := 160571995565030650610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 161 (v := 188906194462248521892939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 173 (v := 198350927427987812320331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 123 (v := 226685126325205683602507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 72 (v := 264464058188162845312075) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 11535147462713345099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11535147462713345099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11535147462713345099 keys moves eq walked)
end DeltaLeaf0x19
namespace DeltaLeaf0x20
def keys : List Nat := [12111608215016768587, 1192703228932428072011, 2373294849649839375435, 4734478091084661982283, 5915069711802073285707, 7095661332519484589131, 9456844573954307195979, 11818027815389129802827, 18901577539693597623371, 20082169160411008926795, 21262760781128420230219, 28346310505432888050763, 30707493746867710657611, 37791043471172178478155, 42513409954041823691851, 47235776436911468905547, 75569975334129340187723, 76750566954846751491147, 80292341816998985401419, 81472933437716396704843, 94459441265607921042507, 95640032886325332345931, 113348907197086501897291, 118071273679956147110987, 151127839060043663606859, 153489022301478486213707, 160572572025782954034251, 162933755267217776641099, 188906770923000825316427, 198351503888740115743819, 226685702785957987025995, 264464634648915148735563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 80 (v := 12111608215016768587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 172 (v := 1192703228932428072011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 186 (v := 2373294849649839375435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 102 (v := 4734478091084661982283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 91 (v := 5915069711802073285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 66 (v := 7095661332519484589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 26 (v := 9456844573954307195979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 64 (v := 11818027815389129802827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 85 (v := 18901577539693597623371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 38 (v := 20082169160411008926795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 100 (v := 21262760781128420230219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 133 (v := 28346310505432888050763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 187 (v := 30707493746867710657611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 28 (v := 37791043471172178478155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 189 (v := 42513409954041823691851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 27 (v := 47235776436911468905547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 60 (v := 75569975334129340187723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 20 (v := 76750566954846751491147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 59 (v := 80292341816998985401419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 34 (v := 81472933437716396704843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 65 (v := 94459441265607921042507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 67 (v := 95640032886325332345931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 125 (v := 113348907197086501897291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 21 (v := 118071273679956147110987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 174 (v := 151127839060043663606859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 40 (v := 153489022301478486213707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 18 (v := 160572572025782954034251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 23 (v := 162933755267217776641099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 191 (v := 188906770923000825316427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 3 (v := 198351503888740115743819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 151 (v := 226685702785957987025995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 93 (v := 264464634648915148735563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 12111608215016768587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12111608215016768587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12111608215016768587 keys moves eq walked)
end DeltaLeaf0x20
namespace DeltaLeaf0x21
def keys : List Nat := [12688068967320192075, 2373871310402142798923, 4735054551836965405771, 7096237793271788012619, 9457421034706610619467, 11818604276141433226315, 18902154000445901046859, 21263337241880723653707, 28346886966185191474251, 30708070207620014081099, 37791619931924481901643, 42513986414794127115339, 47236352897663772329035, 75570551794881643611211, 80292918277751288824907, 94460017726360224465995, 113349483657838805320779, 118071850140708450534475, 151128415520795967030347, 160573148486535257457739, 188907347383753128739915, 198352080349492419167307, 226686279246710290449483, 264465211109667452159051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 103 (v := 12688068967320192075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 17 (v := 2373871310402142798923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 117 (v := 4735054551836965405771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 82 (v := 7096237793271788012619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 47 (v := 9457421034706610619467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 84 (v := 11818604276141433226315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 99 (v := 18902154000445901046859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 111 (v := 21263337241880723653707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 145 (v := 28346886966185191474251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 3 (v := 30708070207620014081099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 49 (v := 37791619931924481901643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 11 (v := 42513986414794127115339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 43 (v := 47236352897663772329035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 81 (v := 75570551794881643611211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 73 (v := 80292918277751288824907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 75 (v := 94460017726360224465995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 140 (v := 113349483657838805320779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 27 (v := 118071850140708450534475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 5 (v := 151128415520795967030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 39 (v := 160573148486535257457739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 20 (v := 188907347383753128739915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 19 (v := 198352080349492419167307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 172 (v := 226686279246710290449483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 105 (v := 264465211109667452159051) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 12688068967320192075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12688068967320192075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12688068967320192075 keys moves eq walked)
end DeltaLeaf0x21
namespace DeltaLeaf0x22
def keys : List Nat := [13840990471927039051, 18903306921950507893835, 37792772853429088748619, 75571704716386250458187, 94461170647864831312971, 113350636579343412167755, 151129568442300573877323, 188908500305257735586891, 226687432168214897296459, 264466364031172059006027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 153 (v := 13840990471927039051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 123 (v := 18903306921950507893835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 90 (v := 37792772853429088748619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 117 (v := 75571704716386250458187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 94 (v := 94461170647864831312971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 174 (v := 113350636579343412167755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 48 (v := 151129568442300573877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 56 (v := 188908500305257735586891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 16 (v := 226687432168214897296459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 132 (v := 264466364031172059006027) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13840990471927039051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13840990471927039051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13840990471927039051 keys moves eq walked)
end DeltaLeaf0x22
