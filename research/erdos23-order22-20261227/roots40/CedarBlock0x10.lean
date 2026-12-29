import Batch001
import Batch002
import Batch003
import Batch012
import Batch014
import Batch020
import Batch027
import Batch031
import Batch041
import Batch047
import Batch048
import Batch054
import Batch055
import Batch058
import Batch062
import Batch071
import Batch072
import Batch079
import Batch082
import Batch085
import Batch094
import Batch095
import Batch100
import Batch102
import Batch104
import Batch111
import Batch112
import Batch119
import Batch120
import Batch127
import Batch136
import Batch137
import Batch141
import Batch211
import Batch212
import Batch216
import Batch218
import Batch221
import Batch223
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
import Batch265
import Batch266
import Batch270
import Batch271
import Batch276
import Batch282
import Batch283
import Batch287
import Batch290
import Batch293
import Batch294
import Batch322
import Batch323
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x6
def keys : List Nat := [2316136914648761419, 9447049102653939188811, 18891782068393229616203, 28336515034132520043595, 37781247999871810470987, 47225980965611100898379, 113339111725786133890123, 122783844691525424317515, 151118043588743295599691, 160562776554482586027083, 170007509520221876454475, 179452242485961166881867, 188896975451700457309259, 198341708417439747736651, 264454839177614780728395, 273899572143354071155787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 172 (v := 2316136914648761419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 135 (v := 9447049102653939188811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 123 (v := 18891782068393229616203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 183 (v := 28336515034132520043595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 27 (v := 37781247999871810470987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 85 (v := 47225980965611100898379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 131 (v := 113339111725786133890123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 16 (v := 122783844691525424317515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 104 (v := 151118043588743295599691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 99 (v := 160562776554482586027083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 52 (v := 170007509520221876454475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 18 (v := 179452242485961166881867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 24 (v := 188896975451700457309259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 177 (v := 198341708417439747736651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 145 (v := 264454839177614780728395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 105 (v := 273899572143354071155787) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(1024, [(9, 10)]), (1152, [(9, 10)]), (3072, [(9, 10)]), (3200, [(9, 10)])]
theorem walked : RowMask.check 2316136914648761419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2316136914648761419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2316136914648761419 keys moves eq walked)
end CedarLeaf0x6
namespace CedarLeaf0x7
def keys : List Nat := [3469058419255608395, 2364652299854078215243, 9448202024158546035787, 11809385265593368642635, 18892934989897836463179, 21254118231332659070027, 28337667955637126890571, 30698851197071949497419, 37782400921376417317963, 47227133887115707745355, 113340264647290740737099, 122784997613030031164491, 151119196510247902446667, 160563929475987192874059, 170008662441726483301451, 179453395407465773728843, 188898128373205064156235, 198342861338944354583627, 264455992099119387575371, 273900725064858678002763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 91 (v := 3469058419255608395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 11 (v := 2364652299854078215243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 42 (v := 9448202024158546035787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 13 (v := 11809385265593368642635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 5 (v := 18892934989897836463179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 14 (v := 21254118231332659070027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 72 (v := 28337667955637126890571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 48 (v := 30698851197071949497419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 112 (v := 37782400921376417317963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 151 (v := 47227133887115707745355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 190 (v := 113340264647290740737099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 45 (v := 122784997613030031164491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 17 (v := 151119196510247902446667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 2 (v := 160563929475987192874059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 125 (v := 170008662441726483301451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 96 (v := 179453395407465773728843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 105 (v := 188898128373205064156235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 48 (v := 198342861338944354583627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 11 (v := 264455992099119387575371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 134 (v := 273900725064858678002763) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(1024, [(9, 10)]), (1152, [(9, 10)]), (3072, [(9, 10)]), (3200, [(9, 10)])]
theorem walked : RowMask.check 3469058419255608395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3469058419255608395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3469058419255608395 keys moves eq walked)
end CedarLeaf0x7
namespace CedarLeaf0x8
def keys : List Nat := [4621979923862455371, 9449354945663152882763, 18894087911402443310155, 37783553842881024164939, 113341417568795347584075, 151120349431752509293643, 170009815363231090148427, 188899281294709671003211, 264457145020623994422347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 190 (v := 4621979923862455371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 126 (v := 9449354945663152882763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 81 (v := 18894087911402443310155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 2 (v := 37783553842881024164939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 52 (v := 113341417568795347584075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 113 (v := 151120349431752509293643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 8 (v := 170009815363231090148427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 182 (v := 188899281294709671003211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 61 (v := 264457145020623994422347) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1024, [(9, 10)]), (1152, [(11, 12)]), (1664, [(11, 12)]), (3072, [(9, 10)])]
theorem walked : RowMask.check 4621979923862455371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4621979923862455371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4621979923862455371 keys moves eq walked)
end CedarLeaf0x8
namespace CedarLeaf0x9
def keys : List Nat := [4910210300014167115, 595206020658719818827, 1185501831017425470539, 2366093451734836773963, 3546685072452248077387, 4727276693169659380811, 7088459934604481987659, 9449643176039304594507, 10039938986398010246219, 10630234796756715897931, 11810826417474127201355, 12991418038191538504779, 18894376141778595021899, 20074967762496006325323, 21255559383213417628747, 22436151003930828932171, 28339109107517885449291, 29519700728235296752715, 30700292348952708056139, 31880883969670119359563, 37783842073257175876683, 38374137883615881528395, 38964433693974587180107, 42506208556126821090379, 47228575038996466304075, 48409166659713877607499, 113341705799171499295819, 113932001609530204947531, 114522297419888910599243, 118064072282041144509515, 122786438764910789723211, 123967030385628201026635, 151120637662128661005387, 152301229282846072308811, 153481820903563483612235, 154662412524280894915659, 155843004144998306219083, 158204187386433128825931, 170010103593607241860171, 171190695214324653163595, 172371286835042064467019, 173551878455759475770443, 188899569525085822714955, 190080161145803234018379, 193621936007955467928651, 264457433251000146134091, 265638024871717557437515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 33 (v := 4910210300014167115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 64 (v := 595206020658719818827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 157 (v := 1185501831017425470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 82 (v := 2366093451734836773963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 3 (v := 3546685072452248077387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 14 (v := 4727276693169659380811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 95 (v := 7088459934604481987659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 146 (v := 9449643176039304594507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 55 (v := 10039938986398010246219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 58 (v := 10630234796756715897931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 77 (v := 11810826417474127201355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 19 (v := 12991418038191538504779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 116 (v := 18894376141778595021899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 102 (v := 20074967762496006325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 62 (v := 21255559383213417628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 120 (v := 22436151003930828932171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 135 (v := 28339109107517885449291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 89 (v := 29519700728235296752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 92 (v := 30700292348952708056139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 150 (v := 31880883969670119359563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 35 (v := 37783842073257175876683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 28 (v := 38374137883615881528395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 25 (v := 38964433693974587180107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 134 (v := 42506208556126821090379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 14 (v := 47228575038996466304075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 69 (v := 48409166659713877607499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 71 (v := 113341705799171499295819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 83 (v := 113932001609530204947531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 125 (v := 114522297419888910599243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 74 (v := 118064072282041144509515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 67 (v := 122786438764910789723211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 44 (v := 123967030385628201026635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 147 (v := 151120637662128661005387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 112 (v := 152301229282846072308811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 103 (v := 153481820903563483612235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 17 (v := 154662412524280894915659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 187 (v := 155843004144998306219083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 90 (v := 158204187386433128825931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 42 (v := 170010103593607241860171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 2 (v := 171190695214324653163595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 163 (v := 172371286835042064467019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 150 (v := 173551878455759475770443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 22 (v := 188899569525085822714955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 118 (v := 190080161145803234018379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 79 (v := 193621936007955467928651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 76 (v := 264457433251000146134091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 8 (v := 265638024871717557437515) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (648, [(11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1040, [(9, 10)]), (1048, [(11, 12)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1160, [(11, 12)]), (1168, [(9, 10)]), (1176, [(11, 12)]), (1216, [(9, 10)]), (1560, [(11, 12)]), (1672, [(11, 12)]), (1688, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3088, [(9, 10)]), (3136, [(9, 10)]), (3648, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 4910210300014167115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4910210300014167115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4910210300014167115 keys moves eq walked)
end CedarLeaf0x9
namespace CedarLeaf0x10
def keys : List Nat := [5198440676165878859, 1185790061393577182283, 2366381682110988485707, 4727564923545811092555, 7088748164980633699403, 9449931406415456306251, 10630523027132867609675, 11811114647850278913099, 18894664372154746733643, 20075255992872158037067, 21255847613589569340491, 28339397337894037161035, 30700580579328859767883, 37784130303633327588427, 38964721924350738891851, 42506496786502972802123, 47228863269372618015819, 113341994029547651007563, 114522585650265062310987, 118064360512417296221259, 122786726995286941434955, 151120925892504812717131, 153482109133939635323979, 155843292375374457930827, 158204475616809280537675, 170010391823983393571915, 172371575065418216178763, 188899857755461974426699, 193622224238331619640395, 264457721481376297845835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 60 (v := 5198440676165878859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 182 (v := 1185790061393577182283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 109 (v := 2366381682110988485707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 39 (v := 4727564923545811092555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 115 (v := 7088748164980633699403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 162 (v := 9449931406415456306251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 72 (v := 10630523027132867609675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 93 (v := 11811114647850278913099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 141 (v := 18894664372154746733643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 120 (v := 20075255992872158037067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 84 (v := 21255847613589569340491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 149 (v := 28339397337894037161035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 101 (v := 30700580579328859767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 59 (v := 37784130303633327588427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 31 (v := 38964721924350738891851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 157 (v := 42506496786502972802123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 28 (v := 47228863269372618015819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 86 (v := 113341994029547651007563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 126 (v := 114522585650265062310987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 87 (v := 118064360512417296221259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 78 (v := 122786726995286941434955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 174 (v := 151120925892504812717131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 130 (v := 153482109133939635323979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 20 (v := 155843292375374457930827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 110 (v := 158204475616809280537675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 67 (v := 170010391823983393571915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 185 (v := 172371575065418216178763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 45 (v := 188899857755461974426699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 99 (v := 193622224238331619640395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 88 (v := 264457721481376297845835) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (656, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(11, 12)]), (1216, [(9, 10)]), (1680, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3648, [(0, 6), (5, 12)])]
theorem walked : RowMask.check 5198440676165878859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5198440676165878859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5198440676165878859 keys moves eq walked)
end CedarLeaf0x10
