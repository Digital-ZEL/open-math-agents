import Batch005
import Batch006
import Batch007
import Batch022
import Batch023
import Batch032
import Batch033
import Batch042
import Batch050
import Batch051
import Batch059
import Batch065
import Batch074
import Batch075
import Batch083
import Batch088
import Batch096
import Batch097
import Batch114
import Batch115
import Batch123
import Batch128
import Batch129
import Batch133
import Batch149
import Batch152
import Batch153
import Batch166
import Batch167
import Batch168
import Batch180
import Batch181
import Batch213
import Batch214
import Batch219
import Batch233
import Batch234
import Batch235
import Batch248
import Batch255
import Batch256
import Batch262
import Batch267
import Batch273
import Batch276
import Batch277
import Batch284
import Batch285
import Batch305
import Batch306
import Batch307
import Batch312
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf6x23
def keys : List Nat := [11544143670039479371, 4733910626539684693067, 9456277109409329906763, 18901010075148620334155, 28345743040887910761547, 37790476006627201188939, 42512842489496846402635, 56679941938105782043723, 75569407869584362898507, 80291774352454008112203, 113348339732541524608075, 118070706215411169821771, 151127271595498686317643, 160572004561237976745035, 188906203458455848027211, 226685135321413009736779, 264464067184370171446347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 59 (v := 11544143670039479371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 85 (v := 4733910626539684693067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 7 (v := 9456277109409329906763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 69 (v := 18901010075148620334155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 119 (v := 28345743040887910761547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 9 (v := 37790476006627201188939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 174 (v := 42512842489496846402635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 45 (v := 56679941938105782043723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 40 (v := 75569407869584362898507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 43 (v := 80291774352454008112203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 113 (v := 113348339732541524608075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 12 (v := 118070706215411169821771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 153 (v := 151127271595498686317643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 191 (v := 160572004561237976745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 172 (v := 188906203458455848027211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 131 (v := 226685135321413009736779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 82 (v := 264464067184370171446347) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (832, [(11, 12)])]
theorem walked : RowMask.check 11544143670039479371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11544143670039479371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11544143670039479371 keys moves eq walked)
end CedarLeaf6x23
namespace CedarLeaf6x24
def keys : List Nat := [12697065174646326347, 2373880306609468933195, 4735063548044291540043, 7096246789479114146891, 9457430030913936753739, 11818613272348759360587, 18902162996653227181131, 21263346238088049787979, 28346895962392517608523, 37791628928131808035915, 40152812169566630642763, 42513995411001453249611, 44875178652436275856459, 56681094859610388890699, 59042278101045211497547, 75570560791088969745483, 80292927273958614959179, 113349492654046131455051, 118071859136915776668747, 151128424517003293164619, 160573157482742583592011, 188907356379960454874187, 226686288242917616583755, 264465220105874778293323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 112 (v := 12697065174646326347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 26 (v := 2373880306609468933195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 123 (v := 4735063548044291540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 89 (v := 7096246789479114146891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 56 (v := 9457430030913936753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 92 (v := 11818613272348759360587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 103 (v := 18902162996653227181131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 115 (v := 21263346238088049787979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 149 (v := 28346895962392517608523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 58 (v := 37791628928131808035915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 55 (v := 40152812169566630642763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 17 (v := 42513995411001453249611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 186 (v := 44875178652436275856459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 59 (v := 56681094859610388890699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 68 (v := 59042278101045211497547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 88 (v := 75570560791088969745483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 78 (v := 80292927273958614959179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 148 (v := 113349492654046131455051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 31 (v := 118071859136915776668747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 14 (v := 151128424517003293164619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 48 (v := 160573157482742583592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 29 (v := 188907356379960454874187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 179 (v := 226686288242917616583755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 113 (v := 264465220105874778293323) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (416, [(0, 8), (1, 10), (2, 12), (3, 10), (5, 11), (6, 7), (7, 11), (9, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (864, [(11, 12)])]
theorem walked : RowMask.check 12697065174646326347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12697065174646326347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12697065174646326347 keys moves eq walked)
end CedarLeaf6x24
namespace CedarLeaf6x25
def keys : List Nat := [13849986679253173323, 18903315918157834028107, 37792781849636414882891, 56682247781114995737675, 75571713712593576592459, 113350645575550738302027, 151129577438507900011595, 188908509301465061721163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 161 (v := 13849986679253173323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 126 (v := 18903315918157834028107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 98 (v := 37792781849636414882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 68 (v := 56682247781114995737675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 122 (v := 75571713712593576592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 182 (v := 113350645575550738302027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 56 (v := 151129577438507900011595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 64 (v := 188908509301465061721163) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(3072, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)]), (3584, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (9, 11)])]
theorem walked : RowMask.check 13849986679253173323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13849986679253173323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13849986679253173323 keys moves eq walked)
end CedarLeaf6x25
namespace CedarLeaf6x26
def keys : List Nat := [15002908183860020299, 2376186149618682627147, 4737369391053505233995, 18904468839662440875083, 23626835322532086088779, 37793934771141021729867, 40155118012575844336715, 42516301254010666943563, 56683400702619602584651, 61405767185489247798347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 27 (v := 15002908183860020299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 89 (v := 2376186149618682627147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 178 (v := 4737369391053505233995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 156 (v := 18904468839662440875083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 128 (v := 23626835322532086088779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 152 (v := 37793934771141021729867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 95 (v := 40155118012575844336715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 59 (v := 42516301254010666943563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 77 (v := 56683400702619602584651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 174 (v := 61405767185489247798347) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (288, [(0, 8), (1, 10), (2, 11), (3, 10), (5, 12), (6, 7), (7, 12), (9, 11), (11, 12)]), (352, [(11, 12)]), (608, [(11, 12)]), (800, [(0, 8), (1, 10), (2, 11), (3, 10), (5, 12), (6, 7), (7, 12), (9, 11), (11, 12)]), (864, [(11, 12)]), (1024, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (1536, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (2112, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (2560, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (2624, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 9), (5, 11), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (3072, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 9), (6, 8), (7, 9), (8, 12)]), (3136, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 9), (6, 8), (7, 9), (8, 12)]), (3584, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)]), (3648, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)])]
theorem walked : RowMask.check 15002908183860020299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15002908183860020299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15002908183860020299 keys moves eq walked)
end CedarLeaf6x26
namespace CedarLeaf6x27
def keys : List Nat := [18461672697680561227, 37797393535654842270795, 75576325398612003980363, 151134189124526327399499, 226692052850440650818635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 141 (v := 18461672697680561227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 50 (v := 37797393535654842270795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 68 (v := 75576325398612003980363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 20 (v := 151134189124526327399499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 145 (v := 226692052850440650818635) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18461672697680561227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18461672697680561227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18461672697680561227 keys moves eq walked)
end CedarLeaf6x27
namespace CedarLeaf6x28
def keys : List Nat := [19614594202287408203, 2380797835637110015051, 4741981077071932621899, 9464347559941577835595, 14186714042811223049291, 18909080525680868262987, 23631447008550513476683, 28353813491420158690379, 37798546457159449117771, 40159729698594271724619, 42520912940029094331467, 56688012388638029972555, 61410378871507675186251, 75577478320116610827339, 80299844802986256041035, 113356410183073772536907, 118078776665943417750603, 151135342046030934246475, 155857708528900579460171, 160580075011770224673867, 165302441494639869887563, 170024807977509515101259, 174747174460379160314955, 179469540943248805528651, 226693205771945257665611, 231415572254814902879307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 22 (v := 19614594202287408203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 3 (v := 2380797835637110015051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 79 (v := 4741981077071932621899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 22 (v := 9464347559941577835595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 59 (v := 14186714042811223049291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 32 (v := 18909080525680868262987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 169 (v := 23631447008550513476683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 79 (v := 28353813491420158690379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 107 (v := 37798546457159449117771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 172 (v := 40159729698594271724619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 138 (v := 42520912940029094331467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 102 (v := 56688012388638029972555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 187 (v := 61410378871507675186251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 135 (v := 75577478320116610827339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 5 (v := 80299844802986256041035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 84 (v := 113356410183073772536907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 98 (v := 118078776665943417750603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 92 (v := 151135342046030934246475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 118 (v := 155857708528900579460171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 106 (v := 160580075011770224673867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 93 (v := 165302441494639869887563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 90 (v := 170024807977509515101259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 63 (v := 174747174460379160314955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 190 (v := 179469540943248805528651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 17 (v := 226693205771945257665611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 62 (v := 231415572254814902879307) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19614594202287408203 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19614594202287408203) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19614594202287408203 keys moves eq walked)
end CedarLeaf6x28
namespace CedarLeaf6x29
def keys : List Nat := [20767515706894255179, 4743133998576539468875, 9465500481446184682571, 18910233447185475109963, 28354966412924765537355, 37799699378664055964747, 42522065861533701178443, 56689165310142636819531, 75578631241621217674315, 80300997724490862888011, 113357563104578379383883, 151136494967535541093451, 160581227933274831520843, 170025960899014121948235, 179470693864753412375627, 226694358693449864512587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 87 (v := 20767515706894255179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 136 (v := 4743133998576539468875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 79 (v := 9465500481446184682571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 83 (v := 18910233447185475109963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 127 (v := 28354966412924765537355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 156 (v := 37799699378664055964747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 179 (v := 42522065861533701178443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 122 (v := 56689165310142636819531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 4 (v := 75578631241621217674315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 58 (v := 80300997724490862888011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 107 (v := 113357563104578379383883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 153 (v := 151136494967535541093451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 160 (v := 160581227933274831520843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 138 (v := 170025960899014121948235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 43 (v := 179470693864753412375627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 72 (v := 226694358693449864512587) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (832, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 20767515706894255179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20767515706894255179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20767515706894255179 keys moves eq walked)
end CedarLeaf6x29
