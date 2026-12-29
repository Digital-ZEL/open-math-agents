import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch049
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch072
import Batch073
import Batch079
import Batch082
import Batch083
import Batch085
import Batch087
import Batch091
import Batch092
import Batch093
import Batch095
import Batch096
import Batch100
import Batch102
import Batch104
import Batch106
import Batch108
import Batch112
import Batch113
import Batch122
import Batch127
import Batch128
import Batch133
import Batch137
import Batch142
import Batch145
import Batch147
import Batch148
import Batch149
import Batch152
import Batch153
import Batch155
import Batch156
import Batch159
import Batch160
import Batch161
import Batch164
import Batch165
import Batch172
import Batch187
import Batch190
import Batch191
import Batch196
import Batch200
import Batch206
import Batch208
import Batch232
import Batch247
import Batch266
import Batch267
import Batch273
import Batch283
import Batch284
import Batch290
import Batch298
import Batch299
import Batch304
import Batch317
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x11
def keys : List Nat := [5786282611856933963, 2366969524046679540811, 4728152765481502147659, 9450519248351147361355, 11811702489785969968203, 14172885731220792575051, 18895252214090437788747, 21256435455525260395595, 23617618696960083002443, 28339985179829728216139, 37784718145569018643531, 40145901387003841250379, 42507084628438663857227, 47229451111308309070923, 56674184077047599498315, 66118917042786889925707, 75563650008526180353099, 85008382974265470780491, 94453115940004761207883, 103897848905744051635275, 151121513734440503772235, 155843880217310148985931, 170010979665919084627019, 174733346148788729840715, 188900445597397665481803, 193622812080267310695499, 207789911528876246336587, 226679377460354827191371, 245568843391833408046155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 103 (v := 5786282611856933963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 152 (v := 2366969524046679540811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 79 (v := 4728152765481502147659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 0 (v := 9450519248351147361355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 122 (v := 11811702489785969968203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 62 (v := 14172885731220792575051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 182 (v := 18895252214090437788747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 124 (v := 21256435455525260395595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 160 (v := 23617618696960083002443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 174 (v := 28339985179829728216139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 98 (v := 37784718145569018643531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 93 (v := 40145901387003841250379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 191 (v := 42507084628438663857227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 54 (v := 47229451111308309070923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 142 (v := 56674184077047599498315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 111 (v := 66118917042786889925707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 153 (v := 75563650008526180353099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 141 (v := 85008382974265470780491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 92 (v := 94453115940004761207883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 71 (v := 103897848905744051635275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 24 (v := 151121513734440503772235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 59 (v := 155843880217310148985931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 108 (v := 170010979665919084627019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 6 (v := 174733346148788729840715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 84 (v := 188900445597397665481803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 133 (v := 193622812080267310695499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 47 (v := 207789911528876246336587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 61 (v := 226679377460354827191371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 179 (v := 245568843391833408046155) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (800, [(7, 8), (11, 12)]), (832, [(5, 6), (7, 8), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (2880, [(5, 6), (7, 8), (11, 12)])]
theorem walked : RowMask.check 5786282611856933963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5786282611856933963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5786282611856933963 keys moves eq walked)
end DeltaLeaf7x11
namespace DeltaLeaf7x12
def keys : List Nat := [6362743364160357451, 1186954364081571660875, 2367545984798982964299, 3548137605516394267723, 4728729226233805571147, 5909320846951216874571, 7089912467668628177995, 9451095709103450784843, 10631687329820862088267, 11812278950538273391691, 12992870571255684695115, 14173462191973095998539, 15354053812690507301963, 16534645433407918605387, 18895828674842741212235, 20076420295560152515659, 21257011916277563819083, 22437603536994975122507, 23618195157712386425931, 24798786778429797729355, 25979378399147209032779, 28340561640582031639627, 29521153261299442943051, 30701744882016854246475, 33062928123451676853323, 35424111364886499460171, 37785294606321322067019, 40146477847756144673867, 42507661089190967280715, 44868844330625789887563, 47230027572060612494411, 49591210813495435101259, 51952394054930257708107, 54313577296365080314955, 56674760537799902921803, 59035943779234725528651, 61397127020669548135499, 63758310262104370742347, 66119493503539193349195, 68480676744974015956043, 70841859986408838562891, 73203043227843661169739, 75564226469278483776587, 76744818089995895080011, 85008959435017774203979, 86189551055735185507403, 94453692400757064631371, 95634284021474475934795, 103898425366496355058763, 105079016987213766362187, 151122090195192807195723, 155844456678062452409419, 170011556126671388050507, 174733922609541033264203, 188901022058149968905291, 193623388541019614118987, 207790487989628549760075, 212512854472498194973771, 226679953921107130614859, 245569419852585711469643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 140 (v := 6362743364160357451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 34 (v := 1186954364081571660875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 182 (v := 2367545984798982964299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 47 (v := 3548137605516394267723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 114 (v := 4728729226233805571147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 27 (v := 5909320846951216874571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 151 (v := 7089912467668628177995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 26 (v := 9451095709103450784843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 103 (v := 10631687329820862088267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 143 (v := 11812278950538273391691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 44 (v := 12992870571255684695115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 79 (v := 14173462191973095998539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 19 (v := 15354053812690507301963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 126 (v := 16534645433407918605387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 27 (v := 18895828674842741212235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 150 (v := 20076420295560152515659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 150 (v := 21257011916277563819083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 145 (v := 22437603536994975122507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 190 (v := 23618195157712386425931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 0 (v := 24798786778429797729355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 112 (v := 25979378399147209032779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 6 (v := 28340561640582031639627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 106 (v := 29521153261299442943051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 124 (v := 30701744882016854246475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 44 (v := 33062928123451676853323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 167 (v := 35424111364886499460171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 132 (v := 37785294606321322067019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 117 (v := 40146477847756144673867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 29 (v := 42507661089190967280715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 117 (v := 44868844330625789887563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 78 (v := 47230027572060612494411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 140 (v := 49591210813495435101259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 79 (v := 51952394054930257708107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 47 (v := 54313577296365080314955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 154 (v := 56674760537799902921803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 24 (v := 59035943779234725528651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 124 (v := 61397127020669548135499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 70 (v := 63758310262104370742347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 120 (v := 66119493503539193349195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 12 (v := 68480676744974015956043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 94 (v := 70841859986408838562891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 155 (v := 73203043227843661169739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 183 (v := 75564226469278483776587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 123 (v := 76744818089995895080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 152 (v := 85008959435017774203979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 185 (v := 86189551055735185507403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 116 (v := 94453692400757064631371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 38 (v := 95634284021474475934795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 79 (v := 103898425366496355058763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 88 (v := 105079016987213766362187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 61 (v := 151122090195192807195723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 93 (v := 155844456678062452409419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 145 (v := 170011556126671388050507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 35 (v := 174733922609541033264203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 116 (v := 188901022058149968905291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 161 (v := 193623388541019614118987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 58 (v := 207790487989628549760075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 138 (v := 212512854472498194973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 86 (v := 226679953921107130614859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 7 (v := 245569419852585711469643) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (240, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(5, 6), (11, 12)]), (496, [(11, 12)])]
theorem walked : RowMask.check 6362743364160357451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6362743364160357451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6362743364160357451 keys moves eq walked)
end DeltaLeaf7x12
namespace DeltaLeaf7x13
def keys : List Nat := [8092125621070627915, 2369275367055893234763, 7091641849925538448459, 9452825091360361055307, 11814008332795183662155, 16536374815664828875851, 18897558057099651482699, 21258741298534474089547, 25981107781404119303243, 28342291022838941910091, 30703474264273764516939, 37787023988578232337483, 40148207230013054944331, 44870573712882700158027, 47231756954317522764875, 49592940195752345371723, 56676489920056813192267, 59037673161491635799115, 66121222885796103619659, 68482406127230926226507, 75565955851535394047051, 85010688817274684474443, 94455421783013974901835, 103900154748753265329227, 151123819577449717466187, 170013285508928298320971, 188902751440406879175755, 207792217371885460030539, 226681683303364040885323, 245571149234842621740107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 30 (v := 8092125621070627915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 38 (v := 2369275367055893234763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 173 (v := 7091641849925538448459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 63 (v := 9452825091360361055307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 166 (v := 11814008332795183662155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 142 (v := 16536374815664828875851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 106 (v := 18897558057099651482699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 3 (v := 21258741298534474089547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 128 (v := 25981107781404119303243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 36 (v := 28342291022838941910091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 142 (v := 30703474264273764516939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 8 (v := 37787023988578232337483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 144 (v := 40148207230013054944331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 131 (v := 44870573712882700158027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 107 (v := 47231756954317522764875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 156 (v := 49592940195752345371723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 187 (v := 56676489920056813192267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 41 (v := 59037673161491635799115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 138 (v := 66121222885796103619659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 23 (v := 68482406127230926226507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 57 (v := 75565955851535394047051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 172 (v := 85010688817274684474443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 162 (v := 94455421783013974901835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 94 (v := 103900154748753265329227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 140 (v := 151123819577449717466187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 31 (v := 170013285508928298320971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 184 (v := 188902751440406879175755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 90 (v := 207792217371885460030539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 151 (v := 226681683303364040885323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 49 (v := 245571149234842621740107) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (736, [(11, 12)]), (832, [(5, 6)]), (864, [(7, 8), (11, 12)]), (960, [(5, 6)]), (992, [(11, 12)])]
theorem walked : RowMask.check 8092125621070627915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8092125621070627915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8092125621070627915 keys moves eq walked)
end DeltaLeaf7x13
namespace DeltaLeaf7x14
def keys : List Nat := [8668586373374051403, 1189260207090785354827, 2369851827808196658251, 3550443448525607961675, 7092218310677841871947, 8272809931395253175371, 9453401552112664478795, 10633993172830075782219, 11814584793547487085643, 12995176414264898389067, 16536951276417132299339, 18898134517851954906187, 20078726138569366209611, 21259317759286777513035, 22439909380004188816459, 25981684242156422726731, 27162275862873834030155, 28342867483591245333579, 29523459104308656637003, 30704050725026067940427, 31884642345743479243851, 35426417207895713154123, 37787600449330535760971, 40148783690765358367819, 44871150173635003581515, 47232333415069826188363, 49593516656504648795211, 54315883139374294008907, 56677066380809116615755, 59038249622243939222603, 63760616105113584436299, 66121799346548407043147, 68482982587983229649995, 75566532312287697470539, 76747123933005108773963, 85011265278026987897931, 86191856898744399201355, 94455998243766278325323, 95636589864483689628747, 103900731209505568752715, 105081322830222980056139, 151124396038202020889675, 170013861969680601744459, 188903327901159182599243, 207792793832637763454027, 226682259764116344308811, 245571725695594925163595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 52 (v := 8668586373374051403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 72 (v := 1189260207090785354827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 52 (v := 2369851827808196658251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 65 (v := 3550443448525607961675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 179 (v := 7092218310677841871947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 130 (v := 8272809931395253175371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 72 (v := 9453401552112664478795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 123 (v := 10633993172830075782219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 171 (v := 11814584793547487085643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 52 (v := 12995176414264898389067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 146 (v := 16536951276417132299339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 127 (v := 18898134517851954906187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 177 (v := 20078726138569366209611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 14 (v := 21259317759286777513035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 158 (v := 22439909380004188816459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 132 (v := 25981684242156422726731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 132 (v := 27162275862873834030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 44 (v := 28342867483591245333579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 122 (v := 29523459104308656637003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 146 (v := 30704050725026067940427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 161 (v := 31884642345743479243851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 173 (v := 35426417207895713154123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 21 (v := 37787600449330535760971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 154 (v := 40148783690765358367819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 134 (v := 44871150173635003581515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 114 (v := 47232333415069826188363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 159 (v := 49593516656504648795211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 52 (v := 54315883139374294008907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 4 (v := 56677066380809116615755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 47 (v := 59038249622243939222603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 78 (v := 63760616105113584436299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 144 (v := 66121799346548407043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 26 (v := 68482982587983229649995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 69 (v := 75566532312287697470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 145 (v := 76747123933005108773963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 177 (v := 85011265278026987897931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 1 (v := 86191856898744399201355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 170 (v := 94455998243766278325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 47 (v := 95636589864483689628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 98 (v := 103900731209505568752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 93 (v := 105081322830222980056139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 155 (v := 151124396038202020889675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 47 (v := 170013861969680601744459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 3 (v := 188903327901159182599243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 98 (v := 207792793832637763454027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 163 (v := 226682259764116344308811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 57 (v := 245571725695594925163595) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (80, [(5, 6)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(1, 5), (2, 6), (3, 4), (7, 11), (8, 12), (9, 10)]), (320, [(5, 6)]), (336, [(5, 6)]), (448, [(5, 6)]), (464, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (832, [(5, 6)]), (960, [(5, 6)])]
theorem walked : RowMask.check 8668586373374051403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8668586373374051403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8668586373374051403 keys moves eq walked)
end DeltaLeaf7x14
