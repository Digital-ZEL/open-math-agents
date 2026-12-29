import Batch007
import Batch016
import Batch023
import Batch028
import Batch033
import Batch038
import Batch043
import Batch051
import Batch060
import Batch065
import Batch069
import Batch075
import Batch080
import Batch088
import Batch089
import Batch091
import Batch097
import Batch115
import Batch116
import Batch120
import Batch124
import Batch129
import Batch130
import Batch132
import Batch134
import Batch139
import Batch143
import Batch167
import Batch168
import Batch173
import Batch181
import Batch184
import Batch197
import Batch198
import Batch200
import Batch203
import Batch204
import Batch235
import Batch236
import Batch243
import Batch248
import Batch256
import Batch257
import Batch260
import Batch267
import Batch273
import Batch277
import Batch307
import Batch312
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x28
def keys : List Nat := [20200069579877581899, 1200791690297288885323, 2381383311014700188747, 3561974931732111492171, 4742566552449522795595, 5923158173166934099019, 7103749793884345402443, 9464933035319168009291, 11826116276753990616139, 14187299518188813222987, 16548482759623635829835, 18909666001058458436683, 20090257621775869740107, 23632032483928103650379, 24812624104645514953803, 28354398966797748864075, 37799131932537039291467, 38979723553254450594891, 42521498415406684505163, 43702090036124095808587, 47243864898276329718859, 75578063795494201001035, 76758655416211612304459, 80300430278363846214731, 81481021899081257518155, 94467529726972781855819, 95648121347690193159243, 99189896209842427069515, 100370487830559838372939, 151135927521408524420171, 155858294004278169633867, 160580660487147814847563, 170025393452887105274955, 174747759935756750488651, 179470126418626395702347, 226693791247322847839307, 231416157730192493053003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 53 (v := 20200069579877581899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 125 (v := 1200791690297288885323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 33 (v := 2381383311014700188747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 7 (v := 3561974931732111492171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 108 (v := 4742566552449522795595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 170 (v := 5923158173166934099019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 14 (v := 7103749793884345402443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 50 (v := 9464933035319168009291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 16 (v := 11826116276753990616139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 78 (v := 14187299518188813222987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 58 (v := 16548482759623635829835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 57 (v := 18909666001058458436683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 88 (v := 20090257621775869740107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 188 (v := 23632032483928103650379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 61 (v := 24812624104645514953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 106 (v := 28354398966797748864075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 134 (v := 37799131932537039291467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 144 (v := 38979723553254450594891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 163 (v := 42521498415406684505163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 74 (v := 43702090036124095808587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 22 (v := 47243864898276329718859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 164 (v := 75578063795494201001035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 103 (v := 76758655416211612304459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 32 (v := 80300430278363846214731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 73 (v := 81481021899081257518155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 171 (v := 94467529726972781855819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 91 (v := 95648121347690193159243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 139 (v := 99189896209842427069515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 174 (v := 100370487830559838372939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 123 (v := 151135927521408524420171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 147 (v := 155858294004278169633867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 134 (v := 160580660487147814847563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 115 (v := 170025393452887105274955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 81 (v := 174747759935756750488651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 25 (v := 179470126418626395702347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 41 (v := 226693791247322847839307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 84 (v := 231416157730192493053003) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (544, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (560, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (608, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (624, [(11, 12)]), (672, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3328, [(0, 10), (1, 5), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)]), (3392, [(0, 10), (1, 5), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 20200069579877581899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20200069579877581899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20200069579877581899 keys moves eq walked)
end EmberLeaf0x28
namespace EmberLeaf0x29
def keys : List Nat := [20776530332181005387, 4743143013201826219083, 9465509496071471432779, 18910242461810761860171, 28354975427550052287563, 37799708393289342714955, 42522074876158987928651, 47244441359028633142347, 75578640256246504424523, 80301006739116149638219, 94468106187725085279307, 151136503982160827843659, 160581236947900118271051, 170025969913639408698443, 179470702879378699125835, 226694367708075151262795, 245583833639553732117579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 96 (v := 20776530332181005387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 145 (v := 4743143013201826219083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 88 (v := 9465509496071471432779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 91 (v := 18910242461810761860171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 134 (v := 28354975427550052287563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 163 (v := 37799708393289342714955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 185 (v := 42522074876158987928651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 46 (v := 47244441359028633142347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 13 (v := 75578640256246504424523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 67 (v := 80301006739116149638219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 188 (v := 94468106187725085279307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 162 (v := 151136503982160827843659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 169 (v := 160581236947900118271051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 146 (v := 170025969913639408698443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 50 (v := 179470702879378699125835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 81 (v := 226694367708075151262795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 101 (v := 245583833639553732117579) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 20776530332181005387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20776530332181005387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20776530332181005387 keys moves eq walked)
end EmberLeaf0x29
namespace EmberLeaf0x30
def keys : List Nat := [21352991084484428875, 1201944611801895732299, 2382536232519307035723, 4743719473954129642571, 5924311094671540945995, 7104902715388952249419, 9466085956823774856267, 11827269198258597463115, 14188452439693420069963, 18910818922563065283659, 20091410543280476587083, 23633185405432710497355, 28355551888302355711051, 37800284854041646138443, 38980876474759057441867, 40161468095476468745291, 42522651336911291352139, 43703242957628702655563, 44883834578346113958987, 47245017819780936565835, 49606201061215759172683, 75579216716998807848011, 76759808337716219151435, 80301583199868453061707, 81482174820585864365131, 94468682648477388702795, 95649274269194800006219, 99191049131347033916491, 151137080442913131267147, 153498263684347953873995, 160581813408652421694539, 162942996650087244301387, 170026546374391712121931, 179471279340131002549323, 226694944168827454686283, 245584410100306035541067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 114 (v := 21352991084484428875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 144 (v := 1201944611801895732299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 51 (v := 2382536232519307035723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 163 (v := 4743719473954129642571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 188 (v := 5924311094671540945995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 30 (v := 7104902715388952249419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 103 (v := 9466085956823774856267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 30 (v := 11827269198258597463115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 89 (v := 14188452439693420069963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 103 (v := 18910818922563065283659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 95 (v := 20091410543280476587083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 5 (v := 23633185405432710497355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 147 (v := 28355551888302355711051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 177 (v := 37800284854041646138443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 157 (v := 38980876474759057441867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 16 (v := 40161468095476468745291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 5 (v := 42522651336911291352139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 85 (v := 43703242957628702655563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 81 (v := 44883834578346113958987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 58 (v := 47245017819780936565835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 116 (v := 49606201061215759172683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 31 (v := 75579216716998807848011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 111 (v := 76759808337716219151435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 85 (v := 80301583199868453061707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 81 (v := 81482174820585864365131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 4 (v := 94468682648477388702795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 94 (v := 95649274269194800006219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 146 (v := 99191049131347033916491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 180 (v := 151137080442913131267147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 144 (v := 153498263684347953873995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 184 (v := 160581813408652421694539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 75 (v := 162942996650087244301387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 158 (v := 170026546374391712121931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 63 (v := 179471279340131002549323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 97 (v := 226694944168827454686283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 109 (v := 245584410100306035541067) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (1, 2), (3, 12), (5, 10), (8, 9)]), (336, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 21352991084484428875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21352991084484428875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21352991084484428875 keys moves eq walked)
end EmberLeaf0x30
namespace EmberLeaf0x31
def keys : List Nat := [21929451836787852363, 2383112693271610459211, 4744295934706433066059, 7105479176141255672907, 9466662417576078279755, 11827845659010900886603, 14189028900445723493451, 18911395383315368707147, 23633761866185013920843, 28356128349054659134539, 37800861314793949561931, 42523227797663594775627, 47245594280533239989323, 75579793177751111271499, 80302159660620756485195, 94469259109229692126283, 99191625592099337339979, 151137656903665434690635, 160582389869404725118027, 170027122835144015545419, 179471855800883305972811, 226695520629579758109771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 136 (v := 21929451836787852363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 73 (v := 2383112693271610459211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 178 (v := 4744295934706433066059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 49 (v := 7105479176141255672907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 124 (v := 9466662417576078279755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 50 (v := 11827845659010900886603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 95 (v := 14189028900445723493451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 119 (v := 18911395383315368707147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 14 (v := 23633761866185013920843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 165 (v := 28356128349054659134539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 4 (v := 37800861314793949561931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 16 (v := 42523227797663594775627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 76 (v := 47245594280533239989323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 53 (v := 75579793177751111271499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 99 (v := 80302159660620756485195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 12 (v := 94469259109229692126283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 149 (v := 99191625592099337339979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 8 (v := 151137656903665434690635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 11 (v := 160582389869404725118027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 173 (v := 170027122835144015545419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 78 (v := 179471855800883305972811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 119 (v := 226695520629579758109771) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (544, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (608, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (672, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (704, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (3328, [(0, 10), (1, 5), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 21929451836787852363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21929451836787852363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21929451836787852363 keys moves eq walked)
end EmberLeaf0x31
namespace EmberLeaf0x32
def keys : List Nat := [22505912589091275851, 2383689154023913882699, 4744872395458736489547, 7106055636893559096395, 14189605361198026916939, 16550788602632849523787, 18911971844067672130635, 23634338326937317344331, 37801437775546252985419, 42523804258415898199115, 75580369638503414694987, 80302736121373059908683, 94469835569981995549771, 99192202052851640763467, 226696097090332061533259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 149 (v := 22505912589091275851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 85 (v := 2383689154023913882699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 187 (v := 4744872395458736489547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 60 (v := 7106055636893559096395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 101 (v := 14189605361198026916939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 74 (v := 16550788602632849523787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 128 (v := 18911971844067672130635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 19 (v := 23634338326937317344331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 16 (v := 37801437775546252985419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 22 (v := 42523804258415898199115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 66 (v := 75580369638503414694987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 107 (v := 80302736121373059908683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 19 (v := 94469835569981995549771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 154 (v := 99192202052851640763467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 130 (v := 226696097090332061533259) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7), (10, 11)]), (48, [(3, 4), (6, 7), (10, 11)]), (80, [(3, 4), (6, 7), (10, 11)]), (112, [(3, 4), (6, 7), (10, 11)]), (128, [(3, 4), (6, 7), (10, 11)]), (160, [(3, 4), (6, 7), (10, 11)]), (272, [(3, 4), (6, 7), (10, 11)]), (336, [(3, 4), (6, 7), (10, 11)]), (384, [(3, 4), (6, 7), (10, 11)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (528, [(3, 4), (6, 7), (10, 11)]), (544, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (560, [(3, 4), (6, 7), (10, 11)]), (592, [(3, 4), (6, 7), (10, 11)]), (608, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (624, [(3, 4), (6, 7), (10, 11)]), (640, [(3, 4), (6, 7), (10, 11)]), (672, [(3, 4), (6, 7), (10, 11)]), (704, [(0, 6), (1, 2), (4, 12), (5, 11), (8, 9), (9, 12), (10, 11), (11, 12)]), (736, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (1040, [(3, 4), (6, 7), (10, 11)]), (1104, [(3, 4), (6, 7), (10, 11)]), (1296, [(3, 4), (6, 7), (10, 11)]), (1360, [(3, 4), (6, 7), (10, 11)]), (2048, [(3, 4), (6, 7), (10, 11)]), (2176, [(3, 4), (6, 7), (10, 11)]), (2304, [(3, 4), (6, 7), (10, 11)]), (2432, [(3, 4), (6, 7), (10, 11)]), (3328, [(0, 10), (1, 5), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 22505912589091275851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22505912589091275851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22505912589091275851 keys moves eq walked)
end EmberLeaf0x32
