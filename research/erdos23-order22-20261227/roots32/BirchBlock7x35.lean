import Batch007
import Batch009
import Batch010
import Batch017
import Batch023
import Batch024
import Batch033
import Batch034
import Batch035
import Batch039
import Batch043
import Batch044
import Batch051
import Batch052
import Batch053
import Batch060
import Batch061
import Batch075
import Batch076
import Batch077
import Batch080
import Batch084
import Batch085
import Batch089
import Batch090
import Batch093
import Batch097
import Batch098
import Batch099
import Batch103
import Batch104
import Batch117
import Batch124
import Batch130
import Batch134
import Batch168
import Batch181
import Batch198
import Batch203
import Batch236
import Batch237
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch267
import Batch268
import Batch271
import Batch273
import Batch274
import Batch277
import Batch286
import Batch291
import Batch307
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x29
def keys : List Nat := [21929452929857029195, 2383112694364679636043, 4744295935799502242891, 7105479177234324849739, 9466662418669147456587, 11827845660103970063435, 18911395384408437883979, 21272578625843260490827, 23633761867278083097675, 28356128350147728311371, 30717311591582550918219, 75579793178844180448331, 80302159661713825662027, 94469259110322761303115, 99191625593192406516811, 151137656904758503867467, 160582389870497794294859, 170027122836237084722251, 179471855801976375149643, 226695520630672827286603, 245584986562151408141387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 137 (v := 21929452929857029195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 74 (v := 2383112694364679636043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 179 (v := 4744295935799502242891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 50 (v := 7105479177234324849739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 125 (v := 9466662418669147456587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 51 (v := 11827845660103970063435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 120 (v := 18911395384408437883979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 31 (v := 21272578625843260490827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 15 (v := 23633761867278083097675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 166 (v := 28356128350147728311371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 119 (v := 30717311591582550918219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 54 (v := 75579793178844180448331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 100 (v := 80302159661713825662027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 13 (v := 94469259110322761303115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 150 (v := 99191625593192406516811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 9 (v := 151137656904758503867467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 12 (v := 160582389870497794294859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 174 (v := 170027122836237084722251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 79 (v := 179471855801976375149643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 120 (v := 226695520630672827286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 117 (v := 245584986562151408141387) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)])]
theorem walked : RowMask.check 21929452929857029195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21929452929857029195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21929452929857029195 keys moves eq walked)
end BirchLeaf7x29
namespace BirchLeaf7x30
def keys : List Nat := [36917432489746039883, 151152644884318392878155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 8 (v := 36917432489746039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 53 (v := 151152644884318392878155) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36917432489746039883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36917432489746039883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36917432489746039883 keys moves eq walked)
end BirchLeaf7x30
namespace BirchLeaf7x31
def keys : List Nat := [37493893242049463371, 1218085513959460766795, 2398677134676872070219, 4759860376111694677067, 7121043617546517283915, 9482226858981339890763, 11843410100416162497611, 18926959824720630318155, 21288143066155452925003, 23649326307590275531851, 26010509549025098138699, 28371692790459920745547, 30732876031894743352395, 37816425756199211172939, 40177608997634033779787, 42538792239068856386635, 44899975480503678993483, 151153221345070696301643, 153514404586505518908491, 155875587827940341515339, 158236771069375164122187, 170042687276549277156427, 172403870517984099763275, 174765053759418922370123, 177126237000853744976971, 188932153208027858011211, 193654519690897503224907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 49 (v := 37493893242049463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 52 (v := 1218085513959460766795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 32 (v := 2398677134676872070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 141 (v := 4759860376111694677067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 144 (v := 7121043617546517283915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 108 (v := 9482226858981339890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 154 (v := 11843410100416162497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 133 (v := 18926959824720630318155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 127 (v := 21288143066155452925003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 116 (v := 23649326307590275531851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 54 (v := 26010509549025098138699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 113 (v := 28371692790459920745547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 185 (v := 30732876031894743352395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 8 (v := 37816425756199211172939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 141 (v := 40177608997634033779787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 129 (v := 42538792239068856386635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 148 (v := 44899975480503678993483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 94 (v := 151153221345070696301643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 24 (v := 153514404586505518908491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 46 (v := 155875587827940341515339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 80 (v := 158236771069375164122187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 108 (v := 170042687276549277156427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 87 (v := 172403870517984099763275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 129 (v := 174765053759418922370123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 166 (v := 177126237000853744976971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 16 (v := 188932153208027858011211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 132 (v := 193654519690897503224907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2176, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2208, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2432, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2464, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2496, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2592, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 12), (5, 8), (6, 7), (7, 11), (8, 9), (11, 12)]), (2656, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 12), (5, 8), (6, 7), (7, 11), (8, 9), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 37493893242049463371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37493893242049463371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37493893242049463371 keys moves eq walked)
end BirchLeaf7x31
namespace BirchLeaf7x32
def keys : List Nat := [39223275498959733835, 4761589758368604947531, 9483956241238250161227, 18928689206977540588619, 28373422172716831016011, 37818155138456121443403, 151154950727327606572107, 160599683693066896999499, 170044416658806187426891, 179489149624545477854283, 188933882590284768281675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 130 (v := 39223275498959733835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 20 (v := 4761589758368604947531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 165 (v := 9483956241238250161227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 1 (v := 18928689206977540588619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 161 (v := 28373422172716831016011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 67 (v := 37818155138456121443403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 172 (v := 151154950727327606572107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 140 (v := 160599683693066896999499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 166 (v := 170044416658806187426891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 152 (v := 179489149624545477854283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 71 (v := 188933882590284768281675) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39223275498959733835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39223275498959733835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39223275498959733835 keys moves eq walked)
end BirchLeaf7x32
namespace BirchLeaf7x33
def keys : List Nat := [39799736251263157323, 1220391356968674460747, 2400982977686085764171, 4762166219120908371019, 5942757839838319674443, 7123349460555730977867, 9484532701990553584715, 11845715943425376191563, 18929265667729844012107, 20109857288447255315531, 21290448909164666618955, 23651632150599489225803, 26012815392034311832651, 28373998633469134439499, 30735181874903957046347, 37818731599208424866891, 40179914840643247473739, 42541098082078070080587, 44902281323512892687435, 151155527188079909995595, 153516710429514732602443, 170044993119558490850379, 172406176360993313457227, 188934459051037071705163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 160 (v := 39799736251263157323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 101 (v := 1220391356968674460747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 97 (v := 2400982977686085764171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 50 (v := 4762166219120908371019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 81 (v := 5942757839838319674443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 187 (v := 7123349460555730977867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 191 (v := 9484532701990553584715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 190 (v := 11845715943425376191563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 24 (v := 18929265667729844012107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 166 (v := 20109857288447255315531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 150 (v := 21290448909164666618955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 157 (v := 23651632150599489225803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 67 (v := 26012815392034311832651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 182 (v := 28373998633469134439499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 13 (v := 30735181874903957046347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 93 (v := 37818731599208424866891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 166 (v := 40179914840643247473739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 177 (v := 42541098082078070080587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 171 (v := 44902281323512892687435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 10 (v := 151155527188079909995595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 60 (v := 153516710429514732602443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 189 (v := 170044993119558490850379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 104 (v := 172406176360993313457227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 97 (v := 188934459051037071705163) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2176, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2208, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2432, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2464, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2592, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 12), (5, 8), (6, 7), (7, 11), (8, 9), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39799736251263157323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39799736251263157323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39799736251263157323 keys moves eq walked)
end BirchLeaf7x33
namespace BirchLeaf7x34
def keys : List Nat := [46140804526600815691, 18935606736005181670475, 37825072667483762525259, 151161868256355247653963, 188940800119312409363531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 83 (v := 46140804526600815691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 121 (v := 18935606736005181670475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 182 (v := 37825072667483762525259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 121 (v := 151161868256355247653963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 180 (v := 188940800119312409363531) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46140804526600815691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46140804526600815691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46140804526600815691 keys moves eq walked)
end BirchLeaf7x34
namespace BirchLeaf7x35
def keys : List Nat := [46717265278904239179, 1227308885996315542603, 2407900506713726846027, 4769083748148549452875, 7130266989583372059723, 9491450231018194666571, 11852633472453017273419, 18936183196757485093963, 21297366438192307700811, 23658549679627130307659, 26019732921061952914507, 28380916162496775521355, 30742099403931598128203, 151162444717107551077451, 153523627958542373684299, 155884811199977196291147, 158245994441412018897995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 99 (v := 46717265278904239179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 147 (v := 1227308885996315542603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 167 (v := 2407900506713726846027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 119 (v := 4769083748148549452875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 43 (v := 7130266989583372059723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 77 (v := 9491450231018194666571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 52 (v := 11852633472453017273419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 135 (v := 18936183196757485093963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 4 (v := 21297366438192307700811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 10 (v := 23658549679627130307659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 79 (v := 26019732921061952914507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 45 (v := 28380916162496775521355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 40 (v := 30742099403931598128203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 136 (v := 151162444717107551077451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 94 (v := 153523627958542373684299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 114 (v := 155884811199977196291147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 104 (v := 158245994441412018897995) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (272, [(0, 4), (1, 7), (2, 9), (3, 4), (4, 11), (5, 12), (6, 9), (7, 10), (8, 10), (9, 10), (10, 11), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (512, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (544, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (576, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (608, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2176, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2208, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (9, 10), (10, 12)]), (2592, [(0, 9), (1, 4), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (9, 10), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (9, 10), (10, 12)]), (2656, [(0, 9), (1, 4), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (9, 10), (10, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 46717265278904239179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46717265278904239179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46717265278904239179 keys moves eq walked)
end BirchLeaf7x35
