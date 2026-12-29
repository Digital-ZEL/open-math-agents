import Batch006
import Batch007
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch051
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch074
import Batch075
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch093
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch108
import Batch109
import Batch115
import Batch119
import Batch123
import Batch129
import Batch134
import Batch138
import Batch139
import Batch143
import Batch167
import Batch171
import Batch173
import Batch180
import Batch181
import Batch184
import Batch188
import Batch191
import Batch214
import Batch219
import Batch222
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch256
import Batch258
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch267
import Batch270
import Batch271
import Batch276
import Batch277
import Batch278
import Batch279
import Batch306
import Batch307
import Batch308
import Batch312
import Batch314
import Batch315
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x27
def keys : List Nat := [17880576127329043531, 1198472196844740346955, 3559655438279562953803, 76756335922759063766091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 107 (v := 17880576127329043531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 62 (v := 1198472196844740346955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 154 (v := 3559655438279562953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 73 (v := 76756335922759063766091) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (64, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (80, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (96, [(4, 5), (9, 10)]), (112, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (128, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (144, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (160, [(4, 5), (9, 10)]), (176, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (224, [(4, 5), (9, 10)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (512, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (544, [(4, 5), (9, 10)]), (576, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (608, [(4, 5), (9, 10)]), (640, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (672, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1104, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1152, [(4, 5), (9, 10)]), (1168, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1536, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1600, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1664, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : RowMask.check 17880576127329043531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17880576127329043531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17880576127329043531 keys moves eq walked)
end EmberLeaf1x27
namespace EmberLeaf1x28
def keys : List Nat := [18457036879632467019, 37797388899836794176587, 75576320762793955886155, 151134184488708279305291, 226692048214622602724427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 133 (v := 18457036879632467019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 45 (v := 37797388899836794176587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 60 (v := 75576320762793955886155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 12 (v := 151134184488708279305291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 137 (v := 226692048214622602724427) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18457036879632467019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18457036879632467019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18457036879632467019 keys moves eq walked)
end EmberLeaf1x28
namespace EmberLeaf1x29
def keys : List Nat := [18745267255784178763, 609041077614489830475, 1199336887973195482187, 2379928508690606785611, 3560520129408018089035, 4741111750125429392459, 5921703370842840695883, 7102294991560251999307, 8282886612277663302731, 9463478232995074606155, 10644069853712485909579, 11824661474429897213003, 13005253095147308516427, 14185844715864719819851, 15366436336582131123275, 16547027957299542426699, 17727619578016953730123, 18908211198734365033547, 20088802819451776336971, 21269394440169187640395, 22449986060886598943819, 23630577681604010247243, 24811169302321421550667, 25991760923038832854091, 27172352543756244157515, 28352944164473655460939, 29533535785191066764363, 30714127405908478067787, 31894719026625889371211, 33075310647343300674635, 34255902268060711978059, 35436493888778123281483, 37797677130212945888331, 38387972940571651540043, 40158860371647768495179, 42520043613082591102027, 44881226854517413708875, 47242410095952236315723, 49603593337387058922571, 75576608993170107597899, 76166904803528813249611, 76757200613887518901323, 80298975476039752811595, 81479567096757164115019, 85021341958909398025291, 86201933579626809328715, 113355540856127269307467, 118077907338996914521163, 122800273821866559734859, 151134472719084431017035, 152315064339801842320459, 153495655960519253623883, 154676247581236664927307, 155856839201954076230731, 157037430822671487534155, 158218022443388898837579, 159398614064106310141003, 160579205684823721444427, 161759797305541132747851, 162940388926258544051275, 164120980546975955354699, 165301572167693366658123, 166482163788410777961547, 167662755409128189264971, 168843347029845600568395, 170023938650563011871819, 171204530271280423175243, 172385121891997834478667, 173565713512715245782091, 179468671616302302299211, 180649263237019713602635, 181829854857737124906059, 183010446478454536209483, 226692336444998754436171, 227872928065716165739595, 231414702927868399649867, 232595294548585810953291, 236137069410738044863563, 237317661031455456166987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 167 (v := 18745267255784178763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 112 (v := 609041077614489830475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 74 (v := 1199336887973195482187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 149 (v := 2379928508690606785611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 164 (v := 3560520129408018089035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 40 (v := 4741111750125429392459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 143 (v := 5921703370842840695883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 160 (v := 7102294991560251999307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 179 (v := 8282886612277663302731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 177 (v := 9463478232995074606155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 21 (v := 10644069853712485909579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 169 (v := 11824661474429897213003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 98 (v := 13005253095147308516427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 34 (v := 14185844715864719819851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 72 (v := 15366436336582131123275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 29 (v := 16547027957299542426699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 65 (v := 17727619578016953730123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 189 (v := 18908211198734365033547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 68 (v := 20088802819451776336971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 167 (v := 21269394440169187640395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 191 (v := 22449986060886598943819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 144 (v := 23630577681604010247243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 47 (v := 24811169302321421550667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 179 (v := 25991760923038832854091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 138 (v := 27172352543756244157515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 46 (v := 28352944164473655460939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 172 (v := 29533535785191066764363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 64 (v := 30714127405908478067787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 185 (v := 31894719026625889371211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 122 (v := 33075310647343300674635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 2 (v := 34255902268060711978059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 20 (v := 35436493888778123281483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 70 (v := 37797677130212945888331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 72 (v := 38387972940571651540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 143 (v := 40158860371647768495179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 108 (v := 42520043613082591102027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 43 (v := 44881226854517413708875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 163 (v := 47242410095952236315723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 79 (v := 49603593337387058922571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 93 (v := 75576608993170107597899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 73 (v := 76166904803528813249611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 79 (v := 76757200613887518901323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 161 (v := 80298975476039752811595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 61 (v := 81479567096757164115019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 115 (v := 85021341958909398025291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 43 (v := 86201933579626809328715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 71 (v := 113355540856127269307467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 89 (v := 118077907338996914521163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 41 (v := 122800273821866559734859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 46 (v := 151134472719084431017035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 5 (v := 152315064339801842320459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 98 (v := 153495655960519253623883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 60 (v := 154676247581236664927307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 79 (v := 155856839201954076230731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 119 (v := 157037430822671487534155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 3 (v := 158218022443388898837579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 16 (v := 159398614064106310141003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 71 (v := 160579205684823721444427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 169 (v := 161759797305541132747851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 42 (v := 162940388926258544051275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 13 (v := 164120980546975955354699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 71 (v := 165301572167693366658123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 37 (v := 166482163788410777961547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 143 (v := 167662755409128189264971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 21 (v := 168843347029845600568395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 55 (v := 170023938650563011871819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 22 (v := 171204530271280423175243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 31 (v := 172385121891997834478667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 155 (v := 173565713512715245782091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 159 (v := 179468671616302302299211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 65 (v := 180649263237019713602635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 2 (v := 181829854857737124906059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 85 (v := 183010446478454536209483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 170 (v := 226692336444998754436171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 191 (v := 227872928065716165739595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 30 (v := 231414702927868399649867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 190 (v := 232595294548585810953291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 176 (v := 236137069410738044863563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 106 (v := 237317661031455456166987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (496, [(0, 8), (2, 12), (4, 9), (5, 10)]), (552, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2512, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 18745267255784178763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18745267255784178763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18745267255784178763 keys moves eq walked)
end EmberLeaf1x29
namespace EmberLeaf1x30
def keys : List Nat := [20762879888846160971, 4743129362758491374667, 9465495845628136588363, 18910228811367427015755, 28354961777106717443147, 37799694742846007870539, 47244427708585298297931, 75578626605803169580107, 80300993088672814793803, 85023359571542460007499, 113357558468760331289675, 122802291434499621717067, 151136490331717492999243, 160581223297456783426635, 170025956263196073854027, 179470689228935364281419, 226694354057631816418379, 236139087023371106845771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 80 (v := 20762879888846160971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 131 (v := 4743129362758491374667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 72 (v := 9465495845628136588363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 76 (v := 18910228811367427015755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 122 (v := 28354961777106717443147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 151 (v := 37799694742846007870539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 35 (v := 47244427708585298297931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 189 (v := 75578626605803169580107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 53 (v := 80300993088672814793803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 164 (v := 85023359571542460007499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 102 (v := 113357558468760331289675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 57 (v := 122802291434499621717067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 146 (v := 151136490331717492999243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 153 (v := 160581223297456783426635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 131 (v := 170025956263196073854027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 38 (v := 179470689228935364281419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 65 (v := 226694354057631816418379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 30 (v := 236139087023371106845771) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (1216, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 20762879888846160971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20762879888846160971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20762879888846160971 keys moves eq walked)
end EmberLeaf1x30
