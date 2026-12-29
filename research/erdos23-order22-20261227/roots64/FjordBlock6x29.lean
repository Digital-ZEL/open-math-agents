import Batch003
import Batch004
import Batch015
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
import Batch073
import Batch079
import Batch082
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch093
import Batch096
import Batch100
import Batch102
import Batch104
import Batch106
import Batch107
import Batch108
import Batch112
import Batch113
import Batch122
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
import Batch165
import Batch179
import Batch187
import Batch193
import Batch196
import Batch203
import Batch206
import Batch209
import Batch212
import Batch218
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch232
import Batch242
import Batch266
import Batch267
import Batch271
import Batch283
import Batch288
import Batch298
import Batch299
import Batch304
import Batch318
import Batch323
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x27
def keys : List Nat := [7495750514164925515, 1188087371231576228939, 2368678991948987532363, 4729862233383810139211, 5910453854101221442635, 7091045474818632746059, 9452228716253455352907, 10632820336970866656331, 11813411957688277959755, 14174595199123100566603, 15355186819840511870027, 16535778440557923173451, 18896961681992745780299, 20077553302710157083723, 21258144923427568387147, 23619328164862390993995, 24799919785579802297419, 25980511406297213600843, 28341694647732036207691, 29522286268449447511115, 30702877889166858814539, 33064061130601681421387, 35425244372036504028235, 37786427613471326635083, 40147610854906149241931, 42508794096340971848779, 44869977337775794455627, 47231160579210617062475, 49592343820645439669323, 51953527062080262276171, 54314710303515084883019, 56675893544949907489867, 59037076786384730096715, 61398260027819552703563, 63759443269254375310411, 66120626510689197917259, 68481809752124020524107, 70842992993558843130955, 73204176234993665737803, 75565359476428488344651, 80287725959298133558347, 85010092442167778772043, 89732458925037423985739, 94454825407907069199435, 99177191890776714413131, 103899558373646359626827, 108621924856516004840523, 113344291339385650054219, 118066657822255295267915, 122789024305124940481611, 127511390787994585695307, 132233757270864230909003, 136956123753733876122699, 141678490236603521336395, 146400856719473166550091, 151123223202342811763787, 153484406443777634370635, 170012689133821392618571, 172373872375256215225419, 188902155065299973473355, 191263338306734796080203, 207791620996778554328139, 210152804238213376934987, 226681086928257135182923, 245570552859735716037707, 264460018791214296892491, 283349484722692877747275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 185 (v := 7495750514164925515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 45 (v := 1188087371231576228939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 1 (v := 2368678991948987532363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 137 (v := 4729862233383810139211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 32 (v := 5910453854101221442635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 157 (v := 7091045474818632746059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 47 (v := 9452228716253455352907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 110 (v := 10632820336970866656331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 150 (v := 11813411957688277959755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 91 (v := 14174595199123100566603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 23 (v := 15355186819840511870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 131 (v := 16535778440557923173451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 71 (v := 18896961681992745780299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 159 (v := 20077553302710157083723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 161 (v := 21258144923427568387147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 16 (v := 23619328164862390993995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 3 (v := 24799919785579802297419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 117 (v := 25980511406297213600843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 24 (v := 28341694647732036207691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 111 (v := 29522286268449447511115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 131 (v := 30702877889166858814539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 47 (v := 33064061130601681421387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 168 (v := 35425244372036504028235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 171 (v := 37786427613471326635083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 125 (v := 40147610854906149241931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 50 (v := 42508794096340971848779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 121 (v := 44869977337775794455627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 95 (v := 47231160579210617062475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 146 (v := 49592343820645439669323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 82 (v := 51953527062080262276171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 48 (v := 54314710303515084883019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 170 (v := 56675893544949907489867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 28 (v := 59037076786384730096715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 129 (v := 61398260027819552703563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 71 (v := 63759443269254375310411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 130 (v := 66120626510689197917259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 16 (v := 68481809752124020524107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 97 (v := 70842992993558843130955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 156 (v := 73204176234993665737803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 27 (v := 75565359476428488344651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 118 (v := 80287725959298133558347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 162 (v := 85010092442167778772043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 67 (v := 89732458925037423985739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 144 (v := 94454825407907069199435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 26 (v := 99177191890776714413131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 87 (v := 103899558373646359626827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 152 (v := 108621924856516004840523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 155 (v := 113344291339385650054219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 132 (v := 118066657822255295267915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 110 (v := 122789024305124940481611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 164 (v := 127511390787994585695307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 147 (v := 132233757270864230909003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 149 (v := 136956123753733876122699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 159 (v := 141678490236603521336395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 33 (v := 146400856719473166550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 105 (v := 151123223202342811763787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 153 (v := 153484406443777634370635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 189 (v := 170012689133821392618571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 15 (v := 172373872375256215225419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 155 (v := 188902155065299973473355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 95 (v := 191263338306734796080203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 74 (v := 207791620996778554328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 47 (v := 210152804238213376934987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 122 (v := 226681086928257135182923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 33 (v := 245570552859735716037707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 145 (v := 264460018791214296892491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 95 (v := 283349484722692877747275) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)])]
theorem walked : RowMask.check 7495750514164925515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7495750514164925515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7495750514164925515 keys moves eq walked)
end FjordLeaf6x27
namespace FjordLeaf6x28
def keys : List Nat := [8072211266468349003, 2369255452701290955851, 4730438694136113562699, 7091621935570936169547, 9452805177005758776395, 11813988418440581383243, 14175171659875403990091, 16536354901310226596939, 18897538142745049203787, 21258721384179871810635, 23619904625614694417483, 25981087867049517024331, 28342271108484339631179, 30703454349919162238027, 33064637591353984844875, 37787004074223630058571, 40148187315658452665419, 42509370557093275272267, 44870553798528097879115, 47231737039962920485963, 49592920281397743092811, 51954103522832565699659, 56676470005702210913355, 59037653247137033520203, 61398836488571856127051, 66121202971441501340747, 68482386212876323947595, 70843569454311146554443, 75565935937180791768139, 80288302420050436981835, 85010668902920082195531, 89733035385789727409227, 94455401868659372622923, 99177768351529017836619, 103900134834398663050315, 108622501317268308264011, 113344867800137953477707, 118067234283007598691403, 122789600765877243905099, 127511967248746889118795, 132234333731616534332491, 136956700214486179546187, 141679066697355824759883, 146401433180225469973579, 151123799663095115187275, 170013265594573696042059, 188902731526052276896843, 207792197457530857751627, 226681663389009438606411, 245571129320488019461195, 264460595251966600315979, 283350061183445181170763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 15 (v := 8072211266468349003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 23 (v := 2369255452701290955851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 142 (v := 4730438694136113562699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 164 (v := 7091621935570936169547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 57 (v := 9452805177005758776395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 160 (v := 11813988418440581383243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 95 (v := 14175171659875403990091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 137 (v := 16536354901310226596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 92 (v := 18897538142745049203787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 181 (v := 21258721384179871810635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 20 (v := 23619904625614694417483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 122 (v := 25981087867049517024331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 32 (v := 28342271108484339631179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 138 (v := 30703454349919162238027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 51 (v := 33064637591353984844875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 187 (v := 37787004074223630058571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 136 (v := 40148187315658452665419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 54 (v := 42509370557093275272267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 125 (v := 44870553798528097879115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 102 (v := 47231737039962920485963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 152 (v := 49592920281397743092811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 85 (v := 51954103522832565699659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 180 (v := 56676470005702210913355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 35 (v := 59037653247137033520203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 133 (v := 61398836488571856127051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 135 (v := 66121202971441501340747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 20 (v := 68482386212876323947595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 101 (v := 70843569454311146554443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 45 (v := 75565935937180791768139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 123 (v := 80288302420050436981835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 168 (v := 85010668902920082195531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 71 (v := 89733035385789727409227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 155 (v := 94455401868659372622923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 30 (v := 99177768351529017836619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 91 (v := 103900134834398663050315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 156 (v := 108622501317268308264011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 168 (v := 113344867800137953477707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 135 (v := 118067234283007598691403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 114 (v := 122789600765877243905099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 166 (v := 127511967248746889118795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 153 (v := 132234333731616534332491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 152 (v := 136956700214486179546187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 162 (v := 141679066697355824759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 35 (v := 146401433180225469973579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 125 (v := 151123799663095115187275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 17 (v := 170013265594573696042059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 171 (v := 188902731526052276896843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 83 (v := 207792197457530857751627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 140 (v := 226681663389009438606411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 42 (v := 245571129320488019461195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 155 (v := 264460595251966600315979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 100 (v := 283350061183445181170763) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(480, [(11, 12)]), (736, [(11, 12)]), (864, [(7, 8), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 8072211266468349003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8072211266468349003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8072211266468349003 keys moves eq walked)
end FjordLeaf6x28
namespace FjordLeaf6x29
def keys : List Nat := [8648672018771772491, 1189240292736183075915, 2369831913453594379339, 3550423534171005682763, 4731015154888416986187, 5911606775605828289611, 7092198396323239593035, 8272790017040650896459, 9453381637758062199883, 10633973258475473503307, 11814564879192884806731, 12995156499910296110155, 14175748120627707413579, 15356339741345118717003, 16536931362062530020427, 18898114603497352627275, 20078706224214763930699, 21259297844932175234123, 22439889465649586537547, 23620481086366997840971, 24801072707084409144395, 25981664327801820447819, 27162255948519231751243, 28342847569236643054667, 29523439189954054358091, 30704030810671465661515, 31884622431388876964939, 33065214052106288268363, 34245805672823699571787, 35426397293541110875211, 37787580534975933482059, 40148763776410756088907, 42509947017845578695755, 44871130259280401302603, 47232313500715223909451, 49593496742150046516299, 51954679983584869123147, 54315863225019691729995, 56677046466454514336843, 59038229707889336943691, 61399412949324159550539, 63760596190758982157387, 66121779432193804764235, 68482962673628627371083, 70844145915063449977931, 73205329156498272584779, 75566512397933095191627, 80288878880802740405323, 85011245363672385619019, 89733611846542030832715, 94455978329411676046411, 99178344812281321260107, 103900711295150966473803, 108623077778020611687499, 113345444260890256901195, 118067810743759902114891, 122790177226629547328587, 127512543709499192542283, 132234910192368837755979, 136957276675238482969675, 141679643158108128183371, 146402009640977773397067, 151124376123847418610763, 170013842055325999465547, 188903307986804580320331, 207792773918283161175115, 226682239849761742029899, 245571705781240322884683, 264461171712718903739467, 283350637644197484594251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 40 (v := 8648672018771772491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 62 (v := 1189240292736183075915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 46 (v := 2369831913453594379339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 56 (v := 3550423534171005682763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 153 (v := 4731015154888416986187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 37 (v := 5911606775605828289611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 177 (v := 7092198396323239593035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 129 (v := 8272790017040650896459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 68 (v := 9453381637758062199883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 119 (v := 10633973258475473503307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 169 (v := 11814564879192884806731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 49 (v := 12995156499910296110155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 100 (v := 14175748120627707413579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 28 (v := 15356339741345118717003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 144 (v := 16536931362062530020427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 116 (v := 18898114603497352627275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 170 (v := 20078706224214763930699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 9 (v := 21259297844932175234123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 152 (v := 22439889465649586537547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 28 (v := 23620481086366997840971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 8 (v := 24801072707084409144395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 130 (v := 25981664327801820447819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 131 (v := 27162255948519231751243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 40 (v := 28342847569236643054667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 118 (v := 29523439189954054358091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 144 (v := 30704030810671465661515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 158 (v := 31884622431388876964939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 55 (v := 33065214052106288268363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 170 (v := 34245805672823699571787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 171 (v := 35426397293541110875211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 15 (v := 37787580534975933482059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 150 (v := 40148763776410756088907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 63 (v := 42509947017845578695755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 132 (v := 44871130259280401302603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 110 (v := 47232313500715223909451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 157 (v := 49593496742150046516299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 89 (v := 51954679983584869123147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 50 (v := 54315863225019691729995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 0 (v := 56677046466454514336843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 43 (v := 59038229707889336943691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 138 (v := 61399412949324159550539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 76 (v := 63760596190758982157387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 141 (v := 66121779432193804764235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 24 (v := 68482962673628627371083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 105 (v := 70844145915063449977931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 158 (v := 73205329156498272584779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 61 (v := 75566512397933095191627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 129 (v := 80288878880802740405323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 173 (v := 85011245363672385619019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 74 (v := 89733611846542030832715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 166 (v := 94455978329411676046411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 34 (v := 99178344812281321260107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 95 (v := 103900711295150966473803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 158 (v := 108623077778020611687499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 181 (v := 113345444260890256901195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 142 (v := 118067810743759902114891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 119 (v := 122790177226629547328587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 170 (v := 127512543709499192542283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 158 (v := 132234910192368837755979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 156 (v := 136957276675238482969675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 166 (v := 141679643158108128183371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 39 (v := 146402009640977773397067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 147 (v := 151124376123847418610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 38 (v := 170013842055325999465547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 190 (v := 188903307986804580320331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 94 (v := 207792773918283161175115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 155 (v := 226682239849761742029899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 53 (v := 245571705781240322884683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 165 (v := 264461171712718903739467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 105 (v := 283350637644197484594251) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(240, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10)]), (496, [(11, 12)])]
theorem walked : RowMask.check 8648672018771772491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8648672018771772491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8648672018771772491 keys moves eq walked)
end FjordLeaf6x29
