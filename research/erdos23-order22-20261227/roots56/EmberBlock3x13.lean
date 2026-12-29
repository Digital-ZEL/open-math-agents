import Batch003
import Batch014
import Batch020
import Batch027
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch072
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch112
import Batch122
import Batch127
import Batch133
import Batch137
import Batch142
import Batch145
import Batch148
import Batch152
import Batch153
import Batch155
import Batch156
import Batch159
import Batch164
import Batch172
import Batch179
import Batch183
import Batch212
import Batch218
import Batch231
import Batch232
import Batch240
import Batch242
import Batch245
import Batch246
import Batch247
import Batch250
import Batch251
import Batch252
import Batch266
import Batch270
import Batch272
import Batch274
import Batch282
import Batch283
import Batch288
import Batch290
import Batch292
import Batch298
import Batch299
import Batch303
import Batch304
import Batch308
import Batch311
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x10
def keys : List Nat := [4626605846305375307, 9449359571585595802699, 18894092537324886230091, 37783558468803467084875, 56673024400282047939659, 75562490331760628794443, 113341422194717790504011, 151120354057674952213579, 170009819989153533068363, 188899285920632113923147, 207788751852110694777931, 226678217783589275632715, 264457149646546437342283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 3 (v := 4626605846305375307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 128 (v := 9449359571585595802699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 86 (v := 18894092537324886230091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 7 (v := 37783558468803467084875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 111 (v := 56673024400282047939659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 64 (v := 75562490331760628794443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 57 (v := 113341422194717790504011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 118 (v := 151120354057674952213579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 13 (v := 170009819989153533068363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 187 (v := 188899285920632113923147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 19 (v := 207788751852110694777931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 167 (v := 226678217783589275632715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 65 (v := 264457149646546437342283) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (896, [(11, 12)])]
theorem walked : RowMask.check 4626605846305375307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4626605846305375307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4626605846305375307 keys moves eq walked)
end EmberLeaf3x10
namespace EmberLeaf3x11
def keys : List Nat := [4914836222457087051, 1185506456939868390475, 2366098077657279693899, 3546689698374690997323, 4727281319092102300747, 5907872939809513604171, 7088464560526924907595, 8269056181244336211019, 9449647801961747514443, 10630239422679158817867, 11810831043396570121291, 12991422664113981424715, 14172014284831392728139, 15352605905548804031563, 18894380767701037941835, 21255564009135860548683, 23616747250570683155531, 25977930492005505762379, 28339113733440328369227, 30700296974875150976075, 37783846699179618796619, 40145029940614441403467, 42506213182049264010315, 44867396423484086617163, 47228579664918909224011, 49589762906353731830859, 51950946147788554437707, 56673312630658199651403, 59034495872093022258251, 61395679113527844865099, 63756862354962667471947, 66118045596397490078795, 75562778562136780506187, 76743370182854191809611, 80285145045006425719883, 81465736665723837023307, 113341710425093942215755, 118064076907963587429451, 151120642288051103925323, 152301233908768515228747, 153481825529485926532171, 154662417150203337835595, 155843008770920749139019, 157023600391638160442443, 158204192012355571745867, 159384783633072983049291, 170010108219529684780107, 172371291460964507386955, 174732474702399329993803, 177093657943834152600651, 188899574151008265634891, 191260757392443088241739, 193621940633877910848587, 195983123875312733455435, 207789040082486846489675, 210150223323921669096523, 212511406565356491703371, 214872589806791314310219, 226678506013965427344459, 227859097634682838647883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 36 (v := 4914836222457087051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 160 (v := 1185506456939868390475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 85 (v := 2366098077657279693899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 6 (v := 3546689698374690997323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 17 (v := 4727281319092102300747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 183 (v := 5907872939809513604171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 98 (v := 7088464560526924907595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 104 (v := 8269056181244336211019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 147 (v := 9449647801961747514443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 59 (v := 10630239422679158817867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 78 (v := 11810831043396570121291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 20 (v := 12991422664113981424715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 32 (v := 14172014284831392728139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 1 (v := 15352605905548804031563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 119 (v := 18894380767701037941835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 65 (v := 21255564009135860548683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 105 (v := 23616747250570683155531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 73 (v := 25977930492005505762379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 136 (v := 28339113733440328369227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 93 (v := 30700296974875150976075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 38 (v := 37783846699179618796619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 52 (v := 40145029940614441403467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 137 (v := 42506213182049264010315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 83 (v := 44867396423484086617163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 15 (v := 47228579664918909224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 115 (v := 49589762906353731830859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 60 (v := 51950946147788554437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 118 (v := 56673312630658199651403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 6 (v := 59034495872093022258251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 94 (v := 61395679113527844865099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 58 (v := 63756862354962667471947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 96 (v := 66118045596397490078795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 93 (v := 75562778562136780506187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 83 (v := 76743370182854191809611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 18 (v := 80285145045006425719883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 166 (v := 81465736665723837023307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 73 (v := 113341710425093942215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 76 (v := 118064076907963587429451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 150 (v := 151120642288051103925323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 115 (v := 152301233908768515228747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 106 (v := 153481825529485926532171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 20 (v := 154662417150203337835595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 190 (v := 155843008770920749139019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 59 (v := 157023600391638160442443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 93 (v := 158204192012355571745867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 174 (v := 159384783633072983049291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 45 (v := 170010108219529684780107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 166 (v := 172371291460964507386955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 145 (v := 174732474702399329993803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 116 (v := 177093657943834152600651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 24 (v := 188899574151008265634891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 65 (v := 191260757392443088241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 81 (v := 193621940633877910848587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 103 (v := 195983123875312733455435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 24 (v := 207789040082486846489675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 37 (v := 210150223323921669096523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 111 (v := 212511406565356491703371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 188 (v := 214872589806791314310219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 4 (v := 226678506013965427344459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 162 (v := 227859097634682838647883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (240, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (736, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (928, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 11), (5, 12), (6, 8), (7, 12), (8, 10), (10, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 10), (2, 11), (3, 9), (4, 9), (5, 6), (6, 12), (8, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4914836222457087051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4914836222457087051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4914836222457087051 keys moves eq walked)
end EmberLeaf3x11
namespace EmberLeaf3x12
def keys : List Nat := [5203066598608798795, 1185794687316020102219, 2366386308033431405643, 4727569549468254012491, 7088752790903076619339, 9449936032337899226187, 10630527653055310529611, 11811119273772721833035, 14172302515207544439883, 18894668998077189653579, 21255852239512012260427, 23617035480946834867275, 25978218722381657474123, 28339401963816480080971, 30700585205251302687819, 37784134929555770508363, 40145318170990593115211, 42506501412425415722059, 44867684653860238328907, 47228867895295060935755, 49590051136729883542603, 51951234378164706149451, 56673600861034351363147, 59034784102469173969995, 61395967343903996576843, 63757150585338819183691, 66118333826773641790539, 68479517068208464397387, 75563066792512932217931, 76743658413230343521355, 80285433275382577431627, 113341998655470093927499, 118064365138339739141195, 151120930518427255637067, 153482113759862078243915, 155843297001296900850763, 158204480242731723457611, 170010396449905836491851, 172371579691340659098699, 174732762932775481705547, 177093946174210304312395, 188899862381384417346635, 191261045622819239953483, 193622228864254062560331, 195983412105688885167179, 207789328312862998201419, 210150511554297820808267, 212511694795732643415115, 214872878037167466021963, 226678794244341579056203, 231401160727211224269899, 264457726107298740765771, 269180092590168385979467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 63 (v := 5203066598608798795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 185 (v := 1185794687316020102219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 112 (v := 2366386308033431405643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 42 (v := 4727569549468254012491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 118 (v := 7088752790903076619339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 163 (v := 9449936032337899226187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 73 (v := 10630527653055310529611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 94 (v := 11811119273772721833035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 42 (v := 14172302515207544439883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 144 (v := 18894668998077189653579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 87 (v := 21255852239512012260427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 127 (v := 23617035480946834867275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 87 (v := 25978218722381657474123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 150 (v := 28339401963816480080971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 102 (v := 30700585205251302687819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 62 (v := 37784134929555770508363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 68 (v := 40145318170990593115211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 160 (v := 42506501412425415722059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 95 (v := 44867684653860238328907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 29 (v := 47228867895295060935755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 122 (v := 49590051136729883542603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 65 (v := 51951234378164706149451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 127 (v := 56673600861034351363147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 10 (v := 59034784102469173969995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 103 (v := 61395967343903996576843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 62 (v := 63757150585338819183691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 101 (v := 66118333826773641790539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 7 (v := 68479517068208464397387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 118 (v := 75563066792512932217931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 99 (v := 76743658413230343521355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 41 (v := 80285433275382577431627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 89 (v := 113341998655470093927499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 89 (v := 118064365138339739141195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 177 (v := 151120930518427255637067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 133 (v := 153482113759862078243915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 23 (v := 155843297001296900850763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 113 (v := 158204480242731723457611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 70 (v := 170010396449905836491851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 188 (v := 172371579691340659098699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 166 (v := 174732762932775481705547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 130 (v := 177093946174210304312395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 48 (v := 188899862381384417346635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 81 (v := 191261045622819239953483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 102 (v := 193622228864254062560331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 114 (v := 195983412105688885167179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 32 (v := 207789328312862998201419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 41 (v := 210150511554297820808267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 118 (v := 212511694795732643415115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 191 (v := 214872878037167466021963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 28 (v := 226678794244341579056203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 28 (v := 231401160727211224269899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 90 (v := 264457726107298740765771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 135 (v := 269180092590168385979467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (736, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 11), (10, 12), (11, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (1104, [(11, 12)])]
theorem walked : RowMask.check 5203066598608798795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5203066598608798795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5203066598608798795 keys moves eq walked)
end EmberLeaf3x12
namespace EmberLeaf3x13
def keys : List Nat := [5779527350912222283, 2366962768785734829131, 4728146010220557435979, 9450512493090202649675, 11811695734525025256523, 14172878975959847863371, 18895245458829493077067, 21256428700264315683915, 23617611941699138290763, 28339978424568783504459, 37784711390308073931851, 40145894631742896538699, 42507077873177719145547, 47229444356047364359243, 51951810838917009572939, 56674177321786654786635, 59035360563221477393483, 61396543804656300000331, 66118910287525945214027, 75563643253265235641419, 80286009736134880855115, 113342575116222397350987, 118064941599092042564683, 151121506979179559060555, 155843873462049204274251, 170010972910658139915339, 174733339393527785129035, 188900438842136720770123, 193622805325006365983819, 207789904773615301624907, 212512271256484946838603, 226679370705093882479691, 231401737187963527693387, 264458302568051044189259, 269180669050920689402955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 96 (v := 5779527350912222283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 145 (v := 2366962768785734829131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 72 (v := 4728146010220557435979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 189 (v := 9450512493090202649675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 119 (v := 11811695734525025256523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 59 (v := 14172878975959847863371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 175 (v := 18895245458829493077067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 117 (v := 21256428700264315683915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 153 (v := 23617611941699138290763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 172 (v := 28339978424568783504459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 91 (v := 37784711390308073931851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 87 (v := 40145894631742896538699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 184 (v := 42507077873177719145547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 52 (v := 47229444356047364359243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 70 (v := 51951810838917009572939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 138 (v := 56674177321786654786635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 15 (v := 59035360563221477393483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 111 (v := 61396543804656300000331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 109 (v := 66118910287525945214027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 146 (v := 75563643253265235641419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 66 (v := 80286009736134880855115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 108 (v := 113342575116222397350987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 103 (v := 118064941599092042564683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 17 (v := 151121506979179559060555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 52 (v := 155843873462049204274251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 101 (v := 170010972910658139915339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 191 (v := 174733339393527785129035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 77 (v := 188900438842136720770123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 126 (v := 193622805325006365983819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 43 (v := 207789904773615301624907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 126 (v := 212512271256484946838603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 54 (v := 226679370705093882479691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 50 (v := 231401737187963527693387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 107 (v := 264458302568051044189259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 148 (v := 269180669050920689402955) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 5779527350912222283 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5779527350912222283) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5779527350912222283 keys moves eq walked)
end EmberLeaf3x13
