import Batch010
import Batch017
import Batch024
import Batch025
import Batch035
import Batch039
import Batch044
import Batch053
import Batch056
import Batch061
import Batch066
import Batch067
import Batch069
import Batch077
import Batch080
import Batch084
import Batch089
import Batch091
import Batch093
import Batch099
import Batch101
import Batch104
import Batch107
import Batch117
import Batch118
import Batch124
import Batch125
import Batch131
import Batch134
import Batch140
import Batch144
import Batch146
import Batch147
import Batch150
import Batch152
import Batch154
import Batch155
import Batch158
import Batch159
import Batch161
import Batch170
import Batch174
import Batch182
import Batch184
import Batch190
import Batch191
import Batch194
import Batch199
import Batch200
import Batch204
import Batch205
import Batch207
import Batch208
import Batch210
import Batch215
import Batch220
import Batch222
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch238
import Batch239
import Batch244
import Batch249
import Batch269
import Batch271
import Batch286
import Batch287
import Batch289
import Batch291
import Batch298
import Batch299
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x36
def keys : List Nat := [44388816449118962763, 1224980437166530266187, 2405572057883941569611, 4766755299318764176459, 5947346920036175479883, 7127938540753586783307, 9489121782188409390155, 10669713402905820693579, 11850305023623231997003, 14211488265058054603851, 15392079885775465907275, 16572671506492877210699, 18933854747927699817547, 20114446368645111120971, 21295037989362522424395, 23656221230797345031243, 24836812851514756334667, 26017404472232167638091, 28378587713666990244939, 29559179334384401548363, 30739770955101812851787, 33100954196536635458635, 37823320679406280672331, 40184503920841103279179, 42545687162275925886027, 44906870403710748492875, 47268053645145571099723, 49629236886580393706571, 51990420128015216313419, 54351603369450038920267, 56712786610884861527115, 59073969852319684133963, 61435153093754506740811, 63796336335189329347659, 66157519576624151954507, 68518702818058974561355, 70879886059493797168203, 75602252542363442381899, 76782844163080853685323, 80324619025233087595595, 81505210645950498899019, 85046985508102732809291, 86227577128820144112715, 89769351990972378022987, 90949943611689789326411, 94491718473842023236683, 95672310094559434540107, 99214084956711668450379, 100394676577429079753803, 103936451439581313664075, 105117043060298724967499, 108658817922450958877771, 113381184405320604091467, 118103550888190249305163, 122825917371059894518859, 127548283853929539732555, 132270650336799184946251, 136993016819668830159947, 141715383302538475373643, 146437749785408120587339, 151160116268277765801035, 153521299509712588407883, 170049582199756346655819, 172410765441191169262667, 188939048131234927510603, 191300231372669750117451, 207828514062713508365387, 210189697304148330972235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 49 (v := 44388816449118962763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 130 (v := 1224980437166530266187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 142 (v := 2405572057883941569611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 101 (v := 4766755299318764176459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 99 (v := 5947346920036175479883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 26 (v := 7127938540753586783307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 61 (v := 9489121782188409390155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 136 (v := 10669713402905820693579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 37 (v := 11850305023623231997003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 42 (v := 14211488265058054603851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 120 (v := 15392079885775465907275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 134 (v := 16572671506492877210699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 93 (v := 18933854747927699817547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 188 (v := 20114446368645111120971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 180 (v := 21295037989362522424395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 190 (v := 23656221230797345031243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 106 (v := 24836812851514756334667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 73 (v := 26017404472232167638091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 31 (v := 28378587713666990244939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 55 (v := 29559179334384401548363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 31 (v := 30739770955101812851787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 63 (v := 33100954196536635458635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 154 (v := 37823320679406280672331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 187 (v := 40184503920841103279179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 21 (v := 42545687162275925886027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 179 (v := 44906870403710748492875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 90 (v := 47268053645145571099723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 43 (v := 49629236886580393706571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 80 (v := 51990420128015216313419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 149 (v := 54351603369450038920267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 113 (v := 56712786610884861527115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 160 (v := 59073969852319684133963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 91 (v := 61435153093754506740811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 121 (v := 63796336335189329347659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 18 (v := 66157519576624151954507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 139 (v := 68518702818058974561355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 47 (v := 70879886059493797168203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 51 (v := 75602252542363442381899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 21 (v := 76782844163080853685323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 138 (v := 80324619025233087595595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 136 (v := 81505210645950498899019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 10 (v := 85046985508102732809291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 93 (v := 86227577128820144112715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 54 (v := 89769351990972378022987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 117 (v := 90949943611689789326411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 35 (v := 94491718473842023236683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 142 (v := 95672310094559434540107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 65 (v := 99214084956711668450379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 6 (v := 100394676577429079753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 177 (v := 103936451439581313664075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 131 (v := 105117043060298724967499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 97 (v := 108658817922450958877771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 123 (v := 113381184405320604091467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 13 (v := 118103550888190249305163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 155 (v := 122825917371059894518859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 58 (v := 127548283853929539732555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 30 (v := 132270650336799184946251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 3 (v := 136993016819668830159947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 88 (v := 141715383302538475373643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 114 (v := 146437749785408120587339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 88 (v := 151160116268277765801035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 76 (v := 153521299509712588407883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 63 (v := 170049582199756346655819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 116 (v := 172410765441191169262667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 153 (v := 188939048131234927510603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 28 (v := 191300231372669750117451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 159 (v := 207828514062713508365387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 59 (v := 210189697304148330972235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (992, [(4, 5), (9, 10), (11, 12)]), (1488, [(11, 12)])]
theorem walked : RowMask.check 44388816449118962763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 44388816449118962763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 44388816449118962763 keys moves eq walked)
end FjordLeaf1x36
namespace FjordLeaf1x37
def keys : List Nat := [51306345476760044619, 1231897966194171348043, 2412489586911582651467, 4773672828346405258315, 9496039311216050472011, 10676630931933461775435, 11857222552650873078859, 14218405794085695685707, 28385505242694631326795, 29566096863412042630219, 30746688484129453933643, 33107871725564276540491, 37830238208433921754187, 40191421449868744361035, 42552604691303566967883, 47274971174173212181579, 49636154415608034788427, 51997337657042857395275, 66164437105651793036363, 68525620347086615643211, 70886803588521438250059, 75609170071391083463755, 76789761692108494767179, 80331536554260728677451, 85053903037130373891147, 86234494657847785194571, 89776269520000019104843, 103943368968608954745931, 105123960589326366049355, 108665735451478599959627, 113388101934348245173323, 118110468417217890387019, 122832834900087535600715, 127555201382957180814411, 141722300831566116455499, 146444667314435761669195, 151167033797305406882891, 153528217038740229489739, 155889400280175052096587, 188945965660262568592459, 191307148901697391199307, 193668332143132213806155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 167 (v := 51306345476760044619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 168 (v := 1231897966194171348043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 9 (v := 2412489586911582651467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 154 (v := 4773672828346405258315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 130 (v := 9496039311216050472011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 150 (v := 10676630931933461775435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 73 (v := 11857222552650873078859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 66 (v := 14218405794085695685707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 90 (v := 28385505242694631326795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 65 (v := 29566096863412042630219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 53 (v := 30746688484129453933643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 71 (v := 33107871725564276540491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 58 (v := 37830238208433921754187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 21 (v := 40191421449868744361035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 62 (v := 42552604691303566967883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 142 (v := 47274971174173212181579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 61 (v := 49636154415608034788427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 93 (v := 51997337657042857395275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 28 (v := 66164437105651793036363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 142 (v := 68525620347086615643211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 51 (v := 70886803588521438250059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 134 (v := 75609170071391083463755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 49 (v := 76789761692108494767179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 171 (v := 80331536554260728677451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 44 (v := 85053903037130373891147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 101 (v := 86234494657847785194571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 59 (v := 89776269520000019104843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 14 (v := 103943368968608954745931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 138 (v := 105123960589326366049355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 101 (v := 108665735451478599959627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 191 (v := 113388101934348245173323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 35 (v := 118110468417217890387019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 181 (v := 122832834900087535600715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 63 (v := 127555201382957180814411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 93 (v := 141722300831566116455499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 118 (v := 146444667314435761669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 6 (v := 151167033797305406882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 108 (v := 153528217038740229489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 129 (v := 155889400280175052096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 50 (v := 188945965660262568592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 41 (v := 191307148901697391199307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 184 (v := 193668332143132213806155) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (992, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 51306345476760044619 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51306345476760044619) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51306345476760044619 keys moves eq walked)
end FjordLeaf1x37
