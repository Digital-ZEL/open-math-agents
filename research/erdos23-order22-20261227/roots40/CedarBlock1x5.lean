import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch029
import Batch037
import Batch040
import Batch045
import Batch070
import Batch071
import Batch081
import Batch110
import Batch119
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch133
import Batch135
import Batch148
import Batch151
import Batch162
import Batch163
import Batch171
import Batch177
import Batch178
import Batch183
import Batch229
import Batch230
import Batch240
import Batch242
import Batch246
import Batch250
import Batch251
import Batch264
import Batch270
import Batch281
import Batch287
import Batch288
import Batch289
import Batch290
import Batch292
import Batch297
import Batch299
import Batch302
import Batch308
import Batch310
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x3
def keys : List Nat := [604749129763456075, 1181196369847174759499, 2361787990564586062923, 4722971231999408669771, 7084154473434231276619, 18890070680608344310859, 21251253922043166917707, 37779536612086925165643, 40140719853521747772491, 42501903094956570379339, 44863086336391392986187, 56669002543565506020427, 59030185785000328627275, 75558468475044086875211, 80280834957913732088907, 151116332200958410294347, 153477515442393232901195, 155838698683828055508043, 158199881925262878114891, 170005798132436991149131, 172366981373871813755979, 188895264063915572003915, 191256447305350394610763, 193617630546785217217611, 195978813788220039824459, 207784729995394152858699, 210145913236828975465547, 226674195926872733713483, 231396562409742378927179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 161 (v := 604749129763456075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 121 (v := 1181196369847174759499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 158 (v := 2361787990564586062923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 45 (v := 4722971231999408669771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 46 (v := 7084154473434231276619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 173 (v := 18890070680608344310859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 102 (v := 21251253922043166917707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 58 (v := 37779536612086925165643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 87 (v := 40140719853521747772491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 83 (v := 42501903094956570379339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 158 (v := 44863086336391392986187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 1 (v := 56669002543565506020427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 154 (v := 59030185785000328627275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 112 (v := 75558468475044086875211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 145 (v := 80280834957913732088907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 98 (v := 151116332200958410294347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 15 (v := 153477515442393232901195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 20 (v := 155838698683828055508043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 61 (v := 158199881925262878114891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 104 (v := 170005798132436991149131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 117 (v := 172366981373871813755979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 61 (v := 188895264063915572003915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 10 (v := 191256447305350394610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 146 (v := 193617630546785217217611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 86 (v := 195978813788220039824459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 106 (v := 207784729995394152858699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 26 (v := 210145913236828975465547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 27 (v := 226674195926872733713483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 73 (v := 231396562409742378927179) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (128, [(6, 7)]), (144, [(11, 12)]), (160, [(6, 7)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (640, [(6, 7)]), (656, [(11, 12)]), (672, [(6, 7)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1152, [(6, 7)]), (1168, [(11, 12)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(11, 12)]), (2176, [(6, 7)]), (2208, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2720, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 604749129763456075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 604749129763456075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 604749129763456075 keys moves eq walked)
end CedarLeaf1x3
namespace CedarLeaf1x4
def keys : List Nat := [1181209882066879563, 2362364451316889486411, 4723547692751712093259, 18890647141360647734347, 37780113072839228589131, 42502479555708873802827, 56669579004317809443915, 75559044935796390298699, 80281411418666035512395, 151116908661710713717835, 155839275144580358931531, 170006374593189294572619, 188895840524667875427403, 193618207007537520641099, 207785306456146456282187, 226674772387625037136971, 231397138870494682350667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 41 (v := 1181209882066879563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 36 (v := 2362364451316889486411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 109 (v := 4723547692751712093259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 32 (v := 18890647141360647734347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 112 (v := 37780113072839228589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 128 (v := 42502479555708873802827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 18 (v := 56669579004317809443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 172 (v := 75559044935796390298699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 2 (v := 80281411418666035512395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 168 (v := 151116908661710713717835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 83 (v := 155839275144580358931531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 154 (v := 170006374593189294572619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 115 (v := 188895840524667875427403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 191 (v := 193618207007537520641099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 122 (v := 207785306456146456282187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 86 (v := 226674772387625037136971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 119 (v := 231397138870494682350667) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (640, [(6, 7)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (1152, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1181209882066879563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1181209882066879563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1181209882066879563 keys moves eq walked)
end CedarLeaf1x4
namespace CedarLeaf1x5
def keys : List Nat := [1469440258218591307, 1182061060975629894731, 2362652681693041198155, 3543244302410452501579, 4723835923127863805003, 5904427543845275108427, 7085019164562686411851, 8265610785280097715275, 18890935371736799446091, 21252118613171622052939, 37780401303215380300875, 38960992923932791604299, 40141584544650202907723, 41322176165367614211147, 42502767786085025514571, 43683359406802436817995, 44863951027519848121419, 46044542648237259424843, 56669867234693961155659, 59031050476128783762507, 75559333166172542010443, 76739924786889953313867, 80281699649042187224139, 81462291269759598527563, 151117196892086865429579, 152297788512804276733003, 155839563374956510643275, 157020154995673921946699, 170006662823565446284363, 188896128755044027139147, 190076720375761438442571, 193618495237913672352843, 194799086858631083656267, 207785594686522607993931, 226675060618001188848715, 227855652238718600152139, 231397427100870834062411, 232578018721588245365835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 78 (v := 1469440258218591307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 172 (v := 1182061060975629894731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 70 (v := 2362652681693041198155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 74 (v := 3543244302410452501579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 145 (v := 4723835923127863805003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 23 (v := 5904427543845275108427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 99 (v := 7085019164562686411851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 28 (v := 8265610785280097715275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 60 (v := 18890935371736799446091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 134 (v := 21252118613171622052939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 144 (v := 37780401303215380300875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 170 (v := 38960992923932791604299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 124 (v := 40141584544650202907723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 108 (v := 41322176165367614211147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 158 (v := 42502767786085025514571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 177 (v := 43683359406802436817995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 0 (v := 44863951027519848121419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 50 (v := 46044542648237259424843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 30 (v := 56669867234693961155659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 165 (v := 59031050476128783762507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 9 (v := 75559333166172542010443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 159 (v := 76739924786889953313867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 29 (v := 80281699649042187224139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 88 (v := 81462291269759598527563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 13 (v := 151117196892086865429579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 74 (v := 152297788512804276733003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 119 (v := 155839563374956510643275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 44 (v := 157020154995673921946699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 182 (v := 170006662823565446284363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 147 (v := 188896128755044027139147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 111 (v := 190076720375761438442571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 29 (v := 193618495237913672352843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 20 (v := 194799086858631083656267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 134 (v := 207785594686522607993931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 114 (v := 226675060618001188848715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 142 (v := 227855652238718600152139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 143 (v := 231397427100870834062411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 163 (v := 232578018721588245365835) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (4, 5), (8, 11), (9, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (264, [(1, 3), (4, 5), (8, 11), (9, 12)]), (296, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (520, [(1, 3), (4, 5), (8, 11), (9, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (776, [(1, 3), (4, 5), (8, 11), (9, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1032, [(1, 3), (4, 5), (8, 11), (9, 12)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2704, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1469440258218591307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1469440258218591307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1469440258218591307 keys moves eq walked)
end CedarLeaf1x5
