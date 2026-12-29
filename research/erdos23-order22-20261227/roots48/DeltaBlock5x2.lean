import Batch000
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
import Batch054
import Batch056
import Batch057
import Batch061
import Batch062
import Batch063
import Batch066
import Batch067
import Batch069
import Batch093
import Batch094
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch121
import Batch126
import Batch132
import Batch162
import Batch174
import Batch177
import Batch184
import Batch186
import Batch191
import Batch192
import Batch194
import Batch205
import Batch208
import Batch209
import Batch210
import Batch216
import Batch217
import Batch220
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch251
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch301
import Batch309
import Batch310
import Batch313
import Batch315
import Batch316
import Batch320
import Batch321
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x0
def keys : List Nat := [872464100295755, 151115728324292747134027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 6 (v := 872464100295755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 132 (v := 151115728324292747134027) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 872464100295755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 872464100295755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 872464100295755 keys moves eq walked)
end DeltaLeaf5x0
namespace DeltaLeaf5x1
def keys : List Nat := [289102840252007499, 1180880723557663310923, 2361472344275074614347, 3542063964992485917771, 4722655585709897221195, 5903247206427308524619, 7083838827144719828043, 8264430447862131131467, 9445022068579542434891, 10625613689296953738315, 11806205310014365041739, 12986796930731776345163, 14167388551449187648587, 15347980172166598952011, 16528571792884010255435, 17709163413601421558859, 28334488000058123289675, 29515079620775534593099, 30695671241492945896523, 31876262862210357199947, 33056854482927768503371, 34237446103645179806795, 35418037724362591110219, 37779220965797413717067, 40140404207232236323915, 42501587448667058930763, 44862770690101881537611, 75558152828754575426635, 77919336070189398033483, 80280519311624220640331, 82641702553059043247179, 85002885794493865854027, 87364069035928688460875, 89725252277363511067723, 92086435518798333674571, 103892351725972446708811, 106253534967407269315659, 108614718208842091922507, 113337084691711737136203, 115698267933146559743051, 151116016554668898845771, 152296608175386310149195, 153477199796103721452619, 154657791416821132756043, 155838383037538544059467, 157018974658255955362891, 158199566278973366666315, 159380157899690777969739, 160560749520408189273163, 161741341141125600576587, 162921932761843011880011, 164102524382560423183435, 165283116003277834486859, 166463707623995245790283, 167644299244712657093707, 168824890865430068397131, 179450215451886770127947, 180630807072604181431371, 181811398693321592734795, 182991990314039004038219, 184172581934756415341643, 188894948417626060555339, 191256131659060883162187, 193617314900495705769035, 195978498141930528375883, 226673880280583222264907, 229035063522018044871755, 231396246763452867478603, 233757430004887690085451, 236118613246322512692299, 238479796487757335299147, 240840979729192157905995, 243202162970626980512843, 255008079177801093547083, 257369262419235916153931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 71 (v := 289102840252007499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 35 (v := 1180880723557663310923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 75 (v := 2361472344275074614347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 186 (v := 3542063964992485917771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 154 (v := 4722655585709897221195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 144 (v := 5903247206427308524619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 172 (v := 7083838827144719828043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 157 (v := 8264430447862131131467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 85 (v := 9445022068579542434891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 99 (v := 10625613689296953738315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 179 (v := 11806205310014365041739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 116 (v := 12986796930731776345163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 184 (v := 14167388551449187648587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 105 (v := 15347980172166598952011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 142 (v := 16528571792884010255435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 169 (v := 17709163413601421558859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 169 (v := 28334488000058123289675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 174 (v := 29515079620775534593099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 85 (v := 30695671241492945896523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 79 (v := 31876262862210357199947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 54 (v := 33056854482927768503371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 93 (v := 34237446103645179806795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 51 (v := 35418037724362591110219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 172 (v := 37779220965797413717067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 45 (v := 40140404207232236323915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 16 (v := 42501587448667058930763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 120 (v := 44862770690101881537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 36 (v := 75558152828754575426635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 77 (v := 77919336070189398033483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 76 (v := 80280519311624220640331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 162 (v := 82641702553059043247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 111 (v := 85002885794493865854027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 115 (v := 87364069035928688460875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 130 (v := 89725252277363511067723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 125 (v := 92086435518798333674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 98 (v := 103892351725972446708811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 147 (v := 106253534967407269315659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 46 (v := 108614718208842091922507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 168 (v := 113337084691711737136203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 162 (v := 115698267933146559743051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 9 (v := 151116016554668898845771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 2 (v := 152296608175386310149195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 125 (v := 153477199796103721452619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 157 (v := 154657791416821132756043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 130 (v := 155838383037538544059467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 180 (v := 157018974658255955362891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 188 (v := 158199566278973366666315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 136 (v := 159380157899690777969739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 56 (v := 160560749520408189273163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 87 (v := 161741341141125600576587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 33 (v := 162921932761843011880011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 170 (v := 164102524382560423183435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 45 (v := 165283116003277834486859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 187 (v := 166463707623995245790283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 65 (v := 167644299244712657093707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 191 (v := 168824890865430068397131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 10 (v := 179450215451886770127947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 19 (v := 180630807072604181431371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 99 (v := 181811398693321592734795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 60 (v := 182991990314039004038219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 110 (v := 184172581934756415341643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 175 (v := 188894948417626060555339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 160 (v := 191256131659060883162187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 80 (v := 193617314900495705769035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 48 (v := 195978498141930528375883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 143 (v := 226673880280583222264907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 22 (v := 229035063522018044871755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 6 (v := 231396246763452867478603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 14 (v := 233757430004887690085451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 114 (v := 236118613246322512692299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 115 (v := 238479796487757335299147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 168 (v := 240840979729192157905995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 94 (v := 243202162970626980512843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 63 (v := 255008079177801093547083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 98 (v := 257369262419235916153931) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (496, [(0, 12), (1, 6), (2, 7), (3, 8), (8, 12), (9, 12), (10, 12), (11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1504, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 12), (9, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (8, 12), (9, 12), (10, 11), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (8, 12), (9, 12), (10, 11), (11, 12)]), (3328, [(7, 8)]), (3360, [(7, 8)]), (3392, [(7, 8)]), (3424, [(7, 8)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3616, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3680, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 289102840252007499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 289102840252007499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 289102840252007499 keys moves eq walked)
end DeltaLeaf5x1
namespace DeltaLeaf5x2
def keys : List Nat := [577333216403719243, 1181168953933815022667, 2361760574651226326091, 4722943816086048932939, 7084127057520871539787, 9445310298955694146635, 11806493540390516753483, 14167676781825339360331, 16528860023260161967179, 28334776230434275001419, 30695959471869097608267, 33057142713303920215115, 35418325954738742821963, 37779509196173565428811, 40140692437608388035659, 42501875679043210642507, 44863058920478033249355, 75558441059130727138379, 77919624300565549745227, 80280807542000372352075, 82641990783435194958923, 85003174024870017565771, 87364357266304840172619, 89725540507739662779467, 92086723749174485386315, 103892639956348598420555, 106253823197783421027403, 108615006439218243634251, 113337372922087888847947, 115698556163522711454795, 118059739404957534061643, 120420922646392356668491, 151116304785045050557515, 153477488026479873164363, 155838671267914695771211, 158199854509349518378059, 160561037750784340984907, 162922220992219163591755, 165283404233653986198603, 167644587475088808805451, 179450503682262921839691, 181811686923697744446539, 184172870165132567053387, 188895236648002212267083, 191256419889437034873931, 193617603130871857480779, 195978786372306680087627, 226674168510959373976651, 229035351752394196583499, 231396534993829019190347, 233757718235263841797195, 236118901476698664404043, 238480084718133487010891, 240841267959568309617739, 243202451201003132224587, 255008367408177245258827, 257369550649612067865675, 264453100373916535686219, 266814283615351358293067, 269175466856786180899915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 115 (v := 577333216403719243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 79 (v := 1181168953933815022667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 112 (v := 2361760574651226326091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 2 (v := 4722943816086048932939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 14 (v := 7084127057520871539787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 125 (v := 9445310298955694146635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 18 (v := 11806493540390516753483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 19 (v := 14167676781825339360331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 163 (v := 16528860023260161967179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 12 (v := 28334776230434275001419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 108 (v := 30695959471869097608267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 72 (v := 33057142713303920215115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 64 (v := 35418325954738742821963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 19 (v := 37779509196173565428811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 68 (v := 40140692437608388035659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 48 (v := 42501875679043210642507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 140 (v := 44863058920478033249355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 71 (v := 75558441059130727138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 92 (v := 77919624300565549745227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 107 (v := 80280807542000372352075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 175 (v := 82641990783435194958923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 128 (v := 85003174024870017565771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 123 (v := 87364357266304840172619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 140 (v := 89725540507739662779467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 131 (v := 92086723749174485386315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 111 (v := 103892639956348598420555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 152 (v := 106253823197783421027403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 54 (v := 108615006439218243634251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 191 (v := 113337372922087888847947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 167 (v := 115698556163522711454795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 104 (v := 118059739404957534061643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 97 (v := 120420922646392356668491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 52 (v := 151116304785045050557515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 161 (v := 153477488026479873164363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 169 (v := 155838671267914695771211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 29 (v := 158199854509349518378059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 95 (v := 160561037750784340984907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 63 (v := 162922220992219163591755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 71 (v := 165283404233653986198603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 85 (v := 167644587475088808805451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 44 (v := 179450503682262921839691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 121 (v := 181811686923697744446539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 125 (v := 184172870165132567053387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 22 (v := 188895236648002212267083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 183 (v := 191256419889437034873931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 111 (v := 193617603130871857480779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 68 (v := 195978786372306680087627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 178 (v := 226674168510959373976651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 37 (v := 229035351752394196583499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 36 (v := 231396534993829019190347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 27 (v := 233757718235263841797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 131 (v := 236118901476698664404043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 123 (v := 238480084718133487010891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 177 (v := 240841267959568309617739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 100 (v := 243202451201003132224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 76 (v := 255008367408177245258827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 103 (v := 257369550649612067865675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 20 (v := 264453100373916535686219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 18 (v := 266814283615351358293067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 40 (v := 269175466856786180899915) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1504, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 12), (9, 12), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (8, 12), (9, 12), (10, 11), (11, 12)]), (3328, [(7, 8)]), (3360, [(7, 8)]), (3392, [(7, 8)]), (3424, [(7, 8)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)]), (3680, [(0, 12), (1, 9), (2, 10), (3, 6), (4, 5), (5, 11), (7, 11), (8, 12)])]
theorem walked : RowMask.check 577333216403719243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 577333216403719243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 577333216403719243 keys moves eq walked)
end DeltaLeaf5x2
