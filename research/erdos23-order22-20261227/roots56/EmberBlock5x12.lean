import Batch005
import Batch012
import Batch015
import Batch021
import Batch022
import Batch025
import Batch027
import Batch032
import Batch036
import Batch038
import Batch042
import Batch045
import Batch049
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch069
import Batch070
import Batch074
import Batch078
import Batch083
import Batch085
import Batch088
import Batch090
import Batch092
import Batch096
import Batch102
import Batch103
import Batch106
import Batch108
import Batch113
import Batch114
import Batch119
import Batch120
import Batch123
import Batch125
import Batch128
import Batch131
import Batch132
import Batch133
import Batch134
import Batch135
import Batch137
import Batch138
import Batch141
import Batch142
import Batch143
import Batch144
import Batch145
import Batch147
import Batch149
import Batch150
import Batch152
import Batch153
import Batch155
import Batch156
import Batch159
import Batch160
import Batch161
import Batch165
import Batch166
import Batch175
import Batch180
import Batch185
import Batch188
import Batch191
import Batch192
import Batch193
import Batch194
import Batch197
import Batch201
import Batch203
import Batch205
import Batch206
import Batch208
import Batch209
import Batch210
import Batch233
import Batch234
import Batch240
import Batch247
import Batch250
import Batch255
import Batch256
import Batch258
import Batch262
import Batch263
import Batch284
import Batch285
import Batch287
import Batch291
import Batch292
import Batch294
import Batch295
import Batch297
import Batch305
import Batch311
import Batch314
import Batch316
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x11
def keys : List Nat := [10683383159304782923, 600979193518010434635, 1191275003876716086347, 2371866624594127389771, 2962162434952833041483, 3552458245311538693195, 4733049866028949996619, 5323345676387655648331, 5913641486746361300043, 7094233107463772603467, 9455416348898595210315, 10636007969616006513739, 11816599590333417817163, 12997191211050829120587, 14177782831768240424011, 15358374452485651727435, 16538966073203063030859, 18900149314637885637707, 19490445124996591289419, 21261332556072708244555, 21851628366431413896267, 23622515797507530851403, 24212811607866236503115, 25983699038942353458251, 28344882280377176065099, 30706065521811998671947, 33067248763246821278795, 35428432004681643885643, 37789615246116466492491, 38379911056475172144203, 38970206866833877795915, 40150798487551289099339, 40741094297909994751051, 41331390108268700402763, 42511981728986111706187, 43102277539344817357899, 43692573349703523009611, 44873164970420934313035, 47234348211855756919883, 48414939832573168223307, 49595531453290579526731, 51956714694725402133579, 54317897936160224740427, 56679081177595047347275, 57269376987953752998987, 59040264419029869954123, 61401447660464692560971, 63762630901899515167819, 66123814143334337774667, 68484997384769160381515, 70846180626203982988363, 73207363867638805595211, 75568547109073628202059, 77929730350508450808907, 80290913591943273415755, 82652096833378096022603, 85013280074812918629451, 87374463316247741236299, 89735646557682563843147, 92096829799117386449995, 94458013040552209056843, 96819196281987031663691, 99180379523421854270539, 101541562764856676877387, 103902746006291499484235, 106263929247726322091083, 108625112489161144697931, 110986295730595967304779, 151126410834987951621195, 152307002455705362924619, 155848777317857596834891, 157029368938575008138315, 160571143800727242048587, 161751735421444653352011, 165293510283596887262283, 166474101904314298565707, 188905342697945113330763, 190085934318662524634187, 193627709180814758544459, 194808300801532169847883, 198350075663684403758155, 199530667284401815061579, 203072442146554048971851, 226684274560902275040331, 231406641043771920254027, 236129007526641565467723, 240851374009511210681419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 6 (v := 10683383159304782923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 94 (v := 600979193518010434635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 137 (v := 1191275003876716086347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 151 (v := 2371866624594127389771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 135 (v := 2962162434952833041483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 97 (v := 3552458245311538693195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 48 (v := 4733049866028949996619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 99 (v := 5323345676387655648331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 66 (v := 5913641486746361300043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 39 (v := 7094233107463772603467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 155 (v := 9455416348898595210315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 138 (v := 10636007969616006513739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 34 (v := 11816599590333417817163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 63 (v := 12997191211050829120587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 150 (v := 14177782831768240424011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 38 (v := 15358374452485651727435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 174 (v := 16538966073203063030859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 34 (v := 18900149314637885637707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 116 (v := 19490445124996591289419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 75 (v := 21261332556072708244555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 55 (v := 21851628366431413896267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 81 (v := 23622515797507530851403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 67 (v := 24212811607866236503115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 149 (v := 25983699038942353458251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 94 (v := 28344882280377176065099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 169 (v := 30706065521811998671947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 72 (v := 33067248763246821278795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 179 (v := 35428432004681643885643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 154 (v := 37789615246116466492491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 57 (v := 38379911056475172144203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 78 (v := 38970206866833877795915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 18 (v := 40150798487551289099339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 67 (v := 40741094297909994751051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 143 (v := 41331390108268700402763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 143 (v := 42511981728986111706187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 136 (v := 43102277539344817357899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 36 (v := 43692573349703523009611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 162 (v := 44873164970420934313035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 175 (v := 47234348211855756919883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 84 (v := 48414939832573168223307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 186 (v := 49595531453290579526731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 119 (v := 51956714694725402133579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 61 (v := 54317897936160224740427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 32 (v := 56679081177595047347275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 178 (v := 57269376987953752998987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 58 (v := 59040264419029869954123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 159 (v := 61401447660464692560971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 81 (v := 63762630901899515167819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 159 (v := 66123814143334337774667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 32 (v := 68484997384769160381515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 113 (v := 70846180626203982988363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 162 (v := 73207363867638805595211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 191 (v := 75568547109073628202059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 101 (v := 77929730350508450808907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 13 (v := 80290913591943273415755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 101 (v := 82652096833378096022603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 11 (v := 85013280074812918629451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 189 (v := 87374463316247741236299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 91 (v := 89735646557682563843147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 168 (v := 92096829799117386449995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 25 (v := 94458013040552209056843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 89 (v := 96819196281987031663691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 71 (v := 99180379523421854270539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 64 (v := 101541562764856676877387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 113 (v := 103902746006291499484235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 181 (v := 106263929247726322091083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 166 (v := 108625112489161144697931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 151 (v := 110986295730595967304779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 102 (v := 151126410834987951621195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 167 (v := 152307002455705362924619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 178 (v := 155848777317857596834891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 98 (v := 157029368938575008138315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 149 (v := 160571143800727242048587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 155 (v := 161751735421444653352011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 52 (v := 165293510283596887262283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 29 (v := 166474101904314298565707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 130 (v := 188905342697945113330763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 141 (v := 190085934318662524634187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 43 (v := 193627709180814758544459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 38 (v := 194808300801532169847883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 153 (v := 198350075663684403758155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 152 (v := 199530667284401815061579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 26 (v := 203072442146554048971851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 90 (v := 226684274560902275040331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 152 (v := 231406641043771920254027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 133 (v := 236129007526641565467723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 54 (v := 240851374009511210681419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (11, 12)]), (120, [(11, 12)]), (240, [(3, 4), (7, 8), (11, 12)]), (360, [(11, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (688, [(3, 4), (7, 8), (11, 12)]), (720, [(3, 4), (5, 6), (7, 8), (11, 12)]), (752, [(3, 4), (7, 8), (11, 12)]), (808, [(11, 12)]), (840, [(5, 6), (11, 12)]), (872, [(11, 12)]), (2768, [(3, 4), (5, 6), (7, 8), (11, 12)])]
theorem walked : RowMask.check 10683383159304782923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10683383159304782923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10683383159304782923 keys moves eq walked)
end EmberLeaf5x11
namespace EmberLeaf5x12
def keys : List Nat := [12989226168518476875, 603285036527224128587, 1193580846885929780299, 2374172467603341083723, 2964468277962046735435, 3554764088320752387147, 7096538950472986297419, 8277130571190397600843, 9457722191907808904267, 10638313812625220207691, 11818905433342631511115, 12999497054060042814539, 16541271916212276724811, 17721863536929688028235, 18902455157647099331659, 19492750968005804983371, 21263638399081921938507, 21853934209440627590219, 25986004881951567152203, 28347188123386389759051, 30708371364821212365899, 35430737847690857579595, 37791921089125680186443, 38382216899484385838155, 38972512709843091489867, 40153104330560502793291, 40743400140919208445003, 41333695951277914096715, 44875470813430148006987, 46056062434147559310411, 47236654054864970613835, 48417245675582381917259, 49597837296299793220683, 50778428917017204524107, 54320203779169438434379, 56681387020604261041227, 57271682830962966692939, 59042570262039083648075, 59632866072397789299787, 63764936744908728861771, 66126119986343551468619, 68487303227778374075467, 73209669710648019289163, 75570852952082841896011, 77932036193517664502859, 82654402676387309716555, 85015585917822132323403, 87376769159256954930251, 92099135642126600143947, 94460318883561422750795, 96821502124996245357643, 101543868607865890571339, 103905051849300713178187, 106266235090735535785035, 110988601573605180998731, 151128716677997165315147, 152309308298714576618571, 160573449643736455742539, 161754041264453867045963, 188907648540954327024715, 190088240161671738328139, 198352381506693617452107, 199532973127411028755531, 226686580403911488734283, 236131313369650779161675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 121 (v := 12989226168518476875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 100 (v := 603285036527224128587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 187 (v := 1193580846885929780299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 35 (v := 2374172467603341083723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 139 (v := 2964468277962046735435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 121 (v := 3554764088320752387147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 98 (v := 7096538950472986297419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 159 (v := 8277130571190397600843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 63 (v := 9457722191907808904267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 158 (v := 10638313812625220207691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 101 (v := 11818905433342631511115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 68 (v := 12999497054060042814539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 0 (v := 16541271916212276724811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 56 (v := 17721863536929688028235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 110 (v := 18902455157647099331659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 121 (v := 19492750968005804983371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 122 (v := 21263638399081921938507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 58 (v := 21853934209440627590219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 164 (v := 25986004881951567152203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 156 (v := 28347188123386389759051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 11 (v := 30708371364821212365899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 185 (v := 35430737847690857579595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 65 (v := 37791921089125680186443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 62 (v := 38382216899484385838155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 97 (v := 38972512709843091489867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 62 (v := 40153104330560502793291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 69 (v := 40743400140919208445003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 150 (v := 41333695951277914096715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 0 (v := 44875470813430148006987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 71 (v := 46056062434147559310411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 55 (v := 47236654054864970613835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 91 (v := 48417245675582381917259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 26 (v := 49597837296299793220683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 100 (v := 50778428917017204524107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 67 (v := 54320203779169438434379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 61 (v := 56681387020604261041227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 181 (v := 57271682830962966692939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 70 (v := 59042570262039083648075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 167 (v := 59632866072397789299787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 84 (v := 63764936744908728861771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 175 (v := 66126119986343551468619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 38 (v := 68487303227778374075467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 165 (v := 73209669710648019289163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 95 (v := 75570852952082841896011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 130 (v := 77932036193517664502859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 121 (v := 82654402676387309716555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 43 (v := 85015585917822132323403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 6 (v := 87376769159256954930251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 172 (v := 92099135642126600143947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 82 (v := 94460318883561422750795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 105 (v := 96821502124996245357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 67 (v := 101543868607865890571339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 129 (v := 103905051849300713178187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 184 (v := 106266235090735535785035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 152 (v := 110988601573605180998731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 21 (v := 151128716677997165315147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 175 (v := 152309308298714576618571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 55 (v := 160573449643736455742539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 161 (v := 161754041264453867045963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 35 (v := 188907648540954327024715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 147 (v := 190088240161671738328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 30 (v := 198352381506693617452107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 156 (v := 199532973127411028755531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 186 (v := 226686580403911488734283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 165 (v := 236131313369650779161675) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 11), (8, 12), (9, 11), (10, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (320, [(5, 6)]), (328, [(5, 6)]), (360, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 11), (8, 12), (9, 11), (10, 12)]), (448, [(5, 6)]), (536, [(11, 12)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (592, [(5, 6)]), (600, [(11, 12)]), (616, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 11), (8, 12), (9, 11), (10, 12)]), (632, [(11, 12)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8), (11, 12)]), (832, [(5, 6)]), (840, [(5, 6)]), (872, [(11, 12)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)])]
theorem walked : RowMask.check 12989226168518476875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12989226168518476875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12989226168518476875 keys moves eq walked)
end EmberLeaf5x12
