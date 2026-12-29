import Batch007
import Batch016
import Batch022
import Batch023
import Batch027
import Batch051
import Batch056
import Batch059
import Batch060
import Batch062
import Batch075
import Batch080
import Batch083
import Batch086
import Batch097
import Batch100
import Batch103
import Batch104
import Batch115
import Batch120
import Batch123
import Batch125
import Batch138
import Batch139
import Batch141
import Batch143
import Batch144
import Batch149
import Batch151
import Batch152
import Batch157
import Batch158
import Batch159
import Batch235
import Batch243
import Batch256
import Batch260
import Batch267
import Batch271
import Batch276
import Batch277
import Batch279
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x26
def keys : List Nat := [19052196887694083147, 1199643817605105386571, 2380235438322516689995, 9463785162626984510539, 11824968404061807117387, 18908518128366274937931, 21269701369801097544779, 28353251094105565365323, 30714434335540387972171, 37797984059844855792715, 38978575680562267096139, 40159167301279678399563, 47242717025584146220107, 49603900267018968826955, 56687449991323436647499, 59048633232758259254347, 66132182957062727074891, 68493366198497549681739, 151134779648716340921419, 153495962890151163528267, 160579512614455631348811, 162940695855890453955659, 170024245580194921776203, 172385428821629744383051, 179468978545934212203595, 181830161787369034810443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 3 (v := 19052196887694083147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 102 (v := 1199643817605105386571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 176 (v := 2380235438322516689995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 5 (v := 9463785162626984510539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 187 (v := 11824968404061807117387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 19 (v := 18908518128366274937931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 184 (v := 21269701369801097544779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 65 (v := 28353251094105565365323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 78 (v := 30714434335540387972171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 91 (v := 37797984059844855792715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 129 (v := 38978575680562267096139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 158 (v := 40159167301279678399563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 178 (v := 47242717025584146220107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 91 (v := 49603900267018968826955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 97 (v := 56687449991323436647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 86 (v := 59048633232758259254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 38 (v := 66132182957062727074891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 68 (v := 68493366198497549681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 74 (v := 151134779648716340921419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 125 (v := 153495962890151163528267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 91 (v := 160579512614455631348811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 60 (v := 162940695855890453955659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 77 (v := 170024245580194921776203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 47 (v := 172385428821629744383051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 178 (v := 179468978545934212203595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 15 (v := 181830161787369034810443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (784, [(11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (912, [(11, 12)]), (944, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19052196887694083147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19052196887694083147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19052196887694083147 keys moves eq walked)
end DeltaLeaf6x26
namespace DeltaLeaf6x27
def keys : List Nat := [19340427263845794891, 1199932047981257098315, 2380523668698668401739, 3561115289416079705163, 9464073393003136222283, 10644665013720547525707, 11825256634437958829131, 13005848255155370132555, 18908806358742426649675, 20089397979459837953099, 21269989600177249256523, 22450581220894660559947, 28353539324481717077067, 29534130945199128380491, 30714722565916539683915, 31895314186633950987339, 37798272290221007504459, 38978863910938418807883, 40159455531655830111307, 41340047152373241414731, 47243005255960297931851, 48423596876677709235275, 49604188497395120538699, 50784780118112531842123, 56687738221699588359243, 57868329842416999662667, 59048921463134410966091, 60229513083851822269515, 66132471187438878786635, 67313062808156290090059, 68493654428873701393483, 151135067879092492633163, 153496251120527315240011, 160579800844831783060555, 162940984086266605667403, 170024533810571073487947, 172385717052005896094795, 179469266776310363915339, 181830450017745186522187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 9 (v := 19340427263845794891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 106 (v := 1199932047981257098315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 182 (v := 2380523668698668401739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 180 (v := 3561115289416079705163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 11 (v := 9464073393003136222283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 31 (v := 10644665013720547525707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 0 (v := 11825256634437958829131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 106 (v := 13005848255155370132555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 23 (v := 18908806358742426649675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 77 (v := 20089397979459837953099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 188 (v := 21269989600177249256523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 6 (v := 22450581220894660559947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 70 (v := 28353539324481717077067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 177 (v := 29534130945199128380491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 82 (v := 30714722565916539683915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 190 (v := 31895314186633950987339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 97 (v := 37798272290221007504459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 133 (v := 38978863910938418807883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 162 (v := 40159455531655830111307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 164 (v := 41340047152373241414731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 183 (v := 47243005255960297931851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 104 (v := 48423596876677709235275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 94 (v := 49604188497395120538699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 105 (v := 50784780118112531842123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 99 (v := 56687738221699588359243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 73 (v := 57868329842416999662667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 88 (v := 59048921463134410966091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 191 (v := 60229513083851822269515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 41 (v := 66132471187438878786635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 91 (v := 67313062808156290090059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 71 (v := 68493654428873701393483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 79 (v := 151135067879092492633163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 130 (v := 153496251120527315240011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 96 (v := 160579800844831783060555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 64 (v := 162940984086266605667403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 81 (v := 170024533810571073487947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 51 (v := 172385717052005896094795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 182 (v := 179469266776310363915339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 18 (v := 181830450017745186522187) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19340427263845794891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19340427263845794891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19340427263845794891 keys moves eq walked)
end DeltaLeaf6x27
namespace DeltaLeaf6x28
def keys : List Nat := [19628657639997506635, 2380811899074820113483, 9464361623379287934027, 18909094589118578361419, 28353827554857868788811, 37798560520597159216203, 40159743762031981823051, 47243293486336449643595, 56688026452075740070987, 66132759417815030498379, 151135356109468644344907, 160580089075207934772299, 170024822040947225199691, 179469555006686515627083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 34 (v := 19628657639997506635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 15 (v := 2380811899074820113483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 33 (v := 9464361623379287934027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 42 (v := 18909094589118578361419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 89 (v := 28353827554857868788811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 117 (v := 37798560520597159216203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 181 (v := 40159743762031981823051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 7 (v := 47243293486336449643595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 106 (v := 56688026452075740070987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 49 (v := 66132759417815030498379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 104 (v := 151135356109468644344907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 117 (v := 160580089075207934772299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 100 (v := 170024822040947225199691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 8 (v := 179469555006686515627083) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19628657639997506635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19628657639997506635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19628657639997506635 keys moves eq walked)
end DeltaLeaf6x28
