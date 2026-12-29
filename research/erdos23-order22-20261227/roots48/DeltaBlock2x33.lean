import Batch007
import Batch008
import Batch023
import Batch033
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch075
import Batch076
import Batch084
import Batch089
import Batch115
import Batch116
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch149
import Batch150
import Batch152
import Batch154
import Batch168
import Batch169
import Batch181
import Batch214
import Batch219
import Batch235
import Batch236
import Batch248
import Batch257
import Batch267
import Batch268
import Batch273
import Batch307
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x27
def keys : List Nat := [21920428412220408907, 2383103669847043015755, 4744286911281865622603, 7105470152716688229451, 9466653394151510836299, 11827836635586333443147, 18911386359890801263691, 21272569601325623870539, 23633752842760446477387, 37800852291369382118475, 40162035532804204725323, 42523218774239027332171, 44884402015673849939019, 47245585257108672545867, 49606768498543495152715, 56690318222847962973259, 59051501464282785580107, 75579784154326543828043, 80302150637196189041739, 113358716017283705537611, 118081082500153350751307, 151137647880240867247179, 160582380845980157674571, 170027113811719448101963, 226695511606155190666315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 126 (v := 21920428412220408907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 63 (v := 2383103669847043015755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 170 (v := 4744286911281865622603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 39 (v := 7105470152716688229451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 114 (v := 9466653394151510836299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 40 (v := 11827836635586333443147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 111 (v := 18911386359890801263691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 24 (v := 21272569601325623870539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 7 (v := 23633752842760446477387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 186 (v := 37800852291369382118475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 25 (v := 40162035532804204725323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 9 (v := 42523218774239027332171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 87 (v := 44884402015673849939019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 67 (v := 47245585257108672545867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 125 (v := 49606768498543495152715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 133 (v := 56690318222847962973259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 102 (v := 59051501464282785580107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 43 (v := 75579784154326543828043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 91 (v := 80302150637196189041739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 119 (v := 113358716017283705537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 111 (v := 118081082500153350751307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 190 (v := 151137647880240867247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 1 (v := 160582380845980157674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 165 (v := 170027113811719448101963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 109 (v := 226695511606155190666315) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (10, 12)]), (736, [(11, 12)]), (832, [(0, 6), (4, 12), (5, 11), (7, 8), (10, 12)]), (864, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 21920428412220408907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21920428412220408907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21920428412220408907 keys moves eq walked)
end DeltaLeaf2x27
namespace DeltaLeaf2x28
def keys : List Nat := [23073349916827255883, 18912539281395408110667, 37802005212873988965451, 56691471144352569820235, 75580937075831150675019, 113359868938788312384587, 151138800801745474094155, 170028266733224054948939, 226696664527659797513291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 167 (v := 23073349916827255883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 146 (v := 18912539281395408110667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 27 (v := 37802005212873988965451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 147 (v := 56691471144352569820235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 81 (v := 75580937075831150675019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 137 (v := 113359868938788312384587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 36 (v := 151138800801745474094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 4 (v := 170028266733224054948939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 145 (v := 226696664527659797513291) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23073349916827255883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23073349916827255883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23073349916827255883 keys moves eq walked)
end DeltaLeaf2x28
namespace DeltaLeaf2x29
def keys : List Nat := [24226271421434102859, 2385409512856256709707, 4746592754291079316555, 18913692202900014957643, 21274875444334837564491, 23636058685769660171339, 37803158134378595812427, 40164341375813418419275, 42525524617248241026123, 56692624065857176667211, 59053807307291999274059, 61414990548726821880907, 75582089997335757521995, 80304456480205402735691, 113361021860292919231563, 118083388343162564445259, 151139953723250080941131, 155862320206119726154827, 170029419654728661795915, 174751786137598307009611, 226697817449164404360267, 231420183932034049573963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 12 (v := 24226271421434102859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 107 (v := 2385409512856256709707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 15 (v := 4746592754291079316555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 182 (v := 18913692202900014957643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 55 (v := 21274875444334837564491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 36 (v := 23636058685769660171339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 53 (v := 37803158134378595812427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 57 (v := 40164341375813418419275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 35 (v := 42525524617248241026123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 160 (v := 56692624065857176667211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 114 (v := 59053807307291999274059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 17 (v := 61414990548726821880907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 111 (v := 75582089997335757521995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 121 (v := 80304456480205402735691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 150 (v := 113361021860292919231563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 120 (v := 118083388343162564445259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 71 (v := 151139953723250080941131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 167 (v := 155862320206119726154827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 38 (v := 170029419654728661795915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 94 (v := 174751786137598307009611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 170 (v := 226697817449164404360267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 98 (v := 231420183932034049573963) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)]), (864, [(11, 12)])]
theorem walked : RowMask.check 24226271421434102859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24226271421434102859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24226271421434102859 keys moves eq walked)
end DeltaLeaf2x29
namespace DeltaLeaf2x30
def keys : List Nat := [27685035935254643787, 18917150967413835498571, 37806616898892416353355, 56696082830370997208139, 75585548761849578062923, 113364480624806739772491, 151143412487763901482059, 226701276213678224901195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 68 (v := 27685035935254643787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 44 (v := 18917150967413835498571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 91 (v := 37806616898892416353355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 188 (v := 56696082830370997208139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 155 (v := 75585548761849578062923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 164 (v := 113364480624806739772491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 119 (v := 151143412487763901482059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 16 (v := 226701276213678224901195) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27685035935254643787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27685035935254643787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27685035935254643787 keys moves eq walked)
end DeltaLeaf2x30
namespace DeltaLeaf2x31
def keys : List Nat := [28837957439861490763, 2390021198874684097611, 4751204440309506704459, 9473570923179151918155, 18918303888918442345547, 21279487130353264952395, 23640670371788087559243, 37807769820397023200331, 40168953061831845807179, 42530136303266668414027, 47252502786136313627723, 56697235751875604055115, 59058418993310426661963, 61419602234745249268811, 75586701683354184909899, 80309068166223830123595, 113365633546311346619467, 118088000029180991833163, 151144565409268508329035, 155866931892138153542731, 160589298375007798756427, 226702429135182831748171, 231424795618052476961867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 89 (v := 28837957439861490763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 150 (v := 2390021198874684097611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 61 (v := 4751204440309506704459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 20 (v := 9473570923179151918155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 64 (v := 18918303888918442345547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 89 (v := 21279487130353264952395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 72 (v := 23640670371788087559243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 107 (v := 37807769820397023200331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 86 (v := 40168953061831845807179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 65 (v := 42530136303266668414027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 137 (v := 47252502786136313627723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 13 (v := 56697235751875604055115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 134 (v := 59058418993310426661963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 43 (v := 61419602234745249268811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 171 (v := 75586701683354184909899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 159 (v := 80309068166223830123595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 167 (v := 113365633546311346619467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 131 (v := 118088000029180991833163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 139 (v := 151144565409268508329035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 189 (v := 155866931892138153542731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 32 (v := 160589298375007798756427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 32 (v := 226702429135182831748171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 116 (v := 231424795618052476961867) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 28837957439861490763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28837957439861490763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28837957439861490763 keys moves eq walked)
end DeltaLeaf2x31
namespace DeltaLeaf2x32
def keys : List Nat := [29990878944468337739, 4752357361814113551435, 9474723844683758765131, 18919456810423049192523, 37808922741901630047307, 47253655707640920474699, 56698388673380210902091, 75587854604858791756875, 80310221087728436970571, 113366786467815953466443, 151145718330773115176011, 160590451296512405603403, 226703582056687438595147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 103 (v := 29990878944468337739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 71 (v := 4752357361814113551435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 31 (v := 9474723844683758765131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 78 (v := 18919456810423049192523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 118 (v := 37808922741901630047307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 144 (v := 47253655707640920474699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 23 (v := 56698388673380210902091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 182 (v := 75587854604858791756875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 169 (v := 80310221087728436970571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 170 (v := 113366786467815953466443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 152 (v := 151145718330773115176011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 43 (v := 160590451296512405603403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 41 (v := 226703582056687438595147) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (7, 8), (10, 11), (11, 12)]), (704, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (7, 8), (10, 11), (11, 12)])]
theorem walked : RowMask.check 29990878944468337739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29990878944468337739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29990878944468337739 keys moves eq walked)
end DeltaLeaf2x32
namespace DeltaLeaf2x33
def keys : List Nat := [31143800449075184715, 2392327041883897791563, 4753510283318720398411, 7114693524753543005259, 9475876766188365612107, 11837060007623188218955, 37810075663406236894283, 40171258904841059501131, 47254808629145527321675, 49615991870580349928523, 75589007526363398603851, 113367939389320560313419, 151146871252277722022987, 160591604218017012450379, 226704734978192045442123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 113 (v := 31143800449075184715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 165 (v := 2392327041883897791563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 80 (v := 4753510283318720398411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 102 (v := 7114693524753543005259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 41 (v := 9475876766188365612107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 113 (v := 11837060007623188218955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 125 (v := 37810075663406236894283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 98 (v := 40171258904841059501131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 150 (v := 47254808629145527321675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 174 (v := 49615991870580349928523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 0 (v := 75589007526363398603851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 173 (v := 113367939389320560313419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 162 (v := 151146871252277722022987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 53 (v := 160591604218017012450379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 51 (v := 226704734978192045442123) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(11, 12)]), (256, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (288, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (7, 8), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (7, 8), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (736, [(11, 12)]), (768, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (800, [(0, 8), (3, 10), (4, 11), (5, 12), (6, 7), (9, 12)]), (832, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (7, 8), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (7, 8), (10, 11), (11, 12)])]
theorem walked : RowMask.check 31143800449075184715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 31143800449075184715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 31143800449075184715 keys moves eq walked)
end DeltaLeaf2x33
