import Batch001
import Batch011
import Batch012
import Batch013
import Batch018
import Batch019
import Batch025
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch063
import Batch066
import Batch068
import Batch069
import Batch071
import Batch081
import Batch086
import Batch091
import Batch105
import Batch108
import Batch148
import Batch151
import Batch153
import Batch155
import Batch160
import Batch161
import Batch224
import Batch225
import Batch226
import Batch227
import Batch229
import Batch239
import Batch241
import Batch246
import Batch249
import Batch250
import Batch261
import Batch262
import Batch264
import Batch272
import Batch279
import Batch297
import Batch299
import Batch301
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x7
def keys : List Nat := [1370151887522792523, 148944104477199205451, 444092009656552031307, 591665962246228444235, 739239914835904857163, 1772257582963639747659, 2362553393322345399371, 2510127345912021812299, 2805275251091374638155, 2952849203681051051083, 3100423156270727464011, 4133440824398462354507, 4723736634757168006219, 4871310587346844419147, 5166458492526197245003, 5314032445115873657931, 5461606397705550070859, 6494624065833284961355, 7084919876191990613067, 7232493828781667025995, 7675215686550696264779, 14168469600496458433611, 14316043553086134846539, 14758765410855164085323, 16529652841931281040459, 16677226794520957453387, 17119948652289986692171, 18890836083366103647307, 21252019324800926254155, 23613202566235748861003, 25974385807670571467851, 33057935531975039288395, 35419118773409861895243, 56669767946323265356875, 59030951187758087963723, 61392134429192910570571, 63753317670627733177419, 70836867394932200997963, 73198050636367023604811, 132227631672237588776011, 134588814913672411382859, 136949998155107233989707, 139311181396542056596555, 146394731120846524417099, 151117097603716169630795, 151707393414074875282507, 152887985034792286585931, 155839464086585814844491, 156429759896944520496203, 157610351517661931799627, 165284197052325105271883, 165874492862683810923595, 170006563535194750485579, 174728930018064395699275, 184173662983803686126667, 207785495398151912195147, 212507861881021557408843, 221952594846760847836235, 283343359124066235614283, 288065725606935880827979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 48 (v := 1370151887522792523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 126 (v := 148944104477199205451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 142 (v := 444092009656552031307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 4 (v := 591665962246228444235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 23 (v := 739239914835904857163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 27 (v := 1772257582963639747659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 42 (v := 2362553393322345399371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 53 (v := 2510127345912021812299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 64 (v := 2805275251091374638155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 92 (v := 2952849203681051051083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 176 (v := 3100423156270727464011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 126 (v := 4133440824398462354507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 115 (v := 4723736634757168006219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 34 (v := 4871310587346844419147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 37 (v := 5166458492526197245003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 55 (v := 5314032445115873657931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 136 (v := 5461606397705550070859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 135 (v := 6494624065833284961355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 71 (v := 7084919876191990613067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 84 (v := 7232493828781667025995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 107 (v := 7675215686550696264779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 92 (v := 14168469600496458433611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 96 (v := 14316043553086134846539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 99 (v := 14758765410855164085323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 11 (v := 16529652841931281040459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 158 (v := 16677226794520957453387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 164 (v := 17119948652289986692171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 37 (v := 18890836083366103647307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 114 (v := 21252019324800926254155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 155 (v := 23613202566235748861003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 179 (v := 25974385807670571467851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 121 (v := 33057935531975039288395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 93 (v := 35419118773409861895243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 22 (v := 56669767946323265356875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 159 (v := 59030951187758087963723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 41 (v := 61392134429192910570571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 32 (v := 63753317670627733177419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 13 (v := 70836867394932200997963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 105 (v := 73198050636367023604811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 102 (v := 132227631672237588776011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 97 (v := 134588814913672411382859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 120 (v := 136949998155107233989707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 50 (v := 139311181396542056596555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 166 (v := 146394731120846524417099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 175 (v := 151117097603716169630795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 159 (v := 151707393414074875282507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 101 (v := 152887985034792286585931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 89 (v := 155839464086585814844491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 164 (v := 156429759896944520496203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 174 (v := 157610351517661931799627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 141 (v := 165284197052325105271883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 183 (v := 165874492862683810923595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 159 (v := 170006563535194750485579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 79 (v := 174728930018064395699275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 170 (v := 184173662983803686126667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 126 (v := 207785495398151912195147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 93 (v := 212507861881021557408843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 82 (v := 221952594846760847836235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 54 (v := 283343359124066235614283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 128 (v := 288065725606935880827979) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2)]), (12, [(1, 2)]), (14, [(11, 12)]), (16, [(3, 4)]), (18, [(3, 4)]), (20, [(3, 4)]), (22, [(11, 12)]), (26, [(2, 3), (11, 12)]), (28, [(1, 2)]), (30, [(11, 12)]), (36, [(1, 2)]), (44, [(1, 2)]), (46, [(11, 12)]), (48, [(3, 4)]), (50, [(3, 4)]), (52, [(3, 4)]), (54, [(11, 12)]), (58, [(2, 3), (11, 12)]), (60, [(1, 2)]), (62, [(11, 12)]), (68, [(1, 2)]), (76, [(1, 2)]), (78, [(11, 12)]), (80, [(3, 4)]), (82, [(3, 4)]), (84, [(3, 4)]), (86, [(11, 12)]), (90, [(2, 3), (11, 12)]), (92, [(1, 2)]), (94, [(11, 12)]), (100, [(1, 2)]), (102, [(11, 12)]), (106, [(2, 3), (11, 12)]), (108, [(1, 2)]), (110, [(11, 12)]), (112, [(3, 4)]), (114, [(3, 4)]), (116, [(3, 4)]), (118, [(11, 12)]), (120, [(1, 3), (2, 4), (11, 12)]), (122, [(2, 3), (11, 12)]), (124, [(1, 2)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(6, 7)]), (136, [(6, 7)]), (138, [(6, 7)]), (140, [(6, 7)]), (142, [(11, 12)]), (144, [(6, 7)]), (146, [(6, 7)]), (148, [(6, 7)]), (150, [(11, 12)]), (152, [(6, 7)]), (154, [(6, 7)]), (156, [(6, 7)]), (158, [(11, 12)]), (160, [(6, 7)]), (162, [(6, 7)]), (164, [(6, 7)]), (166, [(11, 12)]), (168, [(6, 7)]), (170, [(6, 7)]), (172, [(6, 7)]), (174, [(11, 12)]), (176, [(6, 7)]), (178, [(6, 7)]), (180, [(6, 7)]), (182, [(11, 12)]), (184, [(6, 7)]), (186, [(6, 7)]), (188, [(6, 7)]), (196, [(1, 2)]), (198, [(5, 6), (11, 12)]), (202, [(2, 3), (5, 6), (11, 12)]), (204, [(1, 2)]), (206, [(11, 12)]), (208, [(3, 4)]), (210, [(3, 4)]), (212, [(3, 4)]), (214, [(11, 12)]), (216, [(1, 3), (2, 4), (5, 6), (11, 12)]), (218, [(2, 3), (11, 12)]), (220, [(1, 2)]), (228, [(1, 2)]), (230, [(11, 12)]), (234, [(2, 3), (11, 12)]), (236, [(1, 2)]), (240, [(3, 4)]), (242, [(3, 4)]), (244, [(3, 4)]), (248, [(1, 3), (2, 4), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (896, [(6, 7)]), (928, [(6, 7)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(8, 9)]), (1920, [(6, 7)]), (1952, [(6, 7)]), (2064, [(3, 4)]), (2128, [(3, 4)]), (2176, [(6, 7)]), (2184, [(6, 7)]), (2192, [(6, 7)]), (2200, [(6, 7)]), (2256, [(3, 4)]), (2264, [(1, 3), (2, 4), (5, 6), (11, 12)]), (2432, [(6, 7)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (2944, [(6, 7)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3520, [(9, 10)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (3968, [(6, 7)])]
theorem walked : RowMask.check 1370151887522792523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1370151887522792523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1370151887522792523 keys moves eq walked)
end BirchLeaf0x7
