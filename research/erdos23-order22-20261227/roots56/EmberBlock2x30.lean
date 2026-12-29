import Batch005
import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch050
import Batch054
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch069
import Batch070
import Batch074
import Batch078
import Batch083
import Batch088
import Batch092
import Batch096
import Batch097
import Batch103
import Batch114
import Batch119
import Batch120
import Batch128
import Batch129
import Batch132
import Batch138
import Batch166
import Batch175
import Batch180
import Batch185
import Batch197
import Batch201
import Batch203
import Batch205
import Batch233
import Batch234
import Batch240
import Batch243
import Batch245
import Batch248
import Batch250
import Batch251
import Batch253
import Batch256
import Batch284
import Batch285
import Batch287
import Batch291
import Batch292
import Batch294
import Batch295
import Batch305
import Batch306
import Batch309
import Batch311
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x26
def keys : List Nat := [11552597540067542091, 4733919080409712755787, 9456285563279357969483, 18901018529018648396875, 28345751494757938824267, 37790484460497229251659, 42512850943366874465355, 47235217426236519679051, 75569416323454390961227, 80291782806324036174923, 94458882254932971816011, 151127280049368714380363, 160572013015108004807755, 188906211912325876089931, 198350944878065166517323, 226685143775283037799499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 65 (v := 11552597540067542091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 91 (v := 4733919080409712755787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 13 (v := 9456285563279357969483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 73 (v := 18901018529018648396875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 123 (v := 28345751494757938824267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 15 (v := 37790484460497229251659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 179 (v := 42512850943366874465355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 19 (v := 47235217426236519679051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 46 (v := 75569416323454390961227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 49 (v := 80291782806324036174923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 53 (v := 94458882254932971816011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 159 (v := 151127280049368714380363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 5 (v := 160572013015108004807755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 178 (v := 188906211912325876089931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 187 (v := 198350944878065166517323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 137 (v := 226685143775283037799499) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 11552597540067542091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11552597540067542091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11552597540067542091 keys moves eq walked)
end EmberLeaf2x26
namespace EmberLeaf2x27
def keys : List Nat := [12705519044674389067, 2373888760479496995915, 4735072001914319602763, 7096255243349142209611, 9457438484783964816459, 11818621726218787423307, 18902171450523255243851, 21263354691958077850699, 28346904416262545671243, 30708087657697368278091, 37791637382001836098635, 42514003864871481312331, 47236370347741126526027, 75570569244958997808203, 77931752486393820415051, 80292935727828643021899, 82654118969263465628747, 94460035176437578662987, 151128432970873321227339, 160573165936612611654731, 188907364833830482936907, 198352097799569773364299, 226686296696787644646475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 118 (v := 12705519044674389067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 32 (v := 2373888760479496995915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 129 (v := 4735072001914319602763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 95 (v := 7096255243349142209611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 60 (v := 9457438484783964816459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 98 (v := 11818621726218787423307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 107 (v := 18902171450523255243851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 119 (v := 21263354691958077850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 153 (v := 28346904416262545671243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 8 (v := 30708087657697368278091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 62 (v := 37791637382001836098635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 20 (v := 42514003864871481312331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 53 (v := 47236370347741126526027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 92 (v := 75570569244958997808203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 128 (v := 77931752486393820415051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 82 (v := 80292935727828643021899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 119 (v := 82654118969263465628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 79 (v := 94460035176437578662987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 18 (v := 151128432970873321227339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 52 (v := 160573165936612611654731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 33 (v := 188907364833830482936907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 29 (v := 198352097799569773364299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 183 (v := 226686296696787644646475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1312, [(0, 8), (1, 9), (2, 12), (3, 4), (4, 9), (5, 11), (6, 10), (7, 11), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 12705519044674389067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12705519044674389067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12705519044674389067 keys moves eq walked)
end EmberLeaf2x27
namespace EmberLeaf2x28
def keys : List Nat := [13858440549281236043, 9458591406288571663435, 18903324372027862090827, 28348057337767152518219, 37792790303506442945611, 47237523269245733373003, 75571722166463604655179, 94461188097942185509963, 151129585892377928074315, 188908517755335089783883, 226687449618292251493451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 168 (v := 13858440549281236043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 92 (v := 9458591406288571663435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 130 (v := 18903324372027862090827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 173 (v := 28348057337767152518219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 105 (v := 37792790303506442945611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 80 (v := 47237523269245733373003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 129 (v := 75571722166463604655179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 97 (v := 94461188097942185509963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 63 (v := 151129585892377928074315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 71 (v := 188908517755335089783883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 27 (v := 226687449618292251493451) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13858440549281236043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13858440549281236043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13858440549281236043 keys moves eq walked)
end EmberLeaf2x28
namespace EmberLeaf2x29
def keys : List Nat := [14146670925432947787, 604442481284138599499, 1194738291642844251211, 2375329912360255554635, 3555921533077666858059, 4736513153795078161483, 5917104774512489464907, 7097696395229900768331, 8278288015947312071755, 9458879636664723375179, 10049175447023429026891, 10639471257382134678603, 11820062878099545982027, 13000654498816957285451, 14181246119534368588875, 15361837740251779892299, 16542429360969191195723, 17723020981686602499147, 18903612602404013802571, 19493908412762719454283, 21264795843838836409419, 23625979085273659016267, 25987162326708481623115, 28348345568143304229963, 30709528809578126836811, 37793078533882594657355, 38383374344241300309067, 38973670154600005960779, 42515445016752239871051, 43696036637469651174475, 47237811499621885084747, 75572010396839756366923, 77933193638274578973771, 80294376879709401580619, 82655560121144224187467, 94461476328318337221707, 96822659569753159828555, 99183842811187982435403, 101545026052622805042251, 151129874122754079786059, 152310465743471491089483, 153491057364188902392907, 154671648984906313696331, 155852240605623724999755, 157032832226341136303179, 158213423847058547606603, 159394015467775958910027, 188908805985711241495627, 190089397606428652799051, 193631172468580886709323, 194811764089298298012747, 226687737848668403205195, 229048921090103225812043, 231410104331538048418891, 233771287572972871025739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 184 (v := 14146670925432947787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 102 (v := 604442481284138599499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 13 (v := 1194738291642844251211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 54 (v := 2375329912360255554635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 134 (v := 3555921533077666858059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 147 (v := 4736513153795078161483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 113 (v := 5917104774512489464907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 114 (v := 7097696395229900768331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 166 (v := 8278288015947312071755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 100 (v := 9458879636664723375179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 69 (v := 10049175447023429026891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 166 (v := 10639471257382134678603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 112 (v := 11820062878099545982027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 75 (v := 13000654498816957285451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 175 (v := 14181246119534368588875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 48 (v := 15361837740251779892299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 2 (v := 16542429360969191195723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 57 (v := 17723020981686602499147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 141 (v := 18903612602404013802571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 123 (v := 19493908412762719454283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 131 (v := 21264795843838836409419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 119 (v := 23625979085273659016267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 169 (v := 25987162326708481623115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 177 (v := 28348345568143304229963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 16 (v := 30709528809578126836811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 121 (v := 37793078533882594657355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 64 (v := 38383374344241300309067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 100 (v := 38973670154600005960779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 35 (v := 42515445016752239871051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 54 (v := 43696036637469651174475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 88 (v := 47237811499621885084747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 141 (v := 75572010396839756366923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 137 (v := 77933193638274578973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 96 (v := 80294376879709401580619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 126 (v := 82655560121144224187467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 105 (v := 94461476328318337221707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 109 (v := 96822659569753159828555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 94 (v := 99183842811187982435403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 70 (v := 101545026052622805042251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 79 (v := 151129874122754079786059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 185 (v := 152310465743471491089483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 62 (v := 153491057364188902392907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 53 (v := 154671648984906313696331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 18 (v := 155852240605623724999755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 110 (v := 157032832226341136303179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 175 (v := 158213423847058547606603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 10 (v := 159394015467775958910027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 86 (v := 188908805985711241495627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 149 (v := 190089397606428652799051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 65 (v := 193631172468580886709323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 42 (v := 194811764089298298012747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 37 (v := 226687737848668403205195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 141 (v := 229048921090103225812043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 177 (v := 231410104331538048418891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 76 (v := 233771287572972871025739) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (296, [(11, 12)]), (392, [(0, 7), (1, 11), (2, 12), (3, 11), (4, 12), (5, 10), (6, 8), (7, 11), (8, 11), (9, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (536, [(11, 12)]), (648, [(0, 7), (1, 10), (2, 12), (3, 12), (4, 10), (5, 11), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (704, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (720, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)])]
theorem walked : RowMask.check 14146670925432947787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14146670925432947787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14146670925432947787 keys moves eq walked)
end EmberLeaf2x29
namespace EmberLeaf2x30
def keys : List Nat := [15011362053888083019, 2376194603488710689867, 4737377844923533296715, 9459744327793178510411, 11820927569228001117259, 14182110810662823724107, 18904477293532468937803, 21265660534967291544651, 23626843776402114151499, 28349210259271759365195, 37793943225011049792587, 42516309707880695006283, 47238676190750340219979, 75572875087968211502155, 77934058329403034109003, 80295241570837856715851, 94462341019446792356939, 99184707502316437570635, 151130738813882534921291, 155853105296752180134987, 188909670676839696630859, 193632037159709341844555, 226688602539796858340427, 231410969022666503554123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 33 (v := 15011362053888083019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 95 (v := 2376194603488710689867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 184 (v := 4737377844923533296715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 127 (v := 9459744327793178510411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 138 (v := 11820927569228001117259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 191 (v := 14182110810662823724107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 160 (v := 18904477293532468937803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 147 (v := 21265660534967291544651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 132 (v := 23626843776402114151499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 6 (v := 28349210259271759365195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 158 (v := 37793943225011049792587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 65 (v := 42516309707880695006283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 115 (v := 47238676190750340219979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 175 (v := 75572875087968211502155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 153 (v := 77934058329403034109003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 126 (v := 80295241570837856715851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 119 (v := 94462341019446792356939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 103 (v := 99184707502316437570635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 118 (v := 151130738813882534921291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 54 (v := 155853105296752180134987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 120 (v := 188909670676839696630859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 92 (v := 193632037159709341844555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 67 (v := 226688602539796858340427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 11 (v := 231410969022666503554123) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(0, 8), (1, 11), (2, 12), (3, 11), (5, 9), (6, 7), (7, 9), (9, 12), (10, 11), (11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (704, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (1120, [(11, 12)]), (1312, [(0, 8), (1, 9), (2, 12), (3, 4), (4, 9), (5, 11), (6, 10), (7, 11), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 15011362053888083019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15011362053888083019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15011362053888083019 keys moves eq walked)
end EmberLeaf2x30
