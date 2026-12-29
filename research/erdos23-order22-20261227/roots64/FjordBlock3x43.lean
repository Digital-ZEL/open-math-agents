import Batch008
import Batch023
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch065
import Batch069
import Batch075
import Batch076
import Batch084
import Batch089
import Batch093
import Batch098
import Batch103
import Batch106
import Batch116
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch152
import Batch154
import Batch155
import Batch157
import Batch159
import Batch160
import Batch168
import Batch169
import Batch181
import Batch189
import Batch193
import Batch198
import Batch203
import Batch207
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
import Batch225
import Batch227
import Batch228
import Batch236
import Batch248
import Batch268
import Batch273
import Batch307
import Batch308
import Batch312
import Batch318
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x40
def keys : List Nat := [24213323437196739659, 2385396564872019346507, 4746579806306841953355, 9468946289176487167051, 11830129530611309773899, 14191312772046132380747, 18913679254915777594443, 21274862496350600201291, 23636045737785422808139, 28358412220655068021835, 33080778703524713235531, 37803145186394358449227, 40164328427829181056075, 42525511669264003662923, 47247878152133648876619, 49609061393568471483467, 51970244635003294090315, 56692611117872939304011, 59053794359307761910859, 61414977600742584517707, 66137344083612229731403, 70859710566481874945099, 75582077049351520158795, 80304443532221165372491, 85026810015090810586187, 89749176497960455799883, 94471542980830101013579, 99193909463699746227275, 103916275946569391440971, 108638642429439036654667, 113361008912308681868363, 118083375395178327082059, 122805741878047972295755, 127528108360917617509451, 132250474843787262723147, 136972841326656907936843, 141695207809526553150539, 146417574292396198364235, 151139940775265843577931, 155862307258135488791627, 170029406706744424432715, 174751773189614069646411, 226697804501180166997067, 231420170984049812210763, 245587270432658747851851, 250309636915528393065547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 10 (v := 24213323437196739659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 105 (v := 2385396564872019346507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 13 (v := 4746579806306841953355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 174 (v := 9468946289176487167051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 76 (v := 11830129530611309773899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 109 (v := 14191312772046132380747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 180 (v := 18913679254915777594443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 53 (v := 21274862496350600201291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 34 (v := 23636045737785422808139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 0 (v := 28358412220655068021835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 172 (v := 33080778703524713235531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 52 (v := 37803145186394358449227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 56 (v := 40164328427829181056075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 34 (v := 42525511669264003662923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 112 (v := 47247878152133648876619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 152 (v := 49609061393568471483467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 21 (v := 51970244635003294090315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 159 (v := 56692611117872939304011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 113 (v := 59053794359307761910859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 16 (v := 61414977600742584517707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 99 (v := 66137344083612229731403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 182 (v := 70859710566481874945099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 110 (v := 75582077049351520158795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 120 (v := 80304443532221165372491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 35 (v := 85026810015090810586187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 169 (v := 89749176497960455799883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 52 (v := 94471542980830101013579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 163 (v := 99193909463699746227275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 51 (v := 103916275946569391440971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 38 (v := 108638642429439036654667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 149 (v := 113361008912308681868363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 119 (v := 118083375395178327082059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 73 (v := 122805741878047972295755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 29 (v := 127528108360917617509451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 180 (v := 132250474843787262723147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 169 (v := 136972841326656907936843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 32 (v := 141695207809526553150539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 78 (v := 146417574292396198364235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 69 (v := 151139940775265843577931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 165 (v := 155862307258135488791627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 36 (v := 170029406706744424432715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 92 (v := 174751773189614069646411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 169 (v := 226697804501180166997067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 97 (v := 231420170984049812210763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 148 (v := 245587270432658747851851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 15 (v := 250309636915528393065547) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 24213323437196739659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24213323437196739659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24213323437196739659 keys moves eq walked)
end FjordLeaf3x40
namespace FjordLeaf3x41
def keys : List Nat := [25366244941803586635, 4747732727811448800331, 9470099210681094014027, 14192465693550739227723, 18914832176420384441419, 23637198659290029655115, 28359565142159674868811, 37804298107898965296203, 42526664590768610509899, 47249031073638255723595, 51971397556507900937291, 56693764039377546150987, 61416130522247191364683, 66138497005116836578379, 75583229970856127005771, 80305596453725772219467, 85027962936595417433163, 89750329419465062646859, 94472695902334707860555, 99195062385204353074251, 103917428868073998287947, 113362161833813288715339, 118084528316682933929035, 122806894799552579142731, 132251627765291869570123, 141696360731031159997515, 151141093696770450424907, 170030559628249031279691, 226698957422684773844043, 245588423354163354698827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 35 (v := 25366244941803586635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 36 (v := 4747732727811448800331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 190 (v := 9470099210681094014027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 118 (v := 14192465693550739227723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 13 (v := 18914832176420384441419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 54 (v := 23637198659290029655115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 16 (v := 28359565142159674868811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 71 (v := 37804298107898965296203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 51 (v := 42526664590768610509899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 121 (v := 47249031073638255723595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 28 (v := 51971397556507900937291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 173 (v := 56693764039377546150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 28 (v := 61416130522247191364683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 108 (v := 66138497005116836578379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 128 (v := 75583229970856127005771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 137 (v := 80305596453725772219467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 42 (v := 85027962936595417433163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 175 (v := 89750329419465062646859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 65 (v := 94472695902334707860555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 173 (v := 99195062385204353074251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 58 (v := 103917428868073998287947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 157 (v := 113362161833813288715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 127 (v := 118084528316682933929035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 77 (v := 122806894799552579142731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 184 (v := 132251627765291869570123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 36 (v := 141696360731031159997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 90 (v := 151141093696770450424907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 57 (v := 170030559628249031279691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 184 (v := 226698957422684773844043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 158 (v := 245588423354163354698827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 25366244941803586635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25366244941803586635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25366244941803586635 keys moves eq walked)
end FjordLeaf3x41
namespace FjordLeaf3x42
def keys : List Nat := [26519166446410433611, 2387702407881233040459, 4748885649316055647307, 7110068890750878254155, 9471252132185700861003, 11832435373620523467851, 14193618615055346074699, 16554801856490168681547, 18915985097924991288395, 21277168339359813895243, 23638351580794636502091, 25999534822229459108939, 28360718063664281715787, 30721901305099104322635, 33083084546533926929483, 37805451029403572143179, 40166634270838394750027, 42527817512273217356875, 44889000753708039963723, 47250183995142862570571, 49611367236577685177419, 51972550478012507784267, 54333733719447330391115, 56694916960882152997963, 59056100202316975604811, 61417283443751798211659, 63778466685186620818507, 66139649926621443425355, 68500833168056266032203, 70862016409491088639051, 75584382892360733852747, 80306749375230379066443, 85029115858100024280139, 89751482340969669493835, 94473848823839314707531, 99196215306708959921227, 103918581789578605134923, 108640948272448250348619, 113363314755317895562315, 118085681238187540776011, 122808047721057185989707, 127530414203926831203403, 132252780686796476417099, 136975147169666121630795, 141697513652535766844491, 146419880135405412058187, 151142246618275057271883, 170031712549753638126667, 226700110344189380691019, 245589576275667961545803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 52 (v := 26519166446410433611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 129 (v := 2387702407881233040459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 46 (v := 4748885649316055647307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 80 (v := 7110068890750878254155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 5 (v := 9471252132185700861003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 91 (v := 11832435373620523467851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 122 (v := 14193618615055346074699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 79 (v := 16554801856490168681547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 30 (v := 18915985097924991288395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 74 (v := 21277168339359813895243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 61 (v := 23638351580794636502091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 29 (v := 25999534822229459108939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 22 (v := 28360718063664281715787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 144 (v := 30721901305099104322635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 176 (v := 33083084546533926929483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 81 (v := 37805451029403572143179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 71 (v := 40166634270838394750027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 57 (v := 42527817512273217356875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 110 (v := 44889000753708039963723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 127 (v := 47250183995142862570571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 160 (v := 49611367236577685177419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 32 (v := 51972550478012507784267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 126 (v := 54333733719447330391115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 179 (v := 56694916960882152997963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 123 (v := 59056100202316975604811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 33 (v := 61417283443751798211659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 104 (v := 63778466685186620818507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 113 (v := 66139649926621443425355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 105 (v := 68500833168056266032203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 186 (v := 70862016409491088639051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 140 (v := 75584382892360733852747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 146 (v := 80306749375230379066443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 47 (v := 85029115858100024280139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 179 (v := 89751482340969669493835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 77 (v := 94473848823839314707531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 180 (v := 99196215306708959921227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 63 (v := 103918581789578605134923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 42 (v := 108640948272448250348619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 161 (v := 113363314755317895562315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 130 (v := 118085681238187540776011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 79 (v := 122808047721057185989707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 31 (v := 127530414203926831203403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 186 (v := 132252780686796476417099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 171 (v := 136975147169666121630795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 39 (v := 141697513652535766844491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 80 (v := 146419880135405412058187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 104 (v := 151142246618275057271883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 71 (v := 170031712549753638126667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 3 (v := 226700110344189380691019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 167 (v := 245589576275667961545803) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(480, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 26519166446410433611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26519166446410433611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26519166446410433611 keys moves eq walked)
end FjordLeaf3x42
namespace FjordLeaf3x43
def keys : List Nat := [32283773969444668491, 9477016739708735095883, 28366482671187315950667, 37811215636926606378059, 47255948602665896805451, 66145414534144477660235, 75590147499883768087627, 85034880465623058515019, 103924346397101639369803, 113369079362840929797195, 122813812328580220224587, 151148011225798091506763, 226705874951712414925899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 123 (v := 32283773969444668491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 51 (v := 9477016739708735095883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 64 (v := 28366482671187315950667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 134 (v := 37811215636926606378059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 158 (v := 47255948602665896805451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 146 (v := 66145414534144477660235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 10 (v := 75590147499883768087627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 70 (v := 85034880465623058515019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 86 (v := 103924346397101639369803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 180 (v := 113369079362840929797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 84 (v := 122813812328580220224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 172 (v := 151148011225798091506763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 61 (v := 226705874951712414925899) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 32283773969444668491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32283773969444668491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32283773969444668491 keys moves eq walked)
end FjordLeaf3x43
