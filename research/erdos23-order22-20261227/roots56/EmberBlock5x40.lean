import Batch010
import Batch025
import Batch035
import Batch044
import Batch053
import Batch061
import Batch066
import Batch069
import Batch099
import Batch104
import Batch107
import Batch109
import Batch118
import Batch125
import Batch131
import Batch135
import Batch140
import Batch144
import Batch146
import Batch147
import Batch158
import Batch159
import Batch170
import Batch176
import Batch182
import Batch186
import Batch190
import Batch192
import Batch194
import Batch195
import Batch208
import Batch209
import Batch210
import Batch238
import Batch239
import Batch249
import Batch287
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x38
def keys : List Nat := [50747405444392715339, 9495480371183683142731, 28384946302662263997515, 37829679268401554424907, 47274412234140844852299, 75608611131358716134475, 85053344097098006561867, 103942810028576587416651, 151166474857273039553611, 188945406720230201263179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 160 (v := 50747405444392715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 124 (v := 9495480371183683142731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 84 (v := 28384946302662263997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 51 (v := 37829679268401554424907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 136 (v := 47274412234140844852299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 127 (v := 75608611131358716134475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 38 (v := 85053344097098006561867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 8 (v := 103942810028576587416651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 191 (v := 151166474857273039553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 43 (v := 188945406720230201263179) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(3, 4), (7, 8)]), (768, [(3, 4), (7, 8)]), (896, [(11, 12)]), (1280, [(3, 4), (7, 8)])]
theorem walked : RowMask.check 50747405444392715339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50747405444392715339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50747405444392715339 keys moves eq walked)
end EmberLeaf5x38
namespace EmberLeaf5x39
def keys : List Nat := [51900326948999562315, 2413083568383822169163, 4774266809818644776011, 9496633292688289989707, 11857816534123112596555, 14218999775557935203403, 28386099224166870844491, 30747282465601693451339, 33108465707036516058187, 37830832189906161271883, 40192015431340983878731, 42553198672775806485579, 47275565155645451699275, 49636748397080274306123, 51997931638515096912971, 66165031087124032554059, 75609764052863322981451, 77970947294298145588299, 80332130535732968195147, 85054497018602613408843, 87415680260037436015691, 89776863501472258622539, 103943962950081194263627, 106305146191516016870475, 108666329432950839477323, 151167627778777646400587, 155889994261647291614283, 188946559641734808110155, 193668926124604453323851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 174 (v := 51900326948999562315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 16 (v := 2413083568383822169163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 159 (v := 4774266809818644776011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 135 (v := 9496633292688289989707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 78 (v := 11857816534123112596555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 68 (v := 14218999775557935203403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 95 (v := 28386099224166870844491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 58 (v := 30747282465601693451339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 73 (v := 33108465707036516058187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 64 (v := 37830832189906161271883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 26 (v := 40192015431340983878731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 66 (v := 42553198672775806485579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 147 (v := 47275565155645451699275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 65 (v := 49636748397080274306123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 95 (v := 51997931638515096912971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 31 (v := 66165031087124032554059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 141 (v := 75609764052863322981451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 153 (v := 77970947294298145588299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 176 (v := 80332130535732968195147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 49 (v := 85054497018602613408843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 96 (v := 87415680260037436015691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 61 (v := 89776863501472258622539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 19 (v := 103943962950081194263627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 38 (v := 106305146191516016870475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 103 (v := 108666329432950839477323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 13 (v := 151167627778777646400587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 134 (v := 155889994261647291614283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 56 (v := 188946559641734808110155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 188 (v := 193668926124604453323851) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(3, 4), (7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(3, 4), (7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(3, 4), (7, 8)]), (1376, [(11, 12)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 51900326948999562315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51900326948999562315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51900326948999562315 keys moves eq walked)
end EmberLeaf5x39
namespace EmberLeaf5x40
def keys : List Nat := [54206169958213256267, 2415389411393035863115, 7137755894262681076811, 9498939135697503683659, 11860122377132326290507, 16582488860001971504203, 28388405067176084538443, 30749588308610907145291, 35471954791480552358987, 37833138032915374965835, 40194321274350197572683, 44916687757219842786379, 47277870998654665393227, 49639054240089488000075, 54361420722959133213771, 66167336930133246248011, 68528520171568068854859, 75612069895872536675403, 77973253137307359282251, 82695619620177004495947, 85056802861611827102795, 87417986103046649709643, 92140352585916294923339, 103946268793090407957579, 106307452034525230564427, 111029818517394875778123, 151169933621786860094539, 188948865484744021804107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 185 (v := 54206169958213256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 19 (v := 2415389411393035863115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 61 (v := 7137755894262681076811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 142 (v := 9498939135697503683659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 81 (v := 11860122377132326290507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 149 (v := 16582488860001971504203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 101 (v := 28388405067176084538443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 61 (v := 30749588308610907145291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 87 (v := 35471954791480552358987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 74 (v := 37833138032915374965835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 29 (v := 40194321274350197572683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 2 (v := 44916687757219842786379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 154 (v := 47277870998654665393227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 68 (v := 49639054240089488000075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 157 (v := 54361420722959133213771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 37 (v := 66167336930133246248011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 147 (v := 68528520171568068854859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 152 (v := 75612069895872536675403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 154 (v := 77973253137307359282251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 46 (v := 82695619620177004495947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 55 (v := 85056802861611827102795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 97 (v := 87417986103046649709643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 16 (v := 92140352585916294923339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 25 (v := 103946268793090407957579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 39 (v := 106307452034525230564427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 163 (v := 111029818517394875778123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 21 (v := 151169933621786860094539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 64 (v := 188948865484744021804107) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (352, [(3, 4), (7, 8)]), (448, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (864, [(3, 4), (7, 8)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(3, 4), (7, 8)]), (1472, [(5, 6)])]
theorem walked : RowMask.check 54206169958213256267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 54206169958213256267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 54206169958213256267 keys moves eq walked)
end EmberLeaf5x40
