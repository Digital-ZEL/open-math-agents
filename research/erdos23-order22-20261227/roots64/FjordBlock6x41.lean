import Batch007
import Batch012
import Batch016
import Batch022
import Batch023
import Batch025
import Batch027
import Batch033
import Batch036
import Batch038
import Batch043
import Batch045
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
import Batch123
import Batch125
import Batch129
import Batch131
import Batch134
import Batch138
import Batch139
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
import Batch181
import Batch183
import Batch188
import Batch193
import Batch206
import Batch207
import Batch210
import Batch214
import Batch216
import Batch219
import Batch220
import Batch222
import Batch224
import Batch227
import Batch228
import Batch235
import Batch241
import Batch248
import Batch250
import Batch256
import Batch258
import Batch262
import Batch263
import Batch276
import Batch277
import Batch278
import Batch280
import Batch307
import Batch312
import Batch315
import Batch316
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x40
def keys : List Nat := [19601426312536818763, 2380784667747359425611, 4741967909182182032459, 9464334392051827246155, 14186700874921472459851, 28353800323530408100939, 33076166806400053314635, 37798533289269698528331, 40159716530704521135179, 42520899772139343742027, 47243266255008988955723, 51965632737878634169419, 66132732186487569810507, 70855098669357215024203, 75577465152226860237899, 80299831635096505451595, 85022198117966150665291, 89744564600835795878987, 103911664049444731520075, 108634030532314376733771, 113356397015184021947467, 118078763498053667161163, 122801129980923312374859, 127523496463792957588555, 141690595912401893229643, 146412962395271538443339, 151135328878141183657035, 155857695361010828870731, 160580061843880474084427, 165302428326750119298123, 179469527775359054939211, 184191894258228700152907, 226693192604055507076171, 231415559086925152289867, 236137925569794797503563, 240860292052664442717259, 255027391501273378358347, 259749757984143023572043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 14 (v := 19601426312536818763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 187 (v := 2380784667747359425611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 71 (v := 4741967909182182032459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 16 (v := 9464334392051827246155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 53 (v := 14186700874921472459851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 75 (v := 28353800323530408100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 134 (v := 33076166806400053314635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 101 (v := 37798533289269698528331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 166 (v := 40159716530704521135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 132 (v := 42520899772139343742027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 187 (v := 47243266255008988955723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 178 (v := 51965632737878634169419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 42 (v := 66132732186487569810507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 153 (v := 70855098669357215024203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 127 (v := 75577465152226860237899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 190 (v := 80299831635096505451595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 132 (v := 85022198117966150665291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 137 (v := 89744564600835795878987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 187 (v := 103911664049444731520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 10 (v := 108634030532314376733771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 79 (v := 113356397015184021947467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 94 (v := 118078763498053667161163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 45 (v := 122801129980923312374859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 17 (v := 127523496463792957588555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 14 (v := 141690595912401893229643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 66 (v := 146412962395271538443339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 84 (v := 151135328878141183657035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 110 (v := 155857695361010828870731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 101 (v := 160580061843880474084427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 88 (v := 165302428326750119298123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 187 (v := 179469527775359054939211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 36 (v := 184191894258228700152907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 9 (v := 226693192604055507076171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 55 (v := 231415559086925152289867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 0 (v := 236137925569794797503563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 66 (v := 240860292052664442717259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 31 (v := 255027391501273378358347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 167 (v := 259749757984143023572043) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(11, 12)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 19601426312536818763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19601426312536818763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19601426312536818763 keys moves eq walked)
end FjordLeaf6x40
namespace FjordLeaf6x41
def keys : List Nat := [19889656688688530507, 610185467047394182219, 1200481277406099833931, 2381072898123511137355, 2971368708482216789067, 3561664518840922440779, 4742256139558333744203, 5332551949917039395915, 5922847760275745047627, 7103439380993156351051, 8284031001710567654475, 9464622622427978957899, 10645214243145390261323, 11825805863862801564747, 13006397484580212868171, 14186989105297624171595, 15367580726015035475019, 16548172346732446778443, 17728763967449858081867, 28354088553906559812683, 29534680174623971116107, 30715271795341382419531, 31895863416058793722955, 33076455036776205026379, 34257046657493616329803, 35437638278211027633227, 36618229898928438936651, 37798821519645850240075, 38389117330004555891787, 40160004761080672846923, 40750300571439378498635, 42521188002515495453771, 43111483812874201105483, 44882371243950318060619, 47243554485385140667467, 49604737726819963274315, 51965920968254785881163, 54327104209689608488011, 66133020416863721522251, 68494203658298544129099, 70855386899733366735947, 73216570141168189342795, 75577753382603011949643, 76168049192961717601355, 80300119865472657163339, 80890415675831362815051, 85022486348342302377035, 89744852831211947590731, 103911952279820883231819, 108634318762690528445515, 113356685245560173659211, 113946981055918879310923, 118079051728429818872907, 118669347538788524524619, 122801418211299464086603, 127523784694169109300299, 141690884142778044941387, 146413250625647690155083, 151135617108517335368779, 152316208729234746672203, 155857983591386980582475, 157038575212104391885899, 160580350074256625796171, 161760941694974037099595, 165302716557126271009867, 166483308177843682313291, 179469816005735206650955, 180650407626452617954379, 184192182488604851864651, 185372774109322263168075, 226693480834431658787915, 231415847317301304001611, 236138213800170949215307, 240860580283040594429003, 255027679731649530070091, 259750046214519175283787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 37 (v := 19889656688688530507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 130 (v := 610185467047394182219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 109 (v := 1200481277406099833931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 18 (v := 2381072898123511137355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 148 (v := 2971368708482216789067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 183 (v := 3561664518840922440779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 93 (v := 4742256139558333744203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 106 (v := 5332551949917039395915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 156 (v := 5922847760275745047627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 0 (v := 7103439380993156351051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 191 (v := 8284031001710567654475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 36 (v := 9464622622427978957899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 34 (v := 10645214243145390261323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 3 (v := 11825805863862801564747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 109 (v := 13006397484580212868171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 66 (v := 14186989105297624171595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 78 (v := 15367580726015035475019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 47 (v := 16548172346732446778443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 69 (v := 17728763967449858081867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 92 (v := 28354088553906559812683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 180 (v := 29534680174623971116107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 85 (v := 30715271795341382419531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 0 (v := 31895863416058793722955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 141 (v := 33076455036776205026379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 4 (v := 34257046657493616329803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 34 (v := 35437638278211027633227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 143 (v := 36618229898928438936651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 120 (v := 37798821519645850240075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 88 (v := 38389117330004555891787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 184 (v := 40160004761080672846923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 73 (v := 40750300571439378498635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 150 (v := 42521188002515495453771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 141 (v := 43111483812874201105483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 61 (v := 44882371243950318060619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 10 (v := 47243554485385140667467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 97 (v := 49604737726819963274315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 185 (v := 51965920968254785881163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 102 (v := 54327104209689608488011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 51 (v := 66133020416863721522251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 73 (v := 68494203658298544129099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 158 (v := 70855386899733366735947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 184 (v := 73216570141168189342795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 149 (v := 75577753382603011949643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 80 (v := 76168049192961717601355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 18 (v := 80300119865472657163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 36 (v := 80890415675831362815051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 141 (v := 85022486348342302377035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 143 (v := 89744852831211947590731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 2 (v := 103911952279820883231819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 14 (v := 108634318762690528445515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 89 (v := 113356685245560173659211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 90 (v := 113946981055918879310923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 103 (v := 118079051728429818872907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 73 (v := 118669347538788524524619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 49 (v := 122801418211299464086603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 20 (v := 127523784694169109300299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 17 (v := 141690884142778044941387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 69 (v := 146413250625647690155083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 107 (v := 151135617108517335368779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 22 (v := 152316208729234746672203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 132 (v := 155857983591386980582475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 130 (v := 157038575212104391885899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 120 (v := 160580350074256625796171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 179 (v := 161760941694974037099595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 100 (v := 165302716557126271009867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 42 (v := 166483308177843682313291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 11 (v := 179469816005735206650955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 72 (v := 180650407626452617954379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 43 (v := 184192182488604851864651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 94 (v := 185372774109322263168075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 31 (v := 226693480834431658787915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 75 (v := 231415847317301304001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 8 (v := 236138213800170949215307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 72 (v := 240860580283040594429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 38 (v := 255027679731649530070091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 171 (v := 259750046214519175283787) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 19889656688688530507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19889656688688530507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19889656688688530507 keys moves eq walked)
end FjordLeaf6x41
