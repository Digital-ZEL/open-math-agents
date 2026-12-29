import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch057
import Batch063
import Batch067
import Batch070
import Batch078
import Batch081
import Batch086
import Batch090
import Batch091
import Batch094
import Batch105
import Batch147
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
import Batch159
import Batch162
import Batch174
import Batch177
import Batch184
import Batch186
import Batch191
import Batch192
import Batch194
import Batch195
import Batch202
import Batch205
import Batch209
import Batch224
import Batch225
import Batch226
import Batch227
import Batch229
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch251
import Batch252
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch269
import Batch272
import Batch273
import Batch275
import Batch279
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import Batch302
import Batch309
import Batch310
import Batch313
import Batch315
import Batch316
import Batch319
import Batch320
import Batch321
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x4
def keys : List Nat := [576815217627923531, 1181168435935039226955, 2361760056652450530379, 4722943298087273137227, 7084126539522095744075, 9445309780956918350923, 11806493022391740957771, 14167676263826563564619, 16528859505261386171467, 18890042746696208778315, 23612409229565853992011, 28334775712435499205707, 33057142195305144419403, 56668974609653370487883, 61391341092523015701579, 66113707575392660915275, 70836074058262306128971, 75558440541131951342667, 77919623782566773949515, 80280807024001596556363, 82641990265436419163211, 85003173506871241770059, 87364356748306064376907, 89725539989740886983755, 92086723231175709590603, 94447906472610532197451, 99170272955480177411147, 103892639438349822624843, 108615005921219467838539, 132226838335567693907019, 136949204818437339120715, 141671571301306984334411, 146393937784176629548107, 151116304267046274761803, 153477487508481097368651, 155838670749915919975499, 158199853991350742582347, 160561037232785565189195, 162922220474220387796043, 165283403715655210402891, 167644586957090033009739, 170005770198524855616587, 174728136681394500830283, 179450503164264146043979, 184172869647133791257675, 207784702061482017326155, 212507068544351662539851, 217229435027221307753547, 221951801510090952967243, 226674167992960598180939, 229035351234395420787787, 231396534475830243394635, 233757717717265066001483, 236118900958699888608331, 238480084200134711215179, 240841267441569533822027, 243202450683004356428875, 245563633924439179035723, 250286000407308824249419, 255008366890178469463115, 259730733373048114676811, 283342565787396340745291, 288064932270265985958987, 292787298753135631172683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 114 (v := 576815217627923531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 78 (v := 1181168435935039226955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 111 (v := 2361760056652450530379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 1 (v := 4722943298087273137227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 13 (v := 7084126539522095744075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 124 (v := 9445309780956918350923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 17 (v := 11806493022391740957771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 18 (v := 14167676263826563564619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 162 (v := 16528859505261386171467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 140 (v := 18890042746696208778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 82 (v := 23612409229565853992011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 11 (v := 28334775712435499205707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 71 (v := 33057142195305144419403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 183 (v := 56668974609653370487883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 19 (v := 61391341092523015701579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 153 (v := 66113707575392660915275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 179 (v := 70836074058262306128971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 70 (v := 75558440541131951342667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 91 (v := 77919623782566773949515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 106 (v := 80280807024001596556363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 174 (v := 82641990265436419163211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 127 (v := 85003173506871241770059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 122 (v := 87364356748306064376907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 139 (v := 89725539989740886983755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 130 (v := 92086723231175709590603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 47 (v := 94447906472610532197451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 43 (v := 99170272955480177411147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 110 (v := 103892639438349822624843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 53 (v := 108615005921219467838539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 94 (v := 132226838335567693907019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 113 (v := 136949204818437339120715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 63 (v := 141671571301306984334411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 147 (v := 146393937784176629548107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 51 (v := 151116304267046274761803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 160 (v := 153477487508481097368651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 168 (v := 155838670749915919975499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 28 (v := 158199853991350742582347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 94 (v := 160561037232785565189195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 62 (v := 162922220474220387796043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 70 (v := 165283403715655210402891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 84 (v := 167644586957090033009739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 71 (v := 170005770198524855616587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 7 (v := 174728136681394500830283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 43 (v := 179450503164264146043979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 124 (v := 184172869647133791257675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 96 (v := 207784702061482017326155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 72 (v := 212507068544351662539851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 21 (v := 217229435027221307753547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 59 (v := 221951801510090952967243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 177 (v := 226674167992960598180939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 36 (v := 229035351234395420787787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 35 (v := 231396534475830243394635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 26 (v := 233757717717265066001483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 130 (v := 236118900958699888608331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 122 (v := 238480084200134711215179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 176 (v := 240841267441569533822027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 99 (v := 243202450683004356428875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 143 (v := 245563633924439179035723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 73 (v := 250286000407308824249419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 75 (v := 255008366890178469463115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 120 (v := 259730733373048114676811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 46 (v := 283342565787396340745291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 121 (v := 288064932270265985958987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 160 (v := 292787298753135631172683) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(11, 12)]), (336, [(11, 12)]), (512, [(8, 9)]), (528, [(11, 12)]), (576, [(8, 9)]), (592, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (784, [(11, 12)]), (848, [(11, 12)]), (1040, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1536, [(8, 9)]), (1552, [(11, 12)]), (1600, [(8, 9)]), (1616, [(11, 12)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1808, [(11, 12)]), (1872, [(11, 12)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 576815217627923531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 576815217627923531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 576815217627923531 keys moves eq walked)
end FjordLeaf7x4
namespace FjordLeaf7x5
def keys : List Nat := [720930405703779403, 591016740764409431115, 1771608361481820734539, 2361904171840526386251, 2952199982199232037963, 4132791602916643341387, 4723087413275348993099, 5313383223634054644811, 6493974844351465948235, 7084270654710171599947, 7674566465068877251659, 9445453896144994206795, 11806637137579816813643, 14167820379014639420491, 16529003620449462027339, 18890186861884284634187, 19480482672242990285899, 20661074292960401589323, 23612553344753929847883, 24202849155112635499595, 25383440775830046803019, 28334919827623575061579, 33057286310493220275275, 56669118724841446343755, 57259414535200151995467, 58440006155917563298891, 61391485207711091557451, 61981781018069797209163, 63162372638787208512587, 66113851690580736771147, 70836218173450381984843, 75558584656320027198539, 77919767897754849805387, 80280951139189672412235, 82642134380624495019083, 85003317622059317625931, 87364500863494140232779, 89725684104928962839627, 92086867346363785446475, 94448050587798608053323, 99170417070668253267019, 103892783553537898480715, 108615150036407543694411, 132226982450755769762891, 136949348933625414976587, 141671715416495060190283, 146394081899364705403979, 151706744192593056269387, 154067927434027878876235, 156429110675462701483083, 158790293916897524089931, 170596210124071637124171, 175318576606941282337867, 208375141987028798833739, 213097508469898444047435, 226674312108148674036811, 229035495349583496643659, 231396678591018319250507, 233757861832453141857355, 236119045073887964464203, 238480228315322787071051, 240841411556757609677899, 243202594798192432284747, 245563778039627254891595, 250286144522496900105291, 255008511005366545318987, 259730877488236190532683, 283342709902584416601163, 288065076385454061814859, 292787442868323707028555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 163 (v := 720930405703779403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 174 (v := 591016740764409431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 11 (v := 1771608361481820734539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 160 (v := 2361904171840526386251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 72 (v := 2952199982199232037963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 122 (v := 4132791602916643341387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 46 (v := 4723087413275348993099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 42 (v := 5313383223634054644811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 130 (v := 6493974844351465948235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 47 (v := 7084270654710171599947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 97 (v := 7674566465068877251659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 162 (v := 9445453896144994206795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 45 (v := 11806637137579816813643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 45 (v := 14167820379014639420491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 180 (v := 16529003620449462027339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 175 (v := 18890186861884284634187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 74 (v := 19480482672242990285899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 36 (v := 20661074292960401589323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 112 (v := 23612553344753929847883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 56 (v := 24202849155112635499595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 120 (v := 25383440775830046803019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 43 (v := 28334919827623575061579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 88 (v := 33057286310493220275275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 3 (v := 56669118724841446343755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 160 (v := 57259414535200151995467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 127 (v := 58440006155917563298891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 28 (v := 61391485207711091557451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 113 (v := 61981781018069797209163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 9 (v := 63162372638787208512587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 164 (v := 66113851690580736771147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 187 (v := 70836218173450381984843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 113 (v := 75558584656320027198539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 105 (v := 77919767897754849805387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 146 (v := 80280951139189672412235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 186 (v := 82642134380624495019083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 143 (v := 85003317622059317625931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 125 (v := 87364500863494140232779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 150 (v := 89725684104928962839627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 134 (v := 92086867346363785446475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 66 (v := 94448050587798608053323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 59 (v := 99170417070668253267019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 122 (v := 103892783553537898480715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 62 (v := 108615150036407543694411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 96 (v := 132226982450755769762891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 115 (v := 136949348933625414976587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 68 (v := 141671715416495060190283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 152 (v := 146394081899364705403979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 151 (v := 151706744192593056269387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 133 (v := 154067927434027878876235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 157 (v := 156429110675462701483083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 124 (v := 158790293916897524089931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 121 (v := 170596210124071637124171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 172 (v := 175318576606941282337867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 165 (v := 208375141987028798833739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 155 (v := 213097508469898444047435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 28 (v := 226674312108148674036811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 50 (v := 229035495349583496643659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 74 (v := 231396678591018319250507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 38 (v := 233757861832453141857355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 146 (v := 236119045073887964464203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 125 (v := 238480228315322787071051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 186 (v := 240841411556757609677899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 103 (v := 243202594798192432284747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 162 (v := 245563778039627254891595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 86 (v := 250286144522496900105291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 87 (v := 255008511005366545318987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 127 (v := 259730877488236190532683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 48 (v := 283342709902584416601163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 123 (v := 288065076385454061814859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 165 (v := 292787442868323707028555) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2), (3, 4), (10, 11)]), (12, [(11, 12)]), (16, [(1, 2), (3, 4), (10, 11)]), (20, [(1, 2), (3, 4), (10, 11)]), (28, [(11, 12)]), (36, [(1, 2), (3, 4), (10, 11)]), (44, [(11, 12)]), (48, [(1, 2), (3, 4), (10, 11)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(1, 2), (3, 4), (10, 11)]), (76, [(11, 12)]), (80, [(1, 2), (3, 4), (10, 11)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(1, 2), (3, 4), (10, 11)]), (108, [(11, 12)]), (112, [(1, 2), (3, 4), (10, 11)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (272, [(1, 2), (3, 4), (10, 11)]), (336, [(1, 2), (3, 4), (10, 11)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (784, [(1, 2), (3, 4), (10, 11)]), (848, [(1, 2), (3, 4), (10, 11)]), (1028, [(1, 2), (3, 4), (10, 11)]), (1040, [(1, 2), (3, 4), (10, 11)]), (1044, [(11, 12)]), (1060, [(1, 2), (3, 4), (10, 11)]), (1072, [(1, 2), (3, 4), (10, 11)]), (1076, [(11, 12)]), (1092, [(1, 2), (3, 4), (10, 11)]), (1104, [(1, 2), (3, 4), (10, 11)]), (1108, [(11, 12)]), (1124, [(1, 2), (3, 4), (10, 11)]), (1136, [(1, 2), (3, 4), (10, 11)]), (1140, [(11, 12)]), (1296, [(1, 2), (3, 4), (10, 11)]), (1360, [(1, 2), (3, 4), (10, 11)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1808, [(1, 2), (3, 4), (10, 11)]), (1872, [(1, 2), (3, 4), (10, 11)]), (2048, [(1, 2), (3, 4), (10, 11)]), (2080, [(1, 2), (3, 4), (10, 11)]), (2112, [(1, 2), (3, 4), (10, 11)]), (2144, [(1, 2), (3, 4), (10, 11)]), (2176, [(1, 2), (3, 4), (10, 11)]), (2208, [(1, 2), (3, 4), (10, 11)]), (2240, [(1, 2), (3, 4), (10, 11)]), (2272, [(1, 2), (3, 4), (10, 11)]), (2304, [(1, 2), (3, 4), (10, 11)]), (2368, [(1, 2), (3, 4), (10, 11)]), (2432, [(1, 2), (3, 4), (10, 11)]), (2496, [(1, 2), (3, 4), (10, 11)]), (2560, [(8, 9)]), (2568, [(8, 9)]), (2624, [(8, 9)]), (2632, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (2816, [(1, 2), (3, 4), (10, 11)]), (2880, [(1, 2), (3, 4), (10, 11)]), (2944, [(1, 2), (3, 4), (10, 11)]), (3008, [(1, 2), (3, 4), (10, 11)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 720930405703779403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 720930405703779403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 720930405703779403 keys moves eq walked)
end FjordLeaf7x5
