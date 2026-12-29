import Batch005
import Batch015
import Batch016
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch050
import Batch059
import Batch064
import Batch068
import Batch069
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch093
import Batch096
import Batch102
import Batch103
import Batch106
import Batch108
import Batch114
import Batch120
import Batch123
import Batch125
import Batch128
import Batch129
import Batch132
import Batch133
import Batch134
import Batch135
import Batch138
import Batch143
import Batch145
import Batch147
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch156
import Batch159
import Batch160
import Batch161
import Batch166
import Batch180
import Batch188
import Batch193
import Batch197
import Batch203
import Batch206
import Batch209
import Batch233
import Batch234
import Batch243
import Batch256
import Batch260
import Batch284
import Batch285
import Batch288
import Batch294
import Batch295
import Batch296
import Batch305
import Batch306
import Batch314
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x23
def keys : List Nat := [11549200185552831563, 4733915683055198045259, 9456282165924843258955, 18901015131664133686347, 23623381614533778900043, 28345748097403424113739, 37790481063142714541131, 42512847546012359754827, 47235214028882004968523, 56679946994621295395915, 66124679960360585823307, 75569412926099876250699, 80291779408969521464395, 85014145891839166678091, 94458878857578457105483, 103903611823317747532875, 151127276652014199669835, 160572009617753490097227, 188906208514971361379403, 198350941480710651806795, 226685140377928523088971, 236129873343667813516363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 63 (v := 11549200185552831563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 89 (v := 4733915683055198045259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 11 (v := 9456282165924843258955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 71 (v := 18901015131664133686347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 98 (v := 23623381614533778900043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 121 (v := 28345748097403424113739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 13 (v := 37790481063142714541131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 178 (v := 42512847546012359754827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 17 (v := 47235214028882004968523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 46 (v := 56679946994621295395915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 165 (v := 66124679960360585823307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 44 (v := 75569412926099876250699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 47 (v := 80291779408969521464395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 27 (v := 85014145891839166678091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 51 (v := 94458878857578457105483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 120 (v := 103903611823317747532875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 157 (v := 151127276652014199669835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 3 (v := 160572009617753490097227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 176 (v := 188906208514971361379403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 185 (v := 198350941480710651806795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 135 (v := 226685140377928523088971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 149 (v := 236129873343667813516363) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 11549200185552831563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11549200185552831563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11549200185552831563 keys moves eq walked)
end FjordLeaf5x23
namespace FjordLeaf5x24
def keys : List Nat := [12125660937856255051, 1192717281655267558475, 2373308902372678861899, 4734492143807501468747, 5915083764524912772171, 7095675385242324075595, 9456858626677146682443, 11818041868111969289291, 14179225109546791896139, 16540408350981614502987, 18901591592416437109835, 20082183213133848413259, 21262774833851259716683, 23623958075286082323531, 24804549696003493626955, 25985141316720904930379, 28346324558155727537227, 30707507799590550144075, 33068691041025372750923, 35429874282460195357771, 37791057523895017964619, 38971649144612429268043, 40152240765329840571467, 42513424006764663178315, 43694015627482074481739, 44874607248199485785163, 47235790489634308392011, 49596973731069130998859, 51958156972503953605707, 54319340213938776212555, 56680523455373598819403, 57861115076091010122827, 59041706696808421426251, 61402889938243244033099, 63764073179678066639947, 66125256421112889246795, 68486439662547711853643, 70847622903982534460491, 73208806145417357067339, 75569989386852179674187, 80292355869721824887883, 85014722352591470101579, 89737088835461115315275, 94459455318330760528971, 99181821801200405742667, 103904188284070050956363, 108626554766939696170059, 151127853112766503093323, 153489036354201325700171, 160572586078505793520715, 162933769319940616127563, 188906784975723664802891, 191267968217158487409739, 198351517941462955230283, 200712701182897777837131, 226685716838680826512459, 236130449804420116939851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 88 (v := 12125660937856255051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 180 (v := 1192717281655267558475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 2 (v := 2373308902372678861899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 107 (v := 4734492143807501468747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 96 (v := 5915083764524912772171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 71 (v := 7095675385242324075595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 34 (v := 9456858626677146682443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 72 (v := 11818041868111969289291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 167 (v := 14179225109546791896139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 186 (v := 16540408350981614502987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 88 (v := 18901591592416437109835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 41 (v := 20082183213133848413259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 103 (v := 21262774833851259716683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 105 (v := 23623958075286082323531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 34 (v := 24804549696003493626955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 159 (v := 25985141316720904930379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 135 (v := 28346324558155727537227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 189 (v := 30707507799590550144075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 79 (v := 33068691041025372750923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 184 (v := 35429874282460195357771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 36 (v := 37791057523895017964619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 92 (v := 38971649144612429268043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 42 (v := 40152240765329840571467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 2 (v := 42513424006764663178315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 47 (v := 43694015627482074481739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 177 (v := 44874607248199485785163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 35 (v := 47235790489634308392011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 13 (v := 49596973731069130998859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 128 (v := 51958156972503953605707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 65 (v := 54319340213938776212555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 52 (v := 56680523455373598819403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 63 (v := 57861115076091010122827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 65 (v := 59041706696808421426251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 164 (v := 61402889938243244033099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 83 (v := 63764073179678066639947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 169 (v := 66125256421112889246795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 36 (v := 68486439662547711853643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 117 (v := 70847622903982534460491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 164 (v := 73208806145417357067339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 68 (v := 75569989386852179674187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 64 (v := 80292355869721824887883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 35 (v := 85014722352591470101579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 96 (v := 89737088835461115315275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 66 (v := 94459455318330760528971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 85 (v := 99181821801200405742667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 124 (v := 103904188284070050956363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 170 (v := 108626554766939696170059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 182 (v := 151127853112766503093323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 48 (v := 153489036354201325700171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 26 (v := 160572586078505793520715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 31 (v := 162933769319940616127563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 7 (v := 188906784975723664802891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 142 (v := 191267968217158487409739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 11 (v := 198351517941462955230283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 76 (v := 200712701182897777837131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 159 (v := 226685716838680826512459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 157 (v := 236130449804420116939851) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 12125660937856255051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12125660937856255051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12125660937856255051 keys moves eq walked)
end FjordLeaf5x24
namespace FjordLeaf5x25
def keys : List Nat := [12702121690159678539, 2373885363124982285387, 4735068604559804892235, 7096251845994627499083, 9457435087429450105931, 11818618328864272712779, 14179801570299095319627, 18902168053168740533323, 21263351294603563140171, 23624534536038385747019, 25985717777473208353867, 28346901018908030960715, 30708084260342853567563, 33069267501777676174411, 37791633984647321388107, 40152817226082143994955, 42514000467516966601803, 44875183708951789208651, 47236366950386611815499, 49597550191821434422347, 51958733433256257029195, 56681099916125902242891, 59042283157560724849739, 61403466398995547456587, 66125832881865192670283, 68487016123300015277131, 70848199364734837883979, 75570565847604483097675, 80292932330474128311371, 85015298813343773525067, 89737665296213418738763, 94460031779083063952459, 99182398261952709166155, 103904764744822354379851, 108627131227691999593547, 151128429573518806516811, 160573162539258096944203, 188907361436475968226379, 198352094402215258653771, 226686293299433129935947, 236131026265172420363339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 116 (v := 12702121690159678539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 30 (v := 2373885363124982285387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 127 (v := 4735068604559804892235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 93 (v := 7096251845994627499083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 58 (v := 9457435087429450105931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 96 (v := 11818618328864272712779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 172 (v := 14179801570299095319627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 105 (v := 18902168053168740533323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 117 (v := 21263351294603563140171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 111 (v := 23624534536038385747019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 163 (v := 25985717777473208353867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 151 (v := 28346901018908030960715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 6 (v := 30708084260342853567563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 81 (v := 33069267501777676174411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 60 (v := 37791633984647321388107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 58 (v := 40152817226082143994955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 19 (v := 42514000467516966601803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 189 (v := 44875183708951789208651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 51 (v := 47236366950386611815499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 23 (v := 49597550191821434422347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 130 (v := 51958733433256257029195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 60 (v := 56681099916125902242891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 69 (v := 59042283157560724849739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 168 (v := 61403466398995547456587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 174 (v := 66125832881865192670283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 37 (v := 68487016123300015277131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 119 (v := 70848199364734837883979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 90 (v := 75570565847604483097675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 80 (v := 80292932330474128311371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 42 (v := 85015298813343773525067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 98 (v := 89737665296213418738763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 77 (v := 94460031779083063952459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 89 (v := 99182398261952709166155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 128 (v := 103904764744822354379851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 172 (v := 108627131227691999593547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 16 (v := 151128429573518806516811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 50 (v := 160573162539258096944203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 31 (v := 188907361436475968226379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 27 (v := 198352094402215258653771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 181 (v := 226686293299433129935947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 164 (v := 236131026265172420363339) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (480, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 12702121690159678539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12702121690159678539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12702121690159678539 keys moves eq walked)
end FjordLeaf5x25
namespace FjordLeaf5x26
def keys : List Nat := [13278582442463102027, 1193870203159874405451, 2374461823877285708875, 3555053444594697012299, 4735645065312108315723, 5916236686029519619147, 7096828306746930922571, 8277419927464342225995, 9458011548181753529419, 11819194789616576136267, 14180378031051398743115, 16541561272486221349963, 18902744513921043956811, 20083336134638455260235, 21263927755355866563659, 22444519376073277867083, 23625110996790689170507, 24805702617508100473931, 25986294238225511777355, 27166885858942923080779, 28347477479660334384203, 30708660721095156991051, 33069843962529979597899, 35431027203964802204747, 37792210445399624811595, 38972802066117036115019, 40153393686834447418443, 41333985307551858721867, 42514576928269270025291, 43695168548986681328715, 44875760169704092632139, 46056351790421503935563, 47236943411138915238987, 49598126652573737845835, 51959309894008560452683, 54320493135443383059531, 56681676376878205666379, 57862267997595616969803, 59042859618313028273227, 60223451239030439576651, 61404042859747850880075, 62584634480465262183499, 63765226101182673486923, 66126409342617496093771, 68487592584052318700619, 70848775825487141307467, 75571142308356786521163, 80293508791226431734859, 85015875274096076948555, 89738241756965722162251, 94460608239835367375947, 99182974722705012589643, 103905341205574657803339, 108627707688444303017035, 151129006034271109940299, 160573739000010400367691, 188907937897228271649867, 198352670862967562077259, 226686869760185433359435, 236131602725924723786827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 135 (v := 13278582442463102027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 3 (v := 1193870203159874405451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 45 (v := 2374461823877285708875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 127 (v := 3555053444594697012299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 137 (v := 4735645065312108315723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 104 (v := 5916236686029519619147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 105 (v := 7096828306746930922571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 160 (v := 8277419927464342225995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 72 (v := 9458011548181753529419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 106 (v := 11819194789616576136267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 174 (v := 14180378031051398743115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 1 (v := 16541561272486221349963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 115 (v := 18902744513921043956811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 48 (v := 20083336134638455260235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 126 (v := 21263927755355866563659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 182 (v := 22444519376073277867083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 113 (v := 23625110996790689170507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 38 (v := 24805702617508100473931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 165 (v := 25986294238225511777355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 135 (v := 27166885858942923080779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 160 (v := 28347477479660334384203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 14 (v := 30708660721095156991051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 82 (v := 33069843962529979597899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 186 (v := 35431027203964802204747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 74 (v := 37792210445399624811595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 98 (v := 38972802066117036115019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 68 (v := 40153393686834447418443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 151 (v := 41333985307551858721867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 25 (v := 42514576928269270025291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 52 (v := 43695168548986681328715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 4 (v := 44875760169704092632139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 72 (v := 46056351790421503935563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 60 (v := 47236943411138915238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 28 (v := 49598126652573737845835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 132 (v := 51959309894008560452683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 68 (v := 54320493135443383059531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 63 (v := 56681676376878205666379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 66 (v := 57862267997595616969803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 71 (v := 59042859618313028273227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 187 (v := 60223451239030439576651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 169 (v := 61404042859747850880075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 169 (v := 62584634480465262183499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 85 (v := 63765226101182673486923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 176 (v := 66126409342617496093771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 39 (v := 68487592584052318700619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 120 (v := 70848775825487141307467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 104 (v := 75571142308356786521163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 88 (v := 80293508791226431734859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 46 (v := 85015875274096076948555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 99 (v := 89738241756965722162251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 86 (v := 94460608239835367375947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 90 (v := 99182974722705012589643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 131 (v := 103905341205574657803339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 173 (v := 108627707688444303017035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 30 (v := 151129006034271109940299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 63 (v := 160573739000010400367691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 40 (v := 188907937897228271649867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 34 (v := 198352670862967562077259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 3 (v := 226686869760185433359435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 168 (v := 236131602725924723786827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13278582442463102027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13278582442463102027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13278582442463102027 keys moves eq walked)
end FjordLeaf5x26
