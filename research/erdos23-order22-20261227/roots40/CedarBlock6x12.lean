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
import Batch055
import Batch058
import Batch062
import Batch072
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch111
import Batch112
import Batch122
import Batch127
import Batch133
import Batch148
import Batch151
import Batch152
import Batch153
import Batch155
import Batch163
import Batch164
import Batch172
import Batch178
import Batch179
import Batch183
import Batch212
import Batch218
import Batch231
import Batch240
import Batch242
import Batch245
import Batch246
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch265
import Batch266
import Batch270
import Batch272
import Batch274
import Batch276
import Batch282
import Batch283
import Batch288
import Batch290
import Batch292
import Batch297
import Batch298
import Batch299
import Batch300
import Batch303
import Batch304
import Batch311
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf6x8
def keys : List Nat := [3473693137791550539, 2364656934572614157387, 4725840176007436764235, 7087023417442259371083, 9448206658877081977931, 11809389900311904584779, 18892939624616372405323, 21254122866051195012171, 23615306107486017619019, 28337672590355662832715, 30698855831790485439563, 37782405556094953260107, 40143588797529775866955, 42504772038964598473803, 56671871487573534114891, 59033054729008356721739, 61394237970443179328587, 75561337419052114969675, 80283703901921760183371, 113340269282009276679243, 118062635764878921892939, 151119201144966438388811, 160563934110705728816203, 170008667076445019243595, 179453400042184309670987, 188898133007923600098379, 207787598939402180953163, 226677064870880761807947, 264455996733837923517515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 97 (v := 3473693137791550539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 17 (v := 2364656934572614157387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 135 (v := 4725840176007436764235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 32 (v := 7087023417442259371083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 48 (v := 9448206658877081977931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 18 (v := 11809389900311904584779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 11 (v := 18892939624616372405323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 20 (v := 21254122866051195012171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 58 (v := 23615306107486017619019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 77 (v := 28337672590355662832715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 52 (v := 30698855831790485439563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 118 (v := 37782405556094953260107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 9 (v := 40143588797529775866955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 75 (v := 42504772038964598473803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 86 (v := 56671871487573534114891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 186 (v := 59033054729008356721739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 79 (v := 61394237970443179328587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 176 (v := 75561337419052114969675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 146 (v := 80283703901921760183371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 4 (v := 113340269282009276679243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 42 (v := 118062635764878921892939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 23 (v := 151119201144966438388811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 8 (v := 160563934110705728816203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 131 (v := 170008667076445019243595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 101 (v := 179453400042184309670987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 111 (v := 188898133007923600098379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 188 (v := 207787598939402180953163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 88 (v := 226677064870880761807947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 17 (v := 264455996733837923517515) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (864, [(11, 12)])]
theorem walked : RowMask.check 3473693137791550539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3473693137791550539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3473693137791550539 keys moves eq walked)
end CedarLeaf6x8
namespace CedarLeaf6x9
def keys : List Nat := [4050153890094974027, 1184641774607506277451, 2365233395324917580875, 3545825016042328884299, 4726416636759740187723, 5907008257477151491147, 7087599878194562794571, 8268191498911974097995, 9448783119629385401419, 10629374740346796704843, 11809966361064208008267, 12990557981781619311691, 18893516085368675828811, 21254699326803498435659, 23615882568238321042507, 25977065809673143649355, 28338249051107966256203, 30699432292542788863051, 37782982016847256683595, 40144165258282079290443, 42505348499716901897291, 44866531741151724504139, 56672447948325837538379, 59033631189760660145227, 61394814431195482752075, 63755997672630305358923, 75561913879804418393163, 76742505500521829696587, 80284280362674063606859, 81464871983391474910283, 113340845742761580102731, 118063212225631225316427, 151119777605718741812299, 160564510571458032239691, 170009243537197322667083, 179453976502936613094475, 188898709468675903521867, 207788175400154484376651, 226677641331633065231435, 264456573194590226941003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 152 (v := 4050153890094974027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 129 (v := 1184641774607506277451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 61 (v := 2365233395324917580875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 172 (v := 3545825016042328884299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 179 (v := 4726416636759740187723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 155 (v := 5907008257477151491147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 74 (v := 7087599878194562794571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 81 (v := 8268191498911974097995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 96 (v := 9448783119629385401419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 45 (v := 10629374740346796704843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 59 (v := 11809966361064208008267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 8 (v := 12990557981781619311691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 48 (v := 18893516085368675828811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 45 (v := 21254699326803498435659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 81 (v := 23615882568238321042507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 55 (v := 25977065809673143649355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 118 (v := 28338249051107966256203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 81 (v := 30699432292542788863051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 161 (v := 37782982016847256683595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 37 (v := 40144165258282079290443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 110 (v := 42505348499716901897291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 68 (v := 44866531741151724504139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 103 (v := 56672447948325837538379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 3 (v := 59033631189760660145227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 89 (v := 61394814431195482752075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 56 (v := 63755997672630305358923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 29 (v := 75561913879804418393163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 62 (v := 76742505500521829696587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 184 (v := 80284280362674063606859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 147 (v := 81464871983391474910283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 33 (v := 113340845742761580102731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 63 (v := 118063212225631225316427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 76 (v := 151119777605718741812299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 56 (v := 160564510571458032239691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 167 (v := 170009243537197322667083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 142 (v := 179453976502936613094475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 149 (v := 188898709468675903521867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 11 (v := 207788175400154484376651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 132 (v := 226677641331633065231435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 42 (v := 264456573194590226941003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4050153890094974027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4050153890094974027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4050153890094974027 keys moves eq walked)
end CedarLeaf6x9
namespace CedarLeaf6x10
def keys : List Nat := [4626614642398397515, 18894092546120979252299, 37783558477599560107083, 56673024409078140961867, 75562490340556721816651, 113341422203513883526219, 151120354066471045235787, 170009819997949626090571, 188899285929428206945355, 207788751860906787800139, 226678217792385368654923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 4 (v := 4626614642398397515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 87 (v := 18894092546120979252299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 8 (v := 37783558477599560107083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 112 (v := 56673024409078140961867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 65 (v := 75562490340556721816651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 58 (v := 113341422203513883526219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 119 (v := 151120354066471045235787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 14 (v := 170009819997949626090571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 188 (v := 188899285929428206945355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 20 (v := 207788751860906787800139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 168 (v := 226678217792385368654923) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(3584, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (9, 10), (10, 11)])]
theorem walked : RowMask.check 4626614642398397515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4626614642398397515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4626614642398397515 keys moves eq walked)
end CedarLeaf6x10
namespace CedarLeaf6x11
def keys : List Nat := [4914845018550109259, 1185506465735961412683, 2366098086453372716107, 3546689707170784019531, 4727281327888195322955, 5907872948605606626379, 7088464569323017929803, 8269056190040429233227, 18894380776497130964043, 21255564017931953570891, 23616747259366776177739, 25977930500801598784587, 37783846707975711818827, 40145029949410534425675, 42506213190845357032523, 44867396432280179639371, 56673312639454292673611, 59034495880889115280459, 61395679122323937887307, 63756862363758760494155, 75562778570932873528395, 76743370191650284831819, 80285145053802518742091, 81465736674519930045515, 151120642296847196947531, 152301233917564608250955, 153481825538282019554379, 154662417158999430857803, 155843008779716842161227, 157023600400434253464651, 158204192021151664768075, 159384783641869076071499, 170010108228325777802315, 172371291469760600409163, 174732474711195423016011, 177093657952630245622859, 188899574159804358657099, 191260757401239181263947, 207789040091282939511883, 210150223332717762118731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 37 (v := 4914845018550109259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 161 (v := 1185506465735961412683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 86 (v := 2366098086453372716107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 7 (v := 3546689707170784019531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 18 (v := 4727281327888195322955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 184 (v := 5907872948605606626379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 99 (v := 7088464569323017929803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 105 (v := 8269056190040429233227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 120 (v := 18894380776497130964043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 66 (v := 21255564017931953570891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 106 (v := 23616747259366776177739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 74 (v := 25977930500801598784587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 39 (v := 37783846707975711818827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 53 (v := 40145029949410534425675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 138 (v := 42506213190845357032523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 84 (v := 44867396432280179639371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 119 (v := 56673312639454292673611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 7 (v := 59034495880889115280459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 95 (v := 61395679122323937887307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 59 (v := 63756862363758760494155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 94 (v := 75562778570932873528395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 84 (v := 76743370191650284831819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 19 (v := 80285145053802518742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 167 (v := 81465736674519930045515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 151 (v := 151120642296847196947531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 116 (v := 152301233917564608250955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 107 (v := 153481825538282019554379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 21 (v := 154662417158999430857803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 191 (v := 155843008779716842161227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 60 (v := 157023600400434253464651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 94 (v := 158204192021151664768075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 175 (v := 159384783641869076071499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 46 (v := 170010108228325777802315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 167 (v := 172371291469760600409163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 146 (v := 174732474711195423016011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 117 (v := 177093657952630245622859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 25 (v := 188899574159804358657099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 66 (v := 191260757401239181263947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 25 (v := 207789040091282939511883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 38 (v := 210150223332717762118731) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(1536, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 7), (7, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 9), (9, 10), (10, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (8, 9), (9, 11), (10, 12), (11, 12)]), (2656, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (8, 9), (9, 11), (10, 12), (11, 12)]), (2880, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (8, 9), (9, 11), (10, 12), (11, 12)]), (2912, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 6), (5, 10), (6, 12), (8, 9), (9, 11), (10, 12), (11, 12)]), (3072, [(0, 3), (1, 10), (2, 11), (3, 9), (4, 9), (5, 6), (6, 7), (7, 12), (8, 12), (9, 12)]), (3088, [(0, 3), (1, 10), (2, 11), (3, 9), (4, 9), (5, 6), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4914845018550109259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4914845018550109259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4914845018550109259 keys moves eq walked)
end CedarLeaf6x11
namespace CedarLeaf6x12
def keys : List Nat := [5203075394701821003, 1185794696112113124427, 2366386316829524427851, 4727569558264347034699, 7088752799699169641547, 18894669006873282675787, 21255852248308105282635, 23617035489742927889483, 25978218731177750496331, 37784134938351863530571, 40145318179786686137419, 42506501421221508744267, 44867684662656331351115, 56673600869830444385355, 59034784111265266992203, 61395967352700089599051, 63757150594134912205899, 75563066801309025240139, 76743658422026436543563, 80285433284178670453835, 113341998664266186949707, 118064365147135832163403, 151120930527223348659275, 153482113768658171266123, 155843297010092993872971, 158204480251527816479819, 170010396458701929514059, 172371579700136752120907, 174732762941571574727755, 177093946183006397334603, 188899862390180510368843, 191261045631615332975691, 193622228873050155582539, 195983412114484978189387, 207789328321659091223627, 210150511563093913830475, 212511694804528736437323, 214872878045963559044171, 226678794253137672078411, 231401160736007317292107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 64 (v := 5203075394701821003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 186 (v := 1185794696112113124427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 113 (v := 2366386316829524427851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 43 (v := 4727569558264347034699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 119 (v := 7088752799699169641547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 145 (v := 18894669006873282675787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 88 (v := 21255852248308105282635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 128 (v := 23617035489742927889483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 88 (v := 25978218731177750496331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 63 (v := 37784134938351863530571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 69 (v := 40145318179786686137419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 161 (v := 42506501421221508744267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 96 (v := 44867684662656331351115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 128 (v := 56673600869830444385355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 11 (v := 59034784111265266992203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 104 (v := 61395967352700089599051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 63 (v := 63757150594134912205899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 119 (v := 75563066801309025240139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 100 (v := 76743658422026436543563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 42 (v := 80285433284178670453835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 90 (v := 113341998664266186949707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 90 (v := 118064365147135832163403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 178 (v := 151120930527223348659275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 134 (v := 153482113768658171266123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 24 (v := 155843297010092993872971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 114 (v := 158204480251527816479819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 71 (v := 170010396458701929514059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 189 (v := 172371579700136752120907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 167 (v := 174732762941571574727755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 131 (v := 177093946183006397334603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 49 (v := 188899862390180510368843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 82 (v := 191261045631615332975691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 103 (v := 193622228873050155582539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 115 (v := 195983412114484978189387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 33 (v := 207789328321659091223627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 42 (v := 210150511563093913830475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 119 (v := 212511694804528736437323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 0 (v := 214872878045963559044171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 29 (v := 226678794253137672078411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 29 (v := 231401160736007317292107) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (1104, [(11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)])]
theorem walked : RowMask.check 5203075394701821003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5203075394701821003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5203075394701821003 keys moves eq walked)
end CedarLeaf6x12
