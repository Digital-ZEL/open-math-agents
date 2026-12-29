import Batch006
import Batch007
import Batch008
import Batch009
import Batch016
import Batch017
import Batch022
import Batch023
import Batch024
import Batch027
import Batch050
import Batch051
import Batch052
import Batch055
import Batch059
import Batch060
import Batch062
import Batch074
import Batch075
import Batch076
import Batch080
import Batch083
import Batch084
import Batch085
import Batch097
import Batch098
import Batch100
import Batch103
import Batch104
import Batch114
import Batch115
import Batch116
import Batch123
import Batch124
import Batch138
import Batch139
import Batch143
import Batch144
import Batch166
import Batch167
import Batch168
import Batch169
import Batch173
import Batch175
import Batch176
import Batch177
import Batch188
import Batch189
import Batch191
import Batch192
import Batch197
import Batch198
import Batch200
import Batch201
import Batch202
import Batch206
import Batch207
import Batch208
import Batch209
import Batch214
import Batch215
import Batch217
import Batch222
import Batch223
import Batch234
import Batch235
import Batch236
import Batch237
import Batch243
import Batch256
import Batch257
import Batch260
import Batch267
import Batch268
import Batch271
import Batch276
import Batch277
import Batch279
import Batch285
import Batch288
import Batch295
import Batch296
import Batch306
import Batch307
import Batch314
import Batch318
import Batch321
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x15
def keys : List Nat := [15564741030264636491, 1196156361747675939915, 2376747982465087243339, 3557339603182498546763, 9460297706769555063883, 10640889327486966367307, 11821480948204377670731, 13002072568921788974155, 18905030672508845491275, 20085622293226256794699, 21266213913943668098123, 22446805534661079401547, 28349763638248135918667, 29530355258965547222091, 30710946879682958525515, 31891538500400369828939, 37794496603987426346059, 40155679845422248952907, 47239229569726716773451, 49600412811161539380299, 75573428466944588055627, 76754020087661999359051, 77934611708379410662475, 79115203329096821965899, 85018161432683878483019, 86198753053401289786443, 87379344674118701089867, 88559936294836112393291, 94462894398423168910411, 95643486019140580213835, 96824077639857991517259, 98004669260575402820683, 103907627364162459337803, 105088218984879870641227, 106268810605597281944651, 113352360329901749765195, 115713543571336572372043, 122797093295641040192587, 125158276537075862799435, 151131292192858911474763, 188910224055816073184331, 226689155918773234893899, 264468087781730396603467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 39 (v := 15564741030264636491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 33 (v := 1196156361747675939915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 101 (v := 2376747982465087243339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 137 (v := 3557339603182498546763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 131 (v := 9460297706769555063883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 181 (v := 10640889327486966367307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 142 (v := 11821480948204377670731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 76 (v := 13002072568921788974155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 165 (v := 18905030672508845491275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 59 (v := 20085622293226256794699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 152 (v := 21266213913943668098123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 185 (v := 22446805534661079401547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 9 (v := 28349763638248135918667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 147 (v := 29530355258965547222091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 39 (v := 30710946879682958525515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 168 (v := 31891538500400369828939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 164 (v := 37794496603987426346059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 105 (v := 40155679845422248952907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 119 (v := 47239229569726716773451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 54 (v := 49600412811161539380299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 180 (v := 75573428466944588055627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 55 (v := 76754020087661999359051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 156 (v := 77934611708379410662475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 34 (v := 79115203329096821965899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 79 (v := 85018161432683878483019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 25 (v := 86198753053401289786443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 16 (v := 87379344674118701089867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 111 (v := 88559936294836112393291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 123 (v := 94462894398423168910411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 79 (v := 95643486019140580213835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 119 (v := 96824077639857991517259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 16 (v := 98004669260575402820683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 148 (v := 103907627364162459337803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 99 (v := 105088218984879870641227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 187 (v := 106268810605597281944651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 25 (v := 113352360329901749765195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 36 (v := 115713543571336572372043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 10 (v := 122797093295641040192587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 70 (v := 125158276537075862799435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 124 (v := 151131292192858911474763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 124 (v := 188910224055816073184331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 72 (v := 226689155918773234893899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 161 (v := 264468087781730396603467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 15564741030264636491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15564741030264636491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15564741030264636491 keys moves eq walked)
end DeltaLeaf1x15
namespace DeltaLeaf1x16
def keys : List Nat := [18447044791781753931, 37797378907748943463499, 75576310770706105173067, 151134174496620428592203, 226692038222534752011339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 110 (v := 18447044791781753931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 32 (v := 37797378907748943463499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 37 (v := 75576310770706105173067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 181 (v := 151134174496620428592203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 114 (v := 226692038222534752011339) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18447044791781753931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18447044791781753931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18447044791781753931 keys moves eq walked)
end DeltaLeaf1x16
namespace DeltaLeaf1x17
def keys : List Nat := [19599966296388600907, 2380783207731211207755, 9464332932035679028299, 18909065897774969455691, 28353798863514259883083, 37798531829253550310475, 40159715070688372917323, 47243264794992840737867, 75577463692210712020043, 77938646933645534626891, 85022196657950002447435, 94466929623689292874827, 103911662589428583302219, 113356395555167873729611, 122801128520907164157003, 151135327418125035439179, 160580060383864325866571, 170024793349603616293963, 179469526315342906721355, 226693191144039358858315, 236137924109778649285707, 245582657075517939713099, 255027390041257230140491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 10 (v := 19599966296388600907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 183 (v := 2380783207731211207755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 12 (v := 9464332932035679028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 24 (v := 18909065897774969455691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 71 (v := 28353798863514259883083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 98 (v := 37798531829253550310475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 163 (v := 40159715070688372917323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 184 (v := 47243264794992840737867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 123 (v := 75577463692210712020043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 184 (v := 77938646933645534626891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 128 (v := 85022196657950002447435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 152 (v := 94466929623689292874827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 183 (v := 103911662589428583302219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 76 (v := 113356395555167873729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 42 (v := 122801128520907164157003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 80 (v := 151135327418125035439179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 97 (v := 160580060383864325866571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 82 (v := 170024793349603616293963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 183 (v := 179469526315342906721355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 5 (v := 226693191144039358858315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 188 (v := 236137924109778649285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 72 (v := 245582657075517939713099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 27 (v := 255027390041257230140491) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(160, [(11, 12)]), (288, [(11, 12)]), (416, [(11, 12)]), (672, [(11, 12)]), (1184, [(11, 12)]), (1312, [(11, 12)]), (1440, [(11, 12)]), (1568, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 19599966296388600907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19599966296388600907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19599966296388600907 keys moves eq walked)
end DeltaLeaf1x17
namespace DeltaLeaf1x18
def keys : List Nat := [23058730810209141835, 9467791696549499569227, 18912524662288789996619, 37801990593767370851403, 47246723559506661278795, 75580922456724532560971, 85025655422463822988363, 94470388388203113415755, 113359854319681694270539, 151138786182638855980107, 170028252114117436834891, 226696649908553179399243, 245586115840031760254027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 150 (v := 23058730810209141835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 136 (v := 9467791696549499569227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 129 (v := 18912524662288789996619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 17 (v := 37801990593767370851403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 87 (v := 47246723559506661278795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 67 (v := 75580922456724532560971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 8 (v := 85025655422463822988363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 20 (v := 94470388388203113415755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 127 (v := 113359854319681694270539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 19 (v := 151138786182638855980107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 179 (v := 170028252114117436834891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 131 (v := 226696649908553179399243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 122 (v := 245586115840031760254027) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 23058730810209141835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23058730810209141835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23058730810209141835 keys moves eq walked)
end DeltaLeaf1x18
namespace DeltaLeaf1x19
def keys : List Nat := [24211652314815988811, 2385394893749638595659, 9468944618054106416203, 11830127859488929023051, 18913677583793396843595, 21274860825228219450443, 28358410549532687270987, 37803143515271977698379, 40164326756706800305227, 47247876481011268125771, 49609059722446090732619, 75582075378229139407947, 77943258619663962014795, 85026808343968429835339, 87387991585403252442187, 94471541309707720262731, 96832724551142542869579, 103916274275447010690123, 113361007241186301117515, 115722190482621123724363, 122805740206925591544907, 151139939104143462827083, 170029405035622043681867, 226697802830057786246219, 245587268761536367101003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 5 (v := 24211652314815988811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 100 (v := 2385394893749638595659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 169 (v := 9468944618054106416203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 71 (v := 11830127859488929023051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 175 (v := 18913677583793396843595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 49 (v := 21274860825228219450443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 187 (v := 28358410549532687270987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 48 (v := 37803143515271977698379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 52 (v := 40164326756706800305227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 107 (v := 47247876481011268125771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 147 (v := 49609059722446090732619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 106 (v := 75582075378229139407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 18 (v := 77943258619663962014795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 30 (v := 85026808343968429835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 32 (v := 87387991585403252442187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 47 (v := 94471541309707720262731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 132 (v := 96832724551142542869579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 46 (v := 103916274275447010690123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 145 (v := 113361007241186301117515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 47 (v := 115722190482621123724363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 69 (v := 122805740206925591544907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 64 (v := 151139939104143462827083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 31 (v := 170029405035622043681867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 165 (v := 226697802830057786246219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 143 (v := 245587268761536367101003) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(416, [(11, 12)]), (1440, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 24211652314815988811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24211652314815988811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24211652314815988811 keys moves eq walked)
end DeltaLeaf1x19
namespace DeltaLeaf1x20
def keys : List Nat := [36893788865491305547, 75594757514779814724683, 151152621240694138143819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 160 (v := 36893788865491305547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 45 (v := 75594757514779814724683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 13 (v := 151152621240694138143819) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36893788865491305547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36893788865491305547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36893788865491305547 keys moves eq walked)
end DeltaLeaf1x20
namespace DeltaLeaf1x21
def keys : List Nat := [37470249617794729035, 1218061870335206032459, 2398653491052617335883, 9482203215357085156427, 11843386456791907763275, 18926936181096375583819, 21288119422531198190667, 28371669146835666011211, 30732852388270488618059, 37816402112574956438603, 40177585354009779045451, 47261135078314246865995, 49622318319749069472843, 75595333975532118148171, 76775925596249529451595, 77956517216966940755019, 85040066941271408575563, 87401250182706231182411, 94484799907010699002955, 96845983148445521609803, 103929532872749989430347, 106290716114184812037195, 113374265838489279857739, 115735449079924102464587, 122818998804228570285131, 125180182045663392891979, 151153197701446441567307, 153514380942881264174155, 160597930667185731994699, 162959113908620554601547, 170042663632925022422091, 172403846874359845028939, 179487396598664312849483, 181848579840099135456331, 188932129564403603276875, 191293312805838425883723, 198376862530142893704267, 200738045771577716311115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 21 (v := 37470249617794729035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 25 (v := 1218061870335206032459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 4 (v := 2398653491052617335883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 84 (v := 9482203215357085156427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 136 (v := 11843386456791907763275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 109 (v := 18926936181096375583819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 111 (v := 21288119422531198190667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 94 (v := 28371669146835666011211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 177 (v := 30732852388270488618059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 174 (v := 37816402112574956438603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 124 (v := 40177585354009779045451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 185 (v := 47261135078314246865995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 1 (v := 49622318319749069472843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 79 (v := 75595333975532118148171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 140 (v := 76775925596249529451595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 42 (v := 77956517216966940755019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 98 (v := 85040066941271408575563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 50 (v := 87401250182706231182411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 124 (v := 94484799907010699002955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 146 (v := 96845983148445521609803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 113 (v := 103929532872749989430347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 16 (v := 106290716114184812037195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 7 (v := 113374265838489279857739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 50 (v := 115735449079924102464587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 100 (v := 122818998804228570285131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 77 (v := 125180182045663392891979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 66 (v := 151153197701446441567307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 188 (v := 153514380942881264174155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 65 (v := 160597930667185731994699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 98 (v := 162959113908620554601547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 84 (v := 170042663632925022422091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 71 (v := 172403846874359845028939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 92 (v := 179487396598664312849483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 32 (v := 181848579840099135456331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 182 (v := 188932129564403603276875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 171 (v := 191293312805838425883723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 40 (v := 198376862530142893704267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 83 (v := 200738045771577716311115) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 37470249617794729035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37470249617794729035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37470249617794729035 keys moves eq walked)
end DeltaLeaf1x21
