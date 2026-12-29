import Batch005
import Batch006
import Batch008
import Batch012
import Batch016
import Batch023
import Batch028
import Batch033
import Batch034
import Batch039
import Batch043
import Batch046
import Batch050
import Batch052
import Batch060
import Batch065
import Batch069
import Batch074
import Batch076
import Batch078
import Batch080
import Batch088
import Batch089
import Batch091
import Batch098
import Batch106
import Batch114
import Batch129
import Batch138
import Batch145
import Batch149
import Batch150
import Batch151
import Batch153
import Batch154
import Batch157
import Batch160
import Batch166
import Batch168
import Batch173
import Batch176
import Batch177
import Batch180
import Batch181
import Batch184
import Batch185
import Batch186
import Batch188
import Batch189
import Batch192
import Batch193
import Batch194
import Batch197
import Batch198
import Batch200
import Batch203
import Batch204
import Batch207
import Batch210
import Batch213
import Batch214
import Batch219
import Batch222
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch234
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch257
import Batch260
import Batch262
import Batch263
import Batch285
import Batch306
import Batch308
import Batch309
import Batch312
import Batch313
import Batch315
import Batch316
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x33
def keys : List Nat := [13835412520606663755, 9458568378259897091147, 18903301343999187518539, 37792767275477768373323, 47237500241217058800715, 56682233206956349228107, 75571699138434930082891, 85016432104174220510283, 94461165069913510937675, 113350631001392091792459, 132240096932870672647243, 151129562864349253502027, 188908494727306415211595, 226687426590263576921163, 264466358453220738630731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 138 (v := 13835412520606663755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 75 (v := 9458568378259897091147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 118 (v := 18903301343999187518539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 77 (v := 37792767275477768373323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 63 (v := 47237500241217058800715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 64 (v := 56682233206956349228107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 107 (v := 75571699138434930082891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 49 (v := 85016432104174220510283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 89 (v := 94461165069913510937675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 161 (v := 113350631001392091792459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 174 (v := 132240096932870672647243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 33 (v := 151129562864349253502027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 43 (v := 188908494727306415211595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 6 (v := 226687426590263576921163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 120 (v := 264466358453220738630731) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1664, [(8, 9), (11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 13835412520606663755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13835412520606663755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13835412520606663755 keys moves eq walked)
end FjordLeaf7x33
namespace FjordLeaf7x34
def keys : List Nat := [16141255529820357707, 4738507738399465571403, 9460874221269110785099, 14183240704138755998795, 18905607187008401212491, 23627973669878046426187, 37795073118486982067275, 42517439601356627280971, 47239806084226272494667, 51962172567095917708363, 56684539049965562922059, 61406905532835208135755, 75574004981444143776843, 80296371464313788990539, 85018737947183434204235, 89741104430053079417931, 94463470912922724631627, 99185837395792369845323, 113352936844401305486411, 118075303327270950700107, 122797669810140595913803, 132242402775879886341195, 136964769258749531554891, 151131868707358467195979, 188910800570315628905547, 226689732433272790615115, 264468664296229952324683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 54 (v := 16141255529820357707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 10 (v := 4738507738399465571403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 143 (v := 9460874221269110785099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 9 (v := 14183240704138755998795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 170 (v := 18905607187008401212491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 138 (v := 23627973669878046426187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 176 (v := 37795073118486982067275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 79 (v := 42517439601356627280971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 130 (v := 47239806084226272494667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 150 (v := 51962172567095917708363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 81 (v := 56684539049965562922059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 176 (v := 61406905532835208135755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 190 (v := 75574004981444143776843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 139 (v := 80296371464313788990539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 87 (v := 85018737947183434204235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 111 (v := 89741104430053079417931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 127 (v := 94463470912922724631627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 108 (v := 99185837395792369845323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 33 (v := 113352936844401305486411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 68 (v := 118075303327270950700107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 18 (v := 122797669810140595913803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 177 (v := 132242402775879886341195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 167 (v := 136964769258749531554891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 138 (v := 151131868707358467195979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 135 (v := 188910800570315628905547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 82 (v := 226689732433272790615115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 168 (v := 264468664296229952324683) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(11, 12)]), (1728, [(8, 9), (11, 12)]), (1920, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 16141255529820357707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16141255529820357707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16141255529820357707 keys moves eq walked)
end FjordLeaf7x34
namespace FjordLeaf7x35
def keys : List Nat := [27670470575888827467, 18917136402054469682251, 56696068265011631391819, 75585534196490212246603, 94475000127968793101387, 151143397922404535665739, 226701261648318859084875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 62 (v := 27670470575888827467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 39 (v := 18917136402054469682251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 185 (v := 56696068265011631391819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 149 (v := 75585534196490212246603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 84 (v := 94475000127968793101387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 113 (v := 151143397922404535665739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 10 (v := 226701261648318859084875) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (1536, [(8, 9)]), (1792, [(11, 12)])]
theorem walked : RowMask.check 27670470575888827467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27670470575888827467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27670470575888827467 keys moves eq walked)
end FjordLeaf7x35
namespace FjordLeaf7x36
def keys : List Nat := [27958700952040539211, 618254511310746190923, 1208550321669451842635, 2389141942386863146059, 3569733563104274449483, 4750325183821685752907, 5930916804539097056331, 7111508425256508359755, 8292100045973919663179, 9472691666691330966603, 11833874908126153573451, 14195058149560976180299, 16556241390995798787147, 18917424632430621393995, 19507720442789327045707, 20098016253148032697419, 23639791115300266607691, 24820382736017677911115, 28362157598169911821387, 33084524081039557035083, 56696356495387783103563, 57286652305746488755275, 57876948116105194406987, 61418722978257428317259, 62599314598974839620683, 66141089461127073530955, 70863455943996718744651, 75585822426866363958347, 76766414047583775261771, 77947005668301186565195, 79127597289018597868619, 80308188909736009172043, 81488780530453420475467, 82669372151170831778891, 83849963771888243082315, 85030555392605654385739, 87391738634040476992587, 89752921875475299599435, 92114105116910122206283, 94475288358344944813131, 95655879979062356116555, 99197654841214590026827, 100378246461932001330251, 103920021324084235240523, 108642387806953880454219, 132254220221302106522699, 133434811842019517826123, 136976586704171751736395, 138157178324889163039819, 141698953187041396950091, 146421319669911042163787, 151143686152780687377483, 152324277773498098680907, 153504869394215509984331, 154685461014932921287755, 155866052635650332591179, 157046644256367743894603, 158227235877085155198027, 159407827497802566501451, 160588419118519977804875, 162949602359954800411723, 165310785601389623018571, 167671968842824445625419, 226701549878695010796619, 227882141499412422100043, 229062733120129833403467, 230243324740847244706891, 231423916361564656010315, 232604507982282067313739, 233785099602999478617163, 234965691223716889920587, 236146282844434301224011, 238507466085869123830859, 240868649327303946437707, 243229832568738769044555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 76 (v := 27958700952040539211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 166 (v := 618254511310746190923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 182 (v := 1208550321669451842635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 137 (v := 2389141942386863146059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 45 (v := 3569733563104274449483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 52 (v := 4750325183821685752907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 16 (v := 5930916804539097056331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 86 (v := 7111508425256508359755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 31 (v := 8292100045973919663179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 10 (v := 9472691666691330966603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 95 (v := 11833874908126153573451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 124 (v := 14195058149560976180299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 82 (v := 16556241390995798787147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 52 (v := 18917424632430621393995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 141 (v := 19507720442789327045707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 118 (v := 20098016253148032697419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 65 (v := 23639791115300266607691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 76 (v := 24820382736017677911115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 27 (v := 28362157598169911821387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 178 (v := 33084524081039557035083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 2 (v := 56696356495387783103563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 188 (v := 57286652305746488755275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 95 (v := 57876948116105194406987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 36 (v := 61418722978257428317259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 186 (v := 62599314598974839620683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 116 (v := 66141089461127073530955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 188 (v := 70863455943996718744651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 161 (v := 75585822426866363958347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 123 (v := 76766414047583775261771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 25 (v := 77947005668301186565195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 40 (v := 79127597289018597868619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 150 (v := 80308188909736009172043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 87 (v := 81488780530453420475467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 169 (v := 82669372151170831778891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 89 (v := 83849963771888243082315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 51 (v := 85030555392605654385739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 37 (v := 87391738634040476992587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 181 (v := 89752921875475299599435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 185 (v := 92114105116910122206283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 90 (v := 94475288358344944813131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 99 (v := 95655879979062356116555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 184 (v := 99197654841214590026827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 178 (v := 100378246461932001330251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 67 (v := 103920021324084235240523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 44 (v := 108642387806953880454219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 187 (v := 132254220221302106522699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 80 (v := 133434811842019517826123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 172 (v := 136976586704171751736395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 38 (v := 138157178324889163039819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 40 (v := 141698953187041396950091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 81 (v := 146421319669911042163787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 126 (v := 151143686152780687377483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 55 (v := 152324277773498098680907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 161 (v := 153504869394215509984331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 86 (v := 154685461014932921287755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 180 (v := 155866052635650332591179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 149 (v := 157046644256367743894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 42 (v := 158227235877085155198027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 30 (v := 159407827497802566501451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 22 (v := 160588419118519977804875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 79 (v := 162949602359954800411723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 111 (v := 165310785601389623018571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 156 (v := 167671968842824445625419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 22 (v := 226701549878695010796619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 14 (v := 227882141499412422100043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 162 (v := 229062733120129833403467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 190 (v := 230243324740847244706891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 107 (v := 231423916361564656010315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 7 (v := 232604507982282067313739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 90 (v := 233785099602999478617163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 106 (v := 234965691223716889920587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 66 (v := 236146282844434301224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 154 (v := 238507466085869123830859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 80 (v := 240868649327303946437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 116 (v := 243229832568738769044555) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (280, [(11, 12)]), (328, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(11, 12)]), (576, [(8, 9)]), (584, [(11, 12)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (792, [(11, 12)]), (840, [(11, 12)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)])]
theorem walked : RowMask.check 27958700952040539211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27958700952040539211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27958700952040539211 keys moves eq walked)
end FjordLeaf7x36
