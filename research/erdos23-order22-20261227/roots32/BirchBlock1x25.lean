import Batch005
import Batch006
import Batch007
import Batch016
import Batch021
import Batch022
import Batch023
import Batch027
import Batch032
import Batch033
import Batch042
import Batch049
import Batch050
import Batch051
import Batch064
import Batch065
import Batch075
import Batch088
import Batch097
import Batch113
import Batch114
import Batch123
import Batch128
import Batch129
import Batch133
import Batch134
import Batch166
import Batch167
import Batch168
import Batch173
import Batch180
import Batch181
import Batch188
import Batch193
import Batch213
import Batch214
import Batch219
import Batch233
import Batch234
import Batch235
import Batch240
import Batch243
import Batch245
import Batch248
import Batch251
import Batch255
import Batch256
import Batch262
import Batch267
import Batch273
import Batch277
import Batch284
import Batch285
import Batch305
import Batch306
import Batch307
import Batch308
import Batch311
import Batch312
import Batch314
import Batch315
import Batch316
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf1x17
def keys : List Nat := [10963196907141137483, 2372146438341963744331, 4733329679776786351179, 7094512921211608958027, 9455696162646431564875, 14178062645516076778571, 37789895059864302847051, 40151078301299125453899, 42512261542733948060747, 44873444784168770667595, 75568826922821464556619, 80291193405691109770315, 85013559888560754984011, 89735926371430400197707, 113347758785778626266187, 118070125268648271479883, 226684554374650111394891, 231406920857519756608587, 236129287340389401822283, 264463486237607273104459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 25 (v := 10963196907141137483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 165 (v := 2372146438341963744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 64 (v := 4733329679776786351179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 51 (v := 7094512921211608958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 170 (v := 9455696162646431564875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 160 (v := 14178062645516076778571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 169 (v := 37789895059864302847051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 25 (v := 40151078301299125453899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 156 (v := 42512261542733948060747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 167 (v := 44873444784168770667595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 14 (v := 75568826922821464556619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 26 (v := 80291193405691109770315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 17 (v := 85013559888560754984011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 92 (v := 89735926371430400197707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 88 (v := 113347758785778626266187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 2 (v := 118070125268648271479883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 105 (v := 226684554374650111394891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 165 (v := 231406920857519756608587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 139 (v := 236129287340389401822283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 58 (v := 264463486237607273104459) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (10, 11)]), (48, [(3, 4), (10, 11)]), (144, [(3, 4), (10, 11)]), (1040, [(3, 4), (10, 11)]), (1168, [(3, 4), (10, 11)]), (2048, [(3, 4), (10, 11)]), (2112, [(3, 4), (10, 11)]), (2176, [(3, 4), (10, 11)]), (2240, [(3, 4), (10, 11)]), (2560, [(3, 4), (10, 11)]), (2624, [(3, 4), (10, 11)])]
theorem walked : RowMask.check 10963196907141137483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10963196907141137483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10963196907141137483 keys moves eq walked)
end BirchLeaf1x17
namespace BirchLeaf1x18
def keys : List Nat := [11539657659444560971, 9456272623398734988363, 37790471520616606270539, 75569403383573767980107, 85014136349313058407499, 113348335246530929689675, 151127267109488091399243, 160572000075227381826635, 188906198972445253108811, 226685130835402414818379, 236129863801141705245771, 264464062698359576527947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 55 (v := 11539657659444560971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 3 (v := 9456272623398734988363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 5 (v := 37790471520616606270539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 36 (v := 75569403383573767980107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 26 (v := 85014136349313058407499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 109 (v := 113348335246530929689675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 149 (v := 151127267109488091399243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 187 (v := 160572000075227381826635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 168 (v := 188906198972445253108811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 127 (v := 226685130835402414818379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 148 (v := 236129863801141705245771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 78 (v := 264464062698359576527947) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 11539657659444560971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11539657659444560971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11539657659444560971 keys moves eq walked)
end BirchLeaf1x18
namespace BirchLeaf1x19
def keys : List Nat := [12692579164051407947, 2373875820598874014795, 9457425544903341835339, 37791624442121213117515, 40152807683556035724363, 75570556305078374827083, 85015289270817665254475, 113349488168035536536651, 151128420030992698246219, 160573152996731988673611, 188907351893949859955787, 226686283756907021665355, 236131016722646312092747, 264465215619864183374923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 107 (v := 12692579164051407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 21 (v := 2373875820598874014795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 51 (v := 9457425544903341835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 53 (v := 37791624442121213117515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 52 (v := 40152807683556035724363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 84 (v := 75570556305078374827083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 41 (v := 85015289270817665254475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 143 (v := 113349488168035536536651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 9 (v := 151128420030992698246219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 43 (v := 160573152996731988673611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 24 (v := 188907351893949859955787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 175 (v := 226686283756907021665355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 163 (v := 236131016722646312092747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 108 (v := 264465215619864183374923) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 12692579164051407947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12692579164051407947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12692579164051407947 keys moves eq walked)
end BirchLeaf1x19
namespace BirchLeaf1x20
def keys : List Nat := [13845500668658254923, 37792777363625819964491, 75571709226582981674059, 113350641089540143383627, 151129572952497305093195, 188908504815454466802763, 226687436678411628512331, 264466368541368790221899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 157 (v := 13845500668658254923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 94 (v := 37792777363625819964491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 119 (v := 75571709226582981674059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 178 (v := 113350641089540143383627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 52 (v := 151129572952497305093195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 60 (v := 188908504815454466802763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 18 (v := 226687436678411628512331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 136 (v := 264466368541368790221899) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13845500668658254923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13845500668658254923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13845500668658254923 keys moves eq walked)
end BirchLeaf1x20
namespace BirchLeaf1x21
def keys : List Nat := [14133731044809966667, 1194725351762221270091, 2375316972479632573515, 3555908593197043876939, 4736500213914455180363, 7097683455349277787211, 37793065594001971676235, 40154248835436794283083, 42515432076871616889931, 44876615318306439496779, 75571997456959133385803, 76752589077676544689227, 80294363939828778599499, 113350929319916295095371, 118073295802785940309067, 151129861182873456804939, 152310452803590868108363, 153491044424308279411787, 154671636045025690715211, 155852227665743102018635, 158213410907177924625483, 226687724908787780224075, 227868316529505191527499, 231410091391657425437771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 180 (v := 14133731044809966667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 9 (v := 1194725351762221270091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 50 (v := 2375316972479632573515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 130 (v := 3555908593197043876939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 143 (v := 4736500213914455180363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 110 (v := 7097683455349277787211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 117 (v := 37793065594001971676235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 70 (v := 40154248835436794283083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 31 (v := 42515432076871616889931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 6 (v := 44876615318306439496779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 137 (v := 75571997456959133385803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 42 (v := 76752589077676544689227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 92 (v := 80294363939828778599499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 188 (v := 113350929319916295095371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 39 (v := 118073295802785940309067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 75 (v := 151129861182873456804939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 181 (v := 152310452803590868108363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 58 (v := 153491044424308279411787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 49 (v := 154671636045025690715211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 14 (v := 155852227665743102018635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 171 (v := 158213410907177924625483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 35 (v := 226687724908787780224075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 186 (v := 227868316529505191527499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 175 (v := 231410091391657425437771) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(2560, [(0, 7), (3, 9), (4, 11), (6, 8), (10, 12)]), (2592, [(0, 7), (3, 9), (4, 11), (6, 8), (10, 12)]), (2624, [(0, 7), (3, 9), (4, 11), (6, 8), (10, 12)]), (3584, [(0, 7), (3, 9), (4, 11), (6, 8), (10, 12)])]
theorem walked : RowMask.check 14133731044809966667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14133731044809966667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14133731044809966667 keys moves eq walked)
end BirchLeaf1x21
namespace BirchLeaf1x22
def keys : List Nat := [14421961420961678411, 1195013582138372981835, 2375605202855784285259, 4736788444290606892107, 7097971685725429498955, 37793353824378123387979, 40154537065812945994827, 42515720307247768601675, 75572285687335285097547, 76752877308052696400971, 80294652170204930311243, 113351217550292446807115, 118073584033162092020811, 151130149413249608516683, 153491332654684431123531, 155852515896119253730379, 158213699137554076337227, 226688013139163931935819, 231410379622033577149515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 7 (v := 14421961420961678411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 26 (v := 1195013582138372981835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 69 (v := 2375605202855784285259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 161 (v := 4736788444290606892107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 123 (v := 7097971685725429498955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 134 (v := 37793353824378123387979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 82 (v := 40154537065812945994827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 46 (v := 42515720307247768601675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 155 (v := 75572285687335285097547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 52 (v := 76752877308052696400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 109 (v := 80294652170204930311243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 9 (v := 113351217550292446807115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 50 (v := 118073584033162092020811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 93 (v := 151130149413249608516683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 76 (v := 153491332654684431123531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 32 (v := 155852515896119253730379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 184 (v := 158213699137554076337227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 50 (v := 226688013139163931935819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 190 (v := 231410379622033577149515) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (608, [(0, 7), (3, 9), (4, 11), (6, 8), (9, 11), (10, 12)]), (2560, [(0, 7), (3, 9), (4, 11), (6, 8), (9, 11), (10, 12)]), (2592, [(0, 7), (3, 9), (4, 11), (6, 8), (9, 11), (10, 12)]), (2624, [(0, 7), (3, 9), (4, 11), (6, 8), (9, 11), (10, 12)]), (3584, [(0, 7), (3, 9), (4, 11), (6, 8), (9, 11), (10, 12)])]
theorem walked : RowMask.check 14421961420961678411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14421961420961678411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14421961420961678411 keys moves eq walked)
end BirchLeaf1x22
namespace BirchLeaf1x23
def keys : List Nat := [18457186687085642827, 75576320912601409061963, 151134184638515732481099, 226692048364430055900235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 136 (v := 18457186687085642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 63 (v := 75576320912601409061963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 15 (v := 151134184638515732481099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 140 (v := 226692048364430055900235) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18457186687085642827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18457186687085642827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18457186687085642827 keys moves eq walked)
end BirchLeaf1x23
namespace BirchLeaf1x24
def keys : List Nat := [19610108191692489803, 2380793349626515096651, 4741976591061337703499, 9464343073930982917195, 14186709556800628130891, 18909076039670273344587, 23631442522539918558283, 28353809005409563771979, 75577473834106015908939, 80299840316975661122635, 85022206799845306336331, 89744573282714951550027, 151135337560020339328075, 155857704042889984541771, 160580070525759629755467, 165302437008629274969163, 170024803491498920182859, 174747169974368565396555, 226693201285934662747211, 231415567768804307960907, 236137934251673953174603, 240860300734543598388299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 19 (v := 19610108191692489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 0 (v := 2380793349626515096651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 76 (v := 4741976591061337703499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 19 (v := 9464343073930982917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 57 (v := 14186709556800628130891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 29 (v := 18909076039670273344587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 166 (v := 23631442522539918558283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 77 (v := 28353809005409563771979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 132 (v := 75577473834106015908939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 2 (v := 80299840316975661122635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 135 (v := 85022206799845306336331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 140 (v := 89744573282714951550027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 89 (v := 151135337560020339328075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 115 (v := 155857704042889984541771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 103 (v := 160580070525759629755467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 91 (v := 165302437008629274969163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 87 (v := 170024803491498920182859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 60 (v := 174747169974368565396555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 14 (v := 226693201285934662747211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 59 (v := 231415567768804307960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 2 (v := 236137934251673953174603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 69 (v := 240860300734543598388299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 12), (6, 8), (9, 11), (10, 11), (11, 12)]), (2496, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19610108191692489803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19610108191692489803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19610108191692489803 keys moves eq walked)
end BirchLeaf1x24
namespace BirchLeaf1x25
def keys : List Nat := [20763029696299336779, 9465495995435589764171, 18910228961174880191563, 28354961926914170618955, 75578626755610622755915, 85023359721349913183307, 151136490481524946175051, 160581223447264236602443, 170025956413003527029835, 179470689378742817457227, 226694354207439269594187, 236139087173178560021579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 83 (v := 20763029696299336779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 75 (v := 9465495995435589764171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 79 (v := 18910228961174880191563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 124 (v := 28354961926914170618955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 0 (v := 75578626755610622755915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 167 (v := 85023359721349913183307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 149 (v := 151136490481524946175051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 156 (v := 160581223447264236602443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 134 (v := 170025956413003527029835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 40 (v := 179470689378742817457227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 68 (v := 226694354207439269594187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 33 (v := 236139087173178560021579) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 20763029696299336779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20763029696299336779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20763029696299336779 keys moves eq walked)
end BirchLeaf1x25
