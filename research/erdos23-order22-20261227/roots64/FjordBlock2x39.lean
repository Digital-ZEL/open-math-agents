import Batch010
import Batch017
import Batch024
import Batch035
import Batch053
import Batch056
import Batch061
import Batch066
import Batch077
import Batch080
import Batch084
import Batch089
import Batch099
import Batch107
import Batch117
import Batch124
import Batch131
import Batch140
import Batch144
import Batch146
import Batch150
import Batch152
import Batch154
import Batch158
import Batch161
import Batch170
import Batch174
import Batch182
import Batch189
import Batch191
import Batch194
import Batch199
import Batch200
import Batch204
import Batch207
import Batch210
import Batch215
import Batch220
import Batch222
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch238
import Batch244
import Batch249
import Batch269
import Batch271
import Batch273
import Batch286
import Batch289
import Batch291
import Batch298
import Batch299
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group26
import Group28
import Group29
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x38
def keys : List Nat := [39921386356255786059, 630217196714961437771, 1220513007073667089483, 1810808817432372741195, 2401104627791078392907, 2991400438149784044619, 3581696248508489696331, 4762287869225900999755, 5352583679584606651467, 5942879489943312303179, 6533175300302017954891, 7123471110660723606603, 7713766921019429258315, 8304062731378134910027, 9484654352095546213451, 10665245972812957516875, 11845837593530368820299, 13026429214247780123723, 14207020834965191427147, 15387612455682602730571, 16568204076400014033995, 17748795697117425337419, 28374120283574127068235, 29554711904291538371659, 30735303525008949675083, 31915895145726360978507, 33096486766443772281931, 34277078387161183585355, 35457670007878594888779, 36638261628596006192203, 37818853249313417495627, 38409149059672123147339, 40180036490748240102475, 40770332301106945754187, 42541219732183062709323, 43131515542541768361035, 44902402973617885316171, 45492698783976590967883, 47263586215052707923019, 49624769456487530529867, 51985952697922353136715, 54347135939357175743563, 66153052146531288777803, 68514235387966111384651, 70875418629400933991499, 73236601870835756598347, 75597785112270579205195, 76778376732987990508619, 80320151595140224418891, 81500743215857635722315, 85042518078009869632587, 86223109698727280936011, 89764884560879514846283, 90945476181596926149707, 103931984009488450487371, 105112575630205861790795, 108654350492358095701067, 109834942113075507004491, 113376716975227740914763, 118099083458097386128459, 122821449940967031342155, 127543816423836676555851, 141710915872445612196939, 146433282355315257410635, 151155648838184902624331, 151745944648543608276043, 153516832079619725231179, 154107127889978430882891, 160600381803924193051723, 162961565045359015658571, 179489847735402773906507, 181851030976837596513355, 188934580701142064333899, 189524876511500769985611, 191295763942576886940747, 191886059752935592592459, 198379313666881354761291, 200740496908316177368139, 217268779598359935616075, 219629962839794758222923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 60 (v := 39921386356255786059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 4 (v := 630217196714961437771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 64 (v := 1220513007073667089483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 86 (v := 1810808817432372741195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 47 (v := 2401104627791078392907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 75 (v := 2991400438149784044619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 29 (v := 3581696248508489696331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 89 (v := 4762287869225900999755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 9 (v := 5352583679584606651467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 51 (v := 5942879489943312303179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 63 (v := 6533175300302017954891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 14 (v := 7123471110660723606603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 29 (v := 7713766921019429258315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 65 (v := 8304062731378134910027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 16 (v := 9484654352095546213451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 57 (v := 10665245972812957516875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 5 (v := 11845837593530368820299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 36 (v := 13026429214247780123723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 67 (v := 14207020834965191427147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 84 (v := 15387612455682602730571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 14 (v := 16568204076400014033995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 34 (v := 17748795697117425337419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 27 (v := 28374120283574127068235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 50 (v := 29554711904291538371659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 79 (v := 30735303525008949675083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 2 (v := 31915895145726360978507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 19 (v := 33096486766443772281931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 30 (v := 34277078387161183585355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 47 (v := 35457670007878594888779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 57 (v := 36638261628596006192203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 10 (v := 37818853249313417495627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 34 (v := 38409149059672123147339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 88 (v := 40180036490748240102475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 2 (v := 40770332301106945754187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 51 (v := 42541219732183062709323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 64 (v := 43131515542541768361035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 6 (v := 44902402973617885316171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 11 (v := 45492698783976590967883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 45 (v := 47263586215052707923019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 83 (v := 49624769456487530529867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 8 (v := 51985952697922353136715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 21 (v := 54347135939357175743563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 1 (v := 66153052146531288777803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 12 (v := 68514235387966111384651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 23 (v := 70875418629400933991499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 34 (v := 73236601870835756598347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 85 (v := 75597785112270579205195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 33 (v := 76778376732987990508619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 23 (v := 80320151595140224418891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 52 (v := 81500743215857635722315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 1 (v := 85042518078009869632587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 15 (v := 86223109698727280936011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 41 (v := 89764884560879514846283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 43 (v := 90945476181596926149707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 29 (v := 103931984009488450487371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 35 (v := 105112575630205861790795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 44 (v := 108654350492358095701067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 46 (v := 109834942113075507004491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 76 (v := 113376716975227740914763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 29 (v := 118099083458097386128459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 52 (v := 122821449940967031342155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 66 (v := 127543816423836676555851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 83 (v := 141710915872445612196939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 89 (v := 146433282355315257410635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 46 (v := 151155648838184902624331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 58 (v := 151745944648543608276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 29 (v := 153516832079619725231179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 37 (v := 154107127889978430882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 8 (v := 160600381803924193051723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 41 (v := 162961565045359015658571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 16 (v := 179489847735402773906507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 33 (v := 181851030976837596513355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 82 (v := 188934580701142064333899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 89 (v := 189524876511500769985611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 10 (v := 191295763942576886940747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 13 (v := 191886059752935592592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 70 (v := 198379313666881354761291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 74 (v := 200740496908316177368139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 93 (v := 217268779598359935616075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 94 (v := 219629962839794758222923) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)])]
theorem walked : RowMask.check 39921386356255786059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39921386356255786059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39921386356255786059 keys moves eq walked)
end FjordLeaf2x38
namespace FjordLeaf2x39
def keys : List Nat := [42083114177393624139, 1222674734894804927563, 2403266355612216230987, 4764449597047038837835, 9486816079916684051531, 10667407700634095354955, 11847999321351506658379, 14209182562786329265227, 18931549045655974478923, 20112140666373385782347, 21292732287090797085771, 23653915528525619692619, 28376282011395264906315, 33098648494264910120011, 37821014977134555333707, 40182198218569377940555, 42543381460004200547403, 47265747942873845761099, 49626931184308668367947, 51988114425743490974795, 56710480908613136188491, 59071664150047958795339, 61432847391482781402187, 66155213874352426615883, 70877580357222071829579, 75599946840091717043275, 76780538460809128346699, 80322313322961362256971, 85044679805831007470667, 86225271426548418774091, 89767046288700652684363, 94489412771570297898059, 95670004392287709201483, 99211779254439943111755, 103934145737309588325451, 108656512220179233539147, 113378878703048878752843, 118101245185918523966539, 122823611668788169180235, 127545978151657814393931, 132268344634527459607627, 136990711117397104821323, 141713077600266750035019, 146435444083136395248715, 151157810566006040462411, 153518993807440863069259, 155880177048875685676107, 170047276497484621317195, 172408459738919443924043, 174769642980354266530891, 188936742428963202171979, 191297925670398024778827, 193659108911832847385675, 207826208360441783026763, 210187391601876605633611, 212548574843311428240459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 24 (v := 42083114177393624139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 122 (v := 1222674734894804927563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 129 (v := 2403266355612216230987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 83 (v := 4764449597047038837835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 43 (v := 9486816079916684051531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 128 (v := 10667407700634095354955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 24 (v := 11847999321351506658379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 31 (v := 14209182562786329265227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 69 (v := 18931549045655974478923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 180 (v := 20112140666373385782347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 168 (v := 21292732287090797085771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 176 (v := 23653915528525619692619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 15 (v := 28376282011395264906315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 57 (v := 33098648494264910120011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 133 (v := 37821014977134555333707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 179 (v := 40182198218569377940555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 6 (v := 42543381460004200547403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 76 (v := 47265747942873845761099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 38 (v := 49626931184308668367947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 79 (v := 51988114425743490974795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 104 (v := 56710480908613136188491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 158 (v := 59071664150047958795339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 87 (v := 61432847391482781402187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 12 (v := 66155213874352426615883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 46 (v := 70877580357222071829579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 26 (v := 75599946840091717043275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 13 (v := 76780538460809128346699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 120 (v := 80322313322961362256971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 186 (v := 85044679805831007470667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 85 (v := 86225271426548418774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 49 (v := 89767046288700652684363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 16 (v := 94489412771570297898059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 137 (v := 95670004392287709201483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 54 (v := 99211779254439943111755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 166 (v := 103934145737309588325451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 96 (v := 108656512220179233539147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 107 (v := 113378878703048878752843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 4 (v := 118101245185918523966539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 145 (v := 122823611668788169180235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 57 (v := 127545978151657814393931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 25 (v := 132268344634527459607627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 0 (v := 136990711117397104821323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 85 (v := 141713077600266750035019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 113 (v := 146435444083136395248715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 64 (v := 151157810566006040462411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 71 (v := 153518993807440863069259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 90 (v := 155880177048875685676107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 40 (v := 170047276497484621317195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 111 (v := 172408459738919443924043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 155 (v := 174769642980354266530891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 134 (v := 188936742428963202171979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 24 (v := 191297925670398024778827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 158 (v := 193659108911832847385675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 150 (v := 207826208360441783026763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 57 (v := 210187391601876605633611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 152 (v := 212548574843311428240459) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(2, 3), (4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(2, 3), (4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(2, 3), (4, 5), (9, 10), (11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (864, [(2, 3), (4, 5), (9, 10), (11, 12)]), (928, [(2, 3), (4, 5), (9, 10), (11, 12)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1232, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (2144, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2400, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2656, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2912, [(2, 3), (4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 42083114177393624139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42083114177393624139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42083114177393624139 keys moves eq walked)
end FjordLeaf2x39
