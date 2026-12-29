import Batch008
import Batch012
import Batch016
import Batch017
import Batch018
import Batch023
import Batch025
import Batch028
import Batch034
import Batch036
import Batch039
import Batch043
import Batch044
import Batch046
import Batch052
import Batch060
import Batch065
import Batch069
import Batch076
import Batch078
import Batch080
import Batch081
import Batch089
import Batch090
import Batch091
import Batch098
import Batch106
import Batch150
import Batch151
import Batch154
import Batch157
import Batch160
import Batch168
import Batch173
import Batch176
import Batch177
import Batch181
import Batch184
import Batch185
import Batch186
import Batch189
import Batch192
import Batch193
import Batch194
import Batch198
import Batch200
import Batch203
import Batch204
import Batch207
import Batch210
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch236
import Batch243
import Batch248
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch308
import Batch309
import Batch312
import Batch313
import Batch315
import Batch316
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x37
def keys : List Nat := [28246931328192250955, 1208838552045603554379, 2389430172763014857803, 4750613414197837464651, 7111796655632660071499, 9472979897067482678347, 11834163138502305285195, 14195346379937127892043, 16556529621371950498891, 18917712862806773105739, 20098304483524184409163, 23640079345676418319435, 28362445828546063533131, 33084812311415708746827, 56696644725763934815307, 57877236346481346118731, 61419011208633580029003, 66141377691503225242699, 70863744174372870456395, 75586110657242515670091, 76766702277959926973515, 77947293898677338276939, 80308477140112160883787, 82669660381546983490635, 85030843622981806097483, 87392026864416628704331, 89753210105851451311179, 92114393347286273918027, 94475576588721096524875, 95656168209438507828299, 99197943071590741738571, 103920309554460386952267, 108642676037330032165963, 132254508451678258234443, 136976874934547903448139, 141699241417417548661835, 146421607900287193875531, 151143974383156839089227, 153505157624591661696075, 155866340866026484302923, 158227524107461306909771, 160588707348896129516619, 162949890590330952123467, 165311073831765774730315, 167672257073200597337163, 226701838109071162508363, 229063021350505985115211, 231424204591940807722059, 233785387833375630328907, 236146571074810452935755, 238507754316245275542603, 240868937557680098149451, 243230120799114920756299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 82 (v := 28246931328192250955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 188 (v := 1208838552045603554379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 143 (v := 2389430172763014857803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 56 (v := 4750613414197837464651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 91 (v := 7111796655632660071499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 14 (v := 9472979897067482678347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 99 (v := 11834163138502305285195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 126 (v := 14195346379937127892043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 85 (v := 16556529621371950498891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 57 (v := 18917712862806773105739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 121 (v := 20098304483524184409163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 67 (v := 23640079345676418319435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 31 (v := 28362445828546063533131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 179 (v := 33084812311415708746827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 6 (v := 56696644725763934815307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 98 (v := 57877236346481346118731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 38 (v := 61419011208633580029003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 120 (v := 66141377691503225242699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 189 (v := 70863744174372870456395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 166 (v := 75586110657242515670091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 127 (v := 76766702277959926973515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 28 (v := 77947293898677338276939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 154 (v := 80308477140112160883787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 172 (v := 82669660381546983490635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 53 (v := 85030843622981806097483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 39 (v := 87392026864416628704331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 182 (v := 89753210105851451311179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 187 (v := 92114393347286273918027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 93 (v := 94475576588721096524875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 101 (v := 95656168209438507828299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 186 (v := 99197943071590741738571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 69 (v := 103920309554460386952267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 45 (v := 108642676037330032165963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 188 (v := 132254508451678258234443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 173 (v := 136976874934547903448139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 41 (v := 141699241417417548661835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 82 (v := 146421607900287193875531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 132 (v := 151143974383156839089227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 167 (v := 153505157624591661696075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 184 (v := 155866340866026484302923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 47 (v := 158227524107461306909771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 26 (v := 160588707348896129516619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 83 (v := 162949890590330952123467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 113 (v := 165311073831765774730315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 159 (v := 167672257073200597337163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 27 (v := 226701838109071162508363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 165 (v := 229063021350505985115211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 111 (v := 231424204591940807722059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 93 (v := 233785387833375630328907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 68 (v := 236146571074810452935755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 156 (v := 238507754316245275542603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 81 (v := 240868937557680098149451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 118 (v := 243230120799114920756299) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1360, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(11, 12)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1808, [(11, 12)]), (1872, [(11, 12)])]
theorem walked : RowMask.check 28246931328192250955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28246931328192250955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28246931328192250955 keys moves eq walked)
end FjordLeaf7x37
namespace FjordLeaf7x38
def keys : List Nat := [28535161704343962699, 618830972063049614411, 1209126782421755266123, 1799422592780460917835, 2389718403139166569547, 2980014213497872221259, 3570310023856577872971, 4750901644573989176395, 5341197454932694828107, 5931493265291400479819, 7112084886008811783243, 7702380696367517434955, 8292676506726223086667, 9473268127443634390091, 11834451368878456996939, 14195634610313279603787, 16556817851748102210635, 18918001093182924817483, 19508296903541630469195, 20098592713900336120907, 20688888524259041772619, 23640367576052570031179, 24230663386411275682891, 24820959196769981334603, 28362734058922215244875, 33085100541791860458571, 56696932956140086527051, 57287228766498792178763, 57877524576857497830475, 58467820387216203482187, 61419299439009731740747, 62009595249368437392459, 62599891059727143044171, 66141665921879376954443, 70864032404749022168139, 75586398887618667381835, 76766990508336078685259, 77947582129053489988683, 79128173749770901292107, 80308765370488312595531, 81489356991205723898955, 82669948611923135202379, 83850540232640546505803, 85031131853357957809227, 87392315094792780416075, 89753498336227603022923, 92114681577662425629771, 94475864819097248236619, 95656456439814659540043, 99198231301966893450315, 100378822922684304753739, 103920597784836538664011, 108642964267706183877707, 132254796682054409946187, 133435388302771821249611, 136977163164924055159883, 138157754785641466463307, 141699529647793700373579, 146421896130663345587275, 151144262613532990800971, 153505445854967813407819, 155866629096402636014667, 158227812337837458621515, 160588995579272281228363, 162950178820707103835211, 165311362062141926442059, 167672545303576749048907, 226702126339447314220107, 229063309580882136826955, 231424492822316959433803, 233785676063751782040651, 236146859305186604647499, 238508042546621427254347, 240869225788056249861195, 243230409029491072468043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 86 (v := 28535161704343962699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 170 (v := 618830972063049614411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 0 (v := 1209126782421755266123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 51 (v := 1799422592780460917835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 147 (v := 2389718403139166569547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 159 (v := 2980014213497872221259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 49 (v := 3570310023856577872971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 59 (v := 4750901644573989176395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 120 (v := 5341197454932694828107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 19 (v := 5931493265291400479819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 94 (v := 7112084886008811783243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 140 (v := 7702380696367517434955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 34 (v := 8292676506726223086667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 18 (v := 9473268127443634390091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 103 (v := 11834451368878456996939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 129 (v := 14195634610313279603787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 88 (v := 16556817851748102210635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 61 (v := 18918001093182924817483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 145 (v := 19508296903541630469195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 125 (v := 20098592713900336120907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 44 (v := 20688888524259041772619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 70 (v := 23640367576052570031179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 71 (v := 24230663386411275682891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 78 (v := 24820959196769981334603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 35 (v := 28362734058922215244875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 181 (v := 33085100541791860458571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 10 (v := 56696932956140086527051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 191 (v := 57287228766498792178763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 102 (v := 57877524576857497830475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 134 (v := 58467820387216203482187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 41 (v := 61419299439009731740747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 124 (v := 62009595249368437392459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 188 (v := 62599891059727143044171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 124 (v := 66141665921879376954443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 191 (v := 70864032404749022168139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 169 (v := 75586398887618667381835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 129 (v := 76766990508336078685259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 29 (v := 77947582129053489988683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 41 (v := 79128173749770901292107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 157 (v := 80308765370488312595531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 90 (v := 81489356991205723898955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 173 (v := 82669948611923135202379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 90 (v := 83850540232640546505803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 55 (v := 85031131853357957809227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 40 (v := 87392315094792780416075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 184 (v := 89753498336227603022923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 188 (v := 92114681577662425629771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 96 (v := 94475864819097248236619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 103 (v := 95656456439814659540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 189 (v := 99198231301966893450315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 180 (v := 100378822922684304753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 71 (v := 103920597784836538664011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 47 (v := 108642964267706183877707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 189 (v := 132254796682054409946187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 81 (v := 133435388302771821249611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 174 (v := 136977163164924055159883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 39 (v := 138157754785641466463307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 42 (v := 141699529647793700373579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 83 (v := 146421896130663345587275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 136 (v := 151144262613532990800971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 171 (v := 153505445854967813407819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 187 (v := 155866629096402636014667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 50 (v := 158227812337837458621515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 30 (v := 160588995579272281228363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 87 (v := 162950178820707103835211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 115 (v := 165311362062141926442059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 161 (v := 167672545303576749048907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 30 (v := 226702126339447314220107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 166 (v := 229063309580882136826955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 114 (v := 231424492822316959433803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 94 (v := 233785676063751782040651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 70 (v := 236146859305186604647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 157 (v := 238508042546621427254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 83 (v := 240869225788056249861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 119 (v := 243230409029491072468043) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)])]
theorem walked : RowMask.check 28535161704343962699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28535161704343962699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28535161704343962699 keys moves eq walked)
end FjordLeaf7x38
