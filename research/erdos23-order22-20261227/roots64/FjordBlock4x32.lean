import Batch005
import Batch006
import Batch016
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch065
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch096
import Batch097
import Batch103
import Batch114
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch166
import Batch173
import Batch180
import Batch184
import Batch188
import Batch191
import Batch197
import Batch200
import Batch203
import Batch204
import Batch206
import Batch213
import Batch214
import Batch219
import Batch221
import Batch222
import Batch234
import Batch243
import Batch248
import Batch251
import Batch285
import Batch288
import Batch291
import Batch292
import Batch306
import Batch311
import Batch312
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x29
def keys : List Nat := [13836343661950338123, 9458569309401240765515, 18903302275140531192907, 28348035240879821620299, 37792768206619112047691, 47237501172358402475083, 75571700069576273757259, 85016433035315564184651, 94461166001054854612043, 113350631932533435466827, 122795364898272725894219, 151129563795490597176395, 188908495658447758885963, 226687427521404920595531, 264466359384362082305099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 142 (v := 13836343661950338123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 77 (v := 9458569309401240765515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 119 (v := 18903302275140531192907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 164 (v := 28348035240879821620299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 80 (v := 37792768206619112047691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 65 (v := 47237501172358402475083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 110 (v := 75571700069576273757259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 50 (v := 85016433035315564184651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 90 (v := 94461166001054854612043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 164 (v := 113350631932533435466827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 173 (v := 122795364898272725894219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 37 (v := 151129563795490597176395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 46 (v := 188908495658447758885963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 9 (v := 226687427521404920595531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 122 (v := 264466359384362082305099) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(1408, [(11, 12)])]
theorem walked : RowMask.check 13836343661950338123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13836343661950338123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13836343661950338123 keys moves eq walked)
end FjordLeaf4x29
namespace FjordLeaf4x30
def keys : List Nat := [14412804414253761611, 1195004425131665065035, 2375596045849076368459, 4736779287283898975307, 7097962528718721582155, 9459145770153544189003, 10639737390870955492427, 11820329011588366795851, 14181512253023189402699, 18903878735892834616395, 20084470356610245919819, 21265061977327657223243, 23626245218762479830091, 25987428460197302436939, 28348611701632125043787, 30709794943066947650635, 37793344667371415471179, 40154527908806238078027, 42515711150241060684875, 44876894391675883291723, 47238077633110705898571, 49599260874545528505419, 75572276530328577180747, 76752868151045988484171, 80294643013198222394443, 85017009496067867608139, 86197601116785278911563, 94461742461807158035531, 95642334082524569338955, 99184108944676803249227, 103906475427546448462923, 113351208393285738890315, 118073574876155384104011, 122795941359025029317707, 151130140256242900599883, 153491323497677723206731, 155852506739112545813579, 158213689980547368420427, 188909072119200062309451, 191270255360634884916299, 193631438602069707523147, 195992621843504530129995, 226688003982157224019019, 231410370465026869232715, 264466935845114385728587, 269189302327984030942283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 189 (v := 14412804414253761611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 17 (v := 1195004425131665065035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 59 (v := 2375596045849076368459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 151 (v := 4736779287283898975307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 118 (v := 7097962528718721582155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 103 (v := 9459145770153544189003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 169 (v := 10639737390870955492427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 115 (v := 11820329011588366795851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 176 (v := 14181512253023189402699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 144 (v := 18903878735892834616395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 54 (v := 20084470356610245919819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 134 (v := 21265061977327657223243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 120 (v := 23626245218762479830091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 170 (v := 25987428460197302436939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 180 (v := 28348611701632125043787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 19 (v := 30709794943066947650635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 125 (v := 37793344667371415471179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 76 (v := 40154527908806238078027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 37 (v := 42515711150241060684875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 10 (v := 44876894391675883291723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 91 (v := 47238077633110705898571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 33 (v := 49599260874545528505419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 146 (v := 75572276530328577180747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 46 (v := 76752868151045988484171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 100 (v := 80294643013198222394443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 62 (v := 85017009496067867608139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 19 (v := 86197601116785278911563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 108 (v := 94461742461807158035531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 76 (v := 95642334082524569338955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 95 (v := 99184108944676803249227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 134 (v := 103906475427546448462923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 0 (v := 113351208393285738890315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 41 (v := 118073574876155384104011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 186 (v := 122795941359025029317707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 83 (v := 151130140256242900599883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 66 (v := 153491323497677723206731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 22 (v := 155852506739112545813579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 179 (v := 158213689980547368420427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 89 (v := 188909072119200062309451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 151 (v := 191270255360634884916299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 66 (v := 193631438602069707523147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 145 (v := 195992621843504530129995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 41 (v := 226688003982157224019019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 181 (v := 231410370465026869232715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 144 (v := 264466935845114385728587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 5 (v := 269189302327984030942283) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(0, 8), (1, 11), (2, 12), (3, 11), (4, 11), (5, 9), (6, 7), (7, 11), (9, 12), (10, 12)]), (432, [(11, 12)]), (448, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 11), (7, 8), (9, 12), (10, 12)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 14412804414253761611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14412804414253761611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14412804414253761611 keys moves eq walked)
end FjordLeaf4x30
namespace FjordLeaf4x31
def keys : List Nat := [14989265166557185099, 2376172506601379791947, 4737355748036202398795, 9459722230905847612491, 11820905472340670219339, 14182088713775492826187, 18904455196645138039883, 21265638438079960646731, 23626821679514783253579, 28349188162384428467275, 30710371403819251074123, 37793921128123718894667, 40155104369558541501515, 42516287610993364108363, 47238654093863009322059, 49599837335297831928907, 75572852991080880604235, 80295219473950525817931, 85017585956820171031627, 94462318922559461459019, 99184685405429106672715, 103907051888298751886411, 113351784854038042313803, 118074151336907687527499, 122796517819777332741195, 151130716716995204023371, 155853083199864849237067, 188909648579952365732939, 193632015062822010946635, 226688580442909527442507, 231410946925779172656203, 264467512305866689152075, 269189878788736334365771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 17 (v := 14989265166557185099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 79 (v := 2376172506601379791947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 168 (v := 4737355748036202398795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 118 (v := 9459722230905847612491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 130 (v := 11820905472340670219339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 185 (v := 14182088713775492826187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 151 (v := 18904455196645138039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 141 (v := 21265638438079960646731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 123 (v := 23626821679514783253579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 0 (v := 28349188162384428467275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 31 (v := 30710371403819251074123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 143 (v := 37793921128123718894667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 90 (v := 40155104369558541501515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 51 (v := 42516287610993364108363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 106 (v := 47238654093863009322059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 45 (v := 49599837335297831928907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 163 (v := 75572852991080880604235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 115 (v := 80295219473950525817931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 73 (v := 85017585956820171031627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 114 (v := 94462318922559461459019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 98 (v := 99184685405429106672715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 143 (v := 103907051888298751886411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 14 (v := 113351784854038042313803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 53 (v := 118074151336907687527499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 5 (v := 122796517819777332741195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 103 (v := 151130716716995204023371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 39 (v := 155853083199864849237067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 106 (v := 188909648579952365732939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 79 (v := 193632015062822010946635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 58 (v := 226688580442909527442507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 3 (v := 231410946925779172656203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 154 (v := 264467512305866689152075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 12 (v := 269189878788736334365771) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 11), (7, 8), (9, 12), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 14989265166557185099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14989265166557185099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14989265166557185099 keys moves eq walked)
end FjordLeaf4x31
namespace FjordLeaf4x32
def keys : List Nat := [15565725918860608587, 1196157346636271912011, 2376748967353683215435, 3557340588071094518859, 4737932208788505822283, 5918523829505917125707, 7099115450223328429131, 9460298691658151035979, 10640890312375562339403, 11821481933092973642827, 13002073553810384946251, 14182665174527796249675, 18905031657397441463371, 20085623278114852766795, 21266214898832264070219, 22446806519549675373643, 23627398140267086677067, 24807989760984497980491, 25988581381701909283915, 28349764623136731890763, 30710947864571554497611, 37794497588876022318155, 40155680830310844925003, 42516864071745667531851, 44878047313180490138699, 47239230554615312745547, 49600413796050135352395, 75573429451833184027723, 76754021072550595331147, 80295795934702829241419, 81476387555420240544843, 85018162417572474455115, 86198754038289885758539, 94462895383311764882507, 95643487004029176185931, 99185261866181410096203, 100365853486898821399627, 103907628349051055309899, 113352361314790345737291, 118074727797659990950987, 122797094280529636164683, 151131293177747507446859, 155853659660617152660555, 188910225040704669156427, 193632591523574314370123, 226689156903661830865995, 231411523386531476079691, 264468088766618992575563, 269190455249488637789259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 42 (v := 15565725918860608587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 36 (v := 1196157346636271912011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 104 (v := 2376748967353683215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 140 (v := 3557340588071094518859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 191 (v := 4737932208788505822283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 117 (v := 5918523829505917125707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 130 (v := 7099115450223328429131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 133 (v := 9460298691658151035979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 183 (v := 10640890312375562339403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 144 (v := 11821481933092973642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 78 (v := 13002073553810384946251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 0 (v := 14182665174527796249675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 167 (v := 18905031657397441463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 61 (v := 20085623278114852766795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 154 (v := 21266214898832264070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 187 (v := 22446806519549675373643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 135 (v := 23627398140267086677067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 43 (v := 24807989760984497980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 173 (v := 25988581381701909283915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 11 (v := 28349764623136731890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 41 (v := 30710947864571554497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 167 (v := 37794497588876022318155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 107 (v := 40155680830310844925003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 71 (v := 42516864071745667531851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 16 (v := 44878047313180490138699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 121 (v := 47239230554615312745547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 55 (v := 49600413796050135352395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 183 (v := 75573429451833184027723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 57 (v := 76754021072550595331147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 133 (v := 80295795934702829241419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 48 (v := 81476387555420240544843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 81 (v := 85018162417572474455115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 27 (v := 86198754038289885758539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 125 (v := 94462895383311764882507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 81 (v := 95643487004029176185931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 106 (v := 99185261866181410096203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 166 (v := 100365853486898821399627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 150 (v := 103907628349051055309899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 27 (v := 113352361314790345737291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 62 (v := 118074727797659990950987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 12 (v := 122797094280529636164683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 127 (v := 151131293177747507446859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 61 (v := 155853659660617152660555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 126 (v := 188910225040704669156427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 95 (v := 193632591523574314370123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 75 (v := 226689156903661830865995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 18 (v := 231411523386531476079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 163 (v := 264468088766618992575563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 18 (v := 269190455249488637789259) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(11, 12)]), (368, [(11, 12)]), (400, [(0, 8), (1, 11), (2, 12), (3, 11), (4, 11), (5, 9), (6, 7), (7, 11), (9, 12), (10, 12)]), (432, [(0, 8), (1, 11), (2, 12), (3, 11), (4, 11), (5, 9), (6, 7), (7, 11), (9, 12), (10, 12)]), (448, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 11), (7, 8), (9, 12), (10, 12)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1424, [(0, 8), (1, 11), (2, 12), (3, 11), (4, 11), (5, 9), (6, 7), (7, 11), (9, 12), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 15565725918860608587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15565725918860608587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15565725918860608587 keys moves eq walked)
end FjordLeaf4x32
