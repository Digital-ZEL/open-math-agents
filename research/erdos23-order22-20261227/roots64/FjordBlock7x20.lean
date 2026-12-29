import Batch002
import Batch012
import Batch014
import Batch020
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch041
import Batch044
import Batch045
import Batch048
import Batch058
import Batch064
import Batch068
import Batch072
import Batch078
import Batch079
import Batch087
import Batch090
import Batch095
import Batch106
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch156
import Batch160
import Batch164
import Batch172
import Batch174
import Batch177
import Batch178
import Batch183
import Batch185
import Batch186
import Batch187
import Batch191
import Batch193
import Batch194
import Batch196
import Batch200
import Batch202
import Batch204
import Batch206
import Batch209
import Batch224
import Batch225
import Batch226
import Batch228
import Batch231
import Batch240
import Batch255
import Batch265
import Batch269
import Batch276
import Batch298
import Batch300
import Batch303
import Batch308
import Batch314
import Batch317
import Batch319
import Batch321
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x19
def keys : List Nat := [3747349355296752715, 594043159714002404427, 1184338970072708056139, 2364930590790119359563, 2955226401148825011275, 3545522211507530662987, 4726113832224941966411, 5316409642583647618123, 5906705452942353269835, 7087297073659764573259, 7677592884018470224971, 8267888694377175876683, 9448480315094587180107, 11809663556529409786955, 14170846797964232393803, 16532030039399055000651, 18893213280833877607499, 19483509091192583259211, 20073804901551288910923, 23615579763703522821195, 24205875574062228472907, 24796171384420934124619, 28337946246573168034891, 33060312729442813248587, 56672145143791039317067, 57262440954149744968779, 57852736764508450620491, 61394511626660684530763, 61984807437019390182475, 62575103247378095834187, 66116878109530329744459, 70839244592399974958155, 75561611075269620171851, 76742202695987031475275, 77922794316704442778699, 79103385937421854082123, 80283977558139265385547, 81464569178856676688971, 82645160799574087992395, 83825752420291499295819, 85006344041008910599243, 87367527282443733206091, 89728710523878555812939, 92089893765313378419787, 94451077006748201026635, 95631668627465612330059, 99173443489617846240331, 100354035110335257543755, 103895809972487491454027, 108618176455357136667723, 132230008869705362736203, 133410600490422774039627, 136952375352575007949899, 138132966973292419253323, 141674741835444653163595, 146397108318314298377291, 151119474801183943590987, 152300066421901354894411, 160564207766923234018379, 170008940732662524445771, 171189532353379935749195, 179453673698401814873163, 207787872595619686155339, 208968464216337097458763, 217232605561358976582731, 226677338527098267010123, 227857930147815678313547, 236122071492837557437515, 245566804458576847864907, 246747396079294259168331, 255011537424316138292299, 283345736321534009574475, 284526327942251420877899, 292790469287273300001867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 117 (v := 3747349355296752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 52 (v := 594043159714002404427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 100 (v := 1184338970072708056139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 36 (v := 2364930590790119359563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 120 (v := 2955226401148825011275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 145 (v := 3545522211507530662987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 149 (v := 4726113832224941966411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 92 (v := 5316409642583647618123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 130 (v := 5906705452942353269835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 50 (v := 7087297073659764573259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 126 (v := 7677592884018470224971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 57 (v := 8267888694377175876683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 67 (v := 9448480315094587180107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 37 (v := 11809663556529409786955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 7 (v := 14170846797964232393803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 87 (v := 16532030039399055000651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 26 (v := 18893213280833877607499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 93 (v := 19483509091192583259211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 68 (v := 20073804901551288910923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 69 (v := 23615579763703522821195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 64 (v := 24205875574062228472907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 145 (v := 24796171384420934124619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 93 (v := 28337946246573168034891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 6 (v := 33060312729442813248587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 93 (v := 56672145143791039317067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 172 (v := 57262440954149744968779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 40 (v := 57852736764508450620491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 83 (v := 61394511626660684530763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 121 (v := 61984807437019390182475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 154 (v := 62575103247378095834187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 79 (v := 66116878109530329744459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 70 (v := 70839244592399974958155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 2 (v := 75561611075269620171851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 43 (v := 76742202695987031475275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 174 (v := 77922794316704442778699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 1 (v := 79103385937421854082123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 160 (v := 80283977558139265385547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 129 (v := 81464569178856676688971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 38 (v := 82645160799574087992395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 72 (v := 83825752420291499295819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 85 (v := 85006344041008910599243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 156 (v := 87367527282443733206091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 38 (v := 89728710523878555812939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 154 (v := 92089893765313378419787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 8 (v := 94451077006748201026635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 2 (v := 95631668627465612330059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 141 (v := 99173443489617846240331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 130 (v := 100354035110335257543755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 35 (v := 103895809972487491454027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 130 (v := 108618176455357136667723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 120 (v := 132230008869705362736203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 73 (v := 133410600490422774039627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 132 (v := 136952375352575007949899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 32 (v := 138132966973292419253323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 133 (v := 141674741835444653163595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 13 (v := 146397108318314298377291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 43 (v := 151119474801183943590987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 91 (v := 152300066421901354894411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 27 (v := 160564207766923234018379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 146 (v := 170008940732662524445771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 180 (v := 171189532353379935749195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 117 (v := 179453673698401814873163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 3 (v := 207787872595619686155339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 188 (v := 208968464216337097458763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 133 (v := 217232605561358976582731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 106 (v := 226677338527098267010123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 150 (v := 227857930147815678313547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 88 (v := 236122071492837557437515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 98 (v := 245566804458576847864907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 2 (v := 246747396079294259168331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 0 (v := 255011537424316138292299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 71 (v := 283345736321534009574475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 115 (v := 284526327942251420877899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 37 (v := 292790469287273300001867) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (280, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(11, 12)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (792, [(11, 12)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2576, [(8, 9)]), (2688, [(8, 9)]), (3584, [(8, 9)]), (3600, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 3747349355296752715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3747349355296752715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3747349355296752715 keys moves eq walked)
end FjordLeaf7x19
namespace FjordLeaf7x20
def keys : List Nat := [4035579731448464459, 1184627200448859767883, 2365218821166271071307, 3545810441883682374731, 4726402062601093678155, 5906993683318504981579, 7087585304035916285003, 8268176924753327588427, 9448768545470738891851, 11809951786905561498699, 14171135028340384105547, 16532318269775206712395, 18893501511210029319243, 20074093131927440622667, 23615867994079674532939, 24796459614797085836363, 28338234476949319746635, 33060600959818964960331, 56672433374167191028811, 57853024994884602332235, 61394799857036836242507, 62575391477754247545931, 66117166339906481456203, 70839532822776126669899, 75561899305645771883595, 76742490926363183187019, 77923082547080594490443, 79103674167798005793867, 80284265788515417097291, 81464857409232828400715, 82645449029950239704139, 85006632271385062310987, 87367815512819884917835, 89728998754254707524683, 92090181995689530131531, 94451365237124352738379, 95631956857841764041803, 99173731719993997952075, 100354323340711409255499, 103896098202863643165771, 108618464685733288379467, 132230297100081514447947, 133410888720798925751371, 136952663582951159661643, 138133255203668570965067, 141675030065820804875339, 146397396548690450089035, 151119763031560095302731, 160564495997299385730123, 170009228963038676157515, 179453961928777966584907, 207788160825995837867083, 217232893791735128294475, 226677626757474418721867, 236122359723213709149259, 245567092688952999576651, 255011825654692290004043, 283346024551910161286219, 292790757517649451713611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 127 (v := 4035579731448464459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 110 (v := 1184627200448859767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 46 (v := 2365218821166271071307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 155 (v := 3545810441883682374731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 155 (v := 4726402062601093678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 136 (v := 5906993683318504981579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 59 (v := 7087585304035916285003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 66 (v := 8268176924753327588427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 76 (v := 9448768545470738891851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 46 (v := 11809951786905561498699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 12 (v := 14171135028340384105547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 95 (v := 16532318269775206712395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 32 (v := 18893501511210029319243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 72 (v := 20074093131927440622667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 73 (v := 23615867994079674532939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 148 (v := 24796459614797085836363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 102 (v := 28338234476949319746635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 11 (v := 33060600959818964960331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 97 (v := 56672433374167191028811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 43 (v := 57853024994884602332235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 85 (v := 61394799857036836242507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 156 (v := 62575391477754247545931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 86 (v := 66117166339906481456203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 74 (v := 70839532822776126669899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 10 (v := 75561899305645771883595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 46 (v := 76742490926363183187019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 178 (v := 77923082547080594490443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 3 (v := 79103674167798005793867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 165 (v := 80284265788515417097291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 131 (v := 81464857409232828400715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 41 (v := 82645449029950239704139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 91 (v := 85006632271385062310987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 158 (v := 87367815512819884917835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 42 (v := 89728998754254707524683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 156 (v := 92090181995689530131531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 14 (v := 94451365237124352738379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 4 (v := 95631956857841764041803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 145 (v := 99173731719993997952075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 132 (v := 100354323340711409255499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 41 (v := 103896098202863643165771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 134 (v := 108618464685733288379467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 121 (v := 132230297100081514447947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 74 (v := 133410888720798925751371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 133 (v := 136952663582951159661643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 33 (v := 138133255203668570965067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 137 (v := 141675030065820804875339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 16 (v := 146397396548690450089035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 53 (v := 151119763031560095302731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 36 (v := 160564495997299385730123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 152 (v := 170009228963038676157515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 126 (v := 179453961928777966584907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 7 (v := 207788160825995837867083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 140 (v := 217232893791735128294475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 113 (v := 226677626757474418721867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 94 (v := 236122359723213709149259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 103 (v := 245567092688952999576651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 6 (v := 255011825654692290004043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 72 (v := 283346024551910161286219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 41 (v := 292790757517649451713611) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1136, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 4035579731448464459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4035579731448464459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4035579731448464459 keys moves eq walked)
end FjordLeaf7x20
