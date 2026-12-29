import Batch007
import Batch023
import Batch033
import Batch043
import Batch051
import Batch060
import Batch065
import Batch075
import Batch097
import Batch103
import Batch106
import Batch115
import Batch116
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch146
import Batch149
import Batch157
import Batch159
import Batch160
import Batch168
import Batch181
import Batch188
import Batch189
import Batch193
import Batch198
import Batch207
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch235
import Batch236
import Batch256
import Batch267
import Batch277
import Batch307
import Batch315
import Batch318
import Batch321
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
import Group19
import Group20
import Group21
import Group22
import Group23
import Group26
import Group28
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x37
def keys : List Nat := [21907480427983045707, 2383090721862805652555, 4744273963297628259403, 7105457204732450866251, 9466640446167273473099, 11827823687602096079947, 14189006929036918686795, 28356106377645854327883, 30717289619080676934731, 33078472860515499541579, 37800839343385144755275, 40162022584819967362123, 42523205826254789968971, 44884389067689612575819, 47245572309124435182667, 49606755550559257789515, 51967938791994080396363, 66135038240603016037451, 68496221482037838644299, 70857404723472661251147, 75579771206342306464843, 80302137689211951678539, 85024504172081596892235, 89746870654951242105931, 103913970103560177747019, 108636336586429822960715, 113358703069299468174411, 118081069552169113388107, 122803436035038758601803, 127525802517908403815499, 141692901966517339456587, 146415268449386984670283, 151137634932256629883979, 160582367897995920311371, 179471833829474501166155, 226695498658170953303115, 236140231623910243730507, 255029697555388824585291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 122 (v := 21907480427983045707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 59 (v := 2383090721862805652555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 168 (v := 4744273963297628259403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 37 (v := 7105457204732450866251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 111 (v := 9466640446167273473099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 38 (v := 11827823687602096079947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 91 (v := 14189006929036918686795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 154 (v := 28356106377645854327883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 111 (v := 30717289619080676934731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 160 (v := 33078472860515499541579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 184 (v := 37800839343385144755275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 23 (v := 40162022584819967362123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 7 (v := 42523205826254789968971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 85 (v := 44884389067689612575819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 65 (v := 47245572309124435182667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 123 (v := 49606755550559257789515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 12 (v := 51967938791994080396363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 82 (v := 66135038240603016037451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 90 (v := 68496221482037838644299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 174 (v := 70857404723472661251147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 39 (v := 75579771206342306464843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 89 (v := 80302137689211951678539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 186 (v := 85024504172081596892235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 159 (v := 89746870654951242105931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 33 (v := 103913970103560177747019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 30 (v := 108636336586429822960715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 118 (v := 113358703069299468174411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 110 (v := 118081069552169113388107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 65 (v := 122803436035038758601803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 26 (v := 127525802517908403815499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 27 (v := 141692901966517339456587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 75 (v := 146415268449386984670283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 186 (v := 151137634932256629883979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 190 (v := 160582367897995920311371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 68 (v := 179471833829474501166155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 105 (v := 226695498658170953303115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 52 (v := 236140231623910243730507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 68 (v := 255029697555388824585291) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21907480427983045707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21907480427983045707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21907480427983045707 keys moves eq walked)
end FjordLeaf3x37
namespace FjordLeaf3x38
def keys : List Nat := [22195710804134757451, 612491521162840409163, 1202787331521546060875, 2383378952238957364299, 3563970572956368667723, 4744562193673779971147, 5334858004032485622859, 5925153814391191274571, 7105745435108602577995, 8286337055826013881419, 9466928676543425184843, 10647520297260836488267, 11828111917978247791691, 13008703538695659095115, 14189295159413070398539, 15369886780130481701963, 16550478400847893005387, 17731070021565304308811, 28356394608022006039627, 29536986228739417343051, 30717577849456828646475, 31898169470174239949899, 33078761090891651253323, 34259352711609062556747, 35439944332326473860171, 36620535953043885163595, 37801127573761296467019, 38391423384120002118731, 40162310815196119073867, 42523494056630941680715, 43113789866989647332427, 44884677298065764287563, 47245860539500586894411, 49607043780935409501259, 51968227022370232108107, 54329410263805054714955, 66135326470979167749195, 68496509712413990356043, 70857692953848812962891, 73218876195283635569739, 75580059436718458176587, 80302425919588103390283, 85024792402457748603979, 89747158885327393817675, 103914258333936329458763, 108636624816805974672459, 113358991299675619886155, 118081357782545265099851, 122803724265414910313547, 127526090748284555527243, 141693190196893491168331, 146415556679763136382027, 151137923162632781595723, 152318514783350192899147, 160582656128372072023115, 161763247749089483326539, 179472122059850652877899, 180652713680568064181323, 226695786888547105014859, 236140519854286395442251, 255029985785764976297035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 48 (v := 22195710804134757451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 95 (v := 612491521162840409163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 53 (v := 1202787331521546060875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 35 (v := 2383378952238957364299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 22 (v := 3563970572956368667723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 82 (v := 4744562193673779971147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 6 (v := 5334858004032485622859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 46 (v := 5925153814391191274571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 7 (v := 7105745435108602577995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 61 (v := 8286337055826013881419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 7 (v := 9466928676543425184843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 53 (v := 10647520297260836488267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 94 (v := 11828111917978247791691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 33 (v := 13008703538695659095115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 61 (v := 14189295159413070398539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 83 (v := 15369886780130481701963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 9 (v := 16550478400847893005387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 32 (v := 17731070021565304308811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 19 (v := 28356394608022006039627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 47 (v := 29536986228739417343051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 74 (v := 30717577849456828646475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 0 (v := 31898169470174239949899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 14 (v := 33078761090891651253323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 29 (v := 34259352711609062556747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 43 (v := 35439944332326473860171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 56 (v := 36620535953043885163595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 2 (v := 37801127573761296467019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 31 (v := 38391423384120002118731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 79 (v := 40162310815196119073867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 45 (v := 42523494056630941680715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 63 (v := 43113789866989647332427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 2 (v := 44884677298065764287563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 38 (v := 47245860539500586894411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 78 (v := 49607043780935409501259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 5 (v := 51968227022370232108107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 18 (v := 54329410263805054714955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 93 (v := 66135326470979167749195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 9 (v := 68496509712413990356043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 20 (v := 70857692953848812962891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 32 (v := 73218876195283635569739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 77 (v := 75580059436718458176587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 18 (v := 80302425919588103390283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 92 (v := 85024792402457748603979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 38 (v := 89747158885327393817675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 24 (v := 103914258333936329458763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 41 (v := 108636624816805974672459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 73 (v := 113358991299675619886155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 26 (v := 118081357782545265099851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 50 (v := 122803724265414910313547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 65 (v := 127526090748284555527243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 81 (v := 141693190196893491168331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 88 (v := 146415556679763136382027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 37 (v := 151137923162632781595723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 90 (v := 152318514783350192899147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 1 (v := 160582656128372072023115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 22 (v := 161763247749089483326539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 13 (v := 179472122059850652877899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 24 (v := 180652713680568064181323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 32 (v := 226695786888547105014859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 18 (v := 236140519854286395442251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 42 (v := 255029985785764976297035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(1, 3), (2, 5), (3, 6), (5, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (616, [(1, 3), (2, 5), (3, 6), (5, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 22195710804134757451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22195710804134757451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22195710804134757451 keys moves eq walked)
end FjordLeaf3x38
namespace FjordLeaf3x39
def keys : List Nat := [23060401932589892683, 9467793367671880320075, 18912526333411170747467, 37801992264889751602251, 47246725230629042029643, 56691458196368332457035, 75580924127846913311819, 85025657093586203739211, 94470390059325494166603, 113359855990804075021387, 151138787853761236730955, 170028253785239817585739, 226696651579675560150091, 245586117511154141004875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 158 (v := 23060401932589892683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 144 (v := 9467793367671880320075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 137 (v := 18912526333411170747467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 23 (v := 37801992264889751602251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 94 (v := 47246725230629042029643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 146 (v := 56691458196368332457035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 74 (v := 75580924127846913311819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 16 (v := 85025657093586203739211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 28 (v := 94470390059325494166603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 133 (v := 113359855990804075021387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 27 (v := 151138787853761236730955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 187 (v := 170028253785239817585739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 138 (v := 226696651579675560150091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 130 (v := 245586117511154141004875) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 23060401932589892683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23060401932589892683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23060401932589892683 keys moves eq walked)
end FjordLeaf3x39
