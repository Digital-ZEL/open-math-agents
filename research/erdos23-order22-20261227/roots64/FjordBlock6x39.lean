import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch109
import Batch115
import Batch119
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch145
import Batch147
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch171
import Batch180
import Batch188
import Batch193
import Batch206
import Batch209
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch234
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
import Batch276
import Batch278
import Batch279
import Batch280
import Batch285
import Batch306
import Batch312
import Batch314
import Batch316
import Batch321
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x37
def keys : List Nat := [17872044055626548299, 1198463664773037851723, 2379055285490449155147, 3559646906207860458571, 4740238526925271761995, 5920830147642683065419, 7101421768360094368843, 8282013389077505672267, 9462605009794916975691, 10643196630512328279115, 11823788251229739582539, 13004379871947150885963, 14184971492664562189387, 15365563113381973492811, 16546154734099384796235, 17726746354816796099659, 28352070941273497830475, 29532662561990909133899, 30713254182708320437323, 31893845803425731740747, 33074437424143143044171, 34255029044860554347595, 35435620665577965651019, 37796803907012788257867, 40157987148447610864715, 42519170389882433471563, 44880353631317256078411, 47241536872752078685259, 49602720114186901292107, 51963903355621723898955, 54325086597056546505803, 66131002804230659540043, 68492186045665482146891, 70853369287100304753739, 75575735769969949967435, 80298102252839595181131, 85020468735709240394827, 89742835218578885608523, 103909934667187821249611, 108632301150057466463307, 113354667632927111677003, 118077034115796756890699, 122799400598666402104395, 127521767081536047318091, 141688866530144982959179, 151133599495884273386571, 188912531358841435096139, 226691463221798596805707, 264470395084755758515275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 104 (v := 17872044055626548299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 59 (v := 1198463664773037851723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 138 (v := 2379055285490449155147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 152 (v := 3559646906207860458571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 29 (v := 4740238526925271761995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 134 (v := 5920830147642683065419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 149 (v := 7101421768360094368843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 171 (v := 8282013389077505672267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 166 (v := 9462605009794916975691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 10 (v := 10643196630512328279115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 161 (v := 11823788251229739582539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 89 (v := 13004379871947150885963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 24 (v := 14184971492664562189387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 64 (v := 15365563113381973492811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 20 (v := 16546154734099384796235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 60 (v := 17726746354816796099659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 36 (v := 28352070941273497830475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 163 (v := 29532662561990909133899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 56 (v := 30713254182708320437323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 178 (v := 31893845803425731740747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 113 (v := 33074437424143143044171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 186 (v := 34255029044860554347595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 12 (v := 35435620665577965651019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 28 (v := 37796803907012788257867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 133 (v := 40157987148447610864715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 98 (v := 42519170389882433471563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 33 (v := 44880353631317256078411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 153 (v := 47241536872752078685259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 71 (v := 49602720114186901292107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 165 (v := 51963903355621723898955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 86 (v := 54325086597056546505803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 22 (v := 66131002804230659540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 57 (v := 68492186045665482146891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 143 (v := 70853369287100304753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 32 (v := 75575735769969949967435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 152 (v := 80298102252839595181131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 104 (v := 85020468735709240394827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 122 (v := 89742835218578885608523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 167 (v := 103909934667187821249611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 191 (v := 108632301150057466463307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 63 (v := 113354667632927111677003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 83 (v := 118077034115796756890699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 34 (v := 122799400598666402104395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 12 (v := 127521767081536047318091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 8 (v := 141688866530144982959179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 177 (v := 151133599495884273386571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 171 (v := 188912531358841435096139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 110 (v := 226691463221798596805707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 188 (v := 264470395084755758515275) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 17872044055626548299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17872044055626548299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17872044055626548299 keys moves eq walked)
end FjordLeaf6x37
namespace FjordLeaf6x38
def keys : List Nat := [18448504807929971787, 37797380367765091681355, 75576312230722253390923, 151134175956636576810059, 226692039682550900229195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 119 (v := 18448504807929971787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 37 (v := 37797380367765091681355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 46 (v := 75576312230722253390923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 190 (v := 151134175956636576810059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 123 (v := 226692039682550900229195) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18448504807929971787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18448504807929971787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18448504807929971787 keys moves eq walked)
end FjordLeaf6x38
namespace FjordLeaf6x39
def keys : List Nat := [18736735184081683531, 609032545542787335243, 1199328355901492986955, 2379919976618904290379, 3560511597336315593803, 4741103218053726897227, 5921694838771138200651, 7102286459488549504075, 8282878080205960807499, 9463469700923372110923, 10644061321640783414347, 11824652942358194717771, 13005244563075606021195, 14185836183793017324619, 15366427804510428628043, 16547019425227839931467, 17727611045945251234891, 28352935632401952965707, 29533527253119364269131, 30714118873836775572555, 31894710494554186875979, 33075302115271598179403, 34255893735989009482827, 35436485356706420786251, 36617076977423832089675, 37797668598141243393099, 38387964408499949044811, 40158851839576065999947, 42520035081010888606795, 44881218322445711213643, 47242401563880533820491, 49603584805315356427339, 51964768046750179034187, 54325951288185001641035, 66131867495359114675275, 68493050736793937282123, 70854233978228759888971, 73215417219663582495819, 75576600461098405102667, 76166896271457110754379, 80298966943968050316363, 85021333426837695530059, 89743699909707340743755, 103910799358316276384843, 108633165841185921598539, 113355532324055566812235, 118077898806925212025931, 122800265289794857239627, 127522631772664502453323, 141689731221273438094411, 146412097704143083308107, 151134464187012728521803, 152315055807730139825227, 153495647428447551128651, 154676239049164962432075, 155856830669882373735499, 157037422290599785038923, 158218013911317196342347, 159398605532034607645771, 160579197152752018949195, 161759788773469430252619, 162940380394186841556043, 164120972014904252859467, 165301563635621664162891, 166482155256339075466315, 167662746877056486769739, 168843338497773898073163, 179468663084230599803979, 180649254704948011107403, 181829846325665422410827, 183010437946382833714251, 184191029567100245017675, 185371621187817656321099, 186552212808535067624523, 187732804429252478927947, 226692327912927051940939, 231414694395796697154635, 236137060878666342368331, 240859427361535987582027, 255026526810144923223115, 259748893293014568436811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 163 (v := 18736735184081683531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 108 (v := 609032545542787335243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 70 (v := 1199328355901492986955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 146 (v := 2379919976618904290379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 161 (v := 3560511597336315593803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 36 (v := 4741103218053726897227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 140 (v := 5921694838771138200651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 157 (v := 7102286459488549504075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 176 (v := 8282878080205960807499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 174 (v := 9463469700923372110923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 18 (v := 10644061321640783414347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 167 (v := 11824652942358194717771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 95 (v := 13005244563075606021195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 30 (v := 14185836183793017324619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 69 (v := 15366427804510428628043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 26 (v := 16547019425227839931467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 62 (v := 17727611045945251234891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 43 (v := 28352935632401952965707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 169 (v := 29533527253119364269131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 62 (v := 30714118873836775572555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 183 (v := 31894710494554186875979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 118 (v := 33075302115271598179403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 191 (v := 34255893735989009482827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 17 (v := 35436485356706420786251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 140 (v := 36617076977423832089675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 67 (v := 37797668598141243393099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 70 (v := 38387964408499949044811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 140 (v := 40158851839576065999947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 105 (v := 42520035081010888606795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 40 (v := 44881218322445711213643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 161 (v := 47242401563880533820491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 77 (v := 49603584805315356427339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 169 (v := 51964768046750179034187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 90 (v := 54325951288185001641035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 28 (v := 66131867495359114675275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 61 (v := 68493050736793937282123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 147 (v := 70854233978228759888971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 175 (v := 73215417219663582495819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 89 (v := 75576600461098405102667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 71 (v := 76166896271457110754379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 158 (v := 80298966943968050316363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 112 (v := 85021333426837695530059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 127 (v := 89743699909707340743755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 174 (v := 103910799358316276384843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 3 (v := 108633165841185921598539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 68 (v := 113355532324055566812235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 87 (v := 118077898806925212025931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 39 (v := 122800265289794857239627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 15 (v := 127522631772664502453323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 12 (v := 141689731221273438094411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 64 (v := 146412097704143083308107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 42 (v := 151134464187012728521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 1 (v := 152315055807730139825227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 95 (v := 153495647428447551128651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 58 (v := 154676239049164962432075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 75 (v := 155856830669882373735499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 116 (v := 157037422290599785038923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 0 (v := 158218013911317196342347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 14 (v := 159398605532034607645771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 68 (v := 160579197152752018949195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 166 (v := 161759788773469430252619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 40 (v := 162940380394186841556043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 11 (v := 164120972014904252859467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 67 (v := 165301563635621664162891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 34 (v := 166482155256339075466315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 140 (v := 167662746877056486769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 19 (v := 168843338497773898073163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 156 (v := 179468663084230599803979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 62 (v := 180649254704948011107403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 0 (v := 181829846325665422410827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 83 (v := 183010437946382833714251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 22 (v := 184191029567100245017675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 92 (v := 185371621187817656321099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 133 (v := 186552212808535067624523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 161 (v := 187732804429252478927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 166 (v := 226692327912927051940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 27 (v := 231414694395796697154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 173 (v := 236137060878666342368331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 58 (v := 240859427361535987582027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 18 (v := 255026526810144923223115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 161 (v := 259748893293014568436811) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1096, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1544, [(11, 12)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 18736735184081683531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18736735184081683531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18736735184081683531 keys moves eq walked)
end FjordLeaf6x39
