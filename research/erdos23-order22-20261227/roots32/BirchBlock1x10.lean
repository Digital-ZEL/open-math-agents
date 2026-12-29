import Batch001
import Batch002
import Batch003
import Batch014
import Batch019
import Batch020
import Batch026
import Batch027
import Batch029
import Batch031
import Batch040
import Batch041
import Batch047
import Batch048
import Batch054
import Batch063
import Batch071
import Batch072
import Batch079
import Batch081
import Batch082
import Batch085
import Batch087
import Batch092
import Batch094
import Batch095
import Batch100
import Batch110
import Batch111
import Batch112
import Batch121
import Batch122
import Batch126
import Batch127
import Batch133
import Batch163
import Batch164
import Batch171
import Batch172
import Batch178
import Batch179
import Batch187
import Batch190
import Batch192
import Batch211
import Batch212
import Batch217
import Batch218
import Batch230
import Batch231
import Batch240
import Batch242
import Batch245
import Batch246
import Batch247
import Batch251
import Batch254
import Batch255
import Batch261
import Batch265
import Batch266
import Batch270
import Batch271
import Batch272
import Batch274
import Batch275
import Batch276
import Batch281
import Batch282
import Batch283
import Batch288
import Batch290
import Batch292
import Batch302
import Batch303
import Batch304
import Batch308
import Batch310
import Batch311
import Batch314
import Batch316
import Batch322
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf1x5
def keys : List Nat := [1739824870286361675, 1182331445587697665099, 2362923066305108968523, 3543514687022520271947, 4724106307739931575371, 7085289549174754182219, 9446472790609576789067, 10627064411326988092491, 14168839273479222002763, 18891205756348867216459, 20071797377066278519883, 21252388997783689823307, 23613572239218512430155, 25974755480653335037003, 28335938722088157643851, 29516530342805568947275, 37780671687827448071243, 40141854929262270678091, 42503038170697093284939, 44864221412131915891787, 75559603550784609780811, 76740195171502021084235, 80281970033654254994507, 85004336516523900208203, 86184928137241311511627, 89726702999393545421899, 113338535413741771490379, 118060901896611416704075, 151117467276698933199947, 155839833759568578413643, 160562200242438223627339, 165284566725307868841035, 170006933208177514054731, 174729299691047159268427, 179451666173916804482123, 188896399139656094909515, 193618765622525740123211, 226675331002613256619083, 231397697485482901832779, 236120063968352547046475, 240842430451222192260171, 264454262865570418328651, 269176629348440063542347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 108 (v := 1739824870286361675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 6 (v := 1182331445587697665099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 91 (v := 2362923066305108968523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 97 (v := 3543514687022520271947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 172 (v := 4724106307739931575371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 118 (v := 7085289549174754182219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 79 (v := 9446472790609576789067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 165 (v := 10627064411326988092491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 132 (v := 14168839273479222002763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 82 (v := 18891205756348867216459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 24 (v := 20071797377066278519883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 147 (v := 21252388997783689823307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 0 (v := 23613572239218512430155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 13 (v := 25974755480653335037003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 138 (v := 28335938722088157643851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 32 (v := 29516530342805568947275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 167 (v := 37780671687827448071243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 133 (v := 40141854929262270678091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 179 (v := 42503038170697093284939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 7 (v := 44864221412131915891787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 30 (v := 75559603550784609780811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 178 (v := 76740195171502021084235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 48 (v := 80281970033654254994507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 7 (v := 85004336516523900208203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 144 (v := 86184928137241311511627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 190 (v := 89726702999393545421899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 97 (v := 113338535413741771490379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 187 (v := 118060901896611416704075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 42 (v := 151117467276698933199947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 145 (v := 155839833759568578413643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 46 (v := 160562200242438223627339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 181 (v := 165284566725307868841035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 11 (v := 170006933208177514054731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 115 (v := 174729299691047159268427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 167 (v := 179451666173916804482123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 167 (v := 188896399139656094909515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 47 (v := 193618765622525740123211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 135 (v := 226675331002613256619083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 162 (v := 231397697485482901832779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 10 (v := 236120063968352547046475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 32 (v := 240842430451222192260171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 112 (v := 264454262865570418328651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 112 (v := 269176629348440063542347) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(304, [(11, 12)]), (448, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1739824870286361675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1739824870286361675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1739824870286361675 keys moves eq walked)
end BirchLeaf1x5
namespace BirchLeaf1x6
def keys : List Nat := [2316285622589785163, 9447049251361880212555, 18891782217101170639947, 28336515182840461067339, 37781248148579751494731, 75560180011536913204299, 85004912977276203631691, 113339111874494074913867, 151118043737451236623435, 160562776703190527050827, 170007509668929817478219, 179452242634669107905611, 188896975600408398333003, 226675907463365560042571, 236120640429104850469963, 264454839326322721752139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 174 (v := 2316285622589785163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 137 (v := 9447049251361880212555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 125 (v := 18891782217101170639947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 184 (v := 28336515182840461067339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 29 (v := 37781248148579751494731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 78 (v := 75560180011536913204299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 29 (v := 85004912977276203631691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 133 (v := 113339111874494074913867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 106 (v := 151118043737451236623435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 101 (v := 160562776703190527050827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 54 (v := 170007509668929817478219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 19 (v := 179452242634669107905611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 26 (v := 188896975600408398333003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 183 (v := 226675907463365560042571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 32 (v := 236120640429104850469963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 147 (v := 264454839326322721752139) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 2316285622589785163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2316285622589785163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2316285622589785163 keys moves eq walked)
end BirchLeaf1x6
namespace BirchLeaf1x7
def keys : List Nat := [3469207127196632139, 2364652448562019238987, 9448202172866487059531, 18892935138605777486923, 21254118380040600093771, 28337668104345067914315, 37782401070084358341707, 40143584311519180948555, 75561332933041520051275, 85006065898780810478667, 113340264795998681760843, 151119196658955843470411, 160563929624695133897803, 170008662590434424325195, 179453395556173714752587, 188898128521913005179979, 226677060384870166889547, 236121793350609457316939, 264455992247827328599115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 92 (v := 3469207127196632139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 12 (v := 2364652448562019238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 43 (v := 9448202172866487059531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 6 (v := 18892935138605777486923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 15 (v := 21254118380040600093771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 73 (v := 28337668104345067914315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 113 (v := 37782401070084358341707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 6 (v := 40143584311519180948555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 172 (v := 75561332933041520051275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 77 (v := 85006065898780810478667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 191 (v := 113340264795998681760843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 18 (v := 151119196658955843470411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 3 (v := 160563929624695133897803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 126 (v := 170008662590434424325195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 97 (v := 179453395556173714752587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 106 (v := 188898128521913005179979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 84 (v := 226677060384870166889547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 80 (v := 236121793350609457316939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 12 (v := 264455992247827328599115) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 3469207127196632139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3469207127196632139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3469207127196632139 keys moves eq walked)
end BirchLeaf1x7
namespace BirchLeaf1x8
def keys : List Nat := [4622128631803479115, 18894088060110384333899, 37783553991588965188683, 75562485854546126898251, 113341417717503288607819, 151120349580460450317387, 170009815511939031172171, 188899281443417612026955, 226678213306374773736523, 264457145169331935446091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 191 (v := 4622128631803479115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 82 (v := 18894088060110384333899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 3 (v := 37783553991588965188683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 61 (v := 75562485854546126898251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 53 (v := 113341417717503288607819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 114 (v := 151120349580460450317387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 9 (v := 170009815511939031172171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 183 (v := 188899281443417612026955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 164 (v := 226678213306374773736523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 62 (v := 264457145169331935446091) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4622128631803479115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4622128631803479115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4622128631803479115 keys moves eq walked)
end BirchLeaf1x8
namespace BirchLeaf1x9
def keys : List Nat := [4910359007955190859, 1185501979725366494283, 2366093600442777797707, 3546685221160189101131, 4727276841877600404555, 7088460083312423011403, 18894376290486536045643, 20074967911203947349067, 21255559531921358652491, 22436151152638769955915, 23616742773356181259339, 25977926014791003866187, 37783842221965116900427, 40145025463399939507275, 42506208704834762114123, 44867391946269584720971, 75562774084922278609995, 76743365705639689913419, 80285140567791923823691, 113341705947879440319563, 118064072430749085533259, 151120637810836602029131, 152301229431554013332555, 153481821052271424635979, 154662412672988835939403, 155843004293706247242827, 158204187535141069849675, 170010103742315182883915, 171190695363032594187339, 172371286983750005490763, 173551878604467416794187, 174732470225184828097611, 177093653466619650704459, 188899569673793763738699, 191260752915228586345547, 193621936156663408952395, 195983119398098231559243, 226678501536750925448267, 227859093157468336751691, 231400868019620570661963, 264457433399708087157835, 269179799882577732371531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 34 (v := 4910359007955190859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 158 (v := 1185501979725366494283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 83 (v := 2366093600442777797707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 4 (v := 3546685221160189101131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 15 (v := 4727276841877600404555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 96 (v := 7088460083312423011403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 117 (v := 18894376290486536045643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 103 (v := 20074967911203947349067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 63 (v := 21255559531921358652491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 121 (v := 22436151152638769955915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 103 (v := 23616742773356181259339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 71 (v := 25977926014791003866187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 36 (v := 37783842221965116900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 51 (v := 40145025463399939507275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 135 (v := 42506208704834762114123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 82 (v := 44867391946269584720971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 91 (v := 75562774084922278609995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 81 (v := 76743365705639689913419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 16 (v := 80285140567791923823691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 72 (v := 113341705947879440319563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 75 (v := 118064072430749085533259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 148 (v := 151120637810836602029131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 113 (v := 152301229431554013332555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 104 (v := 153481821052271424635979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 18 (v := 154662412672988835939403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 188 (v := 155843004293706247242827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 91 (v := 158204187535141069849675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 43 (v := 170010103742315182883915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 3 (v := 171190695363032594187339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 164 (v := 172371286983750005490763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 151 (v := 173551878604467416794187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 143 (v := 174732470225184828097611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 114 (v := 177093653466619650704459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 23 (v := 188899569673793763738699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 64 (v := 191260752915228586345547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 80 (v := 193621936156663408952395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 102 (v := 195983119398098231559243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 2 (v := 226678501536750925448267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 160 (v := 227859093157468336751691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 6 (v := 231400868019620570661963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 77 (v := 264457433399708087157835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 125 (v := 269179799882577732371531) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4910359007955190859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4910359007955190859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4910359007955190859 keys moves eq walked)
end BirchLeaf1x9
namespace BirchLeaf1x10
def keys : List Nat := [5198589384106902603, 1185790210101518206027, 2366381830818929509451, 4727565072253752116299, 7088748313688574723147, 18894664520862687757387, 20075256141580099060811, 21255847762297510364235, 23617031003732332971083, 25978214245167155577931, 37784130452341268612171, 40145313693776091219019, 42506496935210913825867, 44867680176645736432715, 75563062315298430321739, 76743653936015841625163, 80285428798168075535435, 113341994178255592031307, 118064360661125237245003, 151120926041212753740875, 153482109282647576347723, 155843292524082398954571, 158204475765517221561419, 170010391972691334595659, 172371575214126157202507, 174732758455560979809355, 177093941696995802416203, 188899857904169915450443, 191261041145604738057291, 193622224387039560664139, 195983407628474383270987, 226678789767127077160011, 231401156249996722373707, 264457721630084238869579, 269180088112953884083275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 61 (v := 5198589384106902603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 183 (v := 1185790210101518206027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 110 (v := 2366381830818929509451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 40 (v := 4727565072253752116299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 116 (v := 7088748313688574723147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 142 (v := 18894664520862687757387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 121 (v := 20075256141580099060811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 85 (v := 21255847762297510364235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 125 (v := 23617031003732332971083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 85 (v := 25978214245167155577931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 60 (v := 37784130452341268612171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 67 (v := 40145313693776091219019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 158 (v := 42506496935210913825867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 94 (v := 44867680176645736432715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 116 (v := 75563062315298430321739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 97 (v := 76743653936015841625163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 39 (v := 80285428798168075535435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 87 (v := 113341994178255592031307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 88 (v := 118064360661125237245003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 175 (v := 151120926041212753740875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 131 (v := 153482109282647576347723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 21 (v := 155843292524082398954571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 111 (v := 158204475765517221561419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 68 (v := 170010391972691334595659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 186 (v := 172371575214126157202507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 164 (v := 174732758455560979809355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 128 (v := 177093941696995802416203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 46 (v := 188899857904169915450443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 80 (v := 191261041145604738057291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 100 (v := 193622224387039560664139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 113 (v := 195983407628474383270987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 26 (v := 226678789767127077160011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 26 (v := 231401156249996722373707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 89 (v := 264457721630084238869579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 134 (v := 269180088112953884083275) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (304, [(11, 12)])]
theorem walked : RowMask.check 5198589384106902603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5198589384106902603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5198589384106902603 keys moves eq walked)
end BirchLeaf1x10
