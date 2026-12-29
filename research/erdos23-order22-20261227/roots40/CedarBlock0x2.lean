import Batch000
import Batch011
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch039
import Batch040
import Batch046
import Batch054
import Batch056
import Batch057
import Batch061
import Batch070
import Batch078
import Batch081
import Batch085
import Batch093
import Batch094
import Batch099
import Batch101
import Batch104
import Batch109
import Batch110
import Batch119
import Batch126
import Batch135
import Batch141
import Batch210
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch251
import Batch253
import Batch258
import Batch259
import Batch260
import Batch264
import Batch269
import Batch270
import Batch271
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch289
import Batch293
import Batch295
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x0
def keys : List Nat := [10293905435067467, 151115737745734081905739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 33 (v := 10293905435067467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 161 (v := 151115737745734081905739) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 10293905435067467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10293905435067467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10293905435067467 keys moves eq walked)
end CedarLeaf0x0
namespace CedarLeaf0x1
def keys : List Nat := [298524281586779211, 590594334640292430923, 1180890144998998082635, 2361481765716409386059, 3542073386433820689483, 4722665007151231992907, 7083848248586054599755, 9445031490020877206603, 10625623110738288510027, 11806214731455699813451, 12986806352173111116875, 18889764455760167633995, 20070356076477578937419, 21250947697194990240843, 22431539317912401544267, 28334497421499458061387, 29515089042216869364811, 30695680662934280668235, 31876272283651691971659, 37779230387238748488779, 38959822007956159792203, 42501596870108393702475, 47223963352978038916171, 48404554973695450219595, 113337094113153071907915, 114517685733870483211339, 118059460596022717121611, 122781827078892362335307, 123962418699609773638731, 151116025976110233617483, 152296617596827644920907, 153477209217545056224331, 154657800838262467527755, 155838392458979878831179, 158199575700414701438027, 160560758941849524044875, 161741350562566935348299, 162921942183284346651723, 164102533804001757955147, 170005491907588814472267, 171186083528306225775691, 172366675149023637079115, 173547266769741048382539, 179450224873328104899659, 180630816494045516203083, 181811408114762927506507, 182991999735480338809931, 188894957839067395327051, 190075549459784806630475, 193617324321937040540747, 198339690804806685754443, 199520282425524097057867, 264452821564981718746187, 265633413185699130049611, 273897554530721009173579, 275078146151438420477003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 89 (v := 298524281586779211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 162 (v := 590594334640292430923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 53 (v := 1180890144998998082635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 88 (v := 2361481765716409386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 8 (v := 3542073386433820689483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 172 (v := 4722665007151231992907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 185 (v := 7083848248586054599755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 101 (v := 9445031490020877206603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 108 (v := 10625623110738288510027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 190 (v := 11806214731455699813451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 124 (v := 12986806352173111116875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 120 (v := 18889764455760167633995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 165 (v := 20070356076477578937419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 63 (v := 21250947697194990240843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 73 (v := 22431539317912401544267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 183 (v := 28334497421499458061387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 183 (v := 29515089042216869364811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 94 (v := 30695680662934280668235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 87 (v := 31876272283651691971659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 188 (v := 37779230387238748488779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 143 (v := 38959822007956159792203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 31 (v := 42501596870108393702475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 117 (v := 47223963352978038916171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 40 (v := 48404554973695450219595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 182 (v := 113337094113153071907915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 111 (v := 114517685733870483211339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 98 (v := 118059460596022717121611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 144 (v := 122781827078892362335307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 40 (v := 123962418699609773638731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 27 (v := 151116025976110233617483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 20 (v := 152296617596827644920907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 138 (v := 153477209217545056224331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 171 (v := 154657800838262467527755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 148 (v := 155838392458979878831179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 9 (v := 158199575700414701438027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 72 (v := 160560758941849524044875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 96 (v := 161741350562566935348299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 44 (v := 162921942183284346651723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 178 (v := 164102533804001757955147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 52 (v := 170005491907588814472267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 146 (v := 171186083528306225775691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 78 (v := 172366675149023637079115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 135 (v := 173547266769741048382539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 24 (v := 179450224873328104899659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 28 (v := 180630816494045516203083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 108 (v := 181811408114762927506507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 68 (v := 182991999735480338809931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 191 (v := 188894957839067395327051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 91 (v := 190075549459784806630475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 95 (v := 193617324321937040540747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 21 (v := 198339690804806685754443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 135 (v := 199520282425524097057867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 12 (v := 264452821564981718746187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 6 (v := 265633413185699130049611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 42 (v := 273897554530721009173579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 188 (v := 275078146151438420477003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (648, [(11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1032, [(11, 12)]), (1040, [(9, 10)]), (1048, [(11, 12)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1160, [(11, 12)]), (1168, [(9, 10)]), (1176, [(11, 12)]), (1216, [(9, 10)]), (1544, [(11, 12)]), (1560, [(11, 12)]), (1672, [(11, 12)]), (1688, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3088, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3216, [(9, 10)]), (3264, [(9, 10)]), (3648, [(0, 6), (5, 12)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 298524281586779211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 298524281586779211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 298524281586779211 keys moves eq walked)
end CedarLeaf0x1
namespace CedarLeaf0x2
def keys : List Nat := [586754657738490955, 1181178375375149794379, 2361769996092561097803, 4722953237527383704651, 7084136478962206311499, 9445319720397028918347, 11806502961831851525195, 18890052686136319345739, 21251235927571141952587, 28334785651875609773131, 30695968893310432379979, 37779518617614900200523, 42501885100484545414219, 47224251583354190627915, 113337382343529223619659, 118059748826398868833355, 122782115309268514047051, 151116314206486385329227, 153477497447921207936075, 155838680689356030542923, 158199863930790853149771, 160561047172225675756619, 162922230413660498363467, 170005780137964966184011, 172366963379399788790859, 179450513103704256611403, 181811696345139079218251, 188895246069443547038795, 193617612552313192252491, 198339979035182837466187, 264453109795357870457931, 273897842761097160885323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 137 (v := 586754657738490955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 98 (v := 1181178375375149794379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 134 (v := 2361769996092561097803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 22 (v := 4722953237527383704651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 28 (v := 7084136478962206311499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 141 (v := 9445319720397028918347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 28 (v := 11806502961831851525195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 155 (v := 18890052686136319345739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 88 (v := 21251235927571141952587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 26 (v := 28334785651875609773131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 115 (v := 30695968893310432379979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 37 (v := 37779518617614900200523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 65 (v := 42501885100484545414219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 144 (v := 47224251583354190627915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 17 (v := 113337382343529223619659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 120 (v := 118059748826398868833355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 156 (v := 122782115309268514047051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 74 (v := 151116314206486385329227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 183 (v := 153477497447921207936075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 189 (v := 155838680689356030542923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 43 (v := 158199863930790853149771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 111 (v := 160561047172225675756619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 73 (v := 162922230413660498363467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 86 (v := 170005780137964966184011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 103 (v := 172366963379399788790859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 58 (v := 179450513103704256611403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 128 (v := 181811696345139079218251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 40 (v := 188895246069443547038795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 128 (v := 193617612552313192252491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 48 (v := 198339979035182837466187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 38 (v := 264453109795357870457931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 54 (v := 273897842761097160885323) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (528, [(11, 12)]), (656, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(11, 12)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(11, 12)]), (1216, [(9, 10)]), (1552, [(11, 12)]), (1680, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3648, [(0, 6), (5, 12)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 586754657738490955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 586754657738490955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 586754657738490955 keys moves eq walked)
end CedarLeaf0x2
