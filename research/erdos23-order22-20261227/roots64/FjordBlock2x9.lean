import Batch001
import Batch002
import Batch012
import Batch014
import Batch019
import Batch026
import Batch030
import Batch036
import Batch037
import Batch040
import Batch045
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch094
import Batch095
import Batch100
import Batch102
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch111
import Batch119
import Batch121
import Batch127
import Batch133
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch172
import Batch178
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch205
import Batch208
import Batch209
import Batch210
import Batch211
import Batch218
import Batch221
import Batch223
import Batch226
import Batch227
import Batch230
import Batch239
import Batch240
import Batch242
import Batch244
import Batch254
import Batch258
import Batch259
import Batch260
import Batch276
import Batch278
import Batch279
import Batch282
import Batch287
import Batch288
import Batch293
import Batch296
import Batch300
import Batch301
import Batch303
import Batch308
import Batch314
import Batch315
import Batch320
import Batch321
import Batch322
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x8
def keys : List Nat := [2307322268457403467, 4724673805138102617163, 9447040288007747830859, 28336506219486328685643, 37781239185225619113035, 47225972150964909540427, 66115438082443490395211, 113339102911139942532171, 122783835876879232959563, 141673301808357813814347, 151118034774097104241739, 160562767739836394669131, 179452233671314975523915, 188896966637054265951307, 198341699602793556378699, 217231165534272137233483, 264454830362968589370443, 273899563328707879797835, 292789029260186460652619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 151 (v := 2307322268457403467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 20 (v := 4724673805138102617163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 117 (v := 9447040288007747830859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 171 (v := 28336506219486328685643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 11 (v := 37781239185225619113035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 75 (v := 47225972150964909540427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 30 (v := 66115438082443490395211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 116 (v := 113339102911139942532171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 10 (v := 122783835876879232959563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 101 (v := 141673301808357813814347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 83 (v := 151118034774097104241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 82 (v := 160562767739836394669131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 6 (v := 179452233671314975523915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 8 (v := 188896966637054265951307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 167 (v := 198341699602793556378699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 87 (v := 217231165534272137233483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 130 (v := 264454830362968589370443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 99 (v := 273899563328707879797835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 6 (v := 292789029260186460652619) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(11, 12)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3200, [(2, 3), (4, 5), (9, 10)]), (3328, [(7, 8)]), (3456, [(2, 3), (4, 5), (9, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2307322268457403467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2307322268457403467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2307322268457403467 keys moves eq walked)
end FjordLeaf2x8
namespace FjordLeaf2x9
def keys : List Nat := [2451437456533259339, 592747247815238911051, 1183043058173944562763, 2363634678891355866187, 3544226299608767169611, 4724817920326178473035, 5315113730684884124747, 5905409541043589776459, 7086001161761001079883, 8266592782478412383307, 9447184403195823686731, 10627776023913234990155, 11808367644630646293579, 12988959265348057597003, 14169550886065468900427, 15350142506782880203851, 16530734127500291507275, 17711325748217702810699, 28336650334674404541515, 29517241955391815844939, 30697833576109227148363, 31878425196826638451787, 33059016817544049755211, 34239608438261461058635, 35420200058978872362059, 36600791679696283665483, 37781383300413694968907, 38371679110772400620619, 40142566541848517575755, 42503749783283340182603, 44864933024718162789451, 47226116266152985396299, 49587299507587808003147, 51948482749022630609995, 54309665990457453216843, 66115582197631566251083, 68476765439066388857931, 70837948680501211464779, 73199131921936034071627, 75560315163370856678475, 76740906784088267981899, 80282681646240501892171, 81463273266957913195595, 85005048129110147105867, 86185639749827558409291, 89727414611979792319563, 90908006232697203622987, 103894514060588727960651, 105075105681306139264075, 108616880543458373174347, 109797472164175784477771, 113339247026328018388043, 118061613509197663601739, 122783979992067308815435, 127506346474936954029131, 141673445923545889670219, 146395812406415534883915, 151118178889285180097611, 151708474699643885749323, 152298770510002591401035, 153479362130720002704459, 154659953751437414007883, 160562911855024470525003, 161743503475741881828427, 162924095096459293131851, 164104686717176704435275, 179452377786503051379787, 180632969407220462683211, 181813561027937873986635, 182994152648655285290059, 188897110752242341807179, 189487406562601047458891, 191258293993677164414027, 198341843717981632234571, 200703026959416454841419, 217231309649460213089355, 219592492890895035696203, 226676042615199503516747, 227856634235916914820171, 236120775580938793944139, 237301367201656205247563, 255010241512417374798923, 256190833133134786102347, 264454974478156665226315, 273899707443895955653707, 292789173375374536508491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 3 (v := 2451437456533259339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 30 (v := 592747247815238911051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 38 (v := 1183043058173944562763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 118 (v := 2363634678891355866187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 125 (v := 3544226299608767169611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 57 (v := 4724817920326178473035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 74 (v := 5315113730684884124747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 72 (v := 5905409541043589776459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 143 (v := 7086001161761001079883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 37 (v := 8266592782478412383307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 157 (v := 9447184403195823686731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 181 (v := 10627776023913234990155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 132 (v := 11808367644630646293579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 167 (v := 12988959265348057597003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 156 (v := 14169550886065468900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 168 (v := 15350142506782880203851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 59 (v := 16530734127500291507275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 17 (v := 17711325748217702810699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 7 (v := 28336650334674404541515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 44 (v := 29517241955391815844939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 2 (v := 30697833576109227148363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 118 (v := 31878425196826638451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 167 (v := 33059016817544049755211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 136 (v := 34239608438261461058635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 126 (v := 35420200058978872362059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 119 (v := 36600791679696283665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 47 (v := 37781383300413694968907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 1 (v := 38371679110772400620619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 154 (v := 40142566541848517575755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 13 (v := 42503749783283340182603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 25 (v := 44864933024718162789451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 98 (v := 47226116266152985396299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 42 (v := 49587299507587808003147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 13 (v := 51948482749022630609995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 10 (v := 54309665990457453216843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 38 (v := 66115582197631566251083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 156 (v := 68476765439066388857931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 42 (v := 70837948680501211464779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 122 (v := 73199131921936034071627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 97 (v := 75560315163370856678475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 5 (v := 76740906784088267981899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 76 (v := 80282681646240501892171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 121 (v := 81463273266957913195595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 33 (v := 85005048129110147105867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 148 (v := 86185639749827558409291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 9 (v := 89727414611979792319563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 89 (v := 90908006232697203622987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 187 (v := 103894514060588727960651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 66 (v := 105075105681306139264075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 103 (v := 108616880543458373174347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 125 (v := 109797472164175784477771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 140 (v := 113339247026328018388043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 6 (v := 118061613509197663601739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 17 (v := 122783979992067308815435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 125 (v := 127506346474936954029131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 105 (v := 141673445923545889670219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 184 (v := 146395812406415534883915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 127 (v := 151118178889285180097611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 162 (v := 151708474699643885749323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 78 (v := 152298770510002591401035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 37 (v := 153479362130720002704459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 191 (v := 154659953751437414007883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 121 (v := 160562911855024470525003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 127 (v := 161743503475741881828427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 108 (v := 162924095096459293131851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 188 (v := 164104686717176704435275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 34 (v := 179452377786503051379787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 47 (v := 180632969407220462683211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 154 (v := 181813561027937873986635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 74 (v := 182994152648655285290059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 44 (v := 188897110752242341807179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 75 (v := 189487406562601047458891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 24 (v := 191258293993677164414027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 190 (v := 198341843717981632234571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 15 (v := 200703026959416454841419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 95 (v := 217231309649460213089355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 19 (v := 219592492890895035696203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 10 (v := 226676042615199503516747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 144 (v := 227856634235916914820171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 36 (v := 236120775580938793944139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 97 (v := 237301367201656205247563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 152 (v := 255010241512417374798923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 87 (v := 256190833133134786102347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 154 (v := 264454974478156665226315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 106 (v := 273899707443895955653707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 10 (v := 292789173375374536508491) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (24, [(2, 3), (4, 5), (9, 10), (11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (40, [(2, 3), (4, 5), (9, 10), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (88, [(2, 3), (4, 5), (9, 10), (11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(2, 3), (4, 5), (9, 10), (11, 12)]), (584, [(2, 3), (4, 5), (9, 10), (11, 12)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1092, [(11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2072, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2088, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2600, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2451437456533259339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2451437456533259339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2451437456533259339 keys moves eq walked)
end FjordLeaf2x9
