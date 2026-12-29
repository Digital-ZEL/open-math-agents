import Batch009
import Batch012
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch034
import Batch035
import Batch036
import Batch039
import Batch043
import Batch044
import Batch046
import Batch052
import Batch060
import Batch066
import Batch069
import Batch076
import Batch077
import Batch078
import Batch080
import Batch081
import Batch089
import Batch090
import Batch091
import Batch098
import Batch107
import Batch150
import Batch151
import Batch154
import Batch155
import Batch157
import Batch161
import Batch169
import Batch173
import Batch176
import Batch177
import Batch182
import Batch184
import Batch186
import Batch189
import Batch192
import Batch194
import Batch195
import Batch198
import Batch200
import Batch204
import Batch205
import Batch207
import Batch210
import Batch225
import Batch226
import Batch227
import Batch228
import Batch237
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch257
import Batch260
import Batch262
import Batch268
import Batch269
import Batch270
import Batch273
import Batch277
import Batch280
import Batch298
import Batch299
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x51
def keys : List Nat := [38623224869653873739, 1219214845587065177163, 2399806466304476480587, 3580398087021887784011, 4760989707739299087435, 5941581328456710390859, 7122172949174121694283, 9483356190608944301131, 11844539432043766907979, 14205722673478589514827, 16566905914913412121675, 18928089156348234728523, 20108680777065646031947, 23650455639217879942219, 24831047259935291245643, 28372822122087525155915, 33095188604957170369611, 56707021019305396438091, 57887612640022807741515, 61429387502175041651787, 62609979122892452955211, 66151753985044686865483, 70874120467914332079179, 75596486950783977292875, 76777078571501388596299, 77957670192218799899723, 79138261812936211203147, 80318853433653622506571, 81499445054371033809995, 82680036675088445113419, 85041219916523267720267, 87402403157958090327115, 89763586399392912933963, 92124769640827735540811, 94485952882262558147659, 95666544502979969451083, 99208319365132203361355, 100388910985849614664779, 103930685848001848575051, 108653052330871493788747, 132264884745219719857227, 133445476365937131160651, 136987251228089365070923, 138167842848806776374347, 141709617710959010284619, 146431984193828655498315, 151154350676698300712011, 155876717159567945925707, 160599083642437591139403, 165321450125307236353099, 170043816608176881566795, 174766183091046526780491, 179488549573916171994187, 184210916056785817207883, 207822748471134043276363, 212545114954003688490059, 217267481436873333703755, 221989847919742978917451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 85 (v := 38623224869653873739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 65 (v := 1219214845587065177163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 65 (v := 2399806466304476480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 77 (v := 3580398087021887784011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 172 (v := 4760989707739299087435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 45 (v := 5941581328456710390859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 155 (v := 7122172949174121694283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 129 (v := 9483356190608944301131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 164 (v := 11844539432043766907979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 2 (v := 14205722673478589514827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 121 (v := 16566905914913412121675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 158 (v := 18928089156348234728523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 145 (v := 20108680777065646031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 135 (v := 23650455639217879942219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 93 (v := 24831047259935291245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 133 (v := 28372822122087525155915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 40 (v := 33095188604957170369611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 68 (v := 56707021019305396438091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 114 (v := 57887612640022807741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 71 (v := 61429387502175041651787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 2 (v := 62609979122892452955211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 181 (v := 66151753985044686865483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 33 (v := 70874120467914332079179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 122 (v := 75596486950783977292875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 167 (v := 76777078571501388596299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 74 (v := 77957670192218799899723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 50 (v := 79138261812936211203147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 54 (v := 80318853433653622506571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 107 (v := 81499445054371033809995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 2 (v := 82680036675088445113419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 124 (v := 85041219916523267720267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 58 (v := 87402403157958090327115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 33 (v := 89763586399392912933963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 7 (v := 92124769640827735540811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 148 (v := 94485952882262558147659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 115 (v := 95666544502979969451083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 35 (v := 99208319365132203361355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 190 (v := 100388910985849614664779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 133 (v := 103930685848001848575051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 83 (v := 108653052330871493788747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 12 (v := 132264884745219719857227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 86 (v := 133445476365937131160651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 184 (v := 136987251228089365070923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 43 (v := 138167842848806776374347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 69 (v := 141709617710959010284619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 100 (v := 146431984193828655498315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 129 (v := 151154350676698300712011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 76 (v := 155876717159567945925707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 105 (v := 160599083642437591139403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 157 (v := 165321450125307236353099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 132 (v := 170043816608176881566795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 145 (v := 174766183091046526780491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 126 (v := 179488549573916171994187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 74 (v := 184210916056785817207883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 117 (v := 207822748471134043276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 150 (v := 212545114954003688490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 163 (v := 217267481436873333703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 116 (v := 221989847919742978917451) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1136, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)])]
theorem walked : RowMask.check 38623224869653873739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38623224869653873739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38623224869653873739 keys moves eq walked)
end FjordLeaf7x51
namespace FjordLeaf7x52
def keys : List Nat := [39199685621957297227, 4761566168491602510923, 9483932651361247724619, 18928665617100538152011, 28373398582839828579403, 56707597480057699861579, 66152330445796990288971, 75597063411536280716363, 80319429894405925930059, 85041796377275571143755, 94486529343014861571147, 103931262308754151998539, 132265461205972023280715, 141710194171711313708107, 151154927137450604135499, 160599660103189894562891, 170044393068929184990283, 179489126034668475417675, 207823324931886346699851, 217268057897625637127243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 97 (v := 39199685621957297227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 182 (v := 4761566168491602510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 135 (v := 9483932651361247724619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 167 (v := 18928665617100538152011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 138 (v := 28373398582839828579403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 73 (v := 56707597480057699861579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 182 (v := 66152330445796990288971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 131 (v := 75597063411536280716363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 62 (v := 80319429894405925930059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 127 (v := 85041796377275571143755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 154 (v := 94486529343014861571147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 135 (v := 103931262308754151998539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 14 (v := 132265461205972023280715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 70 (v := 141710194171711313708107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 140 (v := 151154927137450604135499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 111 (v := 160599660103189894562891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 141 (v := 170044393068929184990283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 131 (v := 179489126034668475417675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 120 (v := 207823324931886346699851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 164 (v := 217268057897625637127243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (512, [(8, 9)]), (576, [(11, 12)]), (640, [(8, 9)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1536, [(8, 9)]), (1600, [(11, 12)]), (1664, [(8, 9)]), (1728, [(11, 12)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2560, [(8, 9)]), (2688, [(8, 9)])]
theorem walked : RowMask.check 39199685621957297227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39199685621957297227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39199685621957297227 keys moves eq walked)
end FjordLeaf7x52
namespace FjordLeaf7x53
def keys : List Nat := [39343800810033153099, 629639611168738804811, 1219935421527444456523, 1810231231886150108235, 2400527042244855759947, 2990822852603561411659, 3581118662962267063371, 4171414473320972715083, 4761710283679678366795, 5352006094038384018507, 5942301904397089670219, 6532597714755795321931, 7122893525114500973643, 7713189335473206625355, 8303485145831912277067, 9484076766549323580491, 11845260007984146187339, 14206443249418968794187, 16567626490853791401035, 18928809732288614007883, 19519105542647319659595, 20109401353006025311307, 20699697163364730963019, 23651176215158259221579, 24241472025516964873291, 24831767835875670525003, 25422063646234376176715, 28373542698027904435275, 33095909180897549648971, 56707741595245775717451, 57298037405604481369163, 57888333215963187020875, 58478629026321892672587, 61430108078115420931147, 62020403888474126582859, 62610699698832832234571, 63200995509191537886283, 66152474560985066144843, 70874841043854711358539, 75597207526724356572235, 76777799147441767875659, 77958390768159179179083, 79138982388876590482507, 80319574009594001785931, 81500165630311413089355, 82680757251028824392779, 83861348871746235696203, 85041940492463646999627, 87403123733898469606475, 89764306975333292213323, 92125490216768114820171, 94486673458202937427019, 95667265078920348730443, 99209039941072582640715, 100389631561789993944139, 103931406423942227854411, 108653772906811873068107, 132265605321160099136587, 133446196941877510440011, 136987971804029744350283, 138168563424747155653707, 141710338286899389563979, 146432704769769034777675, 151155071252638679991371, 151745367062997385643083, 152335662873356091294795, 152925958683714796946507, 153516254494073502598219, 154106550304432208249931, 154696846114790913901643, 155287141925149619553355, 160599804218377970418763, 162960987459812793025611, 170044537184117260846155, 170634832994475966497867, 171225128804834672149579, 171815424615193377801291, 179489270149856551273547, 207823469047074422555723, 208413764857433128207435, 209004060667791833859147, 209594356478150539510859, 217268202012813712983115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 132 (v := 39343800810033153099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 190 (v := 629639611168738804811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 73 (v := 1219935421527444456523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 61 (v := 1810231231886150108235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 69 (v := 2400527042244855759947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 170 (v := 2990822852603561411659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 82 (v := 3581118662962267063371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 143 (v := 4171414473320972715083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 22 (v := 4761710283679678366795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 129 (v := 5352006094038384018507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 53 (v := 5942301904397089670219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 158 (v := 6532597714755795321931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 159 (v := 7122893525114500973643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 145 (v := 7713189335473206625355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 52 (v := 8303485145831912277067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 167 (v := 9484076766549323580491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 166 (v := 11845260007984146187339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 8 (v := 14206443249418968794187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 123 (v := 16567626490853791401035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 3 (v := 18928809732288614007883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 152 (v := 19519105542647319659595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 149 (v := 20109401353006025311307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 48 (v := 20699697163364730963019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 142 (v := 23651176215158259221579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 77 (v := 24241472025516964873291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 98 (v := 24831767835875670525003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 128 (v := 25422063646234376176715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 162 (v := 28373542698027904435275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 42 (v := 33095909180897549648971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 83 (v := 56707741595245775717451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 6 (v := 57298037405604481369163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 115 (v := 57888333215963187020875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 138 (v := 58478629026321892672587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 74 (v := 61430108078115420931147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 130 (v := 62020403888474126582859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 3 (v := 62610699698832832234571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 17 (v := 63200995509191537886283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 189 (v := 66152474560985066144843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 34 (v := 70874841043854711358539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 152 (v := 75597207526724356572235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 173 (v := 76777799147441767875659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 78 (v := 77958390768159179179083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 55 (v := 79138982388876590482507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 79 (v := 80319574009594001785931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 113 (v := 81500165630311413089355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 6 (v := 82680757251028824392779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 96 (v := 83861348871746235696203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 142 (v := 85041940492463646999627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 59 (v := 87403123733898469606475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 35 (v := 89764306975333292213323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 9 (v := 92125490216768114820171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 165 (v := 94486673458202937427019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 118 (v := 95667265078920348730443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 39 (v := 99209039941072582640715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 1 (v := 100389631561789993944139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 144 (v := 103931406423942227854411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 84 (v := 108653772906811873068107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 16 (v := 132265605321160099136587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 87 (v := 133446196941877510440011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 186 (v := 136987971804029744350283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 44 (v := 138168563424747155653707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 73 (v := 141710338286899389563979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 101 (v := 146432704769769034777675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 174 (v := 151155071252638679991371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 181 (v := 151745367062997385643083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 74 (v := 152335662873356091294795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 112 (v := 152925958683714796946507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 32 (v := 153516254494073502598219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 148 (v := 154106550304432208249931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 100 (v := 154696846114790913901643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 120 (v := 155287141925149619553355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 142 (v := 160599804218377970418763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 118 (v := 162960987459812793025611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 168 (v := 170044537184117260846155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 133 (v := 170634832994475966497867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 51 (v := 171225128804834672149579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 63 (v := 171815424615193377801291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 153 (v := 179489270149856551273547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 130 (v := 207823469047074422555723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 172 (v := 208413764857433128207435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 2 (v := 209004060667791833859147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 10 (v := 209594356478150539510859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 171 (v := 217268202012813712983115) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1028, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1060, [(11, 12)]), (1076, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1124, [(11, 12)]), (1140, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2568, [(8, 9)]), (2576, [(8, 9)]), (2584, [(8, 9)]), (2688, [(8, 9)])]
theorem walked : RowMask.check 39343800810033153099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39343800810033153099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39343800810033153099 keys moves eq walked)
end FjordLeaf7x53
