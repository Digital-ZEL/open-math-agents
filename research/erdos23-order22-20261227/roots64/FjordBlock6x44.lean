import Batch007
import Batch012
import Batch016
import Batch023
import Batch028
import Batch033
import Batch036
import Batch038
import Batch043
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch097
import Batch100
import Batch103
import Batch105
import Batch106
import Batch108
import Batch109
import Batch115
import Batch119
import Batch124
import Batch129
import Batch130
import Batch131
import Batch134
import Batch139
import Batch143
import Batch146
import Batch147
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch168
import Batch171
import Batch181
import Batch183
import Batch188
import Batch193
import Batch207
import Batch210
import Batch214
import Batch216
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch235
import Batch241
import Batch243
import Batch245
import Batch256
import Batch258
import Batch260
import Batch261
import Batch277
import Batch278
import Batch279
import Batch307
import Batch315
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x42
def keys : List Nat := [20754347817143665739, 4743120830686788879435, 9465487313556434093131, 28354953245035014947915, 37799686210774305375307, 42522052693643950589003, 47244419176513595802699, 66133885107992176657483, 75578618073731467084875, 80300984556601112298571, 85023351039470757512267, 103912816970949338367051, 113357549936688628794443, 122802282902427919221835, 141691748833906500076619, 151136481799645790504011, 160581214765385080931403, 179470680696863661786187, 226694345525560113923147, 236139078491299404350539, 255028544422777985205323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 67 (v := 20754347817143665739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 118 (v := 4743120830686788879435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 62 (v := 9465487313556434093131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 116 (v := 28354953245035014947915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 143 (v := 37799686210774305375307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 169 (v := 42522052693643950589003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 30 (v := 47244419176513595802699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 65 (v := 66133885107992176657483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 176 (v := 75578618073731467084875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 42 (v := 80300984556601112298571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 157 (v := 85023351039470757512267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 16 (v := 103912816970949338367051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 96 (v := 113357549936688628794443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 55 (v := 122802282902427919221835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 21 (v := 141691748833906500076619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 133 (v := 151136481799645790504011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 143 (v := 160581214765385080931403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 32 (v := 179470680696863661786187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 52 (v := 226694345525560113923147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 23 (v := 236139078491299404350539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 51 (v := 255028544422777985205323) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 20754347817143665739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20754347817143665739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20754347817143665739 keys moves eq walked)
end FjordLeaf6x42
namespace FjordLeaf6x43
def keys : List Nat := [21042578193295377483, 611338388552001029195, 1201634198910706680907, 2382225819628117984331, 3562817440345529287755, 4743409061062940591179, 5333704871421646242891, 5924000681780351894603, 7104592302497763198027, 8285183923215174501451, 9465775543932585804875, 10646367164649997108299, 11826958785367408411723, 13007550406084819715147, 14188142026802231018571, 15368733647519642321995, 16549325268237053625419, 17729916888954464928843, 28355241475411166659659, 29535833096128577963083, 30716424716845989266507, 31897016337563400569931, 33077607958280811873355, 34258199578998223176779, 35438791199715634480203, 36619382820433045783627, 37799974441150457087051, 38390270251509162738763, 40161157682585279693899, 42522340924020102300747, 43112636734378807952459, 44883524165454924907595, 47244707406889747514443, 49605890648324570121291, 51967073889759392728139, 54328257131194215334987, 66134173338368328369227, 68495356579803150976075, 70856539821237973582923, 73217723062672796189771, 75578906304107618796619, 76169202114466324448331, 80301272786977264010315, 80891568597335969662027, 85023639269846909224011, 89746005752716554437707, 103913105201325490078795, 108635471684195135292491, 113357838167064780506187, 113948133977423486157899, 118080204649934425719883, 122802571132804070933579, 127524937615673716147275, 141692037064282651788363, 146414403547152297002059, 151136770030021942215755, 152317361650739353519179, 153497953271456764822603, 154678544892174176126027, 160581502995761232643147, 161762094616478643946571, 162942686237196055249995, 164123277857913466553419, 179470968927239813497931, 180651560547957224801355, 181832152168674636104779, 183012743789392047408203, 226694633755936265634891, 236139366721675556062283, 255028832653154136917067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 101 (v := 21042578193295377483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 141 (v := 611338388552001029195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 131 (v := 1201634198910706680907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 39 (v := 2382225819628117984331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 13 (v := 3562817440345529287755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 150 (v := 4743409061062940591179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 114 (v := 5333704871421646242891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 175 (v := 5924000681780351894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 18 (v := 7104592302497763198027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 9 (v := 8285183923215174501451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 93 (v := 9465775543932585804875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 45 (v := 10646367164649997108299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 21 (v := 11826958785367408411723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 116 (v := 13007550406084819715147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 82 (v := 14188142026802231018571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 86 (v := 15368733647519642321995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 61 (v := 16549325268237053625419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 73 (v := 17729916888954464928843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 138 (v := 28355241475411166659659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 188 (v := 29535833096128577963083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 99 (v := 30716424716845989266507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 6 (v := 31897016337563400569931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 153 (v := 33077607958280811873355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 10 (v := 34258199578998223176779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 44 (v := 35438791199715634480203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 146 (v := 36619382820433045783627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 166 (v := 37799974441150457087051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 96 (v := 38390270251509162738763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 9 (v := 40161157682585279693899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 187 (v := 42522340924020102300747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 146 (v := 43112636734378807952459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 75 (v := 44883524165454924907595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 49 (v := 47244707406889747514443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 109 (v := 49605890648324570121291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 5 (v := 51967073889759392728139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 111 (v := 54328257131194215334987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 72 (v := 66134173338368328369227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 82 (v := 68495356579803150976075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 167 (v := 70856539821237973582923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 190 (v := 73217723062672796189771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 18 (v := 75578906304107618796619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 82 (v := 76169202114466324448331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 72 (v := 80301272786977264010315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 38 (v := 80891568597335969662027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 172 (v := 85023639269846909224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 152 (v := 89746005752716554437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 21 (v := 103913105201325490078795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 23 (v := 108635471684195135292491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 111 (v := 113357838167064780506187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 92 (v := 113948133977423486157899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 106 (v := 118080204649934425719883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 59 (v := 122802571132804070933579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 23 (v := 127524937615673716147275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 24 (v := 141692037064282651788363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 72 (v := 146414403547152297002059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 167 (v := 151136770030021942215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 35 (v := 152317361650739353519179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 132 (v := 153497953271456764822603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 74 (v := 154678544892174176126027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 174 (v := 160581502995761232643147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 186 (v := 161762094616478643946571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 66 (v := 162942686237196055249995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 21 (v := 164123277857913466553419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 54 (v := 179470968927239813497931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 77 (v := 180651560547957224801355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 20 (v := 181832152168674636104779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 91 (v := 183012743789392047408203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 86 (v := 226694633755936265634891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 38 (v := 236139366721675556062283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 56 (v := 255028832653154136917067) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21042578193295377483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21042578193295377483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21042578193295377483 keys moves eq walked)
end FjordLeaf6x43
namespace FjordLeaf6x44
def keys : List Nat := [21907269321750512715, 2383090510756573119563, 4744273752191395726411, 7105456993626218333259, 9466640235061040940107, 11827823476495863546955, 14189006717930686153803, 28356106166539621794891, 30717289407974444401739, 33078472649409267008587, 37800839132278912222283, 40162022373713734829131, 42523205615148557435979, 44884388856583380042827, 47245572098018202649675, 49606755339453025256523, 51967938580887847863371, 66135038029496783504459, 68496221270931606111307, 70857404512366428718155, 75579770995236073931851, 80302137478105719145547, 85024503960975364359243, 89746870443845009572939, 103913969892453945214027, 108636336375323590427723, 113358702858193235641419, 118081069341062880855115, 122803435823932526068811, 127525802306802171282507, 141692901755411106923595, 146415268238280752137291, 151137634721150397350987, 160582367686889687778379, 179471833618368268633163, 226695498447064720770123, 236140231412804011197515, 255029697344282592052299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 121 (v := 21907269321750512715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 58 (v := 2383090510756573119563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 167 (v := 4744273752191395726411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 36 (v := 7105456993626218333259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 110 (v := 9466640235061040940107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 37 (v := 11827823476495863546955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 90 (v := 14189006717930686153803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 153 (v := 28356106166539621794891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 110 (v := 30717289407974444401739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 159 (v := 33078472649409267008587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 183 (v := 37800839132278912222283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 22 (v := 40162022373713734829131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 6 (v := 42523205615148557435979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 84 (v := 44884388856583380042827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 64 (v := 47245572098018202649675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 122 (v := 49606755339453025256523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 11 (v := 51967938580887847863371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 81 (v := 66135038029496783504459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 89 (v := 68496221270931606111307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 173 (v := 70857404512366428718155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 38 (v := 75579770995236073931851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 88 (v := 80302137478105719145547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 185 (v := 85024503960975364359243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 158 (v := 89746870443845009572939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 32 (v := 103913969892453945214027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 29 (v := 108636336375323590427723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 117 (v := 113358702858193235641419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 109 (v := 118081069341062880855115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 64 (v := 122803435823932526068811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 25 (v := 127525802306802171282507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 26 (v := 141692901755411106923595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 74 (v := 146415268238280752137291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 185 (v := 151137634721150397350987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 189 (v := 160582367686889687778379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 67 (v := 179471833618368268633163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 104 (v := 226695498447064720770123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 51 (v := 236140231412804011197515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 67 (v := 255029697344282592052299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21907269321750512715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21907269321750512715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21907269321750512715 keys moves eq walked)
end FjordLeaf6x44
