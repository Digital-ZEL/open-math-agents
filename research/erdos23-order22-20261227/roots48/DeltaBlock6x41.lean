import Batch008
import Batch016
import Batch017
import Batch023
import Batch028
import Batch052
import Batch056
import Batch060
import Batch062
import Batch076
import Batch080
import Batch084
import Batch086
import Batch098
import Batch101
import Batch103
import Batch116
import Batch120
import Batch124
import Batch126
import Batch139
import Batch141
import Batch143
import Batch150
import Batch151
import Batch152
import Batch157
import Batch159
import Batch236
import Batch241
import Batch243
import Batch257
import Batch259
import Batch260
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x38
def keys : List Nat := [28275568924548858955, 1208867189641960162379, 2389458810359371465803, 9473008534663839286347, 11834191776098661893195, 18917741500403129713739, 20098333121120541017163, 21278924741837952320587, 28362474466142420141131, 30723657707577242747979, 37807207431881710568523, 38987799052599121871947, 40168390673316533175371, 47251940397621000995915, 49613123639055823602763, 56696673363360291423307, 57877264984077702726731, 59057856604795114030155, 66141406329099581850699, 68502589570534404457547, 151144003020753195697227, 153505186262188018304075, 160588735986492486124619, 162949919227927308731467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 85 (v := 28275568924548858955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 191 (v := 1208867189641960162379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 146 (v := 2389458810359371465803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 17 (v := 9473008534663839286347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 102 (v := 11834191776098661893195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 60 (v := 18917741500403129713739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 124 (v := 20098333121120541017163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 86 (v := 21278924741837952320587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 34 (v := 28362474466142420141131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 151 (v := 30723657707577242747979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 105 (v := 37807207431881710568523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 184 (v := 38987799052599121871947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 84 (v := 40168390673316533175371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 135 (v := 47251940397621000995915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 167 (v := 49613123639055823602763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 9 (v := 56696673363360291423307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 101 (v := 57877264984077702726731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 131 (v := 59057856604795114030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 123 (v := 66141406329099581850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 110 (v := 68502589570534404457547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 135 (v := 151144003020753195697227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 170 (v := 153505186262188018304075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 29 (v := 160588735986492486124619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 86 (v := 162949919227927308731467) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (912, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 28275568924548858955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28275568924548858955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28275568924548858955 keys moves eq walked)
end DeltaLeaf6x38
namespace DeltaLeaf6x39
def keys : List Nat := [28563799300700570699, 1209155420018111874123, 2389747040735523177547, 3570338661452934480971, 9473296765039990998091, 10653888385757402301515, 11834480006474813604939, 13015071627192224908363, 18918029730779281425483, 20098621351496692728907, 21279212972214104032331, 22459804592931515335755, 28362762696518571852875, 29543354317235983156299, 30723945937953394459723, 37807495662257862280267, 38988087282975273583691, 40168678903692684887115, 41349270524410096190539, 47252228627997152707659, 48432820248714564011083, 49613411869431975314507, 56696961593736443135051, 57877553214453854438475, 59058144835171265741899, 66141694559475733562443, 151144291251129347408971, 153505474492564170015819, 160589024216868637836363, 162950207458303460443211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 87 (v := 28563799300700570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 1 (v := 1209155420018111874123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 148 (v := 2389747040735523177547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 50 (v := 3570338661452934480971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 19 (v := 9473296765039990998091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 79 (v := 10653888385757402301515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 104 (v := 11834480006474813604939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 139 (v := 13015071627192224908363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 62 (v := 18918029730779281425483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 126 (v := 20098621351496692728907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 87 (v := 21279212972214104032331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 28 (v := 22459804592931515335755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 36 (v := 28362762696518571852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 17 (v := 29543354317235983156299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 152 (v := 30723945937953394459723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 106 (v := 37807495662257862280267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 185 (v := 38988087282975273583691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 85 (v := 40168678903692684887115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 3 (v := 41349270524410096190539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 136 (v := 47252228627997152707659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 127 (v := 48432820248714564011083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 168 (v := 49613411869431975314507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 11 (v := 56696961593736443135051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 103 (v := 57877553214453854438475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 132 (v := 59058144835171265741899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 125 (v := 66141694559475733562443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 137 (v := 151144291251129347408971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 172 (v := 153505474492564170015819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 31 (v := 160589024216868637836363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 88 (v := 162950207458303460443211) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 28563799300700570699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28563799300700570699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28563799300700570699 keys moves eq walked)
end DeltaLeaf6x39
namespace DeltaLeaf6x40
def keys : List Nat := [28852029676852282443, 2390035271111674889291, 9473584995416142709835, 18918317961155433137227, 21279501202590255744075, 28363050926894723564619, 37807783892634013992011, 40168967134068836598859, 47252516858373304419403, 56697249824112594846795, 59058433065547417453643, 66141982789851885274187, 151144579481505499120715, 160589312447244789548107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 94 (v := 28852029676852282443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 155 (v := 2390035271111674889291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 24 (v := 9473584995416142709835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 69 (v := 18918317961155433137227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 94 (v := 21279501202590255744075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 40 (v := 28363050926894723564619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 112 (v := 37807783892634013992011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 91 (v := 40168967134068836598859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 140 (v := 47252516858373304419403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 17 (v := 56697249824112594846795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 136 (v := 59058433065547417453643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 128 (v := 66141982789851885274187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 144 (v := 151144579481505499120715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 36 (v := 160589312447244789548107) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 28852029676852282443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28852029676852282443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28852029676852282443 keys moves eq walked)
end DeltaLeaf6x40
namespace DeltaLeaf6x41
def keys : List Nat := [29140260053003994187, 1209731880770415297611, 2390323501487826601035, 3570915122205237904459, 9473873225792294421579, 10654464846509705725003, 11835056467227117028427, 13015648087944528331851, 18918606191531584848971, 20099197812248996152395, 21279789432966407455819, 22460381053683818759243, 28363339157270875276363, 29543930777988286579787, 30724522398705697883211, 37808072123010165703755, 38988663743727577007179, 40169255364444988310603, 41349846985162399614027, 47252805088749456131147, 48433396709466867434571, 49613988330184278737995, 56697538054488746558539, 57878129675206157861963, 59058721295923569165387, 66142271020228036985931, 151144867711881650832459, 152325459332599062135883, 160589600677620941259851, 161770192298338352563275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 97 (v := 29140260053003994187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 4 (v := 1209731880770415297611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 158 (v := 2390323501487826601035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 53 (v := 3570915122205237904459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 26 (v := 9473873225792294421579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 81 (v := 10654464846509705725003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 106 (v := 11835056467227117028427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 141 (v := 13015648087944528331851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 72 (v := 18918606191531584848971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 127 (v := 20099197812248996152395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 97 (v := 21279789432966407455819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 29 (v := 22460381053683818759243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 42 (v := 28363339157270875276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 18 (v := 29543930777988286579787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 154 (v := 30724522398705697883211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 115 (v := 37808072123010165703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 188 (v := 38988663743727577007179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 94 (v := 40169255364444988310603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 6 (v := 41349846985162399614027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 142 (v := 47252805088749456131147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 129 (v := 48433396709466867434571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 170 (v := 49613988330184278737995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 19 (v := 56697538054488746558539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 104 (v := 57878129675206157861963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 138 (v := 59058721295923569165387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 130 (v := 66142271020228036985931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 146 (v := 151144867711881650832459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 61 (v := 152325459332599062135883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 38 (v := 160589600677620941259851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 4 (v := 161770192298338352563275) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 29140260053003994187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29140260053003994187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29140260053003994187 keys moves eq walked)
end DeltaLeaf6x41
