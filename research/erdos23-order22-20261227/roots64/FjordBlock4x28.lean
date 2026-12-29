import Batch005
import Batch015
import Batch021
import Batch022
import Batch027
import Batch050
import Batch055
import Batch059
import Batch062
import Batch074
import Batch080
import Batch083
import Batch085
import Batch096
import Batch100
import Batch102
import Batch103
import Batch104
import Batch114
import Batch123
import Batch138
import Batch143
import Batch166
import Batch173
import Batch188
import Batch191
import Batch197
import Batch200
import Batch206
import Batch208
import Batch213
import Batch221
import Batch233
import Batch234
import Batch243
import Batch256
import Batch260
import Batch284
import Batch285
import Batch288
import Batch295
import Batch296
import Batch305
import Batch314
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x26
def keys : List Nat := [12106961405040067659, 1192698582122451371083, 2373290202839862674507, 9456839927144330495051, 10637431547861741798475, 11818023168579153101899, 18901572892883620922443, 20082164513601032225867, 21262756134318443529291, 28346305858622911349835, 29526897479340322653259, 30707489100057733956683, 37791038824362201777227, 40152222065797024384075, 47235771790101492204619, 49596955031536314811467, 75569970687319363486795, 76750562308036774790219, 85014703653058653914187, 86195295273776065217611, 94459436618797944341579, 95640028239515355645003, 103904169584537234768971, 105084761205254646072395, 113348902550276525196363, 122793635516015815623755, 151127834413233686905931, 153489017654668509512779, 160572567378972977333323, 162933750620407799940171, 188906766276190848615499, 191267949517625671222347, 198351499241930139042891, 200712682483364961649739, 226685698139148010325067, 236130431104887300752459, 264464630002105172034635, 273909362967844462462027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 73 (v := 12106961405040067659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 165 (v := 1192698582122451371083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 179 (v := 2373290202839862674507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 20 (v := 9456839927144330495051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 152 (v := 10637431547861741798475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 58 (v := 11818023168579153101899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 81 (v := 18901572892883620922443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 34 (v := 20082164513601032225867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 95 (v := 21262756134318443529291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 130 (v := 28346305858622911349835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 133 (v := 29526897479340322653259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 184 (v := 30707489100057733956683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 23 (v := 37791038824362201777227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 34 (v := 40152222065797024384075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 25 (v := 47235771790101492204619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 6 (v := 49596955031536314811467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 54 (v := 75569970687319363486795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 15 (v := 76750562308036774790219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 30 (v := 85014703653058653914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 9 (v := 86195295273776065217611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 61 (v := 94459436618797944341579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 64 (v := 95640028239515355645003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 123 (v := 103904169584537234768971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 97 (v := 105084761205254646072395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 120 (v := 113348902550276525196363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 158 (v := 122793635516015815623755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 167 (v := 151127834413233686905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 33 (v := 153489017654668509512779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 12 (v := 160572567378972977333323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 17 (v := 162933750620407799940171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 186 (v := 188906766276190848615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 134 (v := 191267949517625671222347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 1 (v := 198351499241930139042891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 69 (v := 200712682483364961649739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 145 (v := 226685698139148010325067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 152 (v := 236130431104887300752459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 88 (v := 264464630002105172034635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 179 (v := 273909362967844462462027) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 12106961405040067659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12106961405040067659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12106961405040067659 keys moves eq walked)
end FjordLeaf4x26
namespace FjordLeaf4x27
def keys : List Nat := [12683422157343491147, 2373866663592166097995, 9457416387896633918539, 11818599629331456525387, 18902149353635924345931, 21263332595070746952779, 28346882319375214773323, 30708065560810037380171, 37791615285114505200715, 40152798526549327807563, 47236348250853795628107, 49597531492288618234955, 75570547148071666910283, 85015280113810957337675, 94460013079550247765067, 103904746045289538192459, 113349479011028828619851, 122794211976768119047243, 151128410873985990329419, 160573143839725280756811, 188907342736943152038987, 198352075702682442466379, 226686274599900313748555, 236131007565639604175947, 264465206462857475458123, 273909939428596765885515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 96 (v := 12683422157343491147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 10 (v := 2373866663592166097995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 42 (v := 9457416387896633918539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 80 (v := 11818599629331456525387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 95 (v := 18902149353635924345931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 107 (v := 21263332595070746952779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 142 (v := 28346882319375214773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 1 (v := 30708065560810037380171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 44 (v := 37791615285114505200715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 48 (v := 40152798526549327807563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 41 (v := 47236348250853795628107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 17 (v := 49597531492288618234955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 75 (v := 75570547148071666910283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 38 (v := 85015280113810957337675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 72 (v := 94460013079550247765067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 127 (v := 103904746045289538192459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 135 (v := 113349479011028828619851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 165 (v := 122794211976768119047243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 190 (v := 151128410873985990329419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 34 (v := 160573143839725280756811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 15 (v := 188907342736943152038987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 17 (v := 198352075702682442466379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 166 (v := 226686274599900313748555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 160 (v := 236131007565639604175947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 100 (v := 264465206462857475458123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 184 (v := 273909939428596765885515) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 12683422157343491147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12683422157343491147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12683422157343491147 keys moves eq walked)
end FjordLeaf4x27
namespace FjordLeaf4x28
def keys : List Nat := [13259882909646914635, 1193851503627058218059, 2374443124344469521483, 3555034745061880824907, 9457992848648937342027, 10638584469366348645451, 11819176090083759948875, 12999767710801171252299, 18902725814388227769419, 20083317435105639072843, 21263909055823050376267, 22444500676540461679691, 28347458780127518196811, 29528050400844929500235, 30708642021562340803659, 31889233642279752107083, 37792191745866808624203, 40153374987301631231051, 47236924711606099051595, 49598107953040921658443, 75571123608823970333771, 76751715229541381637195, 85015856574563260761163, 86196448195280672064587, 94460589540302551188555, 95641181161019962491979, 103905322506041841615947, 105085914126759252919371, 113350055471781132043339, 122794788437520422470731, 151128987334738293752907, 160573720300477584180299, 188907919197695455462475, 198352652163434745889867, 226686851060652617172043, 236131584026391907599435, 264465782923609778881611, 273910515889349069309003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 122 (v := 13259882909646914635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 188 (v := 1193851503627058218059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 36 (v := 2374443124344469521483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 122 (v := 3555034745061880824907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 64 (v := 9457992848648937342027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 159 (v := 10638584469366348645451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 102 (v := 11819176090083759948875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 69 (v := 12999767710801171252299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 111 (v := 18902725814388227769419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 46 (v := 20083317435105639072843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 123 (v := 21263909055823050376267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 180 (v := 22444500676540461679691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 157 (v := 28347458780127518196811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 135 (v := 29528050400844929500235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 12 (v := 30708642021562340803659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 166 (v := 31889233642279752107083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 66 (v := 37792191745866808624203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 63 (v := 40153374987301631231051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 56 (v := 47236924711606099051595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 27 (v := 49598107953040921658443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 96 (v := 75571123608823970333771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 33 (v := 76751715229541381637195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 44 (v := 85015856574563260761163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 13 (v := 86196448195280672064587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 83 (v := 94460589540302551188555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 71 (v := 95641181161019962491979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 130 (v := 103905322506041841615947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 98 (v := 105085914126759252919371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 151 (v := 113350055471781132043339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 168 (v := 122794788437520422470731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 22 (v := 151128987334738293752907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 56 (v := 160573720300477584180299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 36 (v := 188907919197695455462475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 31 (v := 198352652163434745889867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 187 (v := 226686851060652617172043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 166 (v := 236131584026391907599435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 114 (v := 264465782923609778881611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 186 (v := 273910515889349069309003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (240, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 13259882909646914635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13259882909646914635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13259882909646914635 keys moves eq walked)
end FjordLeaf4x28
