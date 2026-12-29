import Batch011
import Batch035
import Batch053
import Batch078
import Batch099
import Batch118
import Batch131
import Batch140
import Batch150
import Batch158
import Batch216
import Batch220
import Batch223
import Batch225
import Batch227
import Batch239
import Batch258
import Batch269
import Batch278
import Group00
import Group01
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group26
import Group28
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x41
def keys : List Nat := [57647413752097702987, 4780013896621742916683, 9502380379491388130379, 28391846310969968985163, 37836579276709259412555, 42558945759578904626251, 47281312242448549839947, 66170778173927130694731, 113394443002623582831691, 118116809485493228045387, 122839175968362873259083, 141728641899841454113867, 151173374865580744541259, 160618107831320034968651, 179507573762798615823435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 46 (v := 57647413752097702987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 183 (v := 4780013896621742916683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 156 (v := 9502380379491388130379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 114 (v := 28391846310969968985163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 105 (v := 37836579276709259412555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 82 (v := 42558945759578904626251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 164 (v := 47281312242448549839947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 41 (v := 66170778173927130694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 26 (v := 113394443002623582831691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 46 (v := 118116809485493228045387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 2 (v := 122839175968362873259083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 102 (v := 141728641899841454113867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 74 (v := 151173374865580744541259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 51 (v := 160618107831320034968651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 3 (v := 179507573762798615823435) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1408, [(4, 5), (9, 10)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)])]
theorem walked : RowMask.check 57647413752097702987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57647413752097702987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57647413752097702987 keys moves eq walked)
end FjordLeaf1x41
namespace FjordLeaf1x42
def keys : List Nat := [57935644128249414731, 648231454486955066443, 1238527264845660718155, 3599710506280483325003, 4780302126997894628427, 5370597937356600280139, 5960893747715305931851, 8322076989150128538699, 9502668609867539842123, 10683260230584951145547, 13044443472019773752395, 14225035092737185055819, 15405626713454596359243, 17766809954889418966091, 28392134541346120696907, 29572726162063532000331, 31933909403498354607179, 33114501024215765910603, 34295092644933177214027, 36656275886367999820875, 37836867507085411124299, 38427163317444116776011, 42559233989955056337995, 43149529800313761989707, 47281600472824701551691, 52003966955694346765387, 66171066404303282406475, 70893432887172927620171, 76796390990759984137291, 81518757473629629350987, 86241123956499274564683, 90963490439368919778379, 105130589887977855419467, 109852956370847500633163, 113394731232999734543435, 113985027043358440195147, 118117097715869379757131, 118707393526228085408843, 122839464198739024970827, 127561830681608670184523, 141728930130217605825611, 146451296613087251039307, 151173663095956896253003, 152354254716674307556427, 154715437958109130163275, 160618396061696186680395, 161798987682413597983819, 164160170923848420590667, 179507861993174767535179, 180688453613892178838603, 183049636855327001445451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 77 (v := 57935644128249414731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 8 (v := 648231454486955066443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 78 (v := 1238527264845660718155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 39 (v := 3599710506280483325003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 2 (v := 4780302126997894628427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 11 (v := 5370597937356600280139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 59 (v := 5960893747715305931851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 70 (v := 8322076989150128538699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 26 (v := 9502668609867539842123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 64 (v := 10683260230584951145547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 43 (v := 13044443472019773752395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 71 (v := 14225035092737185055819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 89 (v := 15405626713454596359243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 38 (v := 17766809954889418966091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 35 (v := 28392134541346120696907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 56 (v := 29572726162063532000331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 6 (v := 31933909403498354607179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 23 (v := 33114501024215765910603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 34 (v := 34295092644933177214027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 60 (v := 36656275886367999820875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 21 (v := 37836867507085411124299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 38 (v := 38427163317444116776011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 59 (v := 42559233989955056337995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 66 (v := 43149529800313761989707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 54 (v := 47281600472824701551691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 10 (v := 52003966955694346765387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 3 (v := 66171066404303282406475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 25 (v := 70893432887172927620171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 44 (v := 76796390990759984137291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 57 (v := 81518757473629629350987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 20 (v := 86241123956499274564683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 44 (v := 90963490439368919778379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 36 (v := 105130589887977855419467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 47 (v := 109852956370847500633163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 87 (v := 113394731232999734543435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 93 (v := 113985027043358440195147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 36 (v := 118117097715869379757131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 39 (v := 118707393526228085408843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 57 (v := 122839464198739024970827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 68 (v := 127561830681608670184523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 85 (v := 141728930130217605825611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 91 (v := 146451296613087251039307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 54 (v := 151173663095956896253003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 94 (v := 152354254716674307556427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 57 (v := 154715437958109130163275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 11 (v := 160618396061696186680395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 25 (v := 161798987682413597983819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 50 (v := 164160170923848420590667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 18 (v := 179507861993174767535179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 26 (v := 180688453613892178838603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 37 (v := 183049636855327001445451) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5), (9, 10)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (608, [(4, 5), (9, 10)]), (616, [(11, 12)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1096, [(4, 5), (9, 10)]), (1112, [(11, 12)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2080, [(4, 5), (9, 10)]), (2208, [(4, 5), (9, 10)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2464, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 57935644128249414731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57935644128249414731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57935644128249414731 keys moves eq walked)
end FjordLeaf1x42
namespace FjordLeaf1x43
def keys : List Nat := [59953256761311396939, 9504686222500601824331, 18949419188239892251723, 37838885119718473106507, 47283618085457763533899, 56728351051197053961291, 113396748845632796525643, 122841481811372086953035, 132286214777111377380427, 151175680708589958235211, 170065146640068539089995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 79 (v := 59953256761311396939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 184 (v := 9504686222500601824331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 34 (v := 18949419188239892251723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 125 (v := 37838885119718473106507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 181 (v := 47283618085457763533899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 139 (v := 56728351051197053961291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 35 (v := 113396748845632796525643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 9 (v := 122841481811372086953035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 43 (v := 132286214777111377380427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 104 (v := 151175680708589958235211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 102 (v := 170065146640068539089995) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1280, [(4, 5), (9, 10)]), (1408, [(11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 59953256761311396939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59953256761311396939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59953256761311396939 keys moves eq walked)
end FjordLeaf1x43
