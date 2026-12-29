import Batch010
import Batch011
import Batch013
import Batch017
import Batch025
import Batch028
import Batch035
import Batch039
import Batch044
import Batch046
import Batch053
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch077
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch118
import Batch119
import Batch125
import Batch131
import Batch134
import Batch135
import Batch140
import Batch144
import Batch170
import Batch171
import Batch174
import Batch182
import Batch184
import Batch190
import Batch191
import Batch199
import Batch200
import Batch204
import Batch205
import Batch208
import Batch215
import Batch216
import Batch220
import Batch222
import Batch238
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch269
import Batch270
import Batch271
import Batch273
import Batch274
import Batch277
import Batch278
import Batch279
import Batch280
import Batch287
import Batch289
import Batch291
import Batch292
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x60
def keys : List Nat := [50729831809369441355, 9495462797548659868747, 18940195763287950296139, 28384928729027240723531, 37829661694766531150923, 47274394660505821578315, 75608593557723692860491, 85053326523462983287883, 94498059489202273715275, 103942792454941564142667, 113387525420680854570059, 122832258386420144997451, 151166457283638016279627, 188945389146595177989195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 156 (v := 50729831809369441355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 120 (v := 9495462797548659868747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 180 (v := 18940195763287950296139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 81 (v := 28384928729027240723531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 47 (v := 37829661694766531150923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 132 (v := 47274394660505821578315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 123 (v := 75608593557723692860491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 34 (v := 85053326523462983287883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 96 (v := 94498059489202273715275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 5 (v := 103942792454941564142667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 184 (v := 113387525420680854570059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 174 (v := 122832258386420144997451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 187 (v := 151166457283638016279627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 39 (v := 188945389146595177989195) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 50729831809369441355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50729831809369441355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50729831809369441355 keys moves eq walked)
end FjordLeaf4x60
namespace FjordLeaf4x61
def keys : List Nat := [51306292561672864843, 1231897913279084168267, 2412489533996495471691, 4773672775431318078539, 7134856016866140685387, 9496039258300963292235, 10676630879018374595659, 11857222499735785899083, 14218405741170608505931, 18940772224040253719627, 20121363844757665023051, 21301955465475076326475, 23663138706909898933323, 26024321948344721540171, 28385505189779544147019, 30746688431214366753867, 37830238155518834574411, 40191421396953657181259, 42552604638388479788107, 44913787879823302394955, 47274971121258125001803, 49636154362692947608651, 75609170018475996283979, 76789761639193407587403, 80331536501345641497675, 85053902984215286711371, 86234494604932698014795, 94498635949954577138763, 95679227570671988442187, 99221002432824222352459, 103943368915693867566155, 113388101881433157993547, 118110468364302803207243, 122832834847172448420939, 151167033744390319703115, 153528216985825142309963, 155889400227259964916811, 158250583468694787523659, 188945965607347481412683, 191307148848782304019531, 193668332090217126626379, 196029515331651949233227]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 166 (v := 51306292561672864843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 167 (v := 1231897913279084168267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 8 (v := 2412489533996495471691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 153 (v := 4773672775431318078539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 57 (v := 7134856016866140685387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 129 (v := 9496039258300963292235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 149 (v := 10676630879018374595659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 72 (v := 11857222499735785899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 65 (v := 14218405741170608505931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 184 (v := 18940772224040253719627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 22 (v := 20121363844757665023051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 26 (v := 21301955465475076326475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 29 (v := 23663138706909898933323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 81 (v := 26024321948344721540171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 89 (v := 28385505189779544147019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 52 (v := 30746688431214366753867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 57 (v := 37830238155518834574411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 20 (v := 40191421396953657181259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 61 (v := 42552604638388479788107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 190 (v := 44913787879823302394955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 141 (v := 47274971121258125001803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 60 (v := 49636154362692947608651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 133 (v := 75609170018475996283979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 48 (v := 76789761639193407587403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 170 (v := 80331536501345641497675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 43 (v := 85053902984215286711371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 100 (v := 86234494604932698014795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 100 (v := 94498635949954577138763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 161 (v := 95679227570671988442187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 81 (v := 99221002432824222352459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 13 (v := 103943368915693867566155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 190 (v := 113388101881433157993547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 34 (v := 118110468364302803207243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 180 (v := 122832834847172448420939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 5 (v := 151167033744390319703115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 107 (v := 153528216985825142309963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 128 (v := 155889400227259964916811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 106 (v := 158250583468694787523659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 49 (v := 188945965607347481412683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 40 (v := 191307148848782304019531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 183 (v := 193668332090217126626379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 177 (v := 196029515331651949233227) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(0, 8), (1, 11), (2, 12), (3, 11), (4, 11), (5, 9), (6, 7), (7, 11), (9, 12), (10, 12)]), (432, [(11, 12)]), (448, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 11), (7, 8), (9, 12), (10, 12)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1360, [(11, 12)]), (1424, [(0, 8), (1, 11), (2, 12), (3, 11), (4, 11), (5, 9), (6, 7), (7, 11), (9, 12), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 51306292561672864843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51306292561672864843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51306292561672864843 keys moves eq walked)
end FjordLeaf4x61
namespace FjordLeaf4x62
def keys : List Nat := [55341517827796829259, 37834273380784958538827, 75613205243742120248395, 113392137106699281957963, 151171068969656443667531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 190 (v := 55341517827796829259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 76 (v := 37834273380784958538827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 157 (v := 75613205243742120248395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 12 (v := 113392137106699281957963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 26 (v := 151171068969656443667531) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55341517827796829259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55341517827796829259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55341517827796829259 keys moves eq walked)
end FjordLeaf4x62
namespace FjordLeaf4x63
def keys : List Nat := [55629748203948541003, 645925558562654192715, 1236221368921359844427, 2416812989638771147851, 3597404610356182451275, 4777996231073593754699, 5958587851791005058123, 7139179472508416361547, 8319771093225827664971, 9500362713943238968395, 10680954334660650271819, 11861545955378061575243, 13042137576095472878667, 14222729196812884182091, 15403320817530295485515, 16583912438247706788939, 18945095679682529395787, 20125687300399940699211, 21306278921117352002635, 22486870541834763306059, 23667462162552174609483, 24848053783269585912907, 26028645403986997216331, 27209237024704408519755, 28389828645421819823179, 29570420266139231126603, 30751011886856642430027, 31931603507574053733451, 33112195128291465036875, 34292786749008876340299, 35473378369726287643723, 37834561611161110250571, 38424857421519815902283, 40195744852595932857419, 42556928094030755464267, 44918111335465578071115, 47279294576900400677963, 49640477818335223284811, 75613493474118271960139, 76203789284476977611851, 76794085094835683263563, 80335859956987917173835, 81516451577705328477259, 85058226439857562387531, 86238818060574973690955, 94502959405596852814923, 95683551026314264118347, 99225325888466498028619, 100405917509183909332043, 103947692371336143242315, 105128283992053554545739, 113392425337075433669707, 118114791819945078883403, 122837158302814724097099, 151171357200032595379275, 152351948820750006682699, 153532540441467417986123, 154713132062184829289547, 155893723682902240592971, 157074315303619651896395, 158254906924337063199819, 159435498545054474503243, 160616090165771885806667, 161796681786489297110091, 162977273407206708413515, 164157865027924119716939, 165338456648641531020363, 166519048269358942323787, 167699639890076353627211, 170060823131511176234059, 171241414752228587537483, 172422006372945998840907, 173602597993663410144331, 174783189614380821447755, 175963781235098232751179, 177144372855815644054603, 179505556097250466661451, 180686147717967877964875, 181866739338685289268299, 183047330959402700571723, 184227922580120111875147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 28 (v := 55629748203948541003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 11 (v := 645925558562654192715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 174 (v := 1236221368921359844427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 21 (v := 2416812989638771147851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 106 (v := 3597404610356182451275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 167 (v := 4777996231073593754699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 113 (v := 5958587851791005058123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 63 (v := 7139179472508416361547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 66 (v := 8319771093225827664971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 144 (v := 9500362713943238968395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 156 (v := 10680954334660650271819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 83 (v := 11861545955378061575243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 165 (v := 13042137576095472878667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 75 (v := 14222729196812884182091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 127 (v := 15403320817530295485515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 151 (v := 16583912438247706788939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 189 (v := 18945095679682529395787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 23 (v := 20125687300399940699211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 29 (v := 21306278921117352002635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 48 (v := 22486870541834763306059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 32 (v := 23667462162552174609483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 112 (v := 24848053783269585912907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 82 (v := 26028645403986997216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 159 (v := 27209237024704408519755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 103 (v := 28389828645421819823179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 71 (v := 29570420266139231126603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 63 (v := 30751011886856642430027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 40 (v := 31931603507574053733451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 79 (v := 33112195128291465036875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 41 (v := 34292786749008876340299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 89 (v := 35473378369726287643723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 95 (v := 37834561611161110250571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 135 (v := 38424857421519815902283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 31 (v := 40195744852595932857419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 74 (v := 42556928094030755464267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 4 (v := 44918111335465578071115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 156 (v := 47279294576900400677963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 70 (v := 49640477818335223284811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 172 (v := 75613493474118271960139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 104 (v := 76203789284476977611851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 54 (v := 76794085094835683263563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 184 (v := 80335859956987917173835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 145 (v := 81516451577705328477259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 56 (v := 85058226439857562387531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 106 (v := 86238818060574973690955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 105 (v := 94502959405596852814923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 162 (v := 95683551026314264118347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 84 (v := 99225325888466498028619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 10 (v := 100405917509183909332043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 26 (v := 103947692371336143242315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 143 (v := 105128283992053554545739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 21 (v := 113392425337075433669707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 43 (v := 118114791819945078883403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 190 (v := 122837158302814724097099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 56 (v := 151171357200032595379275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 84 (v := 152351948820750006682699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 114 (v := 153532540441467417986123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 107 (v := 154713132062184829289547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 135 (v := 155893723682902240592971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 164 (v := 157074315303619651896395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 109 (v := 158254906924337063199819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 43 (v := 159435498545054474503243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 39 (v := 160616090165771885806667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 16 (v := 161796681786489297110091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 160 (v := 162977273407206708413515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 33 (v := 164157865027924119716939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 174 (v := 165338456648641531020363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 52 (v := 166519048269358942323787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 183 (v := 167699639890076353627211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 71 (v := 170060823131511176234059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 55 (v := 171241414752228587537483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 118 (v := 172422006372945998840907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 170 (v := 173602597993663410144331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 164 (v := 174783189614380821447755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 53 (v := 175963781235098232751179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 172 (v := 177144372855815644054603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 189 (v := 179505556097250466661451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 91 (v := 180686147717967877964875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 55 (v := 181866739338685289268299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 102 (v := 183047330959402700571723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 76 (v := 184227922580120111875147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(0, 9), (1, 11), (2, 12), (3, 12), (5, 8), (6, 10), (7, 12), (8, 9), (9, 11), (10, 11)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2288, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2416, [(0, 12), (1, 8), (2, 6), (3, 11), (6, 11), (7, 8), (8, 9), (9, 12), (10, 11), (11, 12)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (9, 12), (10, 11), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 55629748203948541003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55629748203948541003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55629748203948541003 keys moves eq walked)
end FjordLeaf4x63
