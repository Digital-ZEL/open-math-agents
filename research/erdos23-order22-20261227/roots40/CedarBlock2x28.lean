import Batch007
import Batch008
import Batch009
import Batch016
import Batch017
import Batch023
import Batch024
import Batch033
import Batch034
import Batch035
import Batch038
import Batch039
import Batch043
import Batch052
import Batch060
import Batch075
import Batch076
import Batch077
import Batch080
import Batch084
import Batch088
import Batch089
import Batch093
import Batch116
import Batch117
import Batch121
import Batch130
import Batch168
import Batch169
import Batch173
import Batch181
import Batch182
import Batch184
import Batch189
import Batch197
import Batch198
import Batch200
import Batch204
import Batch215
import Batch216
import Batch219
import Batch235
import Batch237
import Batch243
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch267
import Batch268
import Batch271
import Batch273
import Batch274
import Batch285
import Batch286
import Batch291
import Batch307
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x24
def keys : List Nat := [21330484348825568331, 1201922105066236871755, 2382513725783648175179, 4743696967218470782027, 5924288587935882085451, 7104880208653293388875, 18910796415827406423115, 20091388036544817726539, 21271979657262229029963, 23633162898697051636811, 25994346140131874243659, 75579194210263148987467, 76759785830980560290891, 80301560693132794201163, 81482152313850205504587, 94468660141741729842251, 95649251762459141145675, 151137057936177472406603, 153498241177612295013451, 170026523867656053261387, 172387707109090875868235, 226694921662091795825739, 245584387593570376680523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 105 (v := 21330484348825568331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 135 (v := 1201922105066236871755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 42 (v := 2382513725783648175179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 154 (v := 4743696967218470782027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 179 (v := 5924288587935882085451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 21 (v := 7104880208653293388875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 96 (v := 18910796415827406423115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 92 (v := 20091388036544817726539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 13 (v := 21271979657262229029963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 191 (v := 23633162898697051636811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 10 (v := 25994346140131874243659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 22 (v := 75579194210263148987467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 106 (v := 76759785830980560290891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 76 (v := 80301560693132794201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 76 (v := 81482152313850205504587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 191 (v := 94468660141741729842251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 92 (v := 95649251762459141145675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 171 (v := 151137057936177472406603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 135 (v := 153498241177612295013451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 151 (v := 170026523867656053261387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 53 (v := 172387707109090875868235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 90 (v := 226694921662091795825739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 104 (v := 245584387593570376680523) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (160, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (7, 8), (11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3200, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 21330484348825568331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21330484348825568331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21330484348825568331 keys moves eq walked)
end CedarLeaf2x24
namespace CedarLeaf2x25
def keys : List Nat := [36894924661018002507, 75594758650575341421643, 151152622376489664840779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 167 (v := 36894924661018002507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 52 (v := 75594758650575341421643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 20 (v := 151152622376489664840779) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36894924661018002507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36894924661018002507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36894924661018002507 keys moves eq walked)
end CedarLeaf2x25
namespace CedarLeaf2x26
def keys : List Nat := [37471385413321425995, 1218063006130732729419, 2398654626848144032843, 4759837868282966639691, 7121021109717789246539, 9482204351152611853387, 11843387592587434460235, 18926937316891902280779, 21288120558326724887627, 23649303799761547494475, 26010487041196370101323, 37816403248370483135563, 42538769731240128349259, 75595335111327644845131, 76775926732045056148555, 80317701594197290058827, 85040068077066935272523, 94484801042806225699915, 99207167525675870913611, 113374266974284806554699, 118096633457154451768395, 151153198837241968264267, 153514382078676790871115, 155875565320111613477963, 158236748561546436084811, 160597931802981258691659, 162959115044416081298507, 170042664768720549119051, 172403848010155371725899, 174765031251590194332747, 177126214493025016939595, 188932130700199129973835, 193654497183068775187531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 26 (v := 37471385413321425995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 30 (v := 1218063006130732729419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 9 (v := 2398654626848144032843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 120 (v := 4759837868282966639691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 127 (v := 7121021109717789246539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 89 (v := 9482204351152611853387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 140 (v := 11843387592587434460235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 113 (v := 18926937316891902280779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 114 (v := 21288120558326724887627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 98 (v := 23649303799761547494475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 45 (v := 26010487041196370101323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 178 (v := 37816403248370483135563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 109 (v := 42538769731240128349259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 84 (v := 75595335111327644845131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 145 (v := 76775926732045056148555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 20 (v := 80317701594197290058827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 103 (v := 85040068077066935272523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 128 (v := 94484801042806225699915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 20 (v := 99207167525675870913611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 11 (v := 113374266974284806554699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 151 (v := 118096633457154451768395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 71 (v := 151153198837241968264267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 1 (v := 153514382078676790871115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 25 (v := 155875565320111613477963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 63 (v := 158236748561546436084811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 70 (v := 160597931802981258691659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 102 (v := 162959115044416081298507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 88 (v := 170042664768720549119051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 74 (v := 172403848010155371725899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 111 (v := 174765031251590194332747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 157 (v := 177126214493025016939595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 186 (v := 188932130700199129973835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 112 (v := 193654497183068775187531) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (528, [(11, 12)]), (592, [(11, 12)]), (1104, [(11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1552, [(11, 12)]), (1616, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37471385413321425995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37471385413321425995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37471385413321425995 keys moves eq walked)
end CedarLeaf2x26
namespace CedarLeaf2x27
def keys : List Nat := [39200767670231696459, 4761567250539876910155, 9483933733409522123851, 18928666699148812551243, 37818132630627393406027, 75597064493584555115595, 80319430976454200329291, 85041797459323845542987, 94486530425063135970379, 113375996356541716825163, 151154928219498878534731, 160599661185238168962123, 170044394150977459389515, 188933860082456040244299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 102 (v := 39200767670231696459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 187 (v := 4761567250539876910155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 140 (v := 9483933733409522123851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 170 (v := 18928666699148812551243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 41 (v := 37818132630627393406027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 136 (v := 75597064493584555115595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 65 (v := 80319430976454200329291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 132 (v := 85041797459323845542987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 157 (v := 94486530425063135970379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 49 (v := 113375996356541716825163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 145 (v := 151154928219498878534731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 116 (v := 160599661185238168962123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 144 (v := 170044394150977459389515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 46 (v := 188933860082456040244299) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39200767670231696459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39200767670231696459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39200767670231696459 keys moves eq walked)
end CedarLeaf2x27
namespace CedarLeaf2x28
def keys : List Nat := [39777228422535119947, 1220368849139946423371, 2400960469857357726795, 4762143711292180333643, 5942735332009591637067, 7123326952727002940491, 9484510194161825547339, 11845693435596648154187, 18929243159901115974731, 20109834780618527278155, 21290426401335938581579, 23651609642770761188427, 26012792884205583795275, 37818709091379696829515, 38999300712097108132939, 42541075574249342043211, 75597640954336858539083, 76778232575054269842507, 80320007437206503752779, 81500599057923915056203, 85042373920076148966475, 94487106885815439393867, 95667698506532850697291, 113376572817294020248651, 114557164438011431552075, 118098939300163665462347, 151155504680251181958219, 153516687921686004565067, 160600237645990472385611, 162961420887425294992459, 170044970611729762813003, 172406153853164585419851, 188934436543208343667787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 140 (v := 39777228422535119947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 81 (v := 1220368849139946423371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 77 (v := 2400960469857357726795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 30 (v := 4762143711292180333643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 61 (v := 5942735332009591637067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 167 (v := 7123326952727002940491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 174 (v := 9484510194161825547339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 173 (v := 11845693435596648154187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 7 (v := 18929243159901115974731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 153 (v := 20109834780618527278155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 137 (v := 21290426401335938581579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 145 (v := 23651609642770761188427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 60 (v := 26012792884205583795275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 74 (v := 37818709091379696829515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 10 (v := 38999300712097108132939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 159 (v := 42541075574249342043211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 160 (v := 75597640954336858539083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 179 (v := 76778232575054269842507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 86 (v := 80320007437206503752779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 118 (v := 81500599057923915056203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 149 (v := 85042373920076148966475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 169 (v := 94487106885815439393867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 122 (v := 95667698506532850697291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 66 (v := 113376572817294020248651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 150 (v := 114557164438011431552075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 181 (v := 118098939300163665462347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 182 (v := 151155504680251181958219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 40 (v := 153516687921686004565067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 149 (v := 160600237645990472385611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 125 (v := 162961420887425294992459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 172 (v := 170044970611729762813003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 93 (v := 172406153853164585419851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 78 (v := 188934436543208343667787) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (592, [(11, 12)]), (1216, [(0, 6), (4, 12), (5, 11), (9, 10), (10, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (7, 8), (9, 10), (10, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1616, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39777228422535119947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39777228422535119947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39777228422535119947 keys moves eq walked)
end CedarLeaf2x28
