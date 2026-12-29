import Batch000
import Batch001
import Batch012
import Batch013
import Batch018
import Batch019
import Batch025
import Batch026
import Batch029
import Batch036
import Batch040
import Batch046
import Batch047
import Batch054
import Batch057
import Batch063
import Batch068
import Batch094
import Batch100
import Batch101
import Batch105
import Batch108
import Batch110
import Batch118
import Batch121
import Batch126
import Batch132
import Batch135
import Batch136
import Batch142
import Batch144
import Batch146
import Batch155
import Batch158
import Batch160
import Batch161
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch224
import Batch226
import Batch227
import Batch229
import Batch240
import Batch246
import Batch250
import Batch253
import Batch258
import Batch261
import Batch275
import Batch278
import Batch279
import Batch281
import Batch290
import Batch293
import Batch296
import Batch300
import Batch301
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x3
def keys : List Nat := [1153697076408779851, 2362336938511231386699, 4723520179946053993547, 9445886662815699207243, 28335352594294280062027, 47224818525772860916811, 66114284457251441771595, 141672148183165765190731, 151116881148905055618123, 155839247631774700831819, 160561614114644346045515, 179451080046122926900299, 198340545977601507755083, 217230011909080088609867, 292787875634994412029003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 188 (v := 1153697076408779851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 185 (v := 2362336938511231386699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 67 (v := 4723520179946053993547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 185 (v := 9445886662815699207243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 64 (v := 28335352594294280062027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 178 (v := 47224818525772860916811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 177 (v := 66114284457251441771595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 77 (v := 141672148183165765190731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 123 (v := 151116881148905055618123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 41 (v := 155839247631774700831819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 153 (v := 160561614114644346045515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 94 (v := 179451080046122926900299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 82 (v := 198340545977601507755083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 44 (v := 217230011909080088609867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 174 (v := 292787875634994412029003) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (512, [(3, 4), (7, 9), (8, 10)]), (544, [(11, 12)]), (576, [(5, 6), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(11, 12)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(11, 12)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(11, 12)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(11, 12)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(11, 12)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1568, [(11, 12)]), (1600, [(5, 6), (11, 12)]), (1632, [(11, 12)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1696, [(11, 12)]), (1728, [(5, 6), (11, 12)]), (1760, [(11, 12)]), (1792, [(7, 8)]), (1824, [(11, 12)]), (1856, [(7, 8)]), (1888, [(11, 12)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)]), (2016, [(11, 12)]), (2240, [(5, 6), (11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2496, [(5, 6), (11, 12)]), (2560, [(3, 4), (7, 9), (8, 10)]), (2624, [(5, 6), (11, 12)]), (2752, [(5, 6), (11, 12)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3008, [(5, 6), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3520, [(9, 10)]), (3584, [(3, 4), (7, 9), (8, 10)]), (3648, [(5, 6), (11, 12)]), (3712, [(3, 4), (7, 9), (8, 10)]), (3776, [(5, 6), (11, 12)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 1153697076408779851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1153697076408779851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1153697076408779851 keys moves eq walked)
end CedarLeaf5x3
namespace CedarLeaf5x4
def keys : List Nat := [1441927452560491595, 591737737811266143307, 1182033548169971795019, 2362625168887383098443, 2952920979246088750155, 3543216789604794401867, 4723808410322205705291, 5314104220680911357003, 5904400031039617008715, 7084991651757028312139, 9446174893191850918987, 10626766513909262222411, 11807358134626673525835, 14168541376061496132683, 16529724617496318739531, 28335640824670431773771, 29516232445387843077195, 30696824066105254380619, 33058007307540076987467, 35419190548974899594315, 37780373790409722201163, 38370669600768427852875, 40141557031844544808011, 42502740273279367414859, 44863923514714190021707, 47225106756149012628555, 49586289997583835235403, 51947473239018657842251, 54308656480453480449099, 66114572687627593483339, 68475755929062416090187, 70836939170497238697035, 73198122411932061303883, 113338237516324045620299, 113928533326682751272011, 115699420757758868227147, 118060603999193690833995, 120421787240628513440843, 122782970482063336047691, 125144153723498158654539, 127505336964932981261387, 129866520206367803868235, 141672436413541916902475, 144033619654976739509323, 146394802896411562116171, 151117169379281207329867, 152297760999998618633291, 155839535862150852543563, 157020127482868263846987, 160561902345020497757259, 161742493965737909060683, 165284268827890142970955, 179451368276499078612043, 180631959897216489915467, 184173734759368723825739, 188896101242238369039435, 193618467725108014253131, 198340834207977659466827, 203063200690847304680523, 217230300139456240321611, 221952666622325885535307, 264453964968152692458571, 269176331451022337672267, 273898697933891982885963, 278621064416761628099659, 292788163865370563740747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 50 (v := 1441927452560491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 6 (v := 591737737811266143307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 144 (v := 1182033548169971795019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 44 (v := 2362625168887383098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 94 (v := 2952920979246088750155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 48 (v := 3543216789604794401867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 117 (v := 4723808410322205705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 57 (v := 5314104220680911357003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 191 (v := 5904400031039617008715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 73 (v := 7084991651757028312139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 31 (v := 9446174893191850918987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 136 (v := 10626766513909262222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 68 (v := 11807358134626673525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 94 (v := 14168541376061496132683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 13 (v := 16529724617496318739531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 96 (v := 28335640824670431773771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 10 (v := 29516232445387843077195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 145 (v := 30696824066105254380619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 123 (v := 33058007307540076987467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 94 (v := 35419190548974899594315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 117 (v := 37780373790409722201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 171 (v := 38370669600768427852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 103 (v := 40141557031844544808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 132 (v := 42502740273279367414859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 172 (v := 44863923514714190021707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 13 (v := 47225106756149012628555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 1 (v := 49586289997583835235403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 171 (v := 51947473239018657842251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 179 (v := 54308656480453480449099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 190 (v := 66114572687627593483339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 135 (v := 68475755929062416090187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 15 (v := 70836939170497238697035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 106 (v := 73198122411932061303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 61 (v := 113338237516324045620299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 63 (v := 113928533326682751272011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 169 (v := 115699420757758868227147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 157 (v := 118060603999193690833995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 99 (v := 120421787240628513440843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 175 (v := 122782970482063336047691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 53 (v := 125144153723498158654539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 111 (v := 127505336964932981261387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 80 (v := 129866520206367803868235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 84 (v := 141672436413541916902475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 126 (v := 144033619654976739509323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 168 (v := 146394802896411562116171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 177 (v := 151117169379281207329867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 46 (v := 152297760999998618633291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 91 (v := 155839535862150852543563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 20 (v := 157020127482868263846987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 191 (v := 160561902345020497757259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 110 (v := 161742493965737909060683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 143 (v := 165284268827890142970955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 126 (v := 179451368276499078612043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 37 (v := 180631959897216489915467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 172 (v := 184173734759368723825739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 120 (v := 188896101242238369039435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 3 (v := 193618467725108014253131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 109 (v := 198340834207977659466827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 165 (v := 203063200690847304680523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 57 (v := 217230300139456240321611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 84 (v := 221952666622325885535307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 82 (v := 264453964968152692458571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 90 (v := 269176331451022337672267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 73 (v := 273898697933891982885963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 23 (v := 278621064416761628099659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 181 (v := 292788163865370563740747) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 9), (8, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 9), (8, 10), (11, 12)]), (208, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (240, [(3, 4), (7, 9), (8, 10), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (432, [(3, 4), (7, 9), (8, 10), (11, 12)]), (464, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (552, [(11, 12)]), (584, [(5, 6), (11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1056, [(9, 10)]), (1064, [(11, 12)]), (1088, [(9, 10)]), (1096, [(9, 10)]), (1120, [(9, 10)]), (1128, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1576, [(11, 12)]), (1608, [(5, 6), (11, 12)]), (1640, [(11, 12)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2256, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2512, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3520, [(9, 10)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1441927452560491595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1441927452560491595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1441927452560491595 keys moves eq walked)
end CedarLeaf5x4
