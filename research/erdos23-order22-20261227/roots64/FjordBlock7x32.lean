import Batch005
import Batch012
import Batch015
import Batch018
import Batch021
import Batch022
import Batch025
import Batch027
import Batch032
import Batch036
import Batch038
import Batch039
import Batch042
import Batch044
import Batch045
import Batch050
import Batch059
import Batch064
import Batch068
import Batch074
import Batch078
import Batch080
import Batch081
import Batch088
import Batch090
import Batch091
import Batch096
import Batch106
import Batch114
import Batch119
import Batch120
import Batch121
import Batch128
import Batch129
import Batch131
import Batch132
import Batch138
import Batch145
import Batch149
import Batch150
import Batch151
import Batch153
import Batch154
import Batch156
import Batch160
import Batch166
import Batch173
import Batch175
import Batch177
import Batch180
import Batch184
import Batch185
import Batch186
import Batch188
import Batch192
import Batch193
import Batch194
import Batch197
import Batch200
import Batch203
import Batch204
import Batch206
import Batch209
import Batch213
import Batch216
import Batch219
import Batch220
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch233
import Batch243
import Batch256
import Batch260
import Batch284
import Batch285
import Batch295
import Batch305
import Batch309
import Batch314
import Batch315
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x31
def keys : List Nat := [12106030263696393291, 1192697650981107696715, 2373289271698519000139, 4734472513133341606987, 5915064133850752910411, 7095655754568164213835, 9456838996002986820683, 11818022237437809427531, 14179205478872632034379, 16540388720307454641227, 18901571961742277248075, 20082163582459688551499, 23623938444611922461771, 24804530065329333765195, 28346304927481567675467, 33068671410351212889163, 37791037893220858102859, 38971629513938269406283, 42513404376090503316555, 43693995996807914619979, 47235770858960148530251, 51958137341829793743947, 56680503824699438957643, 57861095445416850261067, 61402870307569084171339, 66125236790438729385035, 70847603273308374598731, 75569969756178019812427, 76750561376895431115851, 77931152997612842419275, 80292336239047665026123, 81472927859765076329547, 82653519480482487632971, 85014702721917310239819, 87375885963352132846667, 89737069204786955453515, 92098252446221778060363, 94459435687656600667211, 95640027308374011970635, 99181802170526245880907, 103904168653395891094603, 108626535136265536308299, 113348901619135181521995, 114529493239852592825419, 118071268102004826735691, 122793634584874471949387, 127516001067744117163083, 132238367550613762376779, 133418959171331173680203, 136960734033483407590475, 141683100516353052804171, 146405466999222698017867, 151127833482092343231563, 153489016723527165838411, 160572566447831633658955, 162933749689266456265803, 188906765345049504941131, 198351498310788795368523, 226685697208006666650699, 229046880449441489257547, 236130430173745957078091, 238491613415180779684939, 264464629070963828360267, 273909362036703118787659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 72 (v := 12106030263696393291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 164 (v := 1192697650981107696715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 178 (v := 2373289271698519000139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 98 (v := 4734472513133341606987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 87 (v := 5915064133850752910411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 62 (v := 7095655754568164213835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 19 (v := 9456838996002986820683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 57 (v := 11818022237437809427531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 165 (v := 14179205478872632034379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 184 (v := 16540388720307454641227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 80 (v := 18901571961742277248075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 33 (v := 20082163582459688551499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 103 (v := 23623938444611922461771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 32 (v := 24804530065329333765195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 129 (v := 28346304927481567675467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 78 (v := 33068671410351212889163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 22 (v := 37791037893220858102859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 90 (v := 38971629513938269406283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 186 (v := 42513404376090503316555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 45 (v := 43693995996807914619979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 24 (v := 47235770858960148530251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 126 (v := 51958137341829793743947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 49 (v := 56680503824699438957643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 62 (v := 57861095445416850261067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 163 (v := 61402870307569084171339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 168 (v := 66125236790438729385035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 116 (v := 70847603273308374598731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 53 (v := 75569969756178019812427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 14 (v := 76750561376895431115851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 112 (v := 77931152997612842419275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 56 (v := 80292336239047665026123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 31 (v := 81472927859765076329547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 111 (v := 82653519480482487632971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 29 (v := 85014702721917310239819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 1 (v := 87375885963352132846667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 95 (v := 89737069204786955453515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 170 (v := 92098252446221778060363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 60 (v := 94459435687656600667211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 63 (v := 95640027308374011970635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 84 (v := 99181802170526245880907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 122 (v := 103904168653395891094603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 169 (v := 108626535136265536308299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 119 (v := 113348901619135181521995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 140 (v := 114529493239852592825419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 18 (v := 118071268102004826735691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 157 (v := 122793634584874471949387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 180 (v := 127516001067744117163083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 169 (v := 132238367550613762376779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 78 (v := 133418959171331173680203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 164 (v := 136960734033483407590475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 173 (v := 141683100516353052804171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 45 (v := 146405466999222698017867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 166 (v := 151127833482092343231563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 32 (v := 153489016723527165838411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 11 (v := 160572566447831633658955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 16 (v := 162933749689266456265803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 185 (v := 188906765345049504941131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 0 (v := 198351498310788795368523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 144 (v := 226685697208006666650699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 131 (v := 229046880449441489257547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 151 (v := 236130430173745957078091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 147 (v := 238491613415180779684939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 87 (v := 264464629070963828360267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 178 (v := 273909362036703118787659) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1136, [(11, 12)]), (1360, [(11, 12)]), (1616, [(8, 9), (11, 12)]), (1872, [(11, 12)])]
theorem walked : RowMask.check 12106030263696393291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12106030263696393291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12106030263696393291 keys moves eq walked)
end FjordLeaf7x31
namespace FjordLeaf7x32
def keys : List Nat := [12394260639848105035, 602690070998553756747, 1192985881357259408459, 1783281691715965060171, 2373577502074670711883, 2963873312433376363595, 3554169122792082015307, 4734760743509493318731, 5325056553868198970443, 5915352364226904622155, 6505648174585610273867, 7095943984944315925579, 7686239795303021577291, 8276535605661727229003, 9457127226379138532427, 11818310467813961139275, 14179493709248783746123, 16540676950683606352971, 18901860192118428959819, 19492156002477134611531, 20082451812835840263243, 20672747623194545914955, 23624226674988074173515, 24214522485346779825227, 24804818295705485476939, 28346593157857719387211, 33068959640727364600907, 37791326123597009814603, 38381621933955715466315, 38971917744314421118027, 39562213554673126769739, 42513692606466655028299, 43103988416825360680011, 43694284227184066331723, 44284580037542771983435, 47236059089336300241995, 51958425572205945455691, 56680792055075590669387, 57271087865434296321099, 57861383675793001972811, 58451679486151707624523, 61403158537945235883083, 61993454348303941534795, 62583750158662647186507, 66125525020814881096779, 70847891503684526310475, 75570257986554171524171, 76750849607271582827595, 77931441227988994131019, 79112032848706405434443, 80292624469423816737867, 81473216090141228041291, 82653807710858639344715, 83834399331576050648139, 85014990952293461951563, 87376174193728284558411, 89737357435163107165259, 92098540676597929772107, 94459723918032752378955, 95640315538750163682379, 99182090400902397592651, 100362682021619808896075, 103904456883772042806347, 108626823366641688020043, 113349189849511333233739, 114529781470228744537163, 118071556332380978447435, 119252147953098389750859, 122793922815250623661131, 127516289298120268874827, 132238655780989914088523, 133419247401707325391947, 136961022263859559302219, 138141613884576970605643, 141683388746729204515915, 146405755229598849729611, 151128121712468494943307, 153489304953903317550155, 160572854678207785370699, 162934037919642607977547, 188907053575425656652875, 198351786541164947080267, 226685985438382818362443, 229047168679817640969291, 236130718404122108789835, 238491901645556931396683, 264464917301339980072011, 273909650267079270499403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 93 (v := 12394260639848105035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 99 (v := 602690070998553756747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 185 (v := 1192985881357259408459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 47 (v := 1783281691715965060171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 7 (v := 2373577502074670711883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 138 (v := 2963873312433376363595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 119 (v := 3554169122792082015307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 112 (v := 4734760743509493318731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 102 (v := 5325056553868198970443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 101 (v := 5915352364226904622155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 152 (v := 6505648174585610273867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 76 (v := 7095943984944315925579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 132 (v := 7686239795303021577291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 157 (v := 8276535605661727229003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 39 (v := 9457127226379138532427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 77 (v := 11818310467813961139275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 171 (v := 14179493709248783746123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 190 (v := 16540676950683606352971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 92 (v := 18901860192118428959819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 120 (v := 19492156002477134611531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 45 (v := 20082451812835840263243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 43 (v := 20672747623194545914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 108 (v := 23624226674988074173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 69 (v := 24214522485346779825227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 37 (v := 24804818295705485476939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 139 (v := 28346593157857719387211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 80 (v := 33068959640727364600907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 41 (v := 37791326123597009814603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 61 (v := 38381621933955715466315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 95 (v := 38971917744314421118027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 37 (v := 39562213554673126769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 7 (v := 42513692606466655028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 138 (v := 43103988416825360680011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 50 (v := 43694284227184066331723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 115 (v := 44284580037542771983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 38 (v := 47236059089336300241995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 129 (v := 51958425572205945455691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 54 (v := 56680792055075590669387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 180 (v := 57271087865434296321099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 65 (v := 57861383675793001972811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 133 (v := 58451679486151707624523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 166 (v := 61403158537945235883083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 123 (v := 61993454348303941534795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 168 (v := 62583750158662647186507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 171 (v := 66125525020814881096779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 118 (v := 70847891503684526310475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 73 (v := 75570257986554171524171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 32 (v := 76750849607271582827595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 118 (v := 77931441227988994131019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 31 (v := 79112032848706405434443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 69 (v := 80292624469423816737867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 43 (v := 81473216090141228041291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 113 (v := 82653807710858639344715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 85 (v := 83834399331576050648139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 36 (v := 85014990952293461951563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 3 (v := 87376174193728284558411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 97 (v := 89737357435163107165259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 171 (v := 92098540676597929772107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 70 (v := 94459723918032752378955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 70 (v := 95640315538750163682379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 88 (v := 99182090400902397592651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 164 (v := 100362682021619808896075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 125 (v := 103904456883772042806347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 171 (v := 108626823366641688020043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 132 (v := 113349189849511333233739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 142 (v := 114529781470228744537163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 25 (v := 118071556332380978447435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 90 (v := 119252147953098389750859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 162 (v := 122793922815250623661131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 181 (v := 127516289298120268874827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 171 (v := 132238655780989914088523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 79 (v := 133419247401707325391947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 165 (v := 136961022263859559302219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 37 (v := 138141613884576970605643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 174 (v := 141683388746729204515915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 46 (v := 146405755229598849729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 187 (v := 151128121712468494943307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 53 (v := 153489304953903317550155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 31 (v := 160572854678207785370699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 36 (v := 162934037919642607977547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 12 (v := 188907053575425656652875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 14 (v := 198351786541164947080267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 164 (v := 226685985438382818362443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 137 (v := 229047168679817640969291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 158 (v := 236130718404122108789835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 149 (v := 238491901645556931396683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 97 (v := 264464917301339980072011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 181 (v := 273909650267079270499403) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (120, [(11, 12)]), (344, [(1, 3), (2, 4), (5, 6), (8, 11), (9, 12)]), (856, [(11, 12)])]
theorem walked : RowMask.check 12394260639848105035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12394260639848105035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12394260639848105035 keys moves eq walked)
end FjordLeaf7x32
