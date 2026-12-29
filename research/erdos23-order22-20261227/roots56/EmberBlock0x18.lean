import Batch004
import Batch012
import Batch015
import Batch021
import Batch027
import Batch031
import Batch032
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch064
import Batch068
import Batch073
import Batch078
import Batch079
import Batch080
import Batch088
import Batch091
import Batch096
import Batch113
import Batch119
import Batch120
import Batch122
import Batch125
import Batch128
import Batch132
import Batch133
import Batch135
import Batch137
import Batch142
import Batch165
import Batch172
import Batch179
import Batch184
import Batch196
import Batch197
import Batch200
import Batch203
import Batch204
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch250
import Batch251
import Batch253
import Batch255
import Batch259
import Batch260
import Batch262
import Batch263
import Batch284
import Batch287
import Batch288
import Batch289
import Batch290
import Batch291
import Batch292
import Batch293
import Batch294
import Batch296
import Batch305
import Batch308
import Batch311
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x15
def keys : List Nat := [8094393781505688651, 2369277635216328295499, 4730460876651150902347, 7091644118085973509195, 18897560325260086543435, 23619926808129731757131, 40148209498173490005067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 34 (v := 8094393781505688651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 42 (v := 2369277635216328295499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 150 (v := 4730460876651150902347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 175 (v := 7091644118085973509195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 110 (v := 18897560325260086543435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 25 (v := 23619926808129731757131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 147 (v := 40148209498173490005067) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(512, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (576, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (608, [(0, 6), (1, 2), (3, 11), (4, 11), (5, 12), (6, 7), (8, 9), (10, 12), (11, 12)]), (1024, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (1088, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (1280, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (1344, [(0, 6), (4, 11), (5, 12), (11, 12)]), (2048, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (2304, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (2560, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (3072, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)]), (3328, [(0, 7), (1, 2), (3, 11), (5, 10), (8, 9)])]
theorem walked : RowMask.check 8094393781505688651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8094393781505688651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8094393781505688651 keys moves eq walked)
end EmberLeaf0x15
namespace EmberLeaf0x16
def keys : List Nat := [9247315286112535627, 18898713246764693390411, 37788179178243274245195, 75567111041200435954763, 151124974767114759373899, 188903906630071921083467, 226682838493029082793035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 94 (v := 9247315286112535627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 155 (v := 18898713246764693390411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 59 (v := 37788179178243274245195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 104 (v := 75567111041200435954763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 4 (v := 151124974767114759373899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 41 (v := 188903906630071921083467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 6 (v := 226682838493029082793035) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9247315286112535627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9247315286112535627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9247315286112535627 keys moves eq walked)
end EmberLeaf0x16
namespace EmberLeaf0x17
def keys : List Nat := [9535545662264247371, 599831356020969899083, 1190127166379675550795, 2370718787097086854219, 3551310407814498157643, 4731902028531909461067, 5912493649249320764491, 7093085269966732067915, 8273676890684143371339, 9454268511401554674763, 11815451752836377281611, 14176634994271199888459, 16537818235706022495307, 18899001477140845102155, 19489297287499550753867, 20079593097858256405579, 23621367960010490315851, 24801959580727901619275, 28343734442880135529547, 37788467408619425956939, 38378763218978131608651, 38969059029336837260363, 40149650650054248563787, 41330242270771659867211, 42510833891489071170635, 43691425512206482474059, 44872017132923893777483, 46052608753641305080907, 47233200374358716384331, 49594383615793538991179, 75567399271576587666507, 76747990892293998969931, 80289765754446232880203, 81470357375163644183627, 94456865203055168521291, 95637456823772579824715, 99179231685924813734987, 100359823306642225038411, 151125262997490911085643, 152305854618208322389067, 153486446238925733692491, 154667037859643144995915, 155847629480360556299339, 157028221101077967602763, 158208812721795378906187, 159389404342512790209611, 160569995963230201513035, 162931179204665024119883, 165292362446099846726731, 167653545687534669333579, 188904194860448072795211, 190084786481165484098635, 191265378101882895402059, 192445969722600306705483, 193626561343317718008907, 194807152964035129312331, 195987744584752540615755, 197168336205469951919179, 198348927826187363222603, 200710111067622185829451, 226683126723405234504779, 227863718344122645808203, 231405493206274879718475, 232586084826992291021899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 120 (v := 9535545662264247371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 91 (v := 599831356020969899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 96 (v := 1190127166379675550795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 75 (v := 2370718787097086854219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 84 (v := 3551310407814498157643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 175 (v := 4731902028531909461067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 55 (v := 5912493649249320764491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 7 (v := 7093085269966732067915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 146 (v := 8273676890684143371339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 92 (v := 9454268511401554674763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 191 (v := 11815451752836377281611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 114 (v := 14176634994271199888459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 158 (v := 16537818235706022495307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 174 (v := 18899001477140845102155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 113 (v := 19489297287499550753867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 186 (v := 20079593097858256405579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 43 (v := 23621367960010490315851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 18 (v := 24801959580727901619275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 55 (v := 28343734442880135529547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 83 (v := 37788467408619425956939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 54 (v := 38378763218978131608651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 64 (v := 38969059029336837260363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 166 (v := 40149650650054248563787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 138 (v := 41330242270771659867211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 84 (v := 42510833891489071170635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 32 (v := 43691425512206482474059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 145 (v := 44872017132923893777483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 66 (v := 46052608753641305080907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 128 (v := 47233200374358716384331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 168 (v := 49594383615793538991179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 127 (v := 75567399271576587666507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 159 (v := 76747990892293998969931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 149 (v := 80289765754446232880203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 11 (v := 81470357375163644183627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 183 (v := 94456865203055168521291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 52 (v := 95637456823772579824715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 46 (v := 99179231685924813734987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 157 (v := 100359823306642225038411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 28 (v := 151125262997490911085643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 158 (v := 152305854618208322389067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 186 (v := 153486446238925733692491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 43 (v := 154667037859643144995915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 114 (v := 155847629480360556299339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 91 (v := 157028221101077967602763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 143 (v := 158208812721795378906187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 3 (v := 159389404342512790209611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 89 (v := 160569995963230201513035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 179 (v := 162931179204665024119883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 19 (v := 165292362446099846726731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 129 (v := 167653545687534669333579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 64 (v := 188904194860448072795211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 137 (v := 190084786481165484098635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 112 (v := 191265378101882895402059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 70 (v := 192445969722600306705483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 180 (v := 193626561343317718008907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 35 (v := 194807152964035129312331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 129 (v := 195987744584752540615755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 2 (v := 197168336205469951919179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 109 (v := 198348927826187363222603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 54 (v := 200710111067622185829451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 28 (v := 226683126723405234504779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 180 (v := 227863718344122645808203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 98 (v := 231405493206274879718475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 183 (v := 232586084826992291021899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (168, [(11, 12)]), (280, [(11, 12)]), (392, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 9535545662264247371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9535545662264247371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9535545662264247371 keys moves eq walked)
end EmberLeaf0x17
namespace EmberLeaf0x18
def keys : List Nat := [9823776038415959115, 1190415396755827262539, 2371007017473238565963, 4732190258908061172811, 7093373500342883779659, 9454556741777706386507, 11815739983212528993355, 14176923224647351600203, 16538106466082174207051, 18899289707516996813899, 20079881328234408117323, 23621656190386642027595, 28344022673256287241291, 37788755638995577668683, 38969347259712988972107, 40149938880430400275531, 42511122121865222882379, 44872305363300045489227, 47233488604734868096075, 49594671846169690702923, 75567687501952739378251, 76748279122670150681675, 80290053984822384591947, 94457153433431320233035, 99179519916300965446731, 151125551227867062797387, 153486734469301885404235, 155847917710736708011083, 158209100952171530617931, 160570284193606353224779, 162931467435041175831627, 188904483090824224506955, 191265666332259047113803, 193626849573693869720651, 195988032815128692327499, 198349216056563514934347, 200710399297998337541195, 226683414953781386216523, 231405781436651031430219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 149 (v := 9823776038415959115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 122 (v := 1190415396755827262539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 104 (v := 2371007017473238565963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 7 (v := 4732190258908061172811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 27 (v := 7093373500342883779659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 116 (v := 9454556741777706386507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 19 (v := 11815739983212528993355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 127 (v := 14176923224647351600203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 166 (v := 16538106466082174207051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 191 (v := 18899289707516996813899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 9 (v := 20079881328234408117323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 55 (v := 23621656190386642027595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 67 (v := 28344022673256287241291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 110 (v := 37788755638995577668683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 73 (v := 38969347259712988972107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 182 (v := 40149938880430400275531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 107 (v := 42511122121865222882379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 156 (v := 44872305363300045489227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 147 (v := 47233488604734868096075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 178 (v := 49594671846169690702923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 153 (v := 75567687501952739378251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 180 (v := 76748279122670150681675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 172 (v := 80290053984822384591947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 4 (v := 94457153433431320233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 56 (v := 99179519916300965446731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 56 (v := 151125551227867062797387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 22 (v := 153486734469301885404235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 138 (v := 155847917710736708011083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 163 (v := 158209100952171530617931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 113 (v := 160570284193606353224779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 7 (v := 162931467435041175831627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 90 (v := 188904483090824224506955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 128 (v := 191265666332259047113803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 10 (v := 193626849573693869720651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 140 (v := 195988032815128692327499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 128 (v := 198349216056563514934347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 64 (v := 200710399297998337541195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 54 (v := 226683414953781386216523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 121 (v := 231405781436651031430219) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 9823776038415959115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9823776038415959115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9823776038415959115 keys moves eq walked)
end EmberLeaf0x18
