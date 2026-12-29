import Batch006
import Batch007
import Batch008
import Batch016
import Batch027
import Batch033
import Batch034
import Batch038
import Batch045
import Batch050
import Batch051
import Batch056
import Batch062
import Batch065
import Batch067
import Batch070
import Batch075
import Batch076
import Batch089
import Batch097
import Batch098
import Batch100
import Batch104
import Batch106
import Batch107
import Batch115
import Batch116
import Batch129
import Batch130
import Batch138
import Batch139
import Batch145
import Batch146
import Batch149
import Batch154
import Batch157
import Batch160
import Batch167
import Batch168
import Batch173
import Batch181
import Batch184
import Batch188
import Batch189
import Batch191
import Batch193
import Batch194
import Batch198
import Batch203
import Batch207
import Batch208
import Batch214
import Batch219
import Batch222
import Batch224
import Batch227
import Batch234
import Batch235
import Batch236
import Batch256
import Batch267
import Batch268
import Batch277
import Batch285
import Batch306
import Batch307
import Batch315
import Batch318
import Batch321
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x26
def keys : List Nat := [17871762580649837643, 1198463383298061141067, 3559646624732883747915, 4740238245450295051339, 5920829866167706354763, 8282013107602528961611, 9462604728319940265035, 10643196349037351568459, 13004379590472174175307, 14184971211189585478731, 15365562831906996782155, 17726746073341819389003, 28352070659798521119819, 29532662280515932423243, 31893845521950755030091, 33074437142668166333515, 34255028763385577636939, 37796803625537811547211, 42519170108407456760907, 47241536591277101974603, 51963903074146747188299, 66131002522755682829387, 70853369005625328043083, 76756327109212384560203, 81478693592082029773899, 86201060074951674987595, 90923426557821320201291, 105090526006430255842379, 113354667351452134966347, 118077033834321780180043, 122799400317191425393739, 127521766800061070607435, 141688866248670006248523, 151133599214409296675915, 188912531077366458385483, 264470394803280781804619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 103 (v := 17871762580649837643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 58 (v := 1198463383298061141067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 151 (v := 3559646624732883747915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 28 (v := 4740238245450295051339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 133 (v := 5920829866167706354763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 170 (v := 8282013107602528961611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 165 (v := 9462604728319940265035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 9 (v := 10643196349037351568459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 88 (v := 13004379590472174175307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 23 (v := 14184971211189585478731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 63 (v := 15365562831906996782155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 59 (v := 17726746073341819389003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 35 (v := 28352070659798521119819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 162 (v := 29532662280515932423243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 177 (v := 31893845521950755030091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 112 (v := 33074437142668166333515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 185 (v := 34255028763385577636939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 27 (v := 37796803625537811547211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 97 (v := 42519170108407456760907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 152 (v := 47241536591277101974603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 164 (v := 51963903074146747188299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 21 (v := 66131002522755682829387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 142 (v := 70853369005625328043083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 71 (v := 76756327109212384560203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 57 (v := 81478693592082029773899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 38 (v := 86201060074951674987595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 107 (v := 90923426557821320201291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 107 (v := 105090526006430255842379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 62 (v := 113354667351452134966347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 82 (v := 118077033834321780180043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 33 (v := 122799400317191425393739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 11 (v := 127521766800061070607435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 7 (v := 141688866248670006248523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 176 (v := 151133599214409296675915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 170 (v := 188912531077366458385483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 187 (v := 264470394803280781804619) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(2, 3), (4, 5), (9, 10)]), (96, [(2, 3), (4, 5), (9, 10)]), (160, [(2, 3), (4, 5), (9, 10)]), (224, [(2, 3), (4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(2, 3), (4, 5), (9, 10)]), (480, [(2, 3), (4, 5), (9, 10)]), (544, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (736, [(2, 3), (4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (3072, [(2, 3), (4, 5), (9, 10)])]
theorem walked : RowMask.check 17871762580649837643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17871762580649837643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17871762580649837643 keys moves eq walked)
end FjordLeaf2x26
namespace FjordLeaf2x27
def keys : List Nat := [18448223332953261131, 37797380086290114970699, 75576311949247276680267, 151134175675161600099403, 226692039401075923518539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 117 (v := 18448223332953261131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 35 (v := 37797380086290114970699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 44 (v := 75576311949247276680267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 188 (v := 151134175675161600099403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 121 (v := 226692039401075923518539) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18448223332953261131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18448223332953261131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18448223332953261131 keys moves eq walked)
end FjordLeaf2x27
namespace FjordLeaf2x28
def keys : List Nat := [20754066342166955083, 4743120549211812168779, 9465487032081457382475, 28354952963560038237259, 37799685929299328664651, 42522052412168973878347, 47244418895038619092043, 66133884826517199946827, 75578617792256490374219, 80300984275126135587915, 85023350757995780801611, 103912816689474361656395, 113357549655213652083787, 122802282620952942511179, 141691748552431523365963, 151136481518170813793355, 160581214483910104220747, 179470680415388685075531, 226694345244085137212491, 236139078209824427639883, 255028544141303008494667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 65 (v := 20754066342166955083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 117 (v := 4743120549211812168779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 60 (v := 9465487032081457382475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 114 (v := 28354952963560038237259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 141 (v := 37799685929299328664651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 168 (v := 42522052412168973878347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 28 (v := 47244418895038619092043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 64 (v := 66133884826517199946827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 174 (v := 75578617792256490374219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 41 (v := 80300984275126135587915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 155 (v := 85023350757995780801611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 14 (v := 103912816689474361656395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 94 (v := 113357549655213652083787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 53 (v := 122802282620952942511179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 20 (v := 141691748552431523365963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 131 (v := 151136481518170813793355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 141 (v := 160581214483910104220747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 30 (v := 179470680415388685075531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 50 (v := 226694345244085137212491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 21 (v := 236139078209824427639883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 49 (v := 255028544141303008494667) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 20754066342166955083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20754066342166955083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20754066342166955083 keys moves eq walked)
end FjordLeaf2x28
namespace FjordLeaf2x29
def keys : List Nat := [23059909351380649035, 9467792875090671076427, 18912525840829961503819, 37801991772308542358603, 47246724738047832785995, 56691457703787123213387, 75580923635265704068171, 85025656601004994495563, 94470389566744284922955, 113359855498222865777739, 151138787361180027487307, 170028253292658608342091, 226696651087094350906443, 245586117018572931761227]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 155 (v := 23059909351380649035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 141 (v := 9467792875090671076427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 134 (v := 18912525840829961503819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 20 (v := 37801991772308542358603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 91 (v := 47246724738047832785995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 144 (v := 56691457703787123213387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 71 (v := 75580923635265704068171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 13 (v := 85025656601004994495563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 25 (v := 94470389566744284922955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 130 (v := 113359855498222865777739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 24 (v := 151138787361180027487307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 184 (v := 170028253292658608342091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 135 (v := 226696651087094350906443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 127 (v := 245586117018572931761227) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 23059909351380649035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23059909351380649035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23059909351380649035 keys moves eq walked)
end FjordLeaf2x29
namespace FjordLeaf2x30
def keys : List Nat := [25365752360594342987, 4747732235230239556683, 9470098718099884770379, 14192465200969529984075, 18914831683839175197771, 23637198166708820411467, 28359564649578465625163, 37804297615317756052555, 42526664098187401266251, 47249030581057046479947, 51971397063926691693643, 56693763546796336907339, 61416130029665982121035, 66138496512535627334731, 75583229478274917762123, 80305595961144562975819, 85027962444014208189515, 89750328926883853403211, 94472695409753498616907, 99195061892623143830603, 103917428375492789044299, 113362161341232079471691, 118084527824101724685387, 122806894306971369899083, 132251627272710660326475, 141696360238449950753867, 151141093204189241181259, 170030559135667822036043, 226698956930103564600395, 245588422861582145455179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 33 (v := 25365752360594342987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 34 (v := 4747732235230239556683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 188 (v := 9470098718099884770379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 116 (v := 14192465200969529984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 11 (v := 18914831683839175197771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 52 (v := 23637198166708820411467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 14 (v := 28359564649578465625163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 69 (v := 37804297615317756052555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 49 (v := 42526664098187401266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 119 (v := 47249030581057046479947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 26 (v := 51971397063926691693643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 171 (v := 56693763546796336907339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 26 (v := 61416130029665982121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 106 (v := 66138496512535627334731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 126 (v := 75583229478274917762123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 135 (v := 80305595961144562975819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 40 (v := 85027962444014208189515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 173 (v := 89750328926883853403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 63 (v := 94472695409753498616907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 171 (v := 99195061892623143830603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 56 (v := 103917428375492789044299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 155 (v := 113362161341232079471691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 125 (v := 118084527824101724685387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 75 (v := 122806894306971369899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 182 (v := 132251627272710660326475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 34 (v := 141696360238449950753867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 88 (v := 151141093204189241181259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 55 (v := 170030559135667822036043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 182 (v := 226698956930103564600395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 156 (v := 245588422861582145455179) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 25365752360594342987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25365752360594342987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25365752360594342987 keys moves eq walked)
end FjordLeaf2x30
