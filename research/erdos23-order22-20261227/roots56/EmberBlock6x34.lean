import Batch007
import Batch012
import Batch016
import Batch023
import Batch028
import Batch033
import Batch034
import Batch038
import Batch039
import Batch043
import Batch046
import Batch051
import Batch060
import Batch065
import Batch069
import Batch075
import Batch078
import Batch080
import Batch089
import Batch091
import Batch097
import Batch115
import Batch116
import Batch119
import Batch120
import Batch124
import Batch125
import Batch130
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch149
import Batch150
import Batch151
import Batch154
import Batch157
import Batch168
import Batch173
import Batch181
import Batch184
import Batch198
import Batch200
import Batch203
import Batch204
import Batch235
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch256
import Batch257
import Batch260
import Batch267
import Batch268
import Batch270
import Batch273
import Batch274
import Batch277
import Batch307
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x30
def keys : List Nat := [21352973354859430987, 1201944594072270734411, 2382536214789682037835, 4743719456224504644683, 5924311076941915948107, 7104902697659327251531, 9466085939094149858379, 11827269180528972465227, 14188452421963795072075, 18910818904833440285771, 20091410525550851589195, 23633185387703085499467, 28355551870572730713163, 37800284836312021140555, 38980876457029432443979, 40161468077746843747403, 42522651319181666354251, 43703242939899077657675, 44883834560616488961099, 47245017802051311567947, 49606201043486134174795, 56689750767790601995339, 57870342388508013298763, 61412117250660247209035, 66134483733529892422731, 75579216699269182850123, 76759808319986594153547, 80301583182138828063819, 81482174802856239367243, 94468682630747763704907, 95649274251465175008331, 99191049113617408918603, 151137080425183506269259, 153498263666618328876107, 160581813390922796696651, 162942996632357619303499, 170026546356662087124043, 179471279322401377551435, 226694944151097829688395, 245584410082576410543179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 113 (v := 21352973354859430987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 143 (v := 1201944594072270734411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 50 (v := 2382536214789682037835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 162 (v := 4743719456224504644683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 187 (v := 5924311076941915948107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 29 (v := 7104902697659327251531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 102 (v := 9466085939094149858379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 29 (v := 11827269180528972465227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 88 (v := 14188452421963795072075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 102 (v := 18910818904833440285771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 94 (v := 20091410525550851589195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 4 (v := 23633185387703085499467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 146 (v := 28355551870572730713163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 176 (v := 37800284836312021140555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 156 (v := 38980876457029432443979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 15 (v := 40161468077746843747403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 4 (v := 42522651319181666354251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 84 (v := 43703242939899077657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 80 (v := 44883834560616488961099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 57 (v := 47245017802051311567947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 115 (v := 49606201043486134174795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 130 (v := 56689750767790601995339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 83 (v := 57870342388508013298763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 7 (v := 61412117250660247209035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 78 (v := 66134483733529892422731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 30 (v := 75579216699269182850123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 110 (v := 76759808319986594153547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 84 (v := 80301583182138828063819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 80 (v := 81482174802856239367243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 3 (v := 94468682630747763704907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 93 (v := 95649274251465175008331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 145 (v := 99191049113617408918603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 179 (v := 151137080425183506269259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 143 (v := 153498263666618328876107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 183 (v := 160581813390922796696651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 74 (v := 162942996632357619303499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 157 (v := 170026546356662087124043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 62 (v := 179471279322401377551435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 96 (v := 226694944151097829688395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 108 (v := 245584410082576410543179) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (3, 12), (5, 10), (8, 9)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 21352973354859430987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21352973354859430987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21352973354859430987 keys moves eq walked)
end EmberLeaf6x30
namespace EmberLeaf6x31
def keys : List Nat := [21929434107162854475, 2383112675541985461323, 4744295916976808068171, 7105479158411630675019, 9466662399846453281867, 11827845641281275888715, 14189028882716098495563, 18911395365585743709259, 23633761848455388922955, 28356128331325034136651, 37800861297064324564043, 40162044538499147170891, 42523227779933969777739, 44884411021368792384587, 47245594262803614991435, 49606777504238437598283, 56690327228542905418827, 61412693711412550632523, 66135060194282195846219, 75579793160021486273611, 80302159642891131487307, 94469259091500067128395, 99191625574369712342091, 151137656885935809692747, 160582389851675100120139, 170027122817414390547531, 179471855783153680974923, 226695520611850133111883, 245584986543328713966667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 135 (v := 21929434107162854475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 72 (v := 2383112675541985461323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 177 (v := 4744295916976808068171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 48 (v := 7105479158411630675019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 123 (v := 9466662399846453281867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 49 (v := 11827845641281275888715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 94 (v := 14189028882716098495563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 118 (v := 18911395365585743709259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 13 (v := 23633761848455388922955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 164 (v := 28356128331325034136651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 3 (v := 37800861297064324564043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 34 (v := 40162044538499147170891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 15 (v := 42523227779933969777739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 95 (v := 44884411021368792384587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 75 (v := 47245594262803614991435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 133 (v := 49606777504238437598283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 137 (v := 56690327228542905418827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 9 (v := 61412693711412550632523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 87 (v := 66135060194282195846219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 52 (v := 75579793160021486273611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 98 (v := 80302159642891131487307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 11 (v := 94469259091500067128395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 148 (v := 99191625574369712342091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 7 (v := 151137656885935809692747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 10 (v := 160582389851675100120139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 172 (v := 170027122817414390547531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 77 (v := 179471855783153680974923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 118 (v := 226695520611850133111883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 116 (v := 245584986543328713966667) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 21929434107162854475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21929434107162854475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21929434107162854475 keys moves eq walked)
end EmberLeaf6x31
namespace EmberLeaf6x32
def keys : List Nat := [22505894859466277963, 2383689136294288884811, 4744872377729111491659, 7106055619163934098507, 14189605343468401919051, 16550788584903224525899, 18911971826338047132747, 23634338309207692346443, 37801437757816627987531, 40162620999251450594379, 42523804240686273201227, 44884987482121095808075, 56690903689295208842315, 61413270172164854056011, 75580369620773789697099, 80302736103643434910795, 94469835552252370551883, 99192202035122015765579, 226696097072602436535371, 245585563004081017390155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 148 (v := 22505894859466277963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 84 (v := 2383689136294288884811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 186 (v := 4744872377729111491659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 59 (v := 7106055619163934098507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 100 (v := 14189605343468401919051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 73 (v := 16550788584903224525899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 127 (v := 18911971826338047132747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 18 (v := 23634338309207692346443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 15 (v := 37801437757816627987531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 44 (v := 40162620999251450594379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 21 (v := 42523804240686273201227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 102 (v := 44884987482121095808075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 142 (v := 56690903689295208842315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 12 (v := 61413270172164854056011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 65 (v := 75580369620773789697099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 106 (v := 80302736103643434910795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 18 (v := 94469835552252370551883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 153 (v := 99192202035122015765579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 129 (v := 226696097072602436535371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 121 (v := 245585563004081017390155) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7), (10, 11)]), (48, [(3, 4), (6, 7), (10, 11)]), (80, [(3, 4), (6, 7), (10, 11)]), (112, [(3, 4), (6, 7), (10, 11)]), (128, [(3, 4), (6, 7), (10, 11)]), (160, [(3, 4), (6, 7), (10, 11)]), (272, [(3, 4), (6, 7), (10, 11)]), (336, [(3, 4), (6, 7), (10, 11)]), (384, [(3, 4), (6, 7), (10, 11)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (528, [(3, 4), (6, 7), (10, 11)]), (560, [(3, 4), (6, 7), (10, 11)]), (592, [(3, 4), (6, 7), (10, 11)]), (624, [(3, 4), (6, 7), (10, 11)]), (640, [(3, 4), (6, 7), (10, 11)]), (672, [(3, 4), (6, 7), (10, 11)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (784, [(3, 4), (6, 7), (10, 11)]), (848, [(3, 4), (6, 7), (10, 11)]), (896, [(3, 4), (6, 7), (10, 11)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1040, [(3, 4), (6, 7), (10, 11)]), (1104, [(3, 4), (6, 7), (10, 11)]), (1296, [(3, 4), (6, 7), (10, 11)]), (1360, [(3, 4), (6, 7), (10, 11)]), (2048, [(3, 4), (6, 7), (10, 11)]), (2176, [(3, 4), (6, 7), (10, 11)]), (2304, [(3, 4), (6, 7), (10, 11)]), (2432, [(3, 4), (6, 7), (10, 11)])]
theorem walked : RowMask.check 22505894859466277963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22505894859466277963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22505894859466277963 keys moves eq walked)
end EmberLeaf6x32
namespace EmberLeaf6x33
def keys : List Nat := [23082355611769701451, 18912548287090350556235, 37802014218568931411019, 56691480150047512265803, 75580946081526093120587, 94470412013004673975371, 151138809807440416539723, 170028275738918997394507, 226696673533354739958859, 245586139464833320813643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 178 (v := 23082355611769701451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 157 (v := 18912548287090350556235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 36 (v := 37802014218568931411019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 153 (v := 56691480150047512265803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 92 (v := 75580946081526093120587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 39 (v := 94470412013004673975371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 47 (v := 151138809807440416539723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 15 (v := 170028275738918997394507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 155 (v := 226696673533354739958859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 139 (v := 245586139464833320813643) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23082355611769701451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23082355611769701451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23082355611769701451 keys moves eq walked)
end EmberLeaf6x33
namespace EmberLeaf6x34
def keys : List Nat := [23370585987921413195, 613666396346627064907, 1203962206705332716619, 2384553827422744020043, 3565145448140155323467, 4745737068857566626891, 5926328689574977930315, 7106920310292389233739, 8287511931009800537163, 18912836517466502267979, 19503132327825207919691, 20093428138183913571403, 23635203000336147481675, 24815794621053558785099, 37802302448945083122763, 38392598259303788774475, 38982894069662494426187, 40163485690379905729611, 41344077311097317033035, 42524668931814728336459, 43705260552532139639883, 44885852173249550943307, 46066443793966962246731, 56691768380423663977547, 57282064190782369629259, 57872360001141075280971, 61414134863293309191243, 62594726484010720494667, 75581234311902244832331, 76761825932619656135755, 80303600794771890046027, 81484192415489301349451, 94470700243380825687115, 95651291864098236990539, 99193066726250470900811, 100373658346967882204235, 151139098037816568251467, 152319689658533979554891, 153500281279251390858315, 154680872899968802161739, 155861464520686213465163, 157042056141403624768587, 158222647762121036072011, 159403239382838447375435, 170028563969295149106251, 171209155590012560409675, 174750930452164794319947, 175931522072882205623371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 188 (v := 23370585987921413195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 159 (v := 613666396346627064907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 163 (v := 1203962206705332716619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 91 (v := 2384553827422744020043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 34 (v := 3565145448140155323467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 2 (v := 4745737068857566626891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 7 (v := 5926328689574977930315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 66 (v := 7106920310292389233739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 26 (v := 8287511931009800537163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 167 (v := 18912836517466502267979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 135 (v := 19503132327825207919691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 104 (v := 20093428138183913571403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 25 (v := 23635203000336147481675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 69 (v := 24815794621053558785099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 43 (v := 37802302448945083122763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 110 (v := 38392598259303788774475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 166 (v := 38982894069662494426187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 48 (v := 40163485690379905729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 186 (v := 41344077311097317033035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 27 (v := 42524668931814728336459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 89 (v := 43705260552532139639883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 106 (v := 44885852173249550943307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 93 (v := 46066443793966962246731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 155 (v := 56691768380423663977547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 187 (v := 57282064190782369629259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 87 (v := 57872360001141075280971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 13 (v := 61414134863293309191243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 181 (v := 62594726484010720494667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 100 (v := 75581234311902244832331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 118 (v := 76761825932619656135755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 112 (v := 80303600794771890046027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 85 (v := 81484192415489301349451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 43 (v := 94470700243380825687115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 96 (v := 95651291864098236990539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 156 (v := 99193066726250470900811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 176 (v := 100373658346967882204235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 57 (v := 151139098037816568251467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 50 (v := 152319689658533979554891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 153 (v := 153500281279251390858315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 83 (v := 154680872899968802161739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 155 (v := 155861464520686213465163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 145 (v := 157042056141403624768587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 37 (v := 158222647762121036072011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 28 (v := 159403239382838447375435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 24 (v := 170028563969295149106251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 44 (v := 171209155590012560409675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 84 (v := 174750930452164794319947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 47 (v := 175931522072882205623371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (792, [(11, 12)]), (3072, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3088, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)]), (3136, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3152, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)]), (3328, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3344, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)]), (3392, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3408, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 23370585987921413195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23370585987921413195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23370585987921413195 keys moves eq walked)
end EmberLeaf6x34
