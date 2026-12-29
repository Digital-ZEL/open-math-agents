import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch032
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch073
import Batch079
import Batch080
import Batch082
import Batch083
import Batch085
import Batch087
import Batch088
import Batch090
import Batch091
import Batch092
import Batch093
import Batch096
import Batch102
import Batch112
import Batch113
import Batch122
import Batch128
import Batch133
import Batch137
import Batch142
import Batch164
import Batch165
import Batch172
import Batch179
import Batch183
import Batch184
import Batch212
import Batch213
import Batch218
import Batch232
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch259
import Batch260
import Batch266
import Batch270
import Batch273
import Batch274
import Batch283
import Batch284
import Batch288
import Batch290
import Batch291
import Batch292
import Batch294
import Batch296
import Batch304
import Batch305
import Batch308
import Batch311
import Batch324
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf7x13
def keys : List Nat := [6067775314988565579, 1186659396032399869003, 2367251016749811172427, 3547842637467222475851, 4728434258184633779275, 5909025878902045082699, 7089617499619456386123, 8270209120336867689547, 18895533706793569420363, 20076125327510980723787, 21256716948228392027211, 22437308568945803330635, 23617900189663214634059, 24798491810380625937483, 25979083431098037240907, 27159675051815448544331, 37784999638272150275147, 40146182879706972881995, 42507366121141795488843, 44868549362576618095691, 75563931501229311984715, 76744523121946723288139, 80286297984098957198411, 81466889604816368501835, 113342863364186473694283, 118065229847056118907979, 151121795227143635403851, 152302386847861046707275, 155844161710013280617547, 157024753330730691920971, 170011261158622216258635, 171191852779339627562059, 174733627641491861472331, 175914219262209272775755, 188900727090100797113419, 193623093572970442327115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 116 (v := 6067775314988565579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 12 (v := 1186659396032399869003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 165 (v := 2367251016749811172427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 26 (v := 3547842637467222475851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 91 (v := 4728434258184633779275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 9 (v := 5909025878902045082699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 135 (v := 7089617499619456386123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 121 (v := 8270209120336867689547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 3 (v := 18895533706793569420363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 132 (v := 20076125327510980723787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 135 (v := 21256716948228392027211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 130 (v := 22437308568945803330635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 170 (v := 23617900189663214634059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 178 (v := 24798491810380625937483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 101 (v := 25979083431098037240907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 127 (v := 27159675051815448544331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 111 (v := 37784999638272150275147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 104 (v := 40146182879706972881995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 10 (v := 42507366121141795488843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 106 (v := 44868549362576618095691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 163 (v := 75563931501229311984715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 108 (v := 76744523121946723288139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 81 (v := 80286297984098957198411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 176 (v := 81466889604816368501835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 116 (v := 113342863364186473694283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 110 (v := 118065229847056118907979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 37 (v := 151121795227143635403851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 130 (v := 152302386847861046707275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 70 (v := 155844161710013280617547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 71 (v := 157024753330730691920971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 121 (v := 170011261158622216258635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 12 (v := 171191852779339627562059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 15 (v := 174733627641491861472331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 33 (v := 175914219262209272775755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 96 (v := 188900727090100797113419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 143 (v := 193623093572970442327115) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 8), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 8), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 12), (8, 12), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6067775314988565579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6067775314988565579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6067775314988565579 keys moves eq walked)
end CedarLeaf7x13
namespace CedarLeaf7x14
def keys : List Nat := [9238309452657394763, 18898704240931238249547, 37788170172409819104331, 75567102035366980813899, 113346033898324142523467, 151124965761281304233035, 188903897624238465942603, 226682829487195627652171, 264461761350152789361739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 87 (v := 9238309452657394763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 150 (v := 18898704240931238249547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 52 (v := 37788170172409819104331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 97 (v := 75567102035366980813899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 17 (v := 113346033898324142523467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 189 (v := 151124965761281304233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 34 (v := 188903897624238465942603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 191 (v := 226682829487195627652171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 0 (v := 264461761350152789361739) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 9238309452657394763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9238309452657394763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9238309452657394763 keys moves eq walked)
end CedarLeaf7x14
namespace CedarLeaf7x15
def keys : List Nat := [9526539828809106507, 1190118160546220409931, 2370709781263631713355, 3551301401981043016779, 4731893022698454320203, 5912484643415865623627, 7093076264133276927051, 8273667884850688230475, 9454259505568099533899, 11815442747002922140747, 18898992471307389961291, 20079584092024801264715, 21260175712742212568139, 22440767333459623871563, 23621358954177035174987, 24801950574894446478411, 25982542195611857781835, 27163133816329269085259, 28343725437046680388683, 30704908678481502995531, 37788458402785970816075, 40149641644220793422923, 42510824885655616029771, 44872008127090438636619, 47233191368525261243467, 49594374609960083850315, 75567390265743132525643, 76747981886460543829067, 80289756748612777739339, 81470348369330189042763, 113346322128700294235211, 151125253991657455944779, 152305845612374867248203, 153486437233092278551627, 154667028853809689855051, 155847620474527101158475, 157028212095244512461899, 158208803715961923765323, 159389395336679335068747, 160569986957396746372171, 162931170198831568979019, 188904185854614617654347, 191265369096049440261195, 198348918820353908081739, 200710102061788730688587, 226683117717571779363915, 227863709338289190667339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 113 (v := 9526539828809106507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 89 (v := 1190118160546220409931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 68 (v := 2370709781263631713355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 78 (v := 3551301401981043016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 169 (v := 4731893022698454320203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 49 (v := 5912484643415865623627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 0 (v := 7093076264133276927051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 140 (v := 8273667884850688230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 85 (v := 9454259505568099533899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 184 (v := 11815442747002922140747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 169 (v := 18898992471307389961291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 184 (v := 20079584092024801264715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 24 (v := 21260175712742212568139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 163 (v := 22440767333459623871563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 39 (v := 23621358954177035174987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 16 (v := 24801950574894446478411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 137 (v := 25982542195611857781835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 134 (v := 27163133816329269085259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 50 (v := 28343725437046680388683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 151 (v := 30704908678481502995531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 76 (v := 37788458402785970816075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 161 (v := 40149641644220793422923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 78 (v := 42510824885655616029771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 140 (v := 44872008127090438636619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 121 (v := 47233191368525261243467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 163 (v := 49594374609960083850315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 120 (v := 75567390265743132525643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 155 (v := 76747981886460543829067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 143 (v := 80289756748612777739339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 7 (v := 81470348369330189042763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 28 (v := 113346322128700294235211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 21 (v := 151125253991657455944779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 151 (v := 152305845612374867248203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 179 (v := 153486437233092278551627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 37 (v := 154667028853809689855051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 108 (v := 155847620474527101158475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 85 (v := 157028212095244512461899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 136 (v := 158208803715961923765323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 189 (v := 159389395336679335068747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 82 (v := 160569986957396746372171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 172 (v := 162931170198831568979019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 57 (v := 188904185854614617654347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 107 (v := 191265369096049440261195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 102 (v := 198348918820353908081739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 49 (v := 200710102061788730688587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 21 (v := 226683117717571779363915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 176 (v := 227863709338289190667339) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 11), (5, 6), (6, 12), (7, 8), (8, 11), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (2656, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (2752, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (2784, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 9), (5, 6), (6, 12), (7, 8), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 9), (5, 6), (6, 12), (7, 8), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9526539828809106507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9526539828809106507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9526539828809106507 keys moves eq walked)
end CedarLeaf7x15
namespace CedarLeaf7x16
def keys : List Nat := [9814770204960818251, 1190406390922372121675, 2370998011639783425099, 4732181253074606031947, 7093364494509428638795, 9454547735944251245643, 11815730977379073852491, 18899280701683541673035, 20079872322400952976459, 21260463943118364279883, 23621647184553186886731, 25982830425988009493579, 28344013667422832100427, 30705196908857654707275, 37788746633162122527819, 40149929874596945134667, 42511113116031767741515, 44872296357466590348363, 47233479598901412955211, 49594662840336235562059, 75567678496119284237387, 76748270116836695540811, 80290044978988929451083, 113346610359076445946955, 118068976841946091160651, 151125542222033607656523, 153486725463468430263371, 155847908704903252870219, 158209091946338075477067, 160570275187772898083915, 162931458429207720690763, 188904474084990769366091, 191265657326425591972939, 193626840567860414579787, 195988023809295237186635, 198349207050730059793483, 200710390292164882400331, 226683405947947931075659, 231405772430817576289355, 264462337810905092785227, 269184704293774737998923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 144 (v := 9814770204960818251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 117 (v := 1190406390922372121675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 99 (v := 2370998011639783425099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 2 (v := 4732181253074606031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 22 (v := 7093364494509428638795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 111 (v := 9454547735944251245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 14 (v := 11815730977379073852491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 188 (v := 18899280701683541673035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 6 (v := 20079872322400952976459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 39 (v := 21260463943118364279883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 52 (v := 23621647184553186886731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 144 (v := 25982830425988009493579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 64 (v := 28344013667422832100427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 161 (v := 30705196908857654707275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 105 (v := 37788746633162122527819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 178 (v := 40149929874596945134667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 102 (v := 42511113116031767741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 152 (v := 44872296357466590348363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 142 (v := 47233479598901412955211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 174 (v := 49594662840336235562059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 148 (v := 75567678496119284237387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 176 (v := 76748270116836695540811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 167 (v := 80290044978988929451083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 49 (v := 113346610359076445946955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 167 (v := 118068976841946091160651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 51 (v := 151125542222033607656523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 17 (v := 153486725463468430263371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 133 (v := 155847908704903252870219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 158 (v := 158209091946338075477067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 108 (v := 160570275187772898083915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 2 (v := 162931458429207720690763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 85 (v := 188904474084990769366091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 124 (v := 191265657326425591972939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 5 (v := 193626840567860414579787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 136 (v := 195988023809295237186635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 123 (v := 198349207050730059793483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 60 (v := 200710390292164882400331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 49 (v := 226683405947947931075659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 116 (v := 231405772430817576289355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 26 (v := 264462337810905092785227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 176 (v := 269184704293774737998923) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1104, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 9814770204960818251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9814770204960818251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9814770204960818251 keys moves eq walked)
end CedarLeaf7x16
