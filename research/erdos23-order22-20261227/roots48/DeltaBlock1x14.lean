import Batch004
import Batch005
import Batch006
import Batch015
import Batch016
import Batch021
import Batch022
import Batch027
import Batch049
import Batch050
import Batch055
import Batch059
import Batch074
import Batch080
import Batch083
import Batch085
import Batch096
import Batch100
import Batch102
import Batch103
import Batch113
import Batch114
import Batch122
import Batch123
import Batch137
import Batch138
import Batch142
import Batch143
import Batch165
import Batch166
import Batch172
import Batch173
import Batch175
import Batch177
import Batch188
import Batch191
import Batch192
import Batch197
import Batch200
import Batch201
import Batch206
import Batch208
import Batch213
import Batch214
import Batch217
import Batch221
import Batch222
import Batch223
import Batch233
import Batch234
import Batch243
import Batch255
import Batch284
import Batch285
import Batch288
import Batch294
import Batch305
import Batch306
import Batch309
import Batch314
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x10
def keys : List Nat := [10376594259533825099, 2371559835694356431947, 9455109559998824252491, 18899842525738114679883, 21261025767172937286731, 28344575491477405107275, 37789308457216695534667, 40150491698651518141515, 47234041422955985962059, 75568240320173857244235, 77929423561608679851083, 85012973285913147671627, 94457706251652438099019, 103902439217391728526411, 113347172183131018953803, 115708355424565841560651, 122791905148870309381195, 151126104046088180663371, 160570837011827471090763, 188905035909045342372939, 198349768874784632800331, 226683967772002504082507, 236128700737741794509899, 264462899634959665792075, 273907632600698956219467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 156 (v := 10376594259533825099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 111 (v := 2371559835694356431947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 123 (v := 9455109559998824252491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 5 (v := 18899842525738114679883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 45 (v := 21261025767172937286731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 73 (v := 28344575491477405107275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 117 (v := 37789308457216695534667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 188 (v := 40150491698651518141515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 152 (v := 47234041422955985962059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 158 (v := 75568240320173857244235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 86 (v := 77929423561608679851083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 3 (v := 85012973285913147671627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 8 (v := 94457706251652438099019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 108 (v := 103902439217391728526411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 52 (v := 113347172183131018953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 15 (v := 115708355424565841560651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 135 (v := 122791905148870309381195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 63 (v := 151126104046088180663371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 120 (v := 160570837011827471090763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 97 (v := 188905035909045342372939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 133 (v := 198349768874784632800331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 59 (v := 226683967772002504082507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 125 (v := 236128700737741794509899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 29 (v := 264462899634959665792075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 160 (v := 273907632600698956219467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(160, [(11, 12)]), (416, [(11, 12)]), (672, [(11, 12)]), (1184, [(11, 12)]), (1312, [(11, 12)]), (1440, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 10376594259533825099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10376594259533825099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10376594259533825099 keys moves eq walked)
end DeltaLeaf1x10
namespace DeltaLeaf1x11
def keys : List Nat := [10953055011837248587, 1191544675729248552011, 2372136296446659855435, 3552727917164071158859, 9455686020751127675979, 10636277641468538979403, 11816869262185950282827, 18900418986490418103371, 20081010607207829406795, 21261602227925240710219, 22442193848642652013643, 28345151952229708530763, 29525743572947119834187, 30706335193664531137611, 37789884917968998958155, 40151068159403821565003, 47234617883708289385547, 49595801125143111992395, 75568816780926160667723, 76749408401643571971147, 77930000022360983274571, 79110591643078394577995, 85013549746665451095115, 86194141367382862398539, 87374732988100273701963, 94458282712404741522507, 95638874333122152825931, 96819465953839564129355, 103903015678144031949899, 105083607298861443253323, 106264198919578854556747, 113347748643883322377291, 115708931885318144984139, 122792481609622612804683, 125153664851057435411531, 151126680506840484086859, 160571413472579774514251, 188905612369797645796427, 198350345335536936223819, 226684544232754807505995, 236129277198494097933387, 264463476095711969215563, 273908209061451259642955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 11 (v := 10953055011837248587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 142 (v := 1191544675729248552011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 156 (v := 2372136296446659855435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 102 (v := 3552727917164071158859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 159 (v := 9455686020751127675979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 142 (v := 10636277641468538979403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 38 (v := 11816869262185950282827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 39 (v := 18900418986490418103371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 19 (v := 20081010607207829406795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 80 (v := 21261602227925240710219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 169 (v := 22442193848642652013643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 98 (v := 28345151952229708530763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 127 (v := 29525743572947119834187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 173 (v := 30706335193664531137611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 159 (v := 37789884917968998958155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 22 (v := 40151068159403821565003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 179 (v := 47234617883708289385547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 189 (v := 49595801125143111992395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 3 (v := 75568816780926160667723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 188 (v := 76749408401643571971147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 104 (v := 77930000022360983274571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 25 (v := 79110591643078394577995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 12 (v := 85013549746665451095115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 4 (v := 86194141367382862398539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 190 (v := 87374732988100273701963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 28 (v := 94458282712404741522507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 54 (v := 95638874333122152825931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 91 (v := 96819465953839564129355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 114 (v := 103903015678144031949899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 94 (v := 105083607298861443253323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 182 (v := 106264198919578854556747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 78 (v := 113347748643883322377291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 20 (v := 115708931885318144984139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 142 (v := 122792481609622612804683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 65 (v := 125153664851057435411531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 107 (v := 151126680506840484086859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 153 (v := 160571413472579774514251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 135 (v := 188905612369797645796427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 157 (v := 198350345335536936223819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 94 (v := 226684544232754807505995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 134 (v := 236129277198494097933387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 51 (v := 264463476095711969215563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 165 (v := 273908209061451259642955) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (432, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 10953055011837248587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10953055011837248587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10953055011837248587 keys moves eq walked)
end DeltaLeaf1x11
namespace DeltaLeaf1x12
def keys : List Nat := [13835358773354366027, 9458568324512644793419, 18903301290251935220811, 28348034255991225648203, 37792767221730516075595, 47237500187469806502987, 75571699084687677785163, 85016432050426968212555, 94461165016166258639947, 113350630947644839494731, 122795363913384129922123, 151129562810602001204299, 188908494673559162913867, 226687426536516324623435, 264466358399473486333003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 136 (v := 13835358773354366027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 73 (v := 9458568324512644793419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 116 (v := 18903301290251935220811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 161 (v := 28348034255991225648203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 75 (v := 37792767221730516075595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 61 (v := 47237500187469806502987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 105 (v := 75571699084687677785163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 47 (v := 85016432050426968212555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 87 (v := 94461165016166258639947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 159 (v := 113350630947644839494731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 171 (v := 122795363913384129922123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 31 (v := 151129562810602001204299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 41 (v := 188908494673559162913867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 4 (v := 226687426536516324623435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 118 (v := 264466358399473486333003) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(1408, [(11, 12)])]
theorem walked : RowMask.check 13835358773354366027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13835358773354366027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13835358773354366027 keys moves eq walked)
end DeltaLeaf1x12
namespace DeltaLeaf1x13
def keys : List Nat := [14411819525657789515, 1195003440243069092939, 2375595060960480396363, 9459144785264948216907, 10639736405982359520331, 11820328026699770823755, 18903877751004238644299, 20084469371721649947723, 21265060992439061251147, 28348610716743529071691, 29529202337460940375115, 30709793958178351678539, 37793343682482819499083, 40154526923917642105931, 47238076648222109926475, 49599259889656932533323, 75572275545439981208651, 76752867166157392512075, 77933458786874803815499, 85017008511179271636043, 86197600131896682939467, 87378191752614094242891, 94461741476918562063435, 95642333097635973366859, 96822924718353384670283, 103906474442657852490827, 106267657684092675097675, 113351207408397142918219, 115712390649831965525067, 122795940374136433345611, 125157123615571255952459, 151130139271354304627787, 153491322512789127234635, 188909071134311466337355, 191270254375746288944203, 226688002997268628046923, 229049186238703450653771, 264466934860225789756491, 266828118101660612363339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 185 (v := 14411819525657789515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 14 (v := 1195003440243069092939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 55 (v := 2375595060960480396363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 101 (v := 9459144785264948216907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 167 (v := 10639736405982359520331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 113 (v := 11820328026699770823755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 142 (v := 18903877751004238644299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 52 (v := 20084469371721649947723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 132 (v := 21265060992439061251147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 178 (v := 28348610716743529071691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 137 (v := 29529202337460940375115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 17 (v := 30709793958178351678539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 122 (v := 37793343682482819499083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 74 (v := 40154526923917642105931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 89 (v := 47238076648222109926475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 32 (v := 49599259889656932533323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 142 (v := 75572275545439981208651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 44 (v := 76752867166157392512075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 138 (v := 77933458786874803815499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 60 (v := 85017008511179271636043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 17 (v := 86197600131896682939467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 9 (v := 87378191752614094242891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 106 (v := 94461741476918562063435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 74 (v := 95642333097635973366859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 110 (v := 96822924718353384670283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 132 (v := 103906474442657852490827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 185 (v := 106267657684092675097675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 190 (v := 113351207408397142918219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 31 (v := 115712390649831965525067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 184 (v := 122795940374136433345611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 68 (v := 125157123615571255952459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 80 (v := 151130139271354304627787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 63 (v := 153491322512789127234635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 87 (v := 188909071134311466337355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 150 (v := 191270254375746288944203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 38 (v := 226688002997268628046923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 142 (v := 229049186238703450653771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 142 (v := 264466934860225789756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 29 (v := 266828118101660612363339) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (304, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 14411819525657789515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14411819525657789515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14411819525657789515 keys moves eq walked)
end DeltaLeaf1x13
namespace DeltaLeaf1x14
def keys : List Nat := [14988280277961213003, 2376171521712783819851, 9459721246017251640395, 11820904487452074247243, 18904454211756542067787, 21265637453191364674635, 28349187177495832495179, 30710370418930655102027, 37793920143235122922571, 40155103384669945529419, 47238653108974413349963, 49599836350409235956811, 75572852006192284632139, 77934035247627107238987, 85017584971931575059531, 87378768213366397666379, 94462317937670865486923, 96823501179105688093771, 103907050903410155914315, 113351783869149446341707, 115712967110584268948555, 122796516834888736769099, 125157700076323559375947, 151130715732106608051275, 188909647595063769760843, 226688579458020931470411, 264467511320978093179979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 12 (v := 14988280277961213003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 74 (v := 2376171521712783819851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 115 (v := 9459721246017251640395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 127 (v := 11820904487452074247243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 149 (v := 18904454211756542067787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 139 (v := 21265637453191364674635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 189 (v := 28349187177495832495179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 28 (v := 30710370418930655102027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 139 (v := 37793920143235122922571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 87 (v := 40155103384669945529419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 103 (v := 47238653108974413349963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 43 (v := 49599836350409235956811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 159 (v := 75572852006192284632139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 145 (v := 77934035247627107238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 71 (v := 85017584971931575059531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 12 (v := 87378768213366397666379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 112 (v := 94462317937670865486923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 114 (v := 96823501179105688093771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 141 (v := 103907050903410155914315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 10 (v := 113351783869149446341707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 32 (v := 115712967110584268948555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 2 (v := 122796516834888736769099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 69 (v := 125157700076323559375947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 98 (v := 151130715732106608051275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 102 (v := 188909647595063769760843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 54 (v := 226688579458020931470411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 151 (v := 264467511320978093179979) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(1440, [(11, 12)])]
theorem walked : RowMask.check 14988280277961213003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14988280277961213003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14988280277961213003 keys moves eq walked)
end DeltaLeaf1x14
