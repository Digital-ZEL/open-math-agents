import Batch005
import Batch006
import Batch012
import Batch015
import Batch016
import Batch021
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch042
import Batch045
import Batch074
import Batch078
import Batch083
import Batch113
import Batch115
import Batch119
import Batch120
import Batch123
import Batch125
import Batch128
import Batch129
import Batch132
import Batch133
import Batch134
import Batch135
import Batch149
import Batch150
import Batch152
import Batch166
import Batch167
import Batch171
import Batch172
import Batch173
import Batch180
import Batch184
import Batch233
import Batch235
import Batch239
import Batch240
import Batch243
import Batch245
import Batch247
import Batch248
import Batch250
import Batch251
import Batch253
import Batch267
import Batch269
import Batch271
import Batch284
import Batch287
import Batch291
import Batch292
import Batch305
import Batch306
import Batch308
import Batch311
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x15
def keys : List Nat := [10692812295073367115, 1191284433012484670539, 2371876053729895973963, 3552467674447307277387, 4733059295164718580811, 5913650915882129884235, 7094242536599541187659, 8274834157316952491083, 18900158743773654221899, 21261341985208476828747, 37789624675252235076683, 38970216295969646380107, 40150807916687057683531, 41331399537404468986955, 42511991158121880290379, 43692582778839291593803, 44873174399556702897227, 46053766020274114200651, 56679090606730815931467, 59040273848165638538315, 75568556538209396786251, 76749148158926808089675, 80290923021079041999947, 81471514641796453303371, 151126420264123720205387, 152307011884841131508811, 155848786746993365419083, 157029378367710776722507, 188905352127080881914955, 190085943747798293218379, 193627718609950527128651, 194808310230667938432075, 226684283990038043624523, 227864875610755454927947, 231406650472907688838219, 232587242093625100141643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 9 (v := 10692812295073367115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 140 (v := 1191284433012484670539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 154 (v := 2371876053729895973963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 100 (v := 3552467674447307277387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 51 (v := 4733059295164718580811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 69 (v := 5913650915882129884235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 42 (v := 7094242536599541187659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 155 (v := 8274834157316952491083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 37 (v := 18900158743773654221899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 78 (v := 21261341985208476828747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 157 (v := 37789624675252235076683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 81 (v := 38970216295969646380107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 20 (v := 40150807916687057683531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 145 (v := 41331399537404468986955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 146 (v := 42511991158121880290379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 39 (v := 43692582778839291593803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 164 (v := 44873174399556702897227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 69 (v := 46053766020274114200651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 33 (v := 56679090606730815931467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 59 (v := 59040273848165638538315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 2 (v := 75568556538209396786251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 187 (v := 76749148158926808089675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 16 (v := 80290923021079041999947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 15 (v := 81471514641796453303371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 105 (v := 151126420264123720205387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 170 (v := 152307011884841131508811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 181 (v := 155848786746993365419083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 101 (v := 157029378367710776722507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 133 (v := 188905352127080881914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 143 (v := 190085943747798293218379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 46 (v := 193627718609950527128651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 40 (v := 194808310230667938432075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 93 (v := 226684283990038043624523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 182 (v := 227864875610755454927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 155 (v := 231406650472907688838219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 185 (v := 232587242093625100141643) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (4, 5), (8, 11), (9, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (264, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (296, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (520, [(1, 3), (4, 5), (8, 11), (9, 12)]), (536, [(11, 12)]), (552, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (776, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1032, [(1, 3), (4, 5), (8, 11), (9, 12)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2704, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10692812295073367115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10692812295073367115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10692812295073367115 keys moves eq walked)
end CedarLeaf1x15
namespace CedarLeaf1x16
def keys : List Nat := [18475032451169584203, 37797406895408331293771, 75576338758365493003339, 151134202484279816422475, 226692066210194139841611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 156 (v := 18475032451169584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 60 (v := 37797406895408331293771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 83 (v := 75576338758365493003339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 35 (v := 151134202484279816422475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 160 (v := 226692066210194139841611) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18475032451169584203 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18475032451169584203) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18475032451169584203 keys moves eq walked)
end CedarLeaf1x16
namespace CedarLeaf1x17
def keys : List Nat := [18619147639245440075, 608914957997951091787, 1199210768356656743499, 2379802389074068046923, 3560394009791479350347, 4740985630508890653771, 5921577251226301957195, 7102168871943713260619, 8282760492661124564043, 18908085079117826294859, 19498380889476531946571, 21269268320552648901707, 37797551010596407149643, 38387846820955112801355, 38978142631313818453067, 40158734252031229756491, 41339325872748641059915, 42519917493466052363339, 43700509114183463666763, 44881100734900874970187, 46061692355618286273611, 56687016942074988004427, 57277312752433693656139, 59048200183509810611275, 75576482873553568859211, 76166778683912274510923, 76757074494270980162635, 151134346599467892278347, 151724642409826597930059, 152314938220185303581771, 153495529840902714885195, 154676121461620126188619, 155856713082337537492043, 157037304703054948795467, 158217896323772360098891, 159398487944489771402315, 170023812530946473133131, 170614108341305178784843, 172384995772381295739979, 226692210325382215697483, 227282506135740921349195, 227872801946099627000907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 159 (v := 18619147639245440075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 104 (v := 608914957997951091787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 66 (v := 1199210768356656743499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 142 (v := 2379802389074068046923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 158 (v := 3560394009791479350347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 33 (v := 4740985630508890653771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 137 (v := 5921577251226301957195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 153 (v := 7102168871943713260619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 173 (v := 8282760492661124564043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 185 (v := 18908085079117826294859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 124 (v := 19498380889476531946571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 164 (v := 21269268320552648901707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 63 (v := 37797551010596407149643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 66 (v := 38387846820955112801355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 109 (v := 38978142631313818453067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 136 (v := 40158734252031229756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 156 (v := 41339325872748641059915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 102 (v := 42519917493466052363339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 58 (v := 43700509114183463666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 36 (v := 44881100734900874970187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 74 (v := 46061692355618286273611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 86 (v := 56687016942074988004427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 182 (v := 57277312752433693656139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 79 (v := 59048200183509810611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 85 (v := 75576482873553568859211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 67 (v := 76166778683912274510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 75 (v := 76757074494270980162635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 38 (v := 151134346599467892278347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 173 (v := 151724642409826597930059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 189 (v := 152314938220185303581771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 91 (v := 153495529840902714885195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 55 (v := 154676121461620126188619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 72 (v := 155856713082337537492043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 113 (v := 157037304703054948795467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 188 (v := 158217896323772360098891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 11 (v := 159398487944489771402315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 51 (v := 170023812530946473133131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 128 (v := 170614108341305178784843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 28 (v := 172384995772381295739979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 162 (v := 226692210325382215697483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 99 (v := 227282506135740921349195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 187 (v := 227872801946099627000907) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(2, 3), (10, 12), (11, 12)]), (40, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (56, [(2, 3), (10, 12), (11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (296, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (536, [(2, 3), (10, 12), (11, 12)]), (552, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (568, [(2, 3), (10, 12), (11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (808, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1048, [(2, 3), (10, 12), (11, 12)]), (1088, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (1104, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2072, [(2, 3), (10, 12), (11, 12)]), (2088, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (2104, [(2, 3), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2344, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3096, [(2, 3), (10, 12), (11, 12)]), (3136, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (3152, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 18619147639245440075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18619147639245440075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18619147639245440075 keys moves eq walked)
end CedarLeaf1x17
