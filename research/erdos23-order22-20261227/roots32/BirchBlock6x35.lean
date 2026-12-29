import Batch008
import Batch009
import Batch011
import Batch017
import Batch024
import Batch034
import Batch035
import Batch036
import Batch039
import Batch043
import Batch052
import Batch053
import Batch060
import Batch076
import Batch077
import Batch078
import Batch080
import Batch084
import Batch089
import Batch117
import Batch118
import Batch124
import Batch130
import Batch131
import Batch134
import Batch140
import Batch144
import Batch237
import Batch238
import Batch239
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch268
import Batch269
import Batch271
import Batch273
import Batch286
import Batch288
import Batch289
import Batch291
import Batch292
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf6x30
def keys : List Nat := [36908425564295464011, 151152635877392942302283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 189 (v := 36908425564295464011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 42 (v := 151152635877392942302283) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36908425564295464011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36908425564295464011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36908425564295464011 keys moves eq walked)
end BirchLeaf6x30
namespace BirchLeaf6x31
def keys : List Nat := [37484886316598887499, 1218076507034010190923, 2398668127751421494347, 4759851369186244101195, 7121034610621066708043, 9482217852055889314891, 11843401093490711921739, 18926950817795179742283, 21288134059230002349131, 23649317300664824955979, 37816416749273760597067, 40177599990708583203915, 42538783232143405810763, 44899966473578228417611, 47261149715013051024459, 49622332956447873631307, 151153212338145245725771, 153514395579580068332619, 155875578821014890939467, 158236762062449713546315, 170042678269623826580555, 172403861511058649187403, 174765044752493471794251, 188932144201102407435339, 191293327442537230042187, 193654510683972052649035, 196015693925406875255883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 43 (v := 37484886316598887499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 46 (v := 1218076507034010190923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 26 (v := 2398668127751421494347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 136 (v := 4759851369186244101195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 138 (v := 7121034610621066708043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 102 (v := 9482217852055889314891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 148 (v := 11843401093490711921739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 128 (v := 18926950817795179742283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 124 (v := 21288134059230002349131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 112 (v := 23649317300664824955979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 2 (v := 37816416749273760597067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 136 (v := 40177599990708583203915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 125 (v := 42538783232143405810763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 144 (v := 44899966473578228417611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 4 (v := 47261149715013051024459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 6 (v := 49622332956447873631307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 88 (v := 151153212338145245725771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 18 (v := 153514395579580068332619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 41 (v := 155875578821014890939467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 74 (v := 158236762062449713546315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 103 (v := 170042678269623826580555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 84 (v := 172403861511058649187403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 125 (v := 174765044752493471794251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 10 (v := 188932144201102407435339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 183 (v := 191293327442537230042187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 128 (v := 193654510683972052649035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 161 (v := 196015693925406875255883) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(0, 8), (3, 10), (4, 12), (5, 9), (6, 7)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2400, [(0, 8), (3, 10), (4, 12), (5, 9), (6, 7)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2688, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2720, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37484886316598887499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37484886316598887499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37484886316598887499 keys moves eq walked)
end BirchLeaf6x31
namespace BirchLeaf6x32
def keys : List Nat := [39214268573509157963, 4761580751443154371659, 9483947234312799585355, 18928680200052090012747, 37818146131530670867531, 47262879097269961294923, 151154941720402155996235, 160599674686141446423627, 170044407651880736851019, 188933873583359317705803, 198378606549098608133195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 121 (v := 39214268573509157963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 12 (v := 4761580751443154371659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 156 (v := 9483947234312799585355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 185 (v := 18928680200052090012747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 58 (v := 37818146131530670867531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 33 (v := 47262879097269961294923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 164 (v := 151154941720402155996235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 132 (v := 160599674686141446423627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 159 (v := 170044407651880736851019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 63 (v := 188933873583359317705803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 76 (v := 198378606549098608133195) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 39214268573509157963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39214268573509157963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39214268573509157963 keys moves eq walked)
end BirchLeaf6x32
namespace BirchLeaf6x33
def keys : List Nat := [39790729325812581451, 1220382350043223884875, 2400973970760635188299, 4762157212195457795147, 5942748832912869098571, 7123340453630280401995, 9484523695065103008843, 11845706936499925615691, 18929256660804393436235, 20109848281521804739659, 21290439902239216043083, 23651623143674038649931, 37818722592282974291019, 40179905833717796897867, 42541089075152619504715, 44902272316587442111563, 47263455558022264718411, 49624638799457087325259, 151155518181154459419723, 153516701422589282026571, 170044984112633040274507, 172406167354067862881355, 188934450044111621129291, 191295633285546443736139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 157 (v := 39790729325812581451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 98 (v := 1220382350043223884875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 94 (v := 2400973970760635188299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 47 (v := 4762157212195457795147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 78 (v := 5942748832912869098571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 184 (v := 7123340453630280401995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 188 (v := 9484523695065103008843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 187 (v := 11845706936499925615691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 21 (v := 18929256660804393436235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 163 (v := 20109848281521804739659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 149 (v := 21290439902239216043083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 154 (v := 23651623143674038649931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 90 (v := 37818722592282974291019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 163 (v := 40179905833717796897867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 174 (v := 42541089075152619504715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 168 (v := 44902272316587442111563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 56 (v := 47263455558022264718411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 27 (v := 49624638799457087325259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 7 (v := 151155518181154459419723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 57 (v := 153516701422589282026571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 186 (v := 170044984112633040274507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 103 (v := 172406167354067862881355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 94 (v := 188934450044111621129291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 15 (v := 191295633285546443736139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(0, 8), (3, 10), (4, 12), (5, 9), (6, 7)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2688, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)]), (2720, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 11), (11, 12)])]
theorem walked : RowMask.check 39790729325812581451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39790729325812581451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39790729325812581451 keys moves eq walked)
end BirchLeaf6x33
namespace BirchLeaf6x34
def keys : List Nat := [55355169638005015627, 37834287032595166725195, 151171082621466651853899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 26 (v := 55355169638005015627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 93 (v := 37834287032595166725195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 54 (v := 151171082621466651853899) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55355169638005015627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55355169638005015627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55355169638005015627 keys moves eq walked)
end BirchLeaf6x34
namespace BirchLeaf6x35
def keys : List Nat := [57661012647218709579, 4780027495516863923275, 9502393978386509136971, 18947126944125799564363, 37836592875604380419147, 42558959358474025632843, 47281325841343670846539, 151173388464475865547851, 160618121430215155975243, 170062854395954446402635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 68 (v := 57661012647218709579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 7 (v := 4780027495516863923275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 176 (v := 9502393978386509136971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 26 (v := 18947126944125799564363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 119 (v := 37836592875604380419147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 89 (v := 42558959358474025632843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 176 (v := 47281325841343670846539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 94 (v := 151173388464475865547851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 69 (v := 160618121430215155975243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 95 (v := 170062854395954446402635) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 57661012647218709579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57661012647218709579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57661012647218709579 keys moves eq walked)
end BirchLeaf6x35
