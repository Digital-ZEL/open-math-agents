import Batch004
import Batch005
import Batch006
import Batch015
import Batch016
import Batch022
import Batch027
import Batch031
import Batch032
import Batch038
import Batch049
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch073
import Batch079
import Batch085
import Batch088
import Batch091
import Batch096
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch113
import Batch114
import Batch120
import Batch123
import Batch125
import Batch128
import Batch129
import Batch132
import Batch137
import Batch138
import Batch141
import Batch143
import Batch144
import Batch145
import Batch146
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch156
import Batch158
import Batch159
import Batch160
import Batch161
import Batch165
import Batch166
import Batch179
import Batch180
import Batch187
import Batch188
import Batch193
import Batch196
import Batch203
import Batch206
import Batch209
import Batch232
import Batch234
import Batch243
import Batch248
import Batch267
import Batch284
import Batch285
import Batch288
import Batch291
import Batch298
import Batch304
import Batch306
import Batch311
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x16
def keys : List Nat := [8666896424002159691, 1189258517141413463115, 3550441758576236069963, 4731033379293647373387, 5911625000011058676811, 9453399862163292587083, 10633991482880703890507, 12995174724315526497355, 14175766345032937800779, 15356357965750349104203, 18898132827902583014475, 20078724448619994317899, 22439907690054816924747, 23620499310772228228171, 24801090931489639531595, 28342865793641873441867, 29523457414359284745291, 31884640655794107352139, 33065232276511518655563, 34245823897228929958987, 37787598759381163869259, 38968190380098575172683, 41329373621533397779531, 42509965242250809082955, 43690556862968220386379, 47232331725120454296651, 48412923345837865600075, 50774106587272688206923, 51954698207990099510347, 53135289828707510813771, 56677064690859744724043, 57857656311577156027467, 60218839553011978634315, 61399431173729389937739, 62580022794446801241163, 66121797656599035151435, 67302389277316446454859, 69663572518751269061707, 70844164139468680365131, 72024755760186091668555, 75566530622338325578827, 80288897105207970792523, 85011263588077616006219, 89733630070947261219915, 94455996553816906433611, 99178363036686551647307, 103900729519556196861003, 108623096002425842074699, 151124394348252648997963, 170013860279731229852747, 188903326211209810707531, 207792792142688391562315, 226682258074166972417099, 245571724005645553271883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 51 (v := 8666896424002159691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 71 (v := 1189258517141413463115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 64 (v := 3550441758576236069963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 155 (v := 4731033379293647373387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 39 (v := 5911625000011058676811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 71 (v := 9453399862163292587083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 122 (v := 10633991482880703890507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 51 (v := 12995174724315526497355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 102 (v := 14175766345032937800779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 30 (v := 15356357965750349104203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 126 (v := 18898132827902583014475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 176 (v := 20078724448619994317899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 157 (v := 22439907690054816924747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 30 (v := 23620499310772228228171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 10 (v := 24801090931489639531595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 43 (v := 28342865793641873441867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 121 (v := 29523457414359284745291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 160 (v := 31884640655794107352139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 57 (v := 33065232276511518655563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 172 (v := 34245823897228929958987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 20 (v := 37787598759381163869259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 53 (v := 38968190380098575172683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 133 (v := 41329373621533397779531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 65 (v := 42509965242250809082955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 25 (v := 43690556862968220386379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 113 (v := 47232331725120454296651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 79 (v := 48412923345837865600075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 93 (v := 50774106587272688206923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 91 (v := 51954698207990099510347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 127 (v := 53135289828707510813771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 3 (v := 56677064690859744724043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 52 (v := 57857656311577156027467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 183 (v := 60218839553011978634315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 140 (v := 61399431173729389937739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 162 (v := 62580022794446801241163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 143 (v := 66121797656599035151435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 82 (v := 67302389277316446454859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 160 (v := 69663572518751269061707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 107 (v := 70844164139468680365131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 72 (v := 72024755760186091668555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 68 (v := 75566530622338325578827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 131 (v := 80288897105207970792523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 176 (v := 85011263588077616006219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 76 (v := 89733630070947261219915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 169 (v := 94455996553816906433611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 36 (v := 99178363036686551647307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 97 (v := 103900729519556196861003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 160 (v := 108623096002425842074699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 154 (v := 151124394348252648997963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 46 (v := 170013860279731229852747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 2 (v := 188903326211209810707531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 97 (v := 207792792142688391562315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 162 (v := 226682258074166972417099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 56 (v := 245571724005645553271883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (416, [(4, 5)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (752, [(11, 12)]), (800, [(4, 5)]), (864, [(4, 5)]), (880, [(7, 8), (11, 12)]), (928, [(4, 5)]), (992, [(4, 5)])]
theorem walked : RowMask.check 8666896424002159691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8666896424002159691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8666896424002159691 keys moves eq walked)
end EmberLeaf7x16
namespace EmberLeaf7x17
def keys : List Nat := [13855043194732971083, 9458588008934023398475, 28348053940412604253259, 37792786906151894680651, 47237519871891185108043, 75571718769109056390219, 85016451734848346817611, 151129582495023379809355, 188908514357980541518923, 226687446220937703228491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 164 (v := 13855043194732971083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 89 (v := 9458588008934023398475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 170 (v := 28348053940412604253259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 101 (v := 37792786906151894680651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 77 (v := 47237519871891185108043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 125 (v := 75571718769109056390219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 56 (v := 85016451734848346817611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 59 (v := 151129582495023379809355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 67 (v := 188908514357980541518923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 23 (v := 226687446220937703228491) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 13855043194732971083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13855043194732971083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13855043194732971083 keys moves eq walked)
end EmberLeaf7x17
namespace EmberLeaf7x18
def keys : List Nat := [14431503947036394571, 1195023124664447697995, 2375614745381859001419, 4736797986816681608267, 9459164469686326821963, 10639756090403738125387, 11820347711121149428811, 14181530952555972035659, 28348630401164907676747, 29529222021882318980171, 30709813642599730283595, 33070996884034552890443, 37793363366904198104139, 38973954987621609407563, 40154546608339020710987, 42515729849773843317835, 47238096332643488531531, 48418687953360899834955, 49599279574078311138379, 51960462815513133745227, 66127562264122069386315, 70849928746991714600011, 75572295229861359813707, 80294661712731005027403, 85017028195600650241099, 89739394678470295454795, 103906494127079231095883, 108628860609948876309579, 151130158955775683232843, 153491342197210505839691, 155852525438645328446539, 188909090818732844942411, 191270274060167667549259, 193631457301602490156107, 226688022681690006651979, 231410389164559651865675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 8 (v := 14431503947036394571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 27 (v := 1195023124664447697995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 70 (v := 2375614745381859001419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 162 (v := 4736797986816681608267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 111 (v := 9459164469686326821963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 177 (v := 10639756090403738125387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 123 (v := 11820347711121149428811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 183 (v := 14181530952555972035659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 185 (v := 28348630401164907676747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 143 (v := 29529222021882318980171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 24 (v := 30709813642599730283595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 87 (v := 33070996884034552890443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 135 (v := 37793363366904198104139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 102 (v := 38973954987621609407563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 83 (v := 40154546608339020710987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 47 (v := 42515729849773843317835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 99 (v := 47238096332643488531531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 94 (v := 48418687953360899834955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 39 (v := 49599279574078311138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 137 (v := 51960462815513133745227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 181 (v := 66127562264122069386315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 125 (v := 70849928746991714600011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 156 (v := 75572295229861359813707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 110 (v := 80294661712731005027403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 69 (v := 85017028195600650241099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 104 (v := 89739394678470295454795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 139 (v := 103906494127079231095883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 178 (v := 108628860609948876309579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 94 (v := 151130158955775683232843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 77 (v := 153491342197210505839691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 33 (v := 155852525438645328446539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 98 (v := 188909090818732844942411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 157 (v := 191270274060167667549259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 75 (v := 193631457301602490156107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 51 (v := 226688022681690006651979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 191 (v := 231410389164559651865675) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (608, [(4, 5), (11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(11, 12)]), (864, [(7, 8)]), (880, [(11, 12)]), (912, [(11, 12)]), (928, [(4, 5), (11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2144, [(4, 5), (11, 12)]), (2656, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 14431503947036394571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14431503947036394571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14431503947036394571 keys moves eq walked)
end EmberLeaf7x18
