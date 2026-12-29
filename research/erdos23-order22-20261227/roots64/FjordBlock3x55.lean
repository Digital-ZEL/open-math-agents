import Batch010
import Batch011
import Batch035
import Batch053
import Batch066
import Batch077
import Batch078
import Batch089
import Batch099
import Batch107
import Batch117
import Batch118
import Batch131
import Batch140
import Batch146
import Batch150
import Batch158
import Batch170
import Batch171
import Batch182
import Batch183
import Batch189
import Batch190
import Batch194
import Batch199
import Batch204
import Batch207
import Batch208
import Batch210
import Batch215
import Batch216
import Batch220
import Batch222
import Batch223
import Batch224
import Batch225
import Batch227
import Batch238
import Batch239
import Batch258
import Batch269
import Batch278
import Batch286
import Batch287
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x49
def keys : List Nat := [41507146006299444299, 9486240111745589871691, 18930973077484880299083, 37820439008963461153867, 75599370871920622863435, 85044103837659913290827, 94488836803399203718219, 113378302734877784573003, 151157234597834946282571, 170046700529313527137355, 188936166460792107992139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 9 (v := 41507146006299444299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 31 (v := 9486240111745589871691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 55 (v := 18930973077484880299083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 119 (v := 37820439008963461153867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 12 (v := 75599370871920622863435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 175 (v := 85044103837659913290827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 5 (v := 94488836803399203718219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 97 (v := 113378302734877784573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 50 (v := 151157234597834946282571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 27 (v := 170046700529313527137355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 121 (v := 188936166460792107992139) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (2816, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 41507146006299444299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41507146006299444299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41507146006299444299 keys moves eq walked)
end FjordLeaf3x49
namespace FjordLeaf3x50
def keys : List Nat := [43812989015513138251, 4766179471885158351947, 9488545954754803565643, 14210912437624448779339, 18933278920494093993035, 23655645403363739206731, 28378011886233384420427, 37822744851972674847819, 42545111334842320061515, 47267477817711965275211, 56712210783451255702603, 66156943749190546129995, 75601676714929836557387, 80324043197799481771083, 85046409680669126984779, 89768776163538772198475, 94491142646408417412171, 99213509129278062625867, 103935875612147707839563, 113380608577886998266955, 118102975060756643480651, 122825341543626288694347, 132270074509365579121739, 141714807475104869549131, 151159540440844159976523, 170049006372322740831307, 188938472303801321686091, 207827938235279902540875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 43 (v := 43812989015513138251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 97 (v := 4766179471885158351947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 59 (v := 9488545954754803565643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 40 (v := 14210912437624448779339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 88 (v := 18933278920494093993035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 187 (v := 23655645403363739206731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 29 (v := 28378011886233384420427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 148 (v := 37822744851972674847819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 17 (v := 42545111334842320061515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 88 (v := 47267477817711965275211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 110 (v := 56712210783451255702603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 16 (v := 66156943749190546129995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 45 (v := 75601676714929836557387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 134 (v := 80324043197799481771083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 8 (v := 85046409680669126984779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 52 (v := 89768776163538772198475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 32 (v := 94491142646408417412171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 62 (v := 99213509129278062625867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 175 (v := 103935875612147707839563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 120 (v := 113380608577886998266955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 12 (v := 118102975060756643480651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 154 (v := 122825341543626288694347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 29 (v := 132270074509365579121739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 87 (v := 141714807475104869549131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 83 (v := 151159540440844159976523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 59 (v := 170049006372322740831307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 148 (v := 188938472303801321686091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 156 (v := 207827938235279902540875) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 43812989015513138251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43812989015513138251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43812989015513138251 keys moves eq walked)
end FjordLeaf3x50
namespace FjordLeaf3x51
def keys : List Nat := [50730518043154220107, 9495463483782444647499, 28384929415261025502283, 37829662381000315929675, 47274395346739606357067, 75608594243957477639243, 85053327209696768066635, 103942793141175348921419, 113387526106914639348811, 122832259072653929776203, 151166457969871801058379, 188945389832828962767947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 159 (v := 50730518043154220107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 123 (v := 9495463483782444647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 83 (v := 28384929415261025502283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 50 (v := 37829662381000315929675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 135 (v := 47274395346739606357067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 126 (v := 75608594243957477639243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 37 (v := 85053327209696768066635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 7 (v := 103942793141175348921419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 187 (v := 113387526106914639348811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 177 (v := 122832259072653929776203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 190 (v := 151166457969871801058379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 42 (v := 188945389832828962767947) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 50730518043154220107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50730518043154220107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50730518043154220107 keys moves eq walked)
end FjordLeaf3x51
namespace FjordLeaf3x52
def keys : List Nat := [53036361052367914059, 4775402843922013127755, 9497769326791658341451, 14220135809661303555147, 28387235258270239196235, 33109601741139884409931, 37831968224009529623627, 42554334706879174837323, 47276701189748820051019, 51999067672618465264715, 66166167121227400905803, 75610900086966691333195, 80333266569836336546891, 85055633052705981760587, 89777999535575626974283, 103945098984184562615371, 108667465467054207829067, 113389831949923853042763, 118112198432793498256459, 122834564915663143470155, 127556931398532788683851, 141724030847141724324939, 151168763812881014752331, 188947695675838176461899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 180 (v := 53036361052367914059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 162 (v := 4775402843922013127755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 138 (v := 9497769326791658341451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 71 (v := 14220135809661303555147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 97 (v := 28387235258270239196235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 75 (v := 33109601741139884409931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 69 (v := 37831968224009529623627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 69 (v := 42554334706879174837323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 150 (v := 47276701189748820051019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 98 (v := 51999067672618465264715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 33 (v := 66166167121227400905803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 147 (v := 75610900086966691333195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 179 (v := 80333266569836336546891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 51 (v := 85055633052705981760587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 63 (v := 89777999535575626974283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 21 (v := 103945098984184562615371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 105 (v := 108667465467054207829067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 8 (v := 113389831949923853042763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 40 (v := 118112198432793498256459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 186 (v := 122834564915663143470155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 66 (v := 127556931398532788683851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 96 (v := 141724030847141724324939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 16 (v := 151168763812881014752331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 59 (v := 188947695675838176461899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 53036361052367914059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53036361052367914059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53036361052367914059 keys moves eq walked)
end FjordLeaf3x52
namespace FjordLeaf3x53
def keys : List Nat := [55342204061581608011, 37834274067018743317579, 75613205929975905027147, 113392137792933066736715, 151171069655890228446283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 4 (v := 55342204061581608011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 81 (v := 37834274067018743317579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 161 (v := 75613205929975905027147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 17 (v := 113392137792933066736715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 32 (v := 151171069655890228446283) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55342204061581608011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55342204061581608011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55342204061581608011 keys moves eq walked)
end FjordLeaf3x53
namespace FjordLeaf3x54
def keys : List Nat := [57648047070795301963, 4780014529940440515659, 9502381012810085729355, 28391846944288666584139, 37836579910027957011531, 42558946392897602225227, 47281312875767247438923, 66170778807245828293707, 75615511772985118721099, 80337878255854763934795, 85060244738724409148491, 103949710670202990003275, 113394443635942280430667, 118116810118811925644363, 122839176601681570858059, 141728642533160151712843, 151173375498899442140235, 160618108464638732567627, 179507574396117313422411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 51 (v := 57648047070795301963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 187 (v := 4780014529940440515659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 161 (v := 9502381012810085729355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 118 (v := 28391846944288666584139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 109 (v := 37836579910027957011531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 85 (v := 42558946392897602225227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 168 (v := 47281312875767247438923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 44 (v := 66170778807245828293707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 187 (v := 75615511772985118721099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 3 (v := 80337878255854763934795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 67 (v := 85060244738724409148491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 34 (v := 103949710670202990003275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 30 (v := 113394443635942280430667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 49 (v := 118116810118811925644363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 6 (v := 122839176601681570858059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 105 (v := 141728642533160151712843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 79 (v := 151173375498899442140235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 56 (v := 160618108464638732567627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 7 (v := 179507574396117313422411) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)])]
theorem walked : RowMask.check 57648047070795301963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57648047070795301963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57648047070795301963 keys moves eq walked)
end FjordLeaf3x54
namespace FjordLeaf3x55
def keys : List Nat := [59953890080008995915, 9504686855819299423307, 18949419821558589850699, 37838885753037170705483, 47283618718776461132875, 56728351684515751560267, 75617817615994332415051, 85062550581733622842443, 94507283547472913269835, 113396749478951494124619, 122841482444690784552011, 132286215410430074979403, 151175681341908655834187, 170065147273387236688971]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 83 (v := 59953890080008995915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 188 (v := 9504686855819299423307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 38 (v := 18949419821558589850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 129 (v := 37838885753037170705483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 185 (v := 47283618718776461132875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 142 (v := 56728351684515751560267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 13 (v := 75617817615994332415051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 78 (v := 85062550581733622842443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 126 (v := 94507283547472913269835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 39 (v := 113396749478951494124619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 13 (v := 122841482444690784552011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 46 (v := 132286215410430074979403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 108 (v := 151175681341908655834187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 106 (v := 170065147273387236688971) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 59953890080008995915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59953890080008995915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59953890080008995915 keys moves eq walked)
end FjordLeaf3x55
