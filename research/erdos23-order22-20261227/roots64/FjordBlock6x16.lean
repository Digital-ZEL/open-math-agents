import Batch002
import Batch012
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch028
import Batch030
import Batch037
import Batch040
import Batch044
import Batch045
import Batch047
import Batch048
import Batch055
import Batch057
import Batch061
import Batch063
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch105
import Batch108
import Batch109
import Batch111
import Batch119
import Batch121
import Batch125
import Batch127
import Batch133
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch171
import Batch178
import Batch187
import Batch193
import Batch206
import Batch209
import Batch211
import Batch216
import Batch218
import Batch221
import Batch223
import Batch226
import Batch228
import Batch230
import Batch242
import Batch244
import Batch254
import Batch259
import Batch276
import Batch278
import Batch282
import Batch288
import Batch289
import Batch294
import Batch296
import Batch300
import Batch301
import Batch303
import Batch308
import Batch314
import Batch320
import Batch322
import Batch325
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x15
def keys : List Nat := [2884064495737537611, 1183475685213148841035, 2364067305930560144459, 4725250547365382751307, 5905842168082794054731, 7086433788800205358155, 9447617030235027965003, 10628208650952439268427, 11808800271669850571851, 14169983513104673178699, 16531166754539495785547, 28337082961713608819787, 29517674582431020123211, 30698266203148431426635, 33059449444583254033483, 35420632686018076640331, 37781815927452899247179, 40142999168887721854027, 42504182410322544460875, 44865365651757367067723, 47226548893192189674571, 49587732134627012281419, 51948915376061834888267, 54310098617496657495115, 66116014824670770529355, 68477198066105593136203, 70838381307540415743051, 73199564548975238349899, 75560747790410060956747, 80283114273279706170443, 85005480756149351384139, 89727847239018996597835, 103894946687627932238923, 108617313170497577452619, 113339679653367222666315, 118062046136236867880011, 122784412619106513093707, 127506779101976158307403, 141673878550585093948491, 146396245033454739162187, 151118611516324384375883, 153479794757759206982731, 160563344482063674803275, 162924527723498497410123, 179452810413542255658059, 181813993654977078264907, 188897543379281546085451, 191258726620716368692299, 198342276345020836512843, 200703459586455659119691, 217231742276499417367627, 219592925517934239974475, 226676475242238707795019, 236121208207977998222411, 255010674139456579077195, 264455407105195869504587, 273900140070935159931979, 292789606002413740786763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 22 (v := 2884064495737537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 57 (v := 1183475685213148841035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 134 (v := 2364067305930560144459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 74 (v := 4725250547365382751307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 89 (v := 5905842168082794054731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 158 (v := 7086433788800205358155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 175 (v := 9447617030235027965003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 3 (v := 10628208650952439268427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 147 (v := 11808800271669850571851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 168 (v := 14169983513104673178699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 67 (v := 16531166754539495785547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 24 (v := 28337082961713608819787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 55 (v := 29517674582431020123211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 14 (v := 30698266203148431426635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 179 (v := 33059449444583254033483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 132 (v := 35420632686018076640331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 61 (v := 37781815927452899247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 164 (v := 40142999168887721854027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 25 (v := 42504182410322544460875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 32 (v := 44865365651757367067723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 111 (v := 47226548893192189674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 52 (v := 49587732134627012281419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 23 (v := 51948915376061834888267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 16 (v := 54310098617496657495115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 50 (v := 66116014824670770529355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 163 (v := 68477198066105593136203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 53 (v := 70838381307540415743051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 127 (v := 73199564548975238349899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 113 (v := 75560747790410060956747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 91 (v := 80283114273279706170443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 47 (v := 85005480756149351384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 19 (v := 89727847239018996597835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 8 (v := 103894946687627932238923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 113 (v := 108617313170497577452619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 152 (v := 113339679653367222666315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 15 (v := 118062046136236867880011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 26 (v := 122784412619106513093707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 132 (v := 127506779101976158307403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 115 (v := 141673878550585093948491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 1 (v := 146396245033454739162187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 145 (v := 151118611516324384375883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 53 (v := 153479794757759206982731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 138 (v := 160563344482063674803275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 123 (v := 162924527723498497410123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 50 (v := 179452810413542255658059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 166 (v := 181813993654977078264907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 57 (v := 188897543379281546085451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 34 (v := 191258726620716368692299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 10 (v := 198342276345020836512843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 25 (v := 200703459586455659119691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 106 (v := 217231742276499417367627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 26 (v := 219592925517934239974475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 25 (v := 226676475242238707795019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 50 (v := 236121208207977998222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 165 (v := 255010674139456579077195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 165 (v := 264455407105195869504587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 115 (v := 273900140070935159931979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 20 (v := 292789606002413740786763) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2884064495737537611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2884064495737537611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2884064495737537611 keys moves eq walked)
end FjordLeaf6x15
namespace FjordLeaf6x16
def keys : List Nat := [3028179683813393483, 593323990042519045195, 1183619800401224696907, 1773915610759930348619, 2364211421118636000331, 2954507231477341652043, 3544803041836047303755, 4135098852194752955467, 7086577903988281214027, 7676873714346986865739, 8267169524705692517451, 9447761145423103820875, 10628352766140515124299, 11808944386857926427723, 12989536007575337731147, 16531310869727571641419, 17711902490444982944843, 28337227076901684675659, 29517818697619095979083, 30698410318336507282507, 31879001939053918585931, 35420776801206152496203, 36601368421923563799627, 37781960042640975103051, 38372255852999680754763, 40143143284075797709899, 40733439094434503361611, 44865509766945442923595, 45455805577304148575307, 47226693008380265530443, 49587876249815088137291, 54310242732684733350987, 66116158939858846385227, 68477342181293668992075, 73199708664163314205771, 75560891905598136812619, 76151187715956842464331, 85005624871337427240011, 103895090802816008094795, 113339823768555298522187, 113930119578914004173899, 122784556734294588949579, 141674022665773169804363, 153479938872947282838603, 154070234683305988490315, 162924671838686573265995, 181814137770165154120779, 191258870735904444548171, 191849166546263150199883, 200703603701643734975563, 219593069633122315830347, 226676619357426783650891, 227266915167785489302603, 236121352323166074078283, 255010818254644654933067, 264455551220383945360459, 265045847030742651012171, 273900284186123235787851, 292789750117601816642635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 56 (v := 3028179683813393483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 41 (v := 593323990042519045195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 90 (v := 1183619800401224696907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 37 (v := 1773915610759930348619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 168 (v := 2364211421118636000331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 110 (v := 2954507231477341652043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 135 (v := 3544803041836047303755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 135 (v := 4135098852194752955467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 190 (v := 7086577903988281214027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 116 (v := 7676873714346986865739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 47 (v := 8267169524705692517451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 12 (v := 9447761145423103820875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 19 (v := 10628352766140515124299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 177 (v := 11808944386857926427723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 175 (v := 12989536007575337731147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 74 (v := 16531310869727571641419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 25 (v := 17711902490444982944843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 46 (v := 28337227076901684675659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 62 (v := 29517818697619095979083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 31 (v := 30698410318336507282507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 126 (v := 31879001939053918585931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 136 (v := 35420776801206152496203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 127 (v := 36601368421923563799627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 90 (v := 37781960042640975103051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 10 (v := 38372255852999680754763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 184 (v := 40143143284075797709899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 53 (v := 40733439094434503361611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 47 (v := 44865509766945442923595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 21 (v := 45455805577304148575307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 132 (v := 47226693008380265530443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 67 (v := 49587876249815088137291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 20 (v := 54310242732684733350987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 57 (v := 66116158939858846385227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 169 (v := 68477342181293668992075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 131 (v := 73199708664163314205771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 145 (v := 75560891905598136812619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 51 (v := 76151187715956842464331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 57 (v := 85005624871337427240011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 13 (v := 103895090802816008094795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 171 (v := 113339823768555298522187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 74 (v := 113930119578914004173899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 33 (v := 122784556734294588949579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 118 (v := 141674022665773169804363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 87 (v := 153479938872947282838603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 140 (v := 154070234683305988490315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 153 (v := 162924671838686573265995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 182 (v := 181814137770165154120779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 54 (v := 191258870735904444548171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 50 (v := 191849166546263150199883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 40 (v := 200703603701643734975563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 31 (v := 219593069633122315830347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 57 (v := 226676619357426783650891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 96 (v := 227266915167785489302603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 60 (v := 236121352323166074078283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 170 (v := 255010818254644654933067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 184 (v := 264455551220383945360459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 3 (v := 265045847030742651012171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 122 (v := 273900284186123235787851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 23 (v := 292789750117601816642635) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2), (5, 6), (10, 11)]), (12, [(11, 12)]), (20, [(1, 2), (5, 6), (10, 11)]), (28, [(11, 12)]), (36, [(1, 2), (5, 6), (10, 11)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (64, [(1, 2), (5, 6), (10, 11)]), (68, [(1, 2), (5, 6), (10, 11)]), (72, [(1, 2), (5, 6), (10, 11)]), (76, [(11, 12)]), (80, [(1, 2), (5, 6), (10, 11)]), (84, [(1, 2), (5, 6), (10, 11)]), (88, [(1, 2), (5, 6), (10, 11)]), (92, [(11, 12)]), (100, [(1, 2), (5, 6), (10, 11)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (192, [(1, 2), (5, 6), (10, 11)]), (208, [(1, 2), (5, 6), (10, 11)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(1, 2), (5, 6), (10, 11)]), (464, [(1, 2), (5, 6), (10, 11)]), (576, [(1, 2), (5, 6), (10, 11)]), (584, [(1, 2), (5, 6), (10, 11)]), (704, [(1, 2), (5, 6), (10, 11)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(1, 2), (5, 6), (10, 11)]), (1028, [(1, 2), (5, 6), (10, 11)]), (1036, [(11, 12)]), (1088, [(1, 2), (5, 6), (10, 11)]), (1092, [(1, 2), (5, 6), (10, 11)]), (1096, [(1, 2), (5, 6), (10, 11)]), (1100, [(11, 12)]), (1216, [(1, 2), (5, 6), (10, 11)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1472, [(1, 2), (5, 6), (10, 11)]), (1600, [(1, 2), (5, 6), (10, 11)]), (1608, [(1, 2), (5, 6), (10, 11)]), (1728, [(1, 2), (5, 6), (10, 11)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(1, 2), (5, 6), (10, 11)]), (2048, [(1, 2), (5, 6), (10, 11)]), (2056, [(1, 2), (5, 6), (10, 11)]), (2176, [(1, 2), (5, 6), (10, 11)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2432, [(1, 2), (5, 6), (10, 11)]), (2560, [(1, 2), (5, 6), (10, 11)]), (2568, [(1, 2), (5, 6), (10, 11)]), (2688, [(1, 2), (5, 6), (10, 11)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2944, [(1, 2), (5, 6), (10, 11)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3028179683813393483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3028179683813393483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3028179683813393483 keys moves eq walked)
end FjordLeaf6x16
