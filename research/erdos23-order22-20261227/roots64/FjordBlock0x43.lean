import Batch007
import Batch016
import Batch023
import Batch028
import Batch033
import Batch038
import Batch043
import Batch051
import Batch056
import Batch060
import Batch065
import Batch067
import Batch069
import Batch075
import Batch084
import Batch088
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch115
import Batch116
import Batch124
import Batch129
import Batch134
import Batch139
import Batch143
import Batch146
import Batch167
import Batch168
import Batch176
import Batch181
import Batch185
import Batch197
import Batch198
import Batch201
import Batch235
import Batch236
import Batch243
import Batch248
import Batch256
import Batch257
import Batch260
import Batch262
import Batch267
import Batch271
import Batch273
import Batch277
import Batch279
import Batch280
import Batch307
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x40
def keys : List Nat := [20199506625595638859, 1200791127343006942283, 2381382748060418245707, 3561974368777829549131, 4742565989495240852555, 5923157610212652155979, 7103749230930063459403, 9464932472364886066251, 10645524093082297369675, 11826115713799708673099, 14187298955234531279947, 15367890575951942583371, 16548482196669353886795, 18909665438104176493643, 21270848679538999100491, 23632031920973821707339, 25993215162408644314187, 28354398403843466921035, 30715581645278289527883, 33076764886713112134731, 35437948128147934741579, 37799131369582757348427, 40160314611017579955275, 42521497852452402562123, 44882681093887225168971, 47243864335322047775819, 49605047576756870382667, 51966230818191692989515, 75578063232539919057995, 77939246473974741664843, 80300429715409564271691, 82661612956844386878539, 151135926958454242477131, 155858293441323887690827, 160580659924193532904523, 165303026407063178118219, 170025392889932823331915, 174747759372802468545611, 179470125855672113759307, 184192492338541758973003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 51 (v := 20199506625595638859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 123 (v := 1200791127343006942283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 31 (v := 2381382748060418245707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 5 (v := 3561974368777829549131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 106 (v := 4742565989495240852555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 168 (v := 5923157610212652155979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 12 (v := 7103749230930063459403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 48 (v := 9464932472364886066251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 41 (v := 10645524093082297369675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 14 (v := 11826115713799708673099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 76 (v := 14187298955234531279947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 83 (v := 15367890575951942583371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 56 (v := 16548482196669353886795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 55 (v := 18909665438104176493643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 7 (v := 21270848679538999100491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 186 (v := 23632031920973821707339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 7 (v := 25993215162408644314187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 104 (v := 28354398403843466921035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 94 (v := 30715581645278289527883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 149 (v := 33076764886713112134731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 41 (v := 35437948128147934741579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 132 (v := 37799131369582757348427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 2 (v := 40160314611017579955275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 161 (v := 42521497852452402562123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 70 (v := 44882681093887225168971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 20 (v := 47243864335322047775819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 104 (v := 49605047576756870382667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 1 (v := 51966230818191692989515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 162 (v := 75578063232539919057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 2 (v := 77939246473974741664843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 30 (v := 80300429715409564271691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 154 (v := 82661612956844386878539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 121 (v := 151135926958454242477131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 145 (v := 155858293441323887690827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 132 (v := 160580659924193532904523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 110 (v := 165303026407063178118219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 113 (v := 170025392889932823331915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 79 (v := 174747759372802468545611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 23 (v := 179470125855672113759307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 51 (v := 184192492338541758973003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (528, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (560, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (592, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (624, [(11, 12)]), (656, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (688, [(11, 12)]), (720, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (736, [(0, 9), (1, 12), (3, 10), (4, 11), (5, 8), (6, 7), (10, 11), (11, 12)]), (752, [(11, 12)]), (1280, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1312, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1344, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1376, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (3072, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3136, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)]), (3392, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 20199506625595638859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20199506625595638859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20199506625595638859 keys moves eq walked)
end FjordLeaf0x40
namespace FjordLeaf0x41
def keys : List Nat := [20775967377899062347, 4743142450247544276043, 9465508933117189489739, 18910241898856479917131, 28354974864595770344523, 37799707830335060771915, 47244440796074351199307, 75578639693292222481483, 80301006176161867695179, 94468105624770803336267, 151136503419206545900619, 160581236384945836328011, 170025969350685126755403, 179470702316424417182795, 226694367145120869319755, 245583833076599450174539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 93 (v := 20775967377899062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 142 (v := 4743142450247544276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 85 (v := 9465508933117189489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 88 (v := 18910241898856479917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 131 (v := 28354974864595770344523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 161 (v := 37799707830335060771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 44 (v := 47244440796074351199307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 10 (v := 75578639693292222481483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 64 (v := 80301006176161867695179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 185 (v := 94468105624770803336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 159 (v := 151136503419206545900619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 166 (v := 160581236384945836328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 143 (v := 170025969350685126755403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 47 (v := 179470702316424417182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 78 (v := 226694367145120869319755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 99 (v := 245583833076599450174539) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (1, 2), (4, 11), (5, 12), (8, 9), (9, 11), (10, 12)]), (704, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 20775967377899062347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20775967377899062347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20775967377899062347 keys moves eq walked)
end FjordLeaf0x41
namespace FjordLeaf0x42
def keys : List Nat := [21352428130202485835, 1201944048847613789259, 2382535669565025092683, 4743718910999847699531, 5924310531717259002955, 7104902152434670306379, 9466085393869492913227, 10646677014586904216651, 11827268635304315520075, 18910818359608783340619, 21272001601043605947467, 28355551325348073768011, 30716734566782896374859, 37800284291087364195403, 40161467532522186802251, 47245017256826654622795, 49606200498261477229643, 75579216154044525904971, 77940399395479348511819, 80301582636914171118667, 82662765878348993725515, 151137079879958849324107, 153498263121393671930955, 160581812845698139751499, 162942996087132962358347, 170026545811437430178891, 172387729052872252785739, 179471278777176720606283, 181832462018611543213131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 111 (v := 21352428130202485835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 141 (v := 1201944048847613789259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 48 (v := 2382535669565025092683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 160 (v := 4743718910999847699531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 185 (v := 5924310531717259002955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 27 (v := 7104902152434670306379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 100 (v := 9466085393869492913227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 50 (v := 10646677014586904216651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 27 (v := 11827268635304315520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 100 (v := 18910818359608783340619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 16 (v := 21272001601043605947467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 144 (v := 28355551325348073768011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 104 (v := 30716734566782896374859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 175 (v := 37800284291087364195403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 14 (v := 40161467532522186802251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 56 (v := 47245017256826654622795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 114 (v := 49606200498261477229643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 28 (v := 75579216154044525904971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 5 (v := 77940399395479348511819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 82 (v := 80301582636914171118667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 157 (v := 82662765878348993725515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 177 (v := 151137079879958849324107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 141 (v := 153498263121393671930955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 181 (v := 160581812845698139751499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 72 (v := 162942996087132962358347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 155 (v := 170026545811437430178891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 56 (v := 172387729052872252785739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 60 (v := 179471278777176720606283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 25 (v := 181832462018611543213131) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (320, [(0, 6), (4, 12), (5, 11), (10, 12)]), (352, [(0, 6), (4, 12), (5, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (528, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (560, [(11, 12)]), (576, [(0, 6), (1, 2), (4, 11), (5, 12), (8, 9), (9, 11), (10, 12)]), (592, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (608, [(0, 6), (1, 2), (4, 11), (5, 12), (8, 9), (9, 11), (10, 12)]), (624, [(11, 12)]), (656, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (688, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (752, [(11, 12)]), (1280, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1312, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (10, 12)]), (1376, [(0, 6), (4, 12), (5, 11), (10, 12)]), (3072, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3104, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)]), (3360, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 21352428130202485835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21352428130202485835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21352428130202485835 keys moves eq walked)
end FjordLeaf0x42
namespace FjordLeaf0x43
def keys : List Nat := [21928888882505909323, 2383112130317328516171, 4744295371752151123019, 7105478613186973729867, 9466661854621796336715, 11827845096056618943563, 18911394820361086764107, 21272578061795909370955, 28356127786100377191499, 30717311027535199798347, 37800860751839667618891, 40162043993274490225739, 47245593717578958046283, 49606776959013780653131, 75579792614796829328459, 77940975856231651935307, 80302159097666474542155, 82663342339101297149003, 94469258546275410183243, 96830441787710232790091, 151137656340711152747595, 160582389306450443174987, 170027122272189733602379, 179471855237929024029771, 226695520066625476166731, 245584985998104057021515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 134 (v := 21928888882505909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 71 (v := 2383112130317328516171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 176 (v := 4744295371752151123019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 47 (v := 7105478613186973729867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 122 (v := 9466661854621796336715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 48 (v := 11827845096056618943563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 117 (v := 18911394820361086764107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 30 (v := 21272578061795909370955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 163 (v := 28356127786100377191499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 118 (v := 30717311027535199798347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 2 (v := 37800860751839667618891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 33 (v := 40162043993274490225739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 74 (v := 47245593717578958046283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 132 (v := 49606776959013780653131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 51 (v := 75579792614796829328459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 11 (v := 77940975856231651935307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 97 (v := 80302159097666474542155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 162 (v := 82663342339101297149003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 10 (v := 94469258546275410183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 129 (v := 96830441787710232790091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 6 (v := 151137656340711152747595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 9 (v := 160582389306450443174987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 171 (v := 170027122272189733602379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 76 (v := 179471855237929024029771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 117 (v := 226695520066625476166731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 115 (v := 245584985998104057021515) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 12), (5, 11), (10, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (1, 2), (4, 11), (5, 12), (8, 9), (9, 11), (10, 12)]), (608, [(0, 6), (1, 2), (4, 11), (5, 12), (8, 9), (9, 11), (10, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (10, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 21928888882505909323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21928888882505909323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21928888882505909323 keys moves eq walked)
end FjordLeaf0x43
