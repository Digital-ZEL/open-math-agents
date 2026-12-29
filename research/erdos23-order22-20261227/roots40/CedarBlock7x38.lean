import Batch009
import Batch011
import Batch017
import Batch024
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
import Batch093
import Batch098
import Batch099
import Batch104
import Batch117
import Batch118
import Batch124
import Batch130
import Batch134
import Batch140
import Batch144
import Batch237
import Batch238
import Batch239
import Batch244
import Batch257
import Batch258
import Batch260
import Batch268
import Batch269
import Batch271
import Batch277
import Batch286
import Batch289
import Batch295
import Batch296
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf7x35
def keys : List Nat := [39214268572435416139, 4761580751442080629835, 9483947234311725843531, 18928680200051016270923, 28373413165790306698315, 37818146131529597125707, 47262879097268887553099, 151154941720401082254411, 160599674686140372681803, 170044407651879663109195, 179489140617618953536587, 188933873583358243963979, 198378606549097534391371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 120 (v := 39214268572435416139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 11 (v := 4761580751442080629835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 155 (v := 9483947234311725843531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 184 (v := 18928680200051016270923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 153 (v := 28373413165790306698315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 57 (v := 37818146131529597125707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 32 (v := 47262879097268887553099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 163 (v := 151154941720401082254411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 131 (v := 160599674686140372681803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 158 (v := 170044407651879663109195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 145 (v := 179489140617618953536587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 62 (v := 188933873583358243963979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 75 (v := 198378606549097534391371) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)])]
theorem walked : RowMask.check 39214268572435416139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39214268572435416139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39214268572435416139 keys moves eq walked)
end CedarLeaf7x35
namespace CedarLeaf7x36
def keys : List Nat := [39790729324738839627, 1220382350042150143051, 2400973970759561446475, 4762157212194384053323, 5942748832911795356747, 7123340453629206660171, 9484523695064029267019, 11845706936498851873867, 18929256660803319694411, 20109848281520730997835, 21290439902238142301259, 23651623143672964908107, 26012806385107787514955, 28373989626542610121803, 30735172867977432728651, 37818722592281900549195, 40179905833716723156043, 42541089075151545762891, 44902272316586368369739, 47263455558021190976587, 49624638799456013583435, 151155518181153385677899, 153516701422588208284747, 160600251146892676105291, 162961434388327498712139, 170044984112631966532683, 172406167354066789139531, 188934450044110547387467, 191295633285545369994315, 198379183009849837814859, 200740366251284660421707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 156 (v := 39790729324738839627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 97 (v := 1220382350042150143051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 93 (v := 2400973970759561446475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 46 (v := 4762157212194384053323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 77 (v := 5942748832911795356747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 183 (v := 7123340453629206660171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 187 (v := 9484523695064029267019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 186 (v := 11845706936498851873867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 20 (v := 18929256660803319694411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 162 (v := 20109848281520730997835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 148 (v := 21290439902238142301259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 153 (v := 23651623143672964908107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 66 (v := 26012806385107787514955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 179 (v := 28373989626542610121803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 12 (v := 30735172867977432728651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 89 (v := 37818722592281900549195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 162 (v := 40179905833716723156043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 173 (v := 42541089075151545762891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 167 (v := 44902272316586368369739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 55 (v := 47263455558021190976587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 26 (v := 49624638799456013583435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 6 (v := 151155518181153385677899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 56 (v := 153516701422588208284747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 161 (v := 160600251146892676105291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 137 (v := 162961434388327498712139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 185 (v := 170044984112631966532683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 102 (v := 172406167354066789139531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 93 (v := 188934450044110547387467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 14 (v := 191295633285545369994315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 96 (v := 198379183009849837814859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 102 (v := 200740366251284660421707) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2432, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 8), (7, 11), (8, 10), (9, 11), (10, 12), (11, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 8), (7, 11), (8, 10), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39790729324738839627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39790729324738839627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39790729324738839627 keys moves eq walked)
end CedarLeaf7x36
namespace CedarLeaf7x37
def keys : List Nat := [55355169636931273803, 37834287032594092983371, 151171082621465578112075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 25 (v := 55355169636931273803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 92 (v := 37834287032594092983371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 53 (v := 151171082621465578112075) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55355169636931273803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55355169636931273803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55355169636931273803 keys moves eq walked)
end CedarLeaf7x37
namespace CedarLeaf7x38
def keys : List Nat := [57661012646144967755, 4780027495515790181451, 9502393978385435395147, 18947126944124725822539, 28391859909864016249931, 37836592875603306677323, 47281325841342597104715, 151173388464474791806027, 160618121430214082233419, 170062854395953372660811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 67 (v := 57661012646144967755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 6 (v := 4780027495515790181451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 175 (v := 9502393978385435395147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 25 (v := 18947126944124725822539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 128 (v := 28391859909864016249931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 118 (v := 37836592875603306677323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 175 (v := 47281325841342597104715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 93 (v := 151173388464474791806027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 68 (v := 160618121430214082233419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 94 (v := 170062854395953372660811) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 9), (1, 3), (2, 11), (3, 8), (4, 12), (5, 12), (6, 10), (7, 10), (8, 9), (10, 11), (11, 12)]), (704, [(11, 12)]), (2432, [(0, 10), (1, 8), (2, 11), (4, 7), (6, 9), (7, 12), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 57661012646144967755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57661012646144967755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57661012646144967755 keys moves eq walked)
end CedarLeaf7x38
