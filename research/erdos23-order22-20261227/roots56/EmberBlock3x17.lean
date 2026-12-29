import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch049
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch073
import Batch082
import Batch087
import Batch092
import Batch095
import Batch096
import Batch112
import Batch122
import Batch128
import Batch133
import Batch137
import Batch142
import Batch145
import Batch148
import Batch152
import Batch153
import Batch155
import Batch156
import Batch164
import Batch165
import Batch172
import Batch179
import Batch183
import Batch212
import Batch218
import Batch232
import Batch240
import Batch242
import Batch247
import Batch266
import Batch267
import Batch271
import Batch273
import Batch283
import Batch288
import Batch290
import Batch298
import Batch299
import Batch304
import Batch311
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x14
def keys : List Nat := [6067757727063934027, 1186659378444475237451, 2367250999161886540875, 3547842619879297844299, 4728434240596709147723, 5909025861314120451147, 7089617482031531754571, 8270209102748943057995, 9450800723466354361419, 10631392344183765664843, 11811983964901176968267, 12992575585618588271691, 14173167206335999575115, 15353758827053410878539, 18895533689205644788811, 21256716930640467395659, 23617900172075290002507, 25979083413510112609355, 28340266654944935216203, 37784999620684225643595, 40146182862119048250443, 42507366103553870857291, 44868549344988693464139, 47229732586423516070987, 49590915827858338677835, 51952099069293161284683, 56674465552162806498379, 59035648793597629105227, 61396832035032451712075, 63758015276467274318923, 66119198517902096925771, 75563931483641387353163, 76744523104358798656587, 151121795209555710772299, 152302386830273122075723, 170011261141034291627083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 115 (v := 6067757727063934027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 11 (v := 1186659378444475237451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 164 (v := 2367250999161886540875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 25 (v := 3547842619879297844299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 90 (v := 4728434240596709147723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 8 (v := 5909025861314120451147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 134 (v := 7089617482031531754571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 120 (v := 8270209102748943057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 9 (v := 9450800723466354361419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 87 (v := 10631392344183765664843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 131 (v := 11811983964901176968267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 29 (v := 12992575585618588271691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 67 (v := 14173167206335999575115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 8 (v := 15353758827053410878539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 2 (v := 18895533689205644788811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 134 (v := 21256716930640467395659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 169 (v := 23617900172075290002507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 100 (v := 25979083413510112609355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 182 (v := 28340266654944935216203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 110 (v := 37784999620684225643595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 103 (v := 40146182862119048250443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 9 (v := 42507366103553870857291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 105 (v := 44868549344988693464139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 62 (v := 47229732586423516070987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 132 (v := 49590915827858338677835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 72 (v := 51952099069293161284683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 145 (v := 56674465552162806498379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 19 (v := 59035648793597629105227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 115 (v := 61396832035032451712075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 65 (v := 63758015276467274318923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 113 (v := 66119198517902096925771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 162 (v := 75563931483641387353163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 107 (v := 76744523104358798656587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 36 (v := 151121795209555710772299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 129 (v := 152302386830273122075723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 120 (v := 170011261141034291627083) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (240, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (416, [(0, 7), (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 11), (7, 12), (9, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (736, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (928, [(0, 7), (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 11), (7, 12), (9, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (1088, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (1104, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (1536, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (8, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (2112, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (8, 12), (9, 11)]), (2128, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (8, 12), (9, 11)]), (2368, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (8, 12), (9, 11)]), (2560, [(0, 3), (1, 11), (2, 10), (4, 9), (5, 6), (8, 12), (10, 12)]), (2624, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (8, 12), (9, 11)]), (2816, [(0, 3), (1, 11), (2, 10), (4, 9), (5, 6), (8, 12), (10, 12)]), (2880, [(0, 3), (1, 11), (2, 10), (4, 6), (5, 9), (6, 9), (8, 12), (9, 11)]), (3072, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (3088, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (8, 12), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6067757727063934027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6067757727063934027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6067757727063934027 keys moves eq walked)
end EmberLeaf3x14
namespace EmberLeaf3x15
def keys : List Nat := [6355988103215645771, 1186947608820626949195, 2367539229538038252619, 3548130850255449556043, 4728722470972860859467, 5909314091690272162891, 7089905712407683466315, 9451088953842506073163, 10631680574559917376587, 11812272195277328680011, 12992863815994739983435, 14173455436712151286859, 15354047057429562590283, 18895821919581796500555, 21257005161016619107403, 23618188402451441714251, 25979371643886264321099, 28340554885321086927947, 37785287851060377355339, 40146471092495199962187, 42507654333930022569035, 44868837575364845175883, 47230020816799667782731, 49591204058234490389579, 51952387299669312996427, 56674753782538958210123, 59035937023973780816971, 61397120265408603423819, 63758303506843426030667, 66119486748278248637515, 75564219714017539064907, 76744811334734950368331, 80286586196887184278603, 81467177817604595582027, 113343151576974700774475, 118065518059844345988171, 151122083439931862484043, 155844449922801507697739, 170011549371410443338827, 174733915854280088552523, 188901015302889024193611, 193623381785758669407307, 207790481234367605048395, 212512847717237250262091, 226679947165846185903179, 231402313648715831116875, 264458879028803347612747, 269181245511672992826443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 137 (v := 6355988103215645771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 31 (v := 1186947608820626949195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 180 (v := 2367539229538038252619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 44 (v := 3548130850255449556043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 111 (v := 4728722470972860859467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 24 (v := 5909314091690272162891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 149 (v := 7089905712407683466315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 24 (v := 9451088953842506073163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 101 (v := 10631680574559917376587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 142 (v := 11812272195277328680011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 42 (v := 12992863815994739983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 77 (v := 14173455436712151286859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 17 (v := 15354047057429562590283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 24 (v := 18895821919581796500555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 148 (v := 21257005161016619107403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 187 (v := 23618188402451441714251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 110 (v := 25979371643886264321099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 4 (v := 28340554885321086927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 129 (v := 37785287851060377355339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 115 (v := 40146471092495199962187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 26 (v := 42507654333930022569035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 115 (v := 44868837575364845175883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 76 (v := 47230020816799667782731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 139 (v := 49591204058234490389579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 77 (v := 51952387299669312996427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 151 (v := 56674753782538958210123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 22 (v := 59035937023973780816971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 121 (v := 61397120265408603423819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 68 (v := 63758303506843426030667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 118 (v := 66119486748278248637515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 180 (v := 75564219714017539064907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 121 (v := 76744811334734950368331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 97 (v := 80286586196887184278603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 186 (v := 81467177817604595582027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 128 (v := 113343151576974700774475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 120 (v := 118065518059844345988171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 58 (v := 151122083439931862484043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 90 (v := 155844449922801507697739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 142 (v := 170011549371410443338827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 32 (v := 174733915854280088552523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 113 (v := 188901015302889024193611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 158 (v := 193623381785758669407307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 55 (v := 207790481234367605048395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 135 (v := 212512847717237250262091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 83 (v := 226679947165846185903179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 76 (v := 231402313648715831116875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 122 (v := 264458879028803347612747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 160 (v := 269181245511672992826443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (224, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (240, [(11, 12)]), (416, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 12), (5, 11), (6, 8), (7, 11), (8, 11), (9, 10), (10, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (736, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (928, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 12), (5, 11), (6, 8), (7, 11), (8, 11), (9, 10), (10, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)])]
theorem walked : RowMask.check 6355988103215645771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6355988103215645771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6355988103215645771 keys moves eq walked)
end EmberLeaf3x15
namespace EmberLeaf3x16
def keys : List Nat := [6932448855519069259, 9451665414594809496651, 18896398380334099924043, 37785864311812680778827, 47230597277551971206219, 56675330243291261633611, 75564796174769842488395, 113343728037727004197963, 151122659900684165907531, 170012125832162746762315, 188901591763641327617099, 207791057695119908471883, 226680523626598489326667, 264459455489555651036235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 170 (v := 6932448855519069259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 40 (v := 9451665414594809496651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 56 (v := 18896398380334099924043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 158 (v := 37785864311812680778827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 91 (v := 47230597277551971206219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 163 (v := 56675330243291261633611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 14 (v := 75564796174769842488395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 150 (v := 113343728037727004197963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 91 (v := 151122659900684165907531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 174 (v := 170012125832162746762315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 142 (v := 188901591763641327617099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 67 (v := 207791057695119908471883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 109 (v := 226680523626598489326667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 142 (v := 264459455489555651036235) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6932448855519069259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6932448855519069259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6932448855519069259 keys moves eq walked)
end EmberLeaf3x16
namespace EmberLeaf3x17
def keys : List Nat := [7508909607822492747, 1188100530325233796171, 2368692151042645099595, 9452241875347112920139, 10632833496064524223563, 11813425116781935526987, 18896974841086403347531, 21258158082521225954379, 37786440772564984202315, 40147624013999806809163, 47231173738304274629707, 49592356979739097236555, 56675906704043565057099, 59037089945478387663947, 75565372635522145911883, 76745964256239557215307, 113344304498479307621451, 151123236361436469331019, 153484419602871291937867, 170012702292915050185803, 172373885534349872792651, 188902168224393631040587, 191263351465828453647435, 207791634155872211895371, 210152817397307034502219, 226681100087350792750155, 264460031950307954459723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 2 (v := 7508909607822492747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 53 (v := 1188100530325233796171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 10 (v := 2368692151042645099595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 51 (v := 9452241875347112920139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 114 (v := 10632833496064524223563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 154 (v := 11813425116781935526987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 79 (v := 18896974841086403347531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 169 (v := 21258158082521225954379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 179 (v := 37786440772564984202315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 129 (v := 40147624013999806809163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 99 (v := 47231173738304274629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 149 (v := 49592356979739097236555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 174 (v := 56675906704043565057099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 30 (v := 59037089945478387663947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 36 (v := 75565372635522145911883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 134 (v := 76745964256239557215307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 163 (v := 113344304498479307621451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 114 (v := 151123236361436469331019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 162 (v := 153484419602871291937867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 5 (v := 170012702292915050185803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 23 (v := 172373885534349872792651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 163 (v := 188902168224393631040587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 99 (v := 191263351465828453647435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 77 (v := 207791634155872211895371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 49 (v := 210152817397307034502219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 131 (v := 226681100087350792750155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 151 (v := 264460031950307954459723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (928, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 7508909607822492747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7508909607822492747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7508909607822492747 keys moves eq walked)
end EmberLeaf3x17
