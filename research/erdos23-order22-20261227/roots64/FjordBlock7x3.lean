import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch026
import Batch028
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch056
import Batch057
import Batch062
import Batch063
import Batch067
import Batch070
import Batch078
import Batch081
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch105
import Batch147
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
import Batch159
import Batch162
import Batch171
import Batch174
import Batch176
import Batch177
import Batch183
import Batch184
import Batch186
import Batch191
import Batch192
import Batch194
import Batch195
import Batch199
import Batch202
import Batch204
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
import Batch250
import Batch252
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch269
import Batch271
import Batch273
import Batch275
import Batch279
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import Batch308
import Batch309
import Batch310
import Batch312
import Batch313
import Batch315
import Batch316
import Batch318
import Batch319
import Batch320
import Batch321
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x2
def keys : List Nat := [288584841476211787, 590584395200181863499, 1180880205558887515211, 2361471826276298818635, 3542063446993710122059, 4722655067711121425483, 5903246688428532728907, 7083838309145944032331, 8264429929863355335755, 9445021550580766639179, 11806204792015589246027, 14167388033450411852875, 16528571274885234459723, 18889754516320057066571, 20070346137037468369995, 23612120999189702280267, 24792712619907113583691, 28334487482059347493963, 33056853964928992707659, 56668686379277218776139, 57849277999994630079563, 61391052862146863989835, 62571644482864275293259, 66113419345016509203531, 70835785827886154417227, 75558152310755799630923, 76738743931473210934347, 77919335552190622237771, 79099927172908033541195, 80280518793625444844619, 81461110414342856148043, 82641702035060267451467, 83822293655777678754891, 85002885276495090058315, 87364068517929912665163, 89725251759364735272011, 92086435000799557878859, 94447618242234380485707, 95628209862951791789131, 99169984725104025699403, 100350576345821437002827, 103892351207973670913099, 108614717690843316126795, 132226550105191542195275, 133407141725908953498699, 136948916588061187408971, 138129508208778598712395, 141671283070930832622667, 146393649553800477836363, 151116016036670123050059, 152296607657387534353483, 153477199278104945656907, 154657790898822356960331, 155838382519539768263755, 157018974140257179567179, 158199565760974590870603, 159380157381692002174027, 160560749002409413477451, 162921932243844236084299, 165283115485279058691147, 167644298726713881297995, 170005481968148703904843, 171186073588866115208267, 174727848451018349118539, 175908440071735760421963, 179450214933887994332235, 184172581416757639545931, 207784413831105865614411, 208965005451823276917835, 212506780313975510828107, 213687371934692922131531, 217229146796845156041803, 221951513279714801255499, 226673879762584446469195, 227854471383301857772619, 229035063004019269076043, 230215654624736680379467, 231396246245454091682891, 232576837866171502986315, 233757429486888914289739, 234938021107606325593163, 236118612728323736896587, 238479795969758559503435, 240840979211193382110283, 243202162452628204717131, 245563345694063027323979, 246743937314780438627403, 250285712176932672537675, 251466303797650083841099, 255008078659802317751371, 259730445142671962965067, 283342277557020189033547, 284522869177737600336971, 288064644039889834247243, 289245235660607245550667, 292787010522759479460939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 68 (v := 288584841476211787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 152 (v := 590584395200181863499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 32 (v := 1180880205558887515211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 72 (v := 2361471826276298818635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 185 (v := 3542063446993710122059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 152 (v := 4722655067711121425483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 143 (v := 5903246688428532728907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 169 (v := 7083838309145944032331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 156 (v := 8264429929863355335755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 82 (v := 9445021550580766639179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 176 (v := 11806204792015589246027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 182 (v := 14167388033450411852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 139 (v := 16528571274885234459723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 106 (v := 18889754516320057066571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 155 (v := 20070346137037468369995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 55 (v := 23612120999189702280267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 80 (v := 24792712619907113583691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 166 (v := 28334487482059347493963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 52 (v := 33056853964928992707659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 171 (v := 56668686379277218776139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 9 (v := 57849277999994630079563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 11 (v := 61391052862146863989835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 133 (v := 62571644482864275293259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 139 (v := 66113419345016509203531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 170 (v := 70835785827886154417227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 34 (v := 75558152310755799630923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 113 (v := 76738743931473210934347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 75 (v := 77919335552190622237771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 177 (v := 79099927172908033541195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 74 (v := 80280518793625444844619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 48 (v := 81461110414342856148043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 160 (v := 82641702035060267451467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 56 (v := 83822293655777678754891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 109 (v := 85002885276495090058315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 113 (v := 87364068517929912665163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 128 (v := 89725251759364735272011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 123 (v := 92086435000799557878859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 25 (v := 94447618242234380485707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 142 (v := 95628209862951791789131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 27 (v := 99169984725104025699403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 96 (v := 100350576345821437002827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 96 (v := 103892351207973670913099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 44 (v := 108614717690843316126795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 91 (v := 132226550105191542195275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 61 (v := 133407141725908953498699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 110 (v := 136948916588061187408971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 21 (v := 138129508208778598712395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 56 (v := 141671283070930832622667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 141 (v := 146393649553800477836363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 6 (v := 151116016036670123050059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 191 (v := 152296607657387534353483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 122 (v := 153477199278104945656907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 156 (v := 154657790898822356960331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 128 (v := 155838382519539768263755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 179 (v := 157018974140257179567179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 185 (v := 158199565760974590870603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 135 (v := 159380157381692002174027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 53 (v := 160560749002409413477451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 30 (v := 162921932243844236084299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 43 (v := 165283115485279058691147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 62 (v := 167644298726713881297995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 38 (v := 170005481968148703904843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 136 (v := 171186073588866115208267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 173 (v := 174727848451018349118539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 180 (v := 175908440071735760421963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 7 (v := 179450214933887994332235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 108 (v := 184172581416757639545931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 85 (v := 207784413831105865614411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 175 (v := 208965005451823276917835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 65 (v := 212506780313975510828107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 161 (v := 213687371934692922131531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 8 (v := 217229146796845156041803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 52 (v := 221951513279714801255499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 141 (v := 226673879762584446469195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 104 (v := 227854471383301857772619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 20 (v := 229035063004019269076043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 173 (v := 230215654624736680379467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 4 (v := 231396246245454091682891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 133 (v := 232576837866171502986315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 12 (v := 233757429486888914289739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 96 (v := 234938021107606325593163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 112 (v := 236118612728323736896587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 113 (v := 238479795969758559503435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 166 (v := 240840979211193382110283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 92 (v := 243202162452628204717131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 121 (v := 245563345694063027323979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 173 (v := 246743937314780438627403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 57 (v := 250285712176932672537675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 21 (v := 251466303797650083841099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 61 (v := 255008078659802317751371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 114 (v := 259730445142671962965067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 43 (v := 283342277557020189033547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 108 (v := 284522869177737600336971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 119 (v := 288064644039889834247243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 144 (v := 289245235660607245550667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 153 (v := 292787010522759479460939) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (264, [(11, 12)]), (280, [(11, 12)]), (328, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(11, 12)]), (528, [(8, 9)]), (536, [(11, 12)]), (576, [(8, 9)]), (584, [(11, 12)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (776, [(11, 12)]), (792, [(11, 12)]), (840, [(11, 12)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2576, [(8, 9)]), (2624, [(8, 9)]), (2640, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3600, [(8, 9)]), (3648, [(8, 9)]), (3664, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 288584841476211787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 288584841476211787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 288584841476211787 keys moves eq walked)
end FjordLeaf7x2
namespace FjordLeaf7x3
def keys : List Nat := [432700029552067659, 590728510388257719371, 1181024320746963371083, 1771320131105669022795, 2361615941464374674507, 2951911751823080326219, 3542207562181785977931, 4132503372540491629643, 4722799182899197281355, 5313094993257902933067, 5903390803616608584779, 6493686613975314236491, 7083982424334019888203, 7674278234692725539915, 8264574045051431191627, 9445165665768842495051, 11806348907203665101899, 14167532148638487708747, 16528715390073310315595, 18889898631508132922443, 19480194441866838574155, 20070490252225544225867, 20660786062584249877579, 23612265114377778136139, 24202560924736483787851, 24792856735095189439563, 25383152545453895091275, 28334631597247423349835, 33056998080117068563531, 56668830494465294632011, 57259126304824000283723, 57849422115182705935435, 58439717925541411587147, 61391196977334939845707, 61981492787693645497419, 62571788598052351149131, 63162084408411056800843, 66113563460204585059403, 70835929943074230273099, 75558296425943875486795, 76738888046661286790219, 77919479667378698093643, 79100071288096109397067, 80280662908813520700491, 81461254529530932003915, 82641846150248343307339, 83822437770965754610763, 85003029391683165914187, 87364212633117988521035, 89725395874552811127883, 92086579115987633734731, 94447762357422456341579, 95628353978139867645003, 99170128840292101555275, 100350720461009512858699, 103892495323161746768971, 108614861806031391982667, 132226694220379618051147, 133407285841097029354571, 136949060703249263264843, 138129652323966674568267, 141671427186118908478539, 146393793668988553692235, 226674023877772522325067, 227854615498489933628491, 229035207119207344931915, 230215798739924756235339, 231396390360642167538763, 232576981981359578842187, 233757573602076990145611, 234938165222794401449035, 236118756843511812752459, 238479940084946635359307, 240841123326381457966155, 243202306567816280573003, 245563489809251103179851, 246744081429968514483275, 250285856292120748393547, 251466447912838159696971, 255008222774990393607243, 259730589257860038820939, 283342421672208264889419, 284523013292925676192843, 288064788155077910103115, 289245379775795321406539, 292787154637947555316811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 109 (v := 432700029552067659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 173 (v := 590728510388257719371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 73 (v := 1181024320746963371083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 10 (v := 1771320131105669022795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 107 (v := 2361615941464374674507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 71 (v := 2951911751823080326219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 26 (v := 3542207562181785977931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 121 (v := 4132503372540491629643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 189 (v := 4722799182899197281355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 41 (v := 5313094993257902933067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 171 (v := 5903390803616608584779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 129 (v := 6493686613975314236491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 10 (v := 7083982424334019888203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 96 (v := 7674278234692725539915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 184 (v := 8264574045051431191627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 120 (v := 9445165665768842495051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 14 (v := 11806348907203665101899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 16 (v := 14167532148638487708747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 161 (v := 16528715390073310315595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 136 (v := 18889898631508132922443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 73 (v := 19480194441866838574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 175 (v := 20070490252225544225867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 35 (v := 20660786062584249877579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 80 (v := 23612265114377778136139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 55 (v := 24202560924736483787851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 96 (v := 24792856735095189439563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 119 (v := 25383152545453895091275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 7 (v := 28334631597247423349835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 69 (v := 33056998080117068563531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 181 (v := 56668830494465294632011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 159 (v := 57259126304824000283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 13 (v := 57849422115182705935435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 126 (v := 58439717925541411587147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 18 (v := 61391196977334939845707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 112 (v := 61981492787693645497419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 136 (v := 62571788598052351149131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 8 (v := 63162084408411056800843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 151 (v := 66113563460204585059403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 177 (v := 70835929943074230273099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 66 (v := 75558296425943875486795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 135 (v := 76738888046661286790219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 87 (v := 77919479667378698093643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 182 (v := 79100071288096109397067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 103 (v := 80280662908813520700491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 67 (v := 81461254529530932003915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 171 (v := 82641846150248343307339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 61 (v := 83822437770965754610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 124 (v := 85003029391683165914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 119 (v := 87364212633117988521035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 138 (v := 89725395874552811127883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 129 (v := 92086579115987633734731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 43 (v := 94447762357422456341579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 154 (v := 95628353978139867645003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 41 (v := 99170128840292101555275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 106 (v := 100350720461009512858699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 107 (v := 103892495323161746768971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 52 (v := 108614861806031391982667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 93 (v := 132226694220379618051147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 62 (v := 133407285841097029354571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 112 (v := 136949060703249263264843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 22 (v := 138129652323966674568267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 61 (v := 141671427186118908478539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 145 (v := 146393793668988553692235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 173 (v := 226674023877772522325067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 126 (v := 227854615498489933628491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 32 (v := 229035207119207344931915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 178 (v := 230215798739924756235339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 32 (v := 231396390360642167538763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 152 (v := 232576981981359578842187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 23 (v := 233757573602076990145611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 101 (v := 234938165222794401449035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 127 (v := 236118756843511812752459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 119 (v := 238479940084946635359307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 175 (v := 240841123326381457966155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 98 (v := 243202306567816280573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 139 (v := 245563489809251103179851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 185 (v := 246744081429968514483275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 71 (v := 250285856292120748393547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 31 (v := 251466447912838159696971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 72 (v := 255008222774990393607243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 119 (v := 259730589257860038820939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 45 (v := 283342421672208264889419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 109 (v := 284523013292925676192843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 120 (v := 288064788155077910103115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 145 (v := 289245379775795321406539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 158 (v := 292787154637947555316811) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2), (10, 11)]), (12, [(1, 2), (10, 11)]), (20, [(1, 2), (10, 11)]), (28, [(11, 12)]), (36, [(1, 2), (10, 11)]), (44, [(11, 12)]), (52, [(1, 2), (10, 11)]), (60, [(11, 12)]), (68, [(1, 2), (10, 11)]), (76, [(11, 12)]), (84, [(1, 2), (10, 11)]), (92, [(11, 12)]), (100, [(1, 2), (10, 11)]), (108, [(11, 12)]), (116, [(1, 2), (10, 11)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1028, [(1, 2), (10, 11)]), (1044, [(1, 2), (10, 11)]), (1060, [(1, 2), (10, 11)]), (1076, [(1, 2), (10, 11)]), (1092, [(1, 2), (10, 11)]), (1108, [(1, 2), (10, 11)]), (1124, [(1, 2), (10, 11)]), (1140, [(1, 2), (10, 11)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2048, [(1, 2), (10, 11)]), (2064, [(1, 2), (10, 11)]), (2080, [(1, 2), (10, 11)]), (2096, [(1, 2), (10, 11)]), (2112, [(1, 2), (10, 11)]), (2128, [(1, 2), (10, 11)]), (2144, [(1, 2), (10, 11)]), (2160, [(1, 2), (10, 11)]), (2176, [(1, 2), (10, 11)]), (2208, [(1, 2), (10, 11)]), (2240, [(1, 2), (10, 11)]), (2272, [(1, 2), (10, 11)]), (2304, [(1, 2), (10, 11)]), (2320, [(1, 2), (10, 11)]), (2368, [(1, 2), (10, 11)]), (2384, [(1, 2), (10, 11)]), (2432, [(1, 2), (10, 11)]), (2496, [(1, 2), (10, 11)]), (2560, [(8, 9)]), (2576, [(8, 9)]), (2624, [(8, 9)]), (2640, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (2816, [(1, 2), (10, 11)]), (2832, [(1, 2), (10, 11)]), (2880, [(1, 2), (10, 11)]), (2896, [(1, 2), (10, 11)]), (2944, [(1, 2), (10, 11)]), (3008, [(1, 2), (10, 11)]), (3584, [(8, 9)]), (3600, [(8, 9)]), (3648, [(8, 9)]), (3664, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 432700029552067659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 432700029552067659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 432700029552067659 keys moves eq walked)
end FjordLeaf7x3
