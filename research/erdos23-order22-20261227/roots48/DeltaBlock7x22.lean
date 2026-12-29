import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch042
import Batch045
import Batch050
import Batch056
import Batch059
import Batch062
import Batch069
import Batch070
import Batch097
import Batch100
import Batch103
import Batch104
import Batch109
import Batch115
import Batch119
import Batch123
import Batch134
import Batch138
import Batch143
import Batch147
import Batch157
import Batch159
import Batch161
import Batch167
import Batch173
import Batch188
import Batch191
import Batch206
import Batch208
import Batch234
import Batch235
import Batch241
import Batch243
import Batch245
import Batch252
import Batch253
import Batch256
import Batch258
import Batch260
import Batch261
import Batch263
import Batch264
import Batch276
import Batch278
import Batch279
import Batch280
import Batch285
import Batch306
import Batch309
import Batch314
import Batch315
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x19
def keys : List Nat := [17315497657925403723, 2378498739092748010571, 7100865221962393224267, 9462048463397215831115, 11823231704832038437963, 16545598187701683651659, 28351514394875796685899, 30712697636310619292747, 35435064119180264506443, 37796247360615087113291, 40157430602049909720139, 44879797084919554933835, 47240980326354377540683, 49602163567789200147531, 54324530050658845361227, 66130446257832958395467, 68491629499267781002315, 75575179223572248822859, 85019912189311539250251, 103909378120790120105035, 151133042949486572241995, 188911974812443733951563, 226690906675400895661131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 99 (v := 17315497657925403723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 135 (v := 2378498739092748010571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 148 (v := 7100865221962393224267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 163 (v := 9462048463397215831115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 160 (v := 11823231704832038437963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 19 (v := 16545598187701683651659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 33 (v := 28351514394875796685899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 55 (v := 30712697636310619292747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 11 (v := 35435064119180264506443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 23 (v := 37796247360615087113291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 131 (v := 40157430602049909720139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 32 (v := 44879797084919554933835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 150 (v := 47240980326354377540683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 70 (v := 49602163567789200147531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 85 (v := 54324530050658845361227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 19 (v := 66130446257832958395467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 56 (v := 68491629499267781002315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 29 (v := 75575179223572248822859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 103 (v := 85019912189311539250251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 166 (v := 103909378120790120105035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 172 (v := 151133042949486572241995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 166 (v := 188911974812443733951563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 107 (v := 226690906675400895661131) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (448, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)])]
theorem walked : RowMask.check 17315497657925403723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17315497657925403723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17315497657925403723 keys moves eq walked)
end DeltaLeaf7x19
namespace DeltaLeaf7x20
def keys : List Nat := [17891958410228827211, 1198483579127640130635, 2379075199845051434059, 3559666820562462737483, 7101441682714696647755, 8282033303432107951179, 9462624924149519254603, 10643216544866930558027, 11823808165584341861451, 13004399786301753164875, 16546174648453987075147, 28352090855628100109387, 29532682476345511412811, 30713274097062922716235, 37796823821367390536779, 40158007062802213143627, 44880373545671858357323, 47241556787106680964171, 49602740028541503571019, 66131022718585261818955, 75575755684324552246347, 76756347305041963549771, 85020488650063842673739, 86201080270781253977163, 103909954581542423528523, 151133619410238875665483, 188912551273196037375051, 226691483136153199084619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 109 (v := 17891958410228827211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 64 (v := 1198483579127640130635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 140 (v := 2379075199845051434059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 156 (v := 3559666820562462737483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 151 (v := 7101441682714696647755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 172 (v := 8282033303432107951179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 169 (v := 9462624924149519254603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 13 (v := 10643216544866930558027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 163 (v := 11823808165584341861451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 92 (v := 13004399786301753164875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 22 (v := 16546174648453987075147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 39 (v := 28352090855628100109387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 166 (v := 29532682476345511412811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 58 (v := 30713274097062922716235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 31 (v := 37796823821367390536779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 135 (v := 40158007062802213143627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 35 (v := 44880373545671858357323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 156 (v := 47241556787106680964171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 73 (v := 49602740028541503571019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 25 (v := 66131022718585261818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 36 (v := 75575755684324552246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 74 (v := 76756347305041963549771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 107 (v := 85020488650063842673739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 39 (v := 86201080270781253977163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 170 (v := 103909954581542423528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 180 (v := 151133619410238875665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 174 (v := 188912551273196037375051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 113 (v := 226691483136153199084619) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (80, [(5, 6)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (448, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)])]
theorem walked : RowMask.check 17891958410228827211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17891958410228827211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17891958410228827211 keys moves eq walked)
end DeltaLeaf7x20
namespace DeltaLeaf7x21
def keys : List Nat := [18468419162532250699, 37797400282119693960267, 75576332145076855669835, 151134195870991179088971, 226692059596905502508107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 148 (v := 18468419162532250699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 56 (v := 37797400282119693960267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 75 (v := 75576332145076855669835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 27 (v := 151134195870991179088971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 152 (v := 226692059596905502508107) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18468419162532250699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18468419162532250699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18468419162532250699 keys moves eq walked)
end DeltaLeaf7x21
namespace DeltaLeaf7x22
def keys : List Nat := [18756649538683962443, 609052459897389614155, 1199348270256095265867, 2379939890973506569291, 3560531511690917872715, 7102306373843151782987, 8282897994560563086411, 9463489615277974389835, 10644081235995385693259, 11824672856712796996683, 13005264477430208300107, 16547039339582442210379, 17727630960299853513803, 28352955546756555244619, 29533547167473966548043, 30714138788191377851467, 31894730408908789154891, 35436505271061023065163, 36617096891778434368587, 37797688512495845672011, 38387984322854551323723, 40158871753930668278859, 44881238236800313492555, 47242421478235136099403, 49603604719669958706251, 54325971202539603919947, 66131887409713716954187, 68493070651148539561035, 73215437134018184774731, 75576620375453007381579, 76757211996170418685003, 85021353341192297808971, 86201944961909709112395, 103910819272670878663755, 105091410893388289967179, 151134484101367330800715, 152315075722084742104139, 153495667342802153407563, 154676258963519564710987, 158218033825671798621259, 159398625446389209924683, 160579217067106621228107, 161759808687824032531531, 162940400308541443834955, 164120991929258855138379, 167662766791411089048651, 168843358412128500352075, 179468682998585202082891, 180649274619302613386315, 181829866240020024689739, 183010457860737435993163, 186552232722889669903435, 187732824343607081206859, 226692347827281654219851, 227872939447999065523275, 236137080793020944647243, 237317672413738355950667, 255026546724499525502027, 256207138345216936805451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 172 (v := 18756649538683962443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 116 (v := 609052459897389614155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 79 (v := 1199348270256095265867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 153 (v := 2379939890973506569291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 167 (v := 3560531511690917872715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 164 (v := 7102306373843151782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 181 (v := 8282897994560563086411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 181 (v := 9463489615277974389835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 23 (v := 10644081235995385693259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 173 (v := 11824672856712796996683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 100 (v := 13005264477430208300107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 32 (v := 16547039339582442210379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 66 (v := 17727630960299853513803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 50 (v := 28352955546756555244619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 174 (v := 29533547167473966548043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 68 (v := 30714138788191377851467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 187 (v := 31894730408908789154891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 23 (v := 35436505271061023065163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 142 (v := 36617096891778434368587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 74 (v := 37797688512495845672011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 76 (v := 38387984322854551323723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 146 (v := 40158871753930668278859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 46 (v := 44881238236800313492555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 167 (v := 47242421478235136099403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 82 (v := 49603604719669958706251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 95 (v := 54325971202539603919947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 32 (v := 66131887409713716954187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 65 (v := 68493070651148539561035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 179 (v := 73215437134018184774731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 97 (v := 75576620375453007381579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 81 (v := 76757211996170418685003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 119 (v := 85021353341192297808971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 45 (v := 86201944961909709112395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 178 (v := 103910819272670878663755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 110 (v := 105091410893388289967179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 51 (v := 151134484101367330800715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 10 (v := 152315075722084742104139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 102 (v := 153495667342802153407563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 63 (v := 154676258963519564710987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 7 (v := 158218033825671798621259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 18 (v := 159398625446389209924683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 75 (v := 160579217067106621228107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 171 (v := 161759808687824032531531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 46 (v := 162940400308541443834955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 15 (v := 164120991929258855138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 146 (v := 167662766791411089048651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 22 (v := 168843358412128500352075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 163 (v := 179468682998585202082891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 67 (v := 180649274619302613386315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 6 (v := 181829866240020024689739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 87 (v := 183010457860737435993163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 137 (v := 186552232722889669903435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 163 (v := 187732824343607081206859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 174 (v := 226692347827281654219851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 1 (v := 227872939447999065523275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 180 (v := 236137080793020944647243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 108 (v := 237317672413738355950667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 22 (v := 255026546724499525502027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 94 (v := 256207138345216936805451) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (552, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (616, [(11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2496, [(5, 6)]), (2512, [(5, 6)]), (3328, [(7, 8)]), (3344, [(7, 8)])]
theorem walked : RowMask.check 18756649538683962443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18756649538683962443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18756649538683962443 keys moves eq walked)
end DeltaLeaf7x22
