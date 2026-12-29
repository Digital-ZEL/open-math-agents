import Batch008
import Batch023
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch065
import Batch069
import Batch076
import Batch084
import Batch089
import Batch093
import Batch098
import Batch103
import Batch106
import Batch107
import Batch116
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch152
import Batch154
import Batch155
import Batch157
import Batch159
import Batch160
import Batch161
import Batch168
import Batch169
import Batch181
import Batch189
import Batch193
import Batch194
import Batch198
import Batch203
import Batch207
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
import Batch225
import Batch227
import Batch228
import Batch236
import Batch249
import Batch268
import Batch307
import Batch308
import Batch312
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x48
def keys : List Nat := [25366033835571053643, 4747732516705216267339, 9470098999574861481035, 14192465482444506694731, 18914831965314151908427, 23637198448183797122123, 28359564931053442335819, 37804297896792732763211, 42526664379662377976907, 47249030862532023190603, 51971397345401668404299, 56693763828271313617995, 61416130311140958831691, 66138496794010604045387, 75583229759749894472779, 80305596242619539686475, 85027962725489184900171, 89750329208358830113867, 94472695691228475327563, 99195062174098120541259, 103917428656967765754955, 113362161622707056182347, 118084528105576701396043, 122806894588446346609739, 132251627554185637037131, 141696360519924927464523, 151141093485664217891915, 170030559417142798746699, 226698957211578541311051, 245588423143057122165835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 34 (v := 25366033835571053643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 35 (v := 4747732516705216267339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 189 (v := 9470098999574861481035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 117 (v := 14192465482444506694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 12 (v := 18914831965314151908427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 53 (v := 23637198448183797122123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 15 (v := 28359564931053442335819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 70 (v := 37804297896792732763211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 50 (v := 42526664379662377976907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 120 (v := 47249030862532023190603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 27 (v := 51971397345401668404299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 172 (v := 56693763828271313617995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 27 (v := 61416130311140958831691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 107 (v := 66138496794010604045387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 127 (v := 75583229759749894472779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 136 (v := 80305596242619539686475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 41 (v := 85027962725489184900171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 174 (v := 89750329208358830113867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 64 (v := 94472695691228475327563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 172 (v := 99195062174098120541259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 57 (v := 103917428656967765754955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 156 (v := 113362161622707056182347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 126 (v := 118084528105576701396043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 76 (v := 122806894588446346609739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 183 (v := 132251627554185637037131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 35 (v := 141696360519924927464523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 89 (v := 151141093485664217891915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 56 (v := 170030559417142798746699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 183 (v := 226698957211578541311051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 157 (v := 245588423143057122165835) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 25366033835571053643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25366033835571053643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25366033835571053643 keys moves eq walked)
end FjordLeaf6x48
namespace FjordLeaf6x49
def keys : List Nat := [26518955340177900619, 2387702196775000507467, 4748885438209823114315, 7110068679644645721163, 9471251921079468328011, 11832435162514290934859, 14193618403949113541707, 16554801645383936148555, 18915984886818758755403, 21277168128253581362251, 23638351369688403969099, 25999534611123226575947, 28360717852558049182795, 30721901093992871789643, 33083084335427694396491, 37805450818297339610187, 40166634059732162217035, 42527817301166984823883, 44889000542601807430731, 47250183784036630037579, 49611367025471452644427, 51972550266906275251275, 54333733508341097858123, 56694916749775920464971, 59056099991210743071819, 61417283232645565678667, 63778466474080388285515, 66139649715515210892363, 68500832956950033499211, 70862016198384856106059, 75584382681254501319755, 80306749164124146533451, 85029115646993791747147, 89751482129863436960843, 94473848612733082174539, 99196215095602727388235, 103918581578472372601931, 108640948061342017815627, 113363314544211663029323, 118085681027081308243019, 122808047509950953456715, 127530413992820598670411, 132252780475690243884107, 136975146958559889097803, 141697513441429534311499, 146419879924299179525195, 151142246407168824738891, 170031712338647405593675, 226700110133083148158027, 245589576064561729012811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 51 (v := 26518955340177900619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 128 (v := 2387702196775000507467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 45 (v := 4748885438209823114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 79 (v := 7110068679644645721163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 4 (v := 9471251921079468328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 90 (v := 11832435162514290934859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 121 (v := 14193618403949113541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 78 (v := 16554801645383936148555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 29 (v := 18915984886818758755403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 73 (v := 21277168128253581362251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 60 (v := 23638351369688403969099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 28 (v := 25999534611123226575947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 21 (v := 28360717852558049182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 143 (v := 30721901093992871789643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 175 (v := 33083084335427694396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 80 (v := 37805450818297339610187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 70 (v := 40166634059732162217035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 56 (v := 42527817301166984823883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 109 (v := 44889000542601807430731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 126 (v := 47250183784036630037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 159 (v := 49611367025471452644427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 31 (v := 51972550266906275251275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 125 (v := 54333733508341097858123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 178 (v := 56694916749775920464971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 122 (v := 59056099991210743071819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 32 (v := 61417283232645565678667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 103 (v := 63778466474080388285515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 112 (v := 66139649715515210892363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 104 (v := 68500832956950033499211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 185 (v := 70862016198384856106059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 139 (v := 75584382681254501319755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 145 (v := 80306749164124146533451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 46 (v := 85029115646993791747147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 178 (v := 89751482129863436960843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 76 (v := 94473848612733082174539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 179 (v := 99196215095602727388235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 62 (v := 103918581578472372601931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 41 (v := 108640948061342017815627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 160 (v := 113363314544211663029323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 129 (v := 118085681027081308243019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 78 (v := 122808047509950953456715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 30 (v := 127530413992820598670411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 185 (v := 132252780475690243884107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 170 (v := 136975146958559889097803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 38 (v := 141697513441429534311499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 79 (v := 146419879924299179525195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 103 (v := 151142246407168824738891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 70 (v := 170031712338647405593675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 2 (v := 226700110133083148158027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 166 (v := 245589576064561729012811) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(480, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 26518955340177900619 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26518955340177900619) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26518955340177900619 keys moves eq walked)
end FjordLeaf6x49
namespace FjordLeaf6x50
def keys : List Nat := [32283562863212135499, 9477016528602502562891, 28366482460081083417675, 37811215425820373845067, 47255948391559664272459, 66145414323038245127243, 75590147288777535554635, 85034880254516825982027, 103924346185995406836811, 113369079151734697264203, 122813812117473987691595, 151148011014691858973771, 226705874740606182392907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 122 (v := 32283562863212135499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 50 (v := 9477016528602502562891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 63 (v := 28366482460081083417675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 133 (v := 37811215425820373845067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 157 (v := 47255948391559664272459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 145 (v := 66145414323038245127243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 9 (v := 75590147288777535554635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 69 (v := 85034880254516825982027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 85 (v := 103924346185995406836811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 179 (v := 113369079151734697264203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 83 (v := 122813812117473987691595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 171 (v := 151148011014691858973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 60 (v := 226705874740606182392907) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 32283562863212135499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32283562863212135499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32283562863212135499 keys moves eq walked)
end FjordLeaf6x50
namespace FjordLeaf6x51
def keys : List Nat := [33436484367818982475, 2394619725802641589323, 4755802967237464196171, 9478169450107109409867, 11839352691541932016715, 14200535932976754623563, 28367635381585690264651, 30728818623020512871499, 33090001864455335478347, 37812368347324980692043, 40173551588759803298891, 42534734830194625905739, 47257101313064271119435, 49618284554499093726283, 51979467795933916333131, 66146567244542851974219, 68507750485977674581067, 70868933727412497187915, 75591300210282142401611, 80313666693151787615307, 85036033176021432829003, 89758399658891078042699, 103925499107500013683787, 108647865590369658897483, 113370232073239304111179, 118092598556108949324875, 122814965038978594538571, 127537331521848239752267, 141704430970457175393355, 146426797453326820607051, 151149163936196465820747, 155871530419066111034443, 226707027662110789239883, 231429394144980434453579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 134 (v := 33436484367818982475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 173 (v := 2394619725802641589323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 88 (v := 4755802967237464196171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 59 (v := 9478169450107109409867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 120 (v := 11839352691541932016715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 141 (v := 14200535932976754623563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 71 (v := 28367635381585690264651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 162 (v := 30728818623020512871499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 0 (v := 33090001864455335478347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 145 (v := 37812368347324980692043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 106 (v := 40173551588759803298891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 82 (v := 42534734830194625905739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 165 (v := 47257101313064271119435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 180 (v := 49618284554499093726283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 43 (v := 51979467795933916333131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 151 (v := 66146567244542851974219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 117 (v := 68507750485977674581067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 8 (v := 70868933727412497187915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 20 (v := 75591300210282142401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 183 (v := 80313666693151787615307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 76 (v := 85036033176021432829003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 2 (v := 89758399658891078042699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 92 (v := 103925499107500013683787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 56 (v := 108647865590369658897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 183 (v := 113370232073239304111179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 135 (v := 118092598556108949324875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 86 (v := 122814965038978594538571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 33 (v := 127537331521848239752267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 48 (v := 141704430970457175393355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 86 (v := 146426797453326820607051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 183 (v := 151149163936196465820747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 6 (v := 155871530419066111034443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 70 (v := 226707027662110789239883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 123 (v := 231429394144980434453579) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 33436484367818982475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33436484367818982475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33436484367818982475 keys moves eq walked)
end FjordLeaf6x51
