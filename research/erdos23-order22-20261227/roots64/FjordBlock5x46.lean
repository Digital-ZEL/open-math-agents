import Batch007
import Batch012
import Batch016
import Batch023
import Batch025
import Batch028
import Batch033
import Batch036
import Batch038
import Batch039
import Batch043
import Batch044
import Batch046
import Batch051
import Batch060
import Batch065
import Batch069
import Batch075
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch116
import Batch119
import Batch120
import Batch124
import Batch125
import Batch130
import Batch131
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch157
import Batch159
import Batch160
import Batch168
import Batch181
import Batch189
import Batch193
import Batch198
import Batch203
import Batch207
import Batch210
import Batch236
import Batch241
import Batch257
import Batch267
import Batch268
import Batch270
import Batch277
import Batch307
import Batch315
import Batch318
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x44
def keys : List Nat := [22213724103166166091, 612509534461871817803, 1202805344820577469515, 2383396965537988772939, 2973692775896694424651, 3563988586255400076363, 4744580206972811379787, 5334876017331517031499, 5925171827690222683211, 7105763448407633986635, 7696059258766339638347, 8286355069125045290059, 9466946689842456593483, 11828129931277279200331, 14189313172712101807179, 16550496414146924414027, 18911679655581747020875, 20092271276299158324299, 21272862897016569627723, 22453454517733980931147, 23634046138451392234571, 24814637759168803537995, 25995229379886214841419, 27175821000603626144843, 28356412621321037448267, 30717595862755860055115, 33078779104190682661963, 35439962345625505268811, 37801145587060327875659, 38391441397419033527371, 38981737207777739179083, 40162328828495150482507, 40752624638853856134219, 41342920449212561785931, 42523512069929973089355, 43113807880288678741067, 43704103690647384392779, 44884695311364795696203, 46065286932082206999627, 47245878552799618303051, 49607061794234440909899, 51968245035669263516747, 54329428277104086123595, 56690611518538908730443, 57871203139256320033867, 59051794759973731337291, 60232386380691142640715, 61412978001408553944139, 62593569622125965247563, 63774161242843376550987, 66135344484278199157835, 68496527725713021764683, 70857710967147844371531, 75580077450017489585227, 80302443932887134798923, 85024810415756780012619, 89747176898626425226315, 94469543381496070440011, 99191909864365715653707, 103914276347235360867403, 108636642830105006081099, 151137941175931813004363, 152318532796649224307787, 160582674141671103431755, 170027407107410393859147, 171207998728127805162571, 179472140073149684286539, 226695804901846136423499, 236140537867585426850891, 245585270833324717278283, 255030003799064007705675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 143 (v := 22213724103166166091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 151 (v := 612509534461871817803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 152 (v := 1202805344820577469515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 80 (v := 2383396965537988772939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 157 (v := 2973692775896694424651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 23 (v := 3563988586255400076363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 182 (v := 4744580206972811379787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 119 (v := 5334876017331517031499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 190 (v := 5925171827690222683211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 55 (v := 7105763448407633986635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 139 (v := 7696059258766339638347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 18 (v := 8286355069125045290059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 131 (v := 9466946689842456593483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 57 (v := 11828129931277279200331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 97 (v := 14189313172712101807179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 70 (v := 16550496414146924414027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 124 (v := 18911679655581747020875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 98 (v := 20092271276299158324299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 35 (v := 21272862897016569627723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 17 (v := 22453454517733980931147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 16 (v := 23634046138451392234571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 64 (v := 24814637759168803537995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 16 (v := 25995229379886214841419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 148 (v := 27175821000603626144843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 171 (v := 28356412621321037448267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 124 (v := 30717595862755860055115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 163 (v := 33078779104190682661963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 53 (v := 35439962345625505268811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 10 (v := 37801145587060327875659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 105 (v := 38391441397419033527371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 162 (v := 38981737207777739179083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 40 (v := 40162328828495150482507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 81 (v := 40752624638853856134219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 183 (v := 41342920449212561785931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 18 (v := 42523512069929973089355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 151 (v := 43113807880288678741067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 86 (v := 43704103690647384392779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 99 (v := 44884695311364795696203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 91 (v := 46065286932082206999627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 82 (v := 47245878552799618303051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 139 (v := 49607061794234440909899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 15 (v := 51968245035669263516747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 120 (v := 54329428277104086123595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 140 (v := 56690611518538908730443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 85 (v := 57871203139256320033867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 108 (v := 59051794759973731337291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 5 (v := 60232386380691142640715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 10 (v := 61412978001408553944139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 179 (v := 62593569622125965247563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 100 (v := 63774161242843376550987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 91 (v := 66135344484278199157835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 98 (v := 68496527725713021764683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 177 (v := 70857710967147844371531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 60 (v := 75580077450017489585227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 102 (v := 80302443932887134798923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 4 (v := 85024810415756780012619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 163 (v := 89747176898626425226315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 16 (v := 94469543381496070440011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 151 (v := 99191909864365715653707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 40 (v := 103914276347235360867403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 33 (v := 108636642830105006081099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 15 (v := 151137941175931813004363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 43 (v := 152318532796649224307787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 18 (v := 160582674141671103431755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 177 (v := 170027407107410393859147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 39 (v := 171207998728127805162571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 83 (v := 179472140073149684286539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 125 (v := 226695804901846136423499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 62 (v := 236140537867585426850891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 119 (v := 245585270833324717278283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 75 (v := 255030003799064007705675) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(0, 3), (1, 11), (2, 12), (4, 10), (5, 7), (6, 8), (10, 11), (11, 12)])]
theorem walked : RowMask.check 22213724103166166091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22213724103166166091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22213724103166166091 keys moves eq walked)
end FjordLeaf5x44
namespace FjordLeaf5x45
def keys : List Nat := [22501954479317877835, 1203093575196729181259, 2383685195914140484683, 3564276816631551788107, 4744868437348963091531, 5925460058066374394955, 7106051678783785698379, 8286643299501197001803, 9467234920218608305227, 11828418161653430912075, 14189601403088253518923, 16550784644523076125771, 18911967885957898732619, 20092559506675310036043, 21273151127392721339467, 22453742748110132642891, 23634334368827543946315, 24814925989544955249739, 25995517610262366553163, 28356700851697189160011, 30717884093132011766859, 33079067334566834373707, 35440250576001656980555, 37801433817436479587403, 38982025438153890890827, 40162617058871302194251, 41343208679588713497675, 42523800300306124801099, 43704391921023536104523, 44884983541740947407947, 46065575162458358711371, 47246166783175770014795, 49607350024610592621643, 51968533266045415228491, 54329716507480237835339, 56690899748915060442187, 57871491369632471745611, 59052082990349883049035, 60232674611067294352459, 61413266231784705655883, 62593857852502116959307, 63774449473219528262731, 66135632714654350869579, 68496815956089173476427, 70857999197523996083275, 75580365680393641296971, 80302732163263286510667, 85025098646132931724363, 89747465129002576938059, 94469831611872222151755, 99192198094741867365451, 103914564577611512579147, 108636931060481157792843, 151138229406307964716107, 160582962372047255143499, 170027695337786545570891, 179472428303525835998283, 226696093132222288135243, 236140826097961578562635, 245585559063700868990027, 255030292029440159417419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 146 (v := 22501954479317877835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 155 (v := 1203093575196729181259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 82 (v := 2383685195914140484683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 26 (v := 3564276816631551788107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 184 (v := 4744868437348963091531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 0 (v := 5925460058066374394955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 57 (v := 7106051678783785698379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 20 (v := 8286643299501197001803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 134 (v := 9467234920218608305227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 59 (v := 11828418161653430912075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 99 (v := 14189601403088253518923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 72 (v := 16550784644523076125771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 125 (v := 18911967885957898732619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 99 (v := 20092559506675310036043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 36 (v := 21273151127392721339467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 18 (v := 22453742748110132642891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 17 (v := 23634334368827543946315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 65 (v := 24814925989544955249739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 17 (v := 25995517610262366553163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 174 (v := 28356700851697189160011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 126 (v := 30717884093132011766859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 165 (v := 33079067334566834373707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 55 (v := 35440250576001656980555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 13 (v := 37801433817436479587403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 164 (v := 38982025438153890890827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 42 (v := 40162617058871302194251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 185 (v := 41343208679588713497675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 20 (v := 42523800300306124801099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 88 (v := 43704391921023536104523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 101 (v := 44884983541740947407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 92 (v := 46065575162458358711371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 85 (v := 47246166783175770014795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 141 (v := 49607350024610592621643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 17 (v := 51968533266045415228491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 122 (v := 54329716507480237835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 141 (v := 56690899748915060442187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 86 (v := 57871491369632471745611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 109 (v := 59052082990349883049035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 6 (v := 60232674611067294352459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 11 (v := 61413266231784705655883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 180 (v := 62593857852502116959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 101 (v := 63774449473219528262731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 94 (v := 66135632714654350869579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 100 (v := 68496815956089173476427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 179 (v := 70857999197523996083275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 63 (v := 75580365680393641296971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 104 (v := 80302732163263286510667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 7 (v := 85025098646132931724363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 165 (v := 89747465129002576938059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 17 (v := 94469831611872222151755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 152 (v := 99192198094741867365451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 43 (v := 103914564577611512579147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 35 (v := 108636931060481157792843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 17 (v := 151138229406307964716107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 20 (v := 160582962372047255143499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 178 (v := 170027695337786545570891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 85 (v := 179472428303525835998283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 128 (v := 226696093132222288135243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 65 (v := 236140826097961578562635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 120 (v := 245585559063700868990027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 78 (v := 255030292029440159417419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(368, [(11, 12)])]
theorem walked : RowMask.check 22501954479317877835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22501954479317877835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22501954479317877835 keys moves eq walked)
end FjordLeaf5x45
namespace FjordLeaf5x46
def keys : List Nat := [23078415231621301323, 18912544346710202156107, 37802010278188783010891, 56691476209667363865675, 75580942141145944720459, 94470408072624525575243, 151138805867060268139595, 170028271798538848994379, 226696669592974591558731, 245586135524453172413515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 174 (v := 23078415231621301323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 153 (v := 18912544346710202156107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 33 (v := 37802010278188783010891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 151 (v := 56691476209667363865675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 88 (v := 75580942141145944720459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 35 (v := 94470408072624525575243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 43 (v := 151138805867060268139595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 11 (v := 170028271798538848994379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 152 (v := 226696669592974591558731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 137 (v := 245586135524453172413515) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (384, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (896, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 23078415231621301323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23078415231621301323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23078415231621301323 keys moves eq walked)
end FjordLeaf5x46
