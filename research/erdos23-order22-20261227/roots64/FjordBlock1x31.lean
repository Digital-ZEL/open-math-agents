import Batch008
import Batch009
import Batch017
import Batch024
import Batch034
import Batch051
import Batch052
import Batch065
import Batch076
import Batch089
import Batch098
import Batch107
import Batch116
import Batch124
import Batch130
import Batch139
import Batch146
import Batch149
import Batch154
import Batch157
import Batch161
import Batch168
import Batch169
import Batch173
import Batch181
import Batch182
import Batch189
import Batch193
import Batch194
import Batch198
import Batch203
import Batch207
import Batch210
import Batch214
import Batch215
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch236
import Batch237
import Batch244
import Batch249
import Batch257
import Batch262
import Batch268
import Batch277
import Batch280
import Batch285
import Batch288
import Batch291
import Batch295
import Batch297
import Batch300
import Batch301
import Batch307
import Batch308
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x28
def keys : List Nat := [25365611623105987659, 4747732094492751201355, 9470098577362396415051, 14192465060232041628747, 18914831543101686842443, 23637198025971332056139, 28359564508840977269835, 37804297474580267697227, 42526663957449912910923, 47249030440319558124619, 51971396923189203338315, 56693763406058848552011, 61416129888928493765707, 66138496371798138979403, 75583229337537429406795, 80305595820407074620491, 85027962303276719834187, 89750328786146365047883, 94472695269016010261579, 99195061751885655475275, 103917428234755300688971, 113362161200494591116363, 118084527683364236330059, 122806894166233881543755, 132251627131973171971147, 141696360097712462398539, 151141093063451752825931, 170030558994930333680715, 226698956789366076245067, 245588422720844657099851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 32 (v := 25365611623105987659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 33 (v := 4747732094492751201355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 187 (v := 9470098577362396415051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 115 (v := 14192465060232041628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 10 (v := 18914831543101686842443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 51 (v := 23637198025971332056139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 13 (v := 28359564508840977269835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 68 (v := 37804297474580267697227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 48 (v := 42526663957449912910923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 118 (v := 47249030440319558124619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 25 (v := 51971396923189203338315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 170 (v := 56693763406058848552011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 25 (v := 61416129888928493765707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 105 (v := 66138496371798138979403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 125 (v := 75583229337537429406795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 134 (v := 80305595820407074620491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 39 (v := 85027962303276719834187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 172 (v := 89750328786146365047883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 62 (v := 94472695269016010261579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 170 (v := 99195061751885655475275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 55 (v := 103917428234755300688971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 154 (v := 113362161200494591116363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 124 (v := 118084527683364236330059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 74 (v := 122806894166233881543755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 181 (v := 132251627131973171971147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 33 (v := 141696360097712462398539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 87 (v := 151141093063451752825931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 54 (v := 170030558994930333680715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 181 (v := 226698956789366076245067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 155 (v := 245588422720844657099851) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 25365611623105987659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25365611623105987659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25365611623105987659 keys moves eq walked)
end FjordLeaf1x28
namespace FjordLeaf1x29
def keys : List Nat := [32283140650747069515, 9477016106390037496907, 28366482037868618351691, 37811215003607908779083, 47255947969347199206475, 66145413900825780061259, 75590146866565070488651, 85034879832304360916043, 103924345763782941770827, 113369078729522232198219, 122813811695261522625611, 151148010592479393907787, 226705874318393717326923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 120 (v := 32283140650747069515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 48 (v := 9477016106390037496907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 61 (v := 28366482037868618351691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 131 (v := 37811215003607908779083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 155 (v := 47255947969347199206475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 143 (v := 66145413900825780061259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 7 (v := 75590146866565070488651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 67 (v := 85034879832304360916043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 83 (v := 103924345763782941770827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 177 (v := 113369078729522232198219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 81 (v := 122813811695261522625611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 169 (v := 151148010592479393907787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 58 (v := 226705874318393717326923) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 32283140650747069515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32283140650747069515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32283140650747069515 keys moves eq walked)
end FjordLeaf1x29
namespace FjordLeaf1x30
def keys : List Nat := [34588983659960763467, 4756955466529605977163, 9479321949399251190859, 14201688432268896404555, 28368787880877832045643, 33091154363747477259339, 37813520846617122473035, 42535887329486767686731, 47258253812356412900427, 51980620295226058114123, 66147719743834993755211, 70870086226704638968907, 75592452709574284182603, 80314819192443929396299, 85037185675313574609995, 89759552158183219823691, 103926651606792155464779, 108649018089661800678475, 113371384572531445892171, 118093751055401091105867, 122816117538270736319563, 127538484021140381533259, 141705583469749317174347, 151150316435488607601739, 226708180161402931020875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 143 (v := 34588983659960763467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 96 (v := 4756955466529605977163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 66 (v := 9479321949399251190859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 146 (v := 14201688432268896404555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 77 (v := 28368787880877832045643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 5 (v := 33091154363747477259339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 153 (v := 37813520846617122473035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 89 (v := 42535887329486767686731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 170 (v := 47258253812356412900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 47 (v := 51980620295226058114123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 155 (v := 66147719743834993755211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 12 (v := 70870086226704638968907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 28 (v := 75592452709574284182603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 190 (v := 80314819192443929396299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 81 (v := 85037185675313574609995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 6 (v := 89759552158183219823691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 97 (v := 103926651606792155464779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 60 (v := 108649018089661800678475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 186 (v := 113371384572531445892171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 138 (v := 118093751055401091105867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 88 (v := 122816117538270736319563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 35 (v := 127538484021140381533259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 50 (v := 141705583469749317174347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 191 (v := 151150316435488607601739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 76 (v := 226708180161402931020875) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 34588983659960763467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34588983659960763467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34588983659960763467 keys moves eq walked)
end FjordLeaf1x30
namespace FjordLeaf1x31
def keys : List Nat := [37471287421477880907, 1218062908138889184331, 2398654528856300487755, 4759837770291123094603, 9482204253160768308299, 14204570736030413521995, 28371670184639349163083, 33094036667508994376779, 37816403150378639590475, 40177586391813462197323, 42538769633248284804171, 47261136116117930017867, 51983502598987575231563, 66150602047596510872651, 70872968530466156086347, 75595335013335801300043, 76775926634053212603467, 80317701496205446513739, 85040067979075091727435, 89762434461944736941131, 103929533910553672582219, 108651900393423317795915, 113374266876292963009611, 118096633359162608223307, 122818999842032253437003, 127541366324901898650699, 141708465773510834291787, 146430832256380479505483, 151153198739250124719179, 153514381980684947326027, 155875565222119769932875, 160597931704989415146571, 165320298187859060360267, 179487397636467996001355, 184209764119337641215051, 188932130602207286428747, 191293313843642109035595, 193654497085076931642443, 198376863567946576856139, 203099230050816222069835, 217266329499425157710923, 221988695982294802924619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 25 (v := 37471287421477880907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 29 (v := 1218062908138889184331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 8 (v := 2398654528856300487755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 119 (v := 4759837770291123094603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 88 (v := 9482204253160768308299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 162 (v := 14204570736030413521995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 98 (v := 28371670184639349163083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 21 (v := 33094036667508994376779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 177 (v := 37816403150378639590475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 126 (v := 40177586391813462197323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 108 (v := 42538769633248284804171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 188 (v := 47261136116117930017867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 58 (v := 51983502598987575231563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 170 (v := 66150602047596510872651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 25 (v := 70872968530466156086347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 83 (v := 75595335013335801300043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 144 (v := 76775926634053212603467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 19 (v := 80317701496205446513739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 102 (v := 85040067979075091727435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 19 (v := 89762434461944736941131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 117 (v := 103929533910553672582219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 73 (v := 108651900393423317795915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 10 (v := 113374266876292963009611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 150 (v := 118096633359162608223307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 103 (v := 122818999842032253437003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 44 (v := 127541366324901898650699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 62 (v := 141708465773510834291787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 93 (v := 146430832256380479505483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 70 (v := 151153198739250124719179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 0 (v := 153514381980684947326027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 24 (v := 155875565222119769932875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 69 (v := 160597931704989415146571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 128 (v := 165320298187859060360267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 96 (v := 179487397636467996001355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 59 (v := 184209764119337641215051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 185 (v := 188932130602207286428747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 173 (v := 191293313843642109035595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 111 (v := 193654497085076931642443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 43 (v := 198376863567946576856139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 32 (v := 203099230050816222069835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 155 (v := 217266329499425157710923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 110 (v := 221988695982294802924619) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (9, 10), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (672, [(4, 5), (9, 10), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10), (11, 12)]), (992, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(11, 12)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2208, [(4, 5), (9, 10), (11, 12)]), (2272, [(4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2464, [(4, 5), (9, 10), (11, 12)]), (2528, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)]), (2720, [(4, 5), (9, 10), (11, 12)]), (2784, [(4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (2976, [(4, 5), (9, 10), (11, 12)]), (3040, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 37471287421477880907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37471287421477880907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37471287421477880907 keys moves eq walked)
end FjordLeaf1x31
