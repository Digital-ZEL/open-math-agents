import Batch006
import Batch007
import Batch008
import Batch009
import Batch017
import Batch022
import Batch024
import Batch032
import Batch033
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch065
import Batch069
import Batch074
import Batch075
import Batch076
import Batch083
import Batch084
import Batch088
import Batch089
import Batch093
import Batch097
import Batch098
import Batch103
import Batch114
import Batch116
import Batch117
import Batch129
import Batch130
import Batch149
import Batch150
import Batch153
import Batch154
import Batch166
import Batch167
import Batch168
import Batch169
import Batch173
import Batch175
import Batch176
import Batch180
import Batch181
import Batch182
import Batch185
import Batch214
import Batch215
import Batch234
import Batch235
import Batch236
import Batch237
import Batch244
import Batch248
import Batch249
import Batch252
import Batch256
import Batch257
import Batch260
import Batch262
import Batch263
import Batch267
import Batch268
import Batch271
import Batch273
import Batch274
import Batch277
import Batch285
import Batch286
import Batch291
import Batch298
import Batch299
import Batch306
import Batch307
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf5x24
def keys : List Nat := [15001784482976433227, 2376185025917799040075, 4737368267352621646923, 18904467715961557288011, 21265650957396379894859, 23626834198831202501707, 37793933647440138142795, 42516300130309783356491, 56683399578918718997579, 61405766061788364211275, 75572865510397299852363, 77934048751832122459211, 80295231993266945066059, 113351797373354461561931, 151130729236311623271499, 155853095719181268485195, 188909661099268784981067, 193632027582138430194763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 25 (v := 15001784482976433227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 87 (v := 2376185025917799040075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 176 (v := 4737368267352621646923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 154 (v := 18904467715961557288011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 144 (v := 21265650957396379894859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 126 (v := 23626834198831202501707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 150 (v := 37793933647440138142795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 57 (v := 42516300130309783356491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 75 (v := 56683399578918718997579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 172 (v := 61405766061788364211275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 168 (v := 75572865510397299852363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 150 (v := 77934048751832122459211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 120 (v := 80295231993266945066059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 21 (v := 113351797373354461561931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 111 (v := 151130729236311623271499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 47 (v := 155853095719181268485195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 113 (v := 188909661099268784981067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 85 (v := 193632027582138430194763) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (1120, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (3072, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)]), (3136, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 15001784482976433227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15001784482976433227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15001784482976433227 keys moves eq walked)
end BirchLeaf5x24
namespace BirchLeaf5x25
def keys : List Nat := [18460548996796974155, 75576324274911120393291, 151134188000825443812427, 226692051726739767231563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 138 (v := 18460548996796974155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 65 (v := 75576324274911120393291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 17 (v := 151134188000825443812427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 142 (v := 226692051726739767231563) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18460548996796974155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18460548996796974155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18460548996796974155 keys moves eq walked)
end BirchLeaf5x25
namespace BirchLeaf5x26
def keys : List Nat := [20766392006010668107, 4743132874875655881803, 9465499357745301095499, 18910232323484591522891, 28354965289223881950283, 75578630117920334087243, 80300996600789979300939, 151136493843834657506379, 160581226809573947933771, 170025959775313238361163, 179470692741052528788555, 226694357569748980925515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 84 (v := 20766392006010668107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 133 (v := 4743132874875655881803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 76 (v := 9465499357745301095499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 80 (v := 18910232323484591522891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 125 (v := 28354965289223881950283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 1 (v := 75578630117920334087243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 55 (v := 80300996600789979300939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 150 (v := 151136493843834657506379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 157 (v := 160581226809573947933771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 135 (v := 170025959775313238361163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 41 (v := 179470692741052528788555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 69 (v := 226694357569748980925515) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)])]
theorem walked : RowMask.check 20766392006010668107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20766392006010668107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20766392006010668107 keys moves eq walked)
end BirchLeaf5x26
namespace BirchLeaf5x27
def keys : List Nat := [27683921033651749963, 18917149852512232604747, 75585547646947975169099, 151143411372862298588235, 226701275098776622007371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 67 (v := 27683921033651749963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 43 (v := 18917149852512232604747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 154 (v := 75585547646947975169099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 118 (v := 151143411372862298588235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 15 (v := 226701275098776622007371) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27683921033651749963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27683921033651749963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27683921033651749963 keys moves eq walked)
end BirchLeaf5x27
namespace BirchLeaf5x28
def keys : List Nat := [29989764042865443915, 4752356246912510657611, 9474722729782155871307, 18919455695521446298699, 28364188661260736726091, 75587853489957188863051, 80310219972826834076747, 151145717215871512282187, 160590450181610802709579, 226703580941785835701323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 102 (v := 29989764042865443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 70 (v := 4752356246912510657611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 30 (v := 9474722729782155871307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 77 (v := 18919455695521446298699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 46 (v := 28364188661260736726091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 181 (v := 75587853489957188863051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 168 (v := 80310219972826834076747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 151 (v := 151145717215871512282187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 42 (v := 160590450181610802709579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 40 (v := 226703580941785835701323) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)])]
theorem walked : RowMask.check 29989764042865443915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29989764042865443915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29989764042865443915 keys moves eq walked)
end BirchLeaf5x28
namespace BirchLeaf5x29
def keys : List Nat := [36907293070506525771, 75594771018984829944907, 151152634744899153364043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 184 (v := 36907293070506525771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 67 (v := 75594771018984829944907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 37 (v := 151152634744899153364043) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36907293070506525771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36907293070506525771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36907293070506525771 keys moves eq walked)
end BirchLeaf5x29
namespace BirchLeaf5x30
def keys : List Nat := [37483753822809949259, 1218075374540221252683, 2398666995257632556107, 4759850236692455162955, 7121033478127277769803, 9482216719562100376651, 11843399960996922983499, 14204583202431745590347, 16565766443866568197195, 18926949685301390804043, 21288132926736213410891, 23649316168171036017739, 26010499409605858624587, 28371682651040681231435, 30732865892475503838283, 37816415616779971658827, 42538782099649616872523, 56705881548258552513611, 61428248031128197727307, 75595347479737133368395, 76775939100454544671819, 77956530721171955975243, 80317713962606778582091, 82678897204041601188939, 113374279342694295077963, 151153211205651456787531, 153514394447086279394379, 155875577688521102001227, 158236760929955924608075, 160597944171390747214923, 162959127412825569821771, 165320310654260392428619, 167681493895695215035467, 170042677137130037642315, 172403860378564860249163, 174765043619999682856011, 177126226861434505462859, 179487410102869328069707, 188932143068608618497099, 193654509551478263710795, 207821609000087199351883, 212543975482956844565579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 38 (v := 37483753822809949259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 41 (v := 1218075374540221252683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 21 (v := 2398666995257632556107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 131 (v := 4759850236692455162955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 133 (v := 7121033478127277769803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 97 (v := 9482216719562100376651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 143 (v := 11843399960996922983499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 171 (v := 14204583202431745590347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 110 (v := 16565766443866568197195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 123 (v := 18926949685301390804043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 119 (v := 21288132926736213410891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 107 (v := 23649316168171036017739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 49 (v := 26010499409605858624587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 105 (v := 28371682651040681231435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 181 (v := 30732865892475503838283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 189 (v := 37816415616779971658827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 120 (v := 42538782099649616872523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 55 (v := 56705881548258552513611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 62 (v := 61428248031128197727307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 95 (v := 75595347479737133368395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 156 (v := 76775939100454544671819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 50 (v := 77956530721171955975243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 31 (v := 80317713962606778582091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 188 (v := 82678897204041601188939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 22 (v := 113374279342694295077963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 83 (v := 151153211205651456787531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 13 (v := 153514394447086279394379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 36 (v := 155875577688521102001227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 69 (v := 158236760929955924608075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 77 (v := 160597944171390747214923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 104 (v := 162959127412825569821771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 137 (v := 165320310654260392428619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 170 (v := 167681493895695215035467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 98 (v := 170042677137130037642315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 79 (v := 172403860378564860249163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 120 (v := 174765043619999682856011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 161 (v := 177126226861434505462859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 103 (v := 179487410102869328069707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 5 (v := 188932143068608618497099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 123 (v := 193654509551478263710795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 105 (v := 207821609000087199351883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 142 (v := 212543975482956844565579) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37483753822809949259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37483753822809949259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37483753822809949259 keys moves eq walked)
end BirchLeaf5x30
namespace BirchLeaf5x31
def keys : List Nat := [38060214575113372747, 2399243456009935979595, 4760426697444758586443, 9482793180314403800139, 14205159663184049013835, 18927526146053694227531, 23649892628923339441227, 28372259111792984654923, 37816992077532275082315, 42539358560401920296011, 56706458009010855937099, 61428824491880501150795, 75595923940489436791883, 77957107181924259398731, 80318290423359082005579, 113374855803446598501451, 151153787666403760211019, 155876154149273405424715, 160598520632143050638411, 165320887115012695852107, 170043253597882341065803, 174765620080751986279499, 179487986563621631493195, 188932719529360921920587, 193655086012230567134283, 207822185460839502775371, 212544551943709147989067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 74 (v := 38060214575113372747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 56 (v := 2399243456009935979595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 163 (v := 4760426697444758586443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 121 (v := 9482793180314403800139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 189 (v := 14205159663184049013835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 151 (v := 18927526146053694227531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 130 (v := 23649892628923339441227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 126 (v := 28372259111792984654923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 24 (v := 37816992077532275082315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 143 (v := 42539358560401920296011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 65 (v := 56706458009010855937099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 69 (v := 61428824491880501150795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 116 (v := 75595923940489436791883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 67 (v := 77957107181924259398731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 49 (v := 80318290423359082005579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 36 (v := 113374855803446598501451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 118 (v := 151153787666403760211019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 67 (v := 155876154149273405424715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 97 (v := 160598520632143050638411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 152 (v := 165320887115012695852107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 125 (v := 170043253597882341065803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 140 (v := 174765620080751986279499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 119 (v := 179487986563621631493195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 32 (v := 188932719529360921920587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 146 (v := 193655086012230567134283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 114 (v := 207822185460839502775371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 148 (v := 212544551943709147989067) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 38060214575113372747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38060214575113372747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38060214575113372747 keys moves eq walked)
end BirchLeaf5x31
