import Batch011
import Batch035
import Batch036
import Batch053
import Batch054
import Batch066
import Batch078
import Batch090
import Batch099
import Batch118
import Batch131
import Batch140
import Batch146
import Batch150
import Batch154
import Batch158
import Batch170
import Batch171
import Batch183
import Batch190
import Batch194
import Batch199
import Batch204
import Batch208
import Batch216
import Batch220
import Batch223
import Batch224
import Batch225
import Batch226
import Batch227
import Batch239
import Batch258
import Batch269
import Batch278
import Group00
import Group01
import Group02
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
namespace FjordLeaf6x66
def keys : List Nat := [57647835964562768971, 4780014318834207982667, 9502380801703853196363, 28391846733182434051147, 37836579698921724478539, 42558946181791369692235, 47281312664661014905931, 66170778596139595760715, 75615511561878886188107, 80337878044748531401803, 85060244527618176615499, 103949710459096757470283, 113394443424836047897675, 118116809907705693111371, 122839176390575338325067, 141728642322053919179851, 151173375287793209607243, 160618108253532500034635, 179507574185011080889419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 50 (v := 57647835964562768971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 186 (v := 4780014318834207982667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 160 (v := 9502380801703853196363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 117 (v := 28391846733182434051147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 108 (v := 37836579698921724478539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 84 (v := 42558946181791369692235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 167 (v := 47281312664661014905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 43 (v := 66170778596139595760715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 186 (v := 75615511561878886188107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 2 (v := 80337878044748531401803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 66 (v := 85060244527618176615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 33 (v := 103949710459096757470283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 29 (v := 113394443424836047897675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 48 (v := 118116809907705693111371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 5 (v := 122839176390575338325067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 104 (v := 141728642322053919179851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 78 (v := 151173375287793209607243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 55 (v := 160618108253532500034635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 6 (v := 179507574185011080889419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)])]
theorem walked : RowMask.check 57647835964562768971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57647835964562768971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57647835964562768971 keys moves eq walked)
end FjordLeaf6x66
namespace FjordLeaf6x67
def keys : List Nat := [57936066340714480715, 648231876699420132427, 1238527687058125784139, 2419119307775537087563, 3599710928492948390987, 4780302549210359694411, 5370598359569065346123, 5960894169927770997835, 7141485790645182301259, 8322077411362593604683, 9502669032080004908107, 10683260652797416211531, 11863852273514827514955, 13044443894232238818379, 14225035514949650121803, 15405627135667061425227, 16586218756384472728651, 17766810377101884032075, 28392134963558585762891, 29572726584275997066315, 30753318204993408369739, 31933909825710819673163, 33114501446428230976587, 34295093067145642280011, 35475684687863053583435, 36656276308580464886859, 37836867929297876190283, 38427163739656581841995, 40198051170732698797131, 42559234412167521403979, 43149530222526227055691, 44920417653602344010827, 47281600895037166617675, 49642784136471989224523, 52003967377906811831371, 54365150619341634438219, 66171066826515747472459, 68532250067950570079307, 70893433309385392686155, 73254616550820215293003, 75615799792255037899851, 76206095602613743551563, 80338166275124683113547, 80928462085483388765259, 85060532757994328327243, 89782899240863973540939, 103949998689472909182027, 108672365172342554395723, 113394731655212199609419, 113985027465570905261131, 118117098138081844823115, 118707393948440550474827, 122839464620951490036811, 127561831103821135250507, 141728930552430070891595, 146451297035299716105291, 151173663518169361318987, 152354255138886772622411, 153534846759604183925835, 154715438380321595229259, 160618396483908651746379, 161798988104626063049803, 162979579725343474353227, 164160171346060885656651, 179507862415387232601163, 180688454036104643904587, 181869045656822055208011, 183049637277539466511435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 78 (v := 57936066340714480715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 9 (v := 648231876699420132427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 79 (v := 1238527687058125784139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 61 (v := 2419119307775537087563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 40 (v := 3599710928492948390987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 3 (v := 4780302549210359694411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 12 (v := 5370598359569065346123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 60 (v := 5960894169927770997835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 22 (v := 7141485790645182301259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 71 (v := 8322077411362593604683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 27 (v := 9502669032080004908107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 65 (v := 10683260652797416211531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 14 (v := 11863852273514827514955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 44 (v := 13044443894232238818379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 72 (v := 14225035514949650121803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 90 (v := 15405627135667061425227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 18 (v := 16586218756384472728651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 39 (v := 17766810377101884032075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 36 (v := 28392134963558585762891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 57 (v := 29572726584275997066315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 86 (v := 30753318204993408369739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 7 (v := 31933909825710819673163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 24 (v := 33114501446428230976587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 35 (v := 34295093067145642280011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 51 (v := 35475684687863053583435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 61 (v := 36656276308580464886859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 22 (v := 37836867929297876190283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 39 (v := 38427163739656581841995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 94 (v := 40198051170732698797131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 60 (v := 42559234412167521403979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 67 (v := 43149530222526227055691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 10 (v := 44920417653602344010827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 55 (v := 47281600895037166617675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 88 (v := 49642784136471989224523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 11 (v := 52003967377906811831371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 23 (v := 54365150619341634438219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 4 (v := 66171066826515747472459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 14 (v := 68532250067950570079307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 26 (v := 70893433309385392686155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 36 (v := 73254616550820215293003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 0 (v := 75615799792255037899851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 6 (v := 76206095602613743551563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 31 (v := 80338166275124683113547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 32 (v := 80928462085483388765259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 6 (v := 85060532757994328327243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 42 (v := 89782899240863973540939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 32 (v := 103949998689472909182027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 45 (v := 108672365172342554395723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 88 (v := 113394731655212199609419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 94 (v := 113985027465570905261131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 37 (v := 118117098138081844823115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 40 (v := 118707393948440550474827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 58 (v := 122839464620951490036811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 69 (v := 127561831103821135250507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 86 (v := 141728930552430070891595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 92 (v := 146451297035299716105291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 55 (v := 151173663518169361318987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 95 (v := 152354255138886772622411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 34 (v := 153534846759604183925835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 58 (v := 154715438380321595229259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 12 (v := 160618396483908651746379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 26 (v := 161798988104626063049803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 43 (v := 162979579725343474353227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 51 (v := 164160171346060885656651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 19 (v := 179507862415387232601163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 27 (v := 180688454036104643904587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 34 (v := 181869045656822055208011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 38 (v := 183049637277539466511435) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)])]
theorem walked : RowMask.check 57936066340714480715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57936066340714480715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57936066340714480715 keys moves eq walked)
end FjordLeaf6x67
namespace FjordLeaf6x68
def keys : List Nat := [59953678973776462923, 9504686644713066890315, 18949419610452357317707, 37838885541930938172491, 47283618507670228599883, 56728351473409519027275, 75617817404888099882059, 85062550370627390309451, 94507283336366680736843, 113396749267845261591627, 122841482233584552019019, 132286215199323842446411, 151175681130802423301195, 170065147062281004155979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 82 (v := 59953678973776462923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 187 (v := 9504686644713066890315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 37 (v := 18949419610452357317707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 128 (v := 37838885541930938172491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 184 (v := 47283618507670228599883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 141 (v := 56728351473409519027275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 12 (v := 75617817404888099882059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 77 (v := 85062550370627390309451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 125 (v := 94507283336366680736843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 38 (v := 113396749267845261591627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 12 (v := 122841482233584552019019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 45 (v := 132286215199323842446411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 107 (v := 151175681130802423301195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 105 (v := 170065147062281004155979) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 59953678973776462923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59953678973776462923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59953678973776462923 keys moves eq walked)
end FjordLeaf6x68
namespace FjordLeaf6x69
def keys : List Nat := [62259521982990156875, 4784626004852635370571, 9506992487722280584267, 14229358970591925797963, 18951725453461571011659, 23674091936331216225355, 28396458419200861439051, 37841191384940151866443, 42563557867809797080139, 47285924350679442293835, 52008290833549087507531, 56730657316418732721227, 61453023799288377934923, 66175390282158023148619, 75620123247897313576011, 80342489730766958789707, 85064856213636604003403, 89787222696506249217099, 94509589179375894430795, 99231955662245539644491, 103954322145115184858187, 113399055110854475285579, 118121421593724120499275, 122843788076593765712971, 127566154559463410926667, 132288521042333056140363, 137010887525202701354059, 141733254008072346567755, 151177986973811636995147, 170067452905290217849931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 97 (v := 62259521982990156875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 20 (v := 4784626004852635370571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 9 (v := 9506992487722280584267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 87 (v := 14229358970591925797963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 51 (v := 18951725453461571011659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 47 (v := 23674091936331216225355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 139 (v := 28396458419200861439051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 136 (v := 37841191384940151866443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 95 (v := 42563557867809797080139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 190 (v := 47285924350679442293835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 106 (v := 52008290833549087507531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 145 (v := 56730657316418732721227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 104 (v := 61453023799288377934923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 49 (v := 66175390282158023148619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 18 (v := 75620123247897313576011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 13 (v := 80342489730766958789707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 82 (v := 85064856213636604003403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 70 (v := 89787222696506249217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 130 (v := 94509589179375894430795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 89 (v := 99231955662245539644491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 38 (v := 103954322145115184858187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 44 (v := 113399055110854475285579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 52 (v := 118121421593724120499275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 17 (v := 122843788076593765712971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 73 (v := 127566154559463410926667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 49 (v := 132288521042333056140363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 13 (v := 137010887525202701354059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 109 (v := 141733254008072346567755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 120 (v := 151177986973811636995147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 117 (v := 170067452905290217849931) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 62259521982990156875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 62259521982990156875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 62259521982990156875 keys moves eq walked)
end FjordLeaf6x69
