import Batch005
import Batch015
import Batch021
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch049
import Batch050
import Batch059
import Batch113
import Batch114
import Batch123
import Batch128
import Batch129
import Batch133
import Batch137
import Batch138
import Batch143
import Batch166
import Batch173
import Batch180
import Batch184
import Batch213
import Batch219
import Batch233
import Batch243
import Batch248
import Batch255
import Batch256
import Batch260
import Batch284
import Batch285
import Batch288
import Batch291
import Batch294
import Batch295
import Batch296
import Batch305
import Batch311
import Batch324
import Batch326
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group12
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group21
import Group22
import Group23
import Group24
import Group25
import Group28
import Group29
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf6x18
def keys : List Nat := [10679461334489695307, 1191271082051900998731, 2371862702769312302155, 3552454323486723605579, 4733045944204134909003, 5913637564921546212427, 7094229185638957515851, 8274820806356368819275, 9455412427073780122699, 11816595668508602729547, 37789611324291651404875, 40150794565726474011723, 42511977807161296618571, 44873161048596119225419, 47234344290030941832267, 49595527531465764439115, 75568543187248813114443, 76749134807966224417867, 80290909670118458328139, 81471501290835869631563, 113347475050205974824011, 118069841533075620037707, 151126406913163136533579, 152306998533880547837003, 155848773396032781747275, 157029365016750193050699, 160571139878902426960971, 188905338776120298243147, 193627705258989943456843, 198350071741859588670539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 27 (v := 10679461334489695307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 36 (v := 1191271082051900998731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 17 (v := 2371862702769312302155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 6 (v := 3552454323486723605579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 63 (v := 4733045944204134909003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 32 (v := 5913637564921546212427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 86 (v := 7094229185638957515851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 49 (v := 8274820806356368819275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 88 (v := 9455412427073780122699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 81 (v := 11816595668508602729547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 83 (v := 37789611324291651404875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 68 (v := 40150794565726474011723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 31 (v := 42511977807161296618571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 88 (v := 44873161048596119225419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 27 (v := 47234344290030941832267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 70 (v := 49595527531465764439115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 60 (v := 75568543187248813114443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 22 (v := 76749134807966224417867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 3 (v := 80290909670118458328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 45 (v := 81471501290835869631563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 66 (v := 113347475050205974824011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 21 (v := 118069841533075620037707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 21 (v := 151126406913163136533579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 79 (v := 152306998533880547837003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 78 (v := 155848773396032781747275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 22 (v := 157029365016750193050699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 89 (v := 160571139878902426960971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 70 (v := 188905338776120298243147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 32 (v := 193627705258989943456843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 66 (v := 198350071741859588670539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (3072, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8), (8, 12), (9, 12)]), (3088, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8), (8, 12), (10, 12), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 10679461334489695307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10679461334489695307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10679461334489695307 keys moves eq walked)
end BirchLeaf6x18
namespace BirchLeaf6x19
def keys : List Nat := [10967691710641407051, 1191559312428052710475, 2372150933145464013899, 3552742553862875317323, 4733334174580286620747, 5913925795297697924171, 7094517416015109227595, 9455700657449931834443, 11816883898884754441291, 37789899554667803116619, 40151082796102625723467, 42512266037537448330315, 44873449278972270937163, 47234632520407093544011, 49595815761841916150859, 75568831417624964826187, 76749423038342376129611, 80291197900494610039883, 81471789521212021343307, 113347763280582126535755, 118070129763451771749451, 151126695143539288245323, 155849061626408933459019, 160571428109278578672715, 188905627006496449954891, 193627993489366095168587, 198350359972235740382283, 226684558869453611664459, 231406925352323256878155, 264463490732410773374027, 269185857215280418587723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 28 (v := 10967691710641407051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 155 (v := 1191559312428052710475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 168 (v := 2372150933145464013899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 113 (v := 3552742553862875317323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 67 (v := 4733334174580286620747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 80 (v := 5913925795297697924171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 54 (v := 7094517416015109227595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 173 (v := 9455700657449931834443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 48 (v := 11816883898884754441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 172 (v := 37789899554667803116619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 27 (v := 40151082796102625723467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 158 (v := 42512266037537448330315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 169 (v := 44873449278972270937163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 187 (v := 47234632520407093544011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 0 (v := 49595815761841916150859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 16 (v := 75568831417624964826187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 8 (v := 76749423038342376129611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 28 (v := 80291197900494610039883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 26 (v := 81471789521212021343307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 91 (v := 113347763280582126535755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 4 (v := 118070129763451771749451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 123 (v := 151126695143539288245323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 4 (v := 155849061626408933459019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 166 (v := 160571428109278578672715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 145 (v := 188905627006496449954891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 55 (v := 193627993489366095168587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 164 (v := 198350359972235740382283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 107 (v := 226684558869453611664459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 167 (v := 231406925352323256878155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 60 (v := 264463490732410773374027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 4 (v := 269185857215280418587723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10967691710641407051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10967691710641407051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10967691710641407051 keys moves eq walked)
end BirchLeaf6x19
namespace BirchLeaf6x20
def keys : List Nat := [11544152462944830539, 4733910635332590044235, 9456277118202235257931, 37790476015420106540107, 42512842498289751753803, 47235208981159396967499, 75569407878377268249675, 80291774361246913463371, 113348339741334429959243, 118070706224204075172939, 151127271604291591668811, 160572004570030882096203, 188906203467248753378379, 198350936432988043805771, 226685135330205915087947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 61 (v := 11544152462944830539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 87 (v := 4733910635332590044235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 9 (v := 9456277118202235257931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 11 (v := 37790476015420106540107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 176 (v := 42512842498289751753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 15 (v := 47235208981159396967499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 42 (v := 75569407878377268249675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 45 (v := 80291774361246913463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 115 (v := 113348339741334429959243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 14 (v := 118070706224204075172939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 155 (v := 151127271604291591668811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 1 (v := 160572004570030882096203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 174 (v := 188906203467248753378379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 183 (v := 198350936432988043805771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 133 (v := 226685135330205915087947) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (704, [(11, 12)]), (3584, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7), (9, 12)])]
theorem walked : RowMask.check 11544152462944830539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11544152462944830539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11544152462944830539 keys moves eq walked)
end BirchLeaf6x20
namespace BirchLeaf6x21
def keys : List Nat := [12120613215248254027, 1192712233932659557451, 2373303854650070860875, 4734487096084893467723, 5915078716802304771147, 7095670337519716074571, 9456853578954538681419, 11818036820389361288267, 37791052476172409963595, 40152235717607232570443, 42513418959042055177291, 44874602200476877784139, 47235785441911700390987, 49596968683346522997835, 75569984339129571673163, 76750575959846982976587, 80292350821999216886859, 81472942442716628190283, 113348916202086733382731, 118071282684956378596427, 151127848065043895092299, 153489031306478717699147, 160572581030783185519691, 162933764272218008126539, 188906779928001056801867, 191267963169435879408715, 198351512893740347229259, 200712696135175169836107, 226685711790958218511435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 86 (v := 12120613215248254027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 178 (v := 1192712233932659557451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 0 (v := 2373303854650070860875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 105 (v := 4734487096084893467723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 94 (v := 5915078716802304771147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 69 (v := 7095670337519716074571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 32 (v := 9456853578954538681419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 70 (v := 11818036820389361288267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 34 (v := 37791052476172409963595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 41 (v := 40152235717607232570443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 0 (v := 42513418959042055177291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 176 (v := 44874602200476877784139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 33 (v := 47235785441911700390987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 12 (v := 49596968683346522997835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 66 (v := 75569984339129571673163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 26 (v := 76750575959846982976587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 62 (v := 80292350821999216886859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 37 (v := 81472942442716628190283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 131 (v := 113348916202086733382731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 24 (v := 118071282684956378596427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 180 (v := 151127848065043895092299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 46 (v := 153489031306478717699147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 24 (v := 160572581030783185519691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 29 (v := 162933764272218008126539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 5 (v := 188906779928001056801867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 141 (v := 191267963169435879408715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 9 (v := 198351512893740347229259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 75 (v := 200712696135175169836107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 157 (v := 226685711790958218511435) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (736, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (3584, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7), (9, 12)])]
theorem walked : RowMask.check 12120613215248254027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12120613215248254027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12120613215248254027 keys moves eq walked)
end BirchLeaf6x21
namespace BirchLeaf6x22
def keys : List Nat := [12697073967551677515, 2373880315402374284363, 4735063556837196891211, 7096246798272019498059, 11818613281141664711755, 40152812178359535993931, 44875178661229181207627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 114 (v := 12697073967551677515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 28 (v := 2373880315402374284363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 125 (v := 4735063556837196891211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 91 (v := 7096246798272019498059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 94 (v := 11818613281141664711755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 57 (v := 40152812178359535993931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 188 (v := 44875178661229181207627) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(128, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(11, 12)]), (512, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (576, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (640, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (672, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (736, [(11, 12)]), (1024, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (1088, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (1536, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (1600, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (2048, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (2176, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (2560, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (2688, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (3072, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (3584, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)])]
theorem walked : RowMask.check 12697073967551677515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12697073967551677515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12697073967551677515 keys moves eq walked)
end BirchLeaf6x22
