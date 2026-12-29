import Batch003
import Batch012
import Batch015
import Batch020
import Batch025
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch049
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch072
import Batch073
import Batch078
import Batch082
import Batch085
import Batch087
import Batch092
import Batch095
import Batch096
import Batch099
import Batch102
import Batch112
import Batch119
import Batch120
import Batch122
import Batch125
import Batch128
import Batch132
import Batch133
import Batch135
import Batch137
import Batch141
import Batch142
import Batch164
import Batch175
import Batch179
import Batch185
import Batch196
import Batch201
import Batch203
import Batch205
import Batch232
import Batch240
import Batch247
import Batch250
import Batch266
import Batch273
import Batch283
import Batch287
import Batch290
import Batch292
import Batch304
import Batch311
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x15
def keys : List Nat := [5787987818010051659, 2366971229252832658507, 4728154470687655265355, 9450520953557300479051, 11811704194992123085899, 14172887436426945692747, 18895253919296590906443, 21256437160731413513291, 23617620402166236120139, 28339986885035881333835, 37784719850775171761227, 40145903092209994368075, 42507086333644816974923, 47229452816514462188619, 75563651713732333470795, 77924834955167156077643, 80286018196601978684491, 94453117645210914325579, 96814300886645736932427, 99175484128080559539275, 151121515439646656889931, 155843881922516302103627, 170010981371125237744715, 174733347853994882958411, 188900447302603818599499, 193622813785473463813195, 226679379165560980309067, 231401745648430625522763, 245568845097039561163851, 250291211579909206377547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 104 (v := 5787987818010051659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 153 (v := 2366971229252832658507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 80 (v := 4728154470687655265355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 1 (v := 9450520953557300479051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 123 (v := 11811704194992123085899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 63 (v := 14172887436426945692747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 183 (v := 18895253919296590906443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 125 (v := 21256437160731413513291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 161 (v := 23617620402166236120139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 175 (v := 28339986885035881333835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 99 (v := 37784719850775171761227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 94 (v := 40145903092209994368075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 0 (v := 42507086333644816974923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 55 (v := 47229452816514462188619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 154 (v := 75563651713732333470795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 26 (v := 77924834955167156077643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 73 (v := 80286018196601978684491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 93 (v := 94453117645210914325579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 47 (v := 96814300886645736932427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 0 (v := 99175484128080559539275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 25 (v := 151121515439646656889931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 60 (v := 155843881922516302103627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 109 (v := 170010981371125237744715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 7 (v := 174733347853994882958411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 85 (v := 188900447302603818599499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 134 (v := 193622813785473463813195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 62 (v := 226679379165560980309067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 57 (v := 231401745648430625522763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 180 (v := 245568845097039561163851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 166 (v := 250291211579909206377547) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (736, [(11, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 5787987818010051659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5787987818010051659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5787987818010051659 keys moves eq walked)
end FjordLeaf0x15
namespace FjordLeaf0x16
def keys : List Nat := [6076218194161763403, 596372028552867415115, 1186667838911573066827, 2367259459628984370251, 2957555269987690021963, 3547851080346395673675, 4728442701063806977099, 5909034321781218280523, 7089625942498629583947, 8270217563216040887371, 9450809183933452190795, 10041104994292157842507, 10631400804650863494219, 11811992425368274797643, 12992584046085686101067, 14173175666803097404491, 15353767287520508707915, 16534358908237920011339, 17714950528955331314763, 18895542149672742618187, 19485837960031448269899, 21256725391107565225035, 21847021201466270876747, 23617908632542387831883, 25979091873977210438731, 28340275115412033045579, 28930570925770738697291, 30701458356846855652427, 37785008081151323472971, 38375303891510029124683, 38965599701868734776395, 40146191322586146079819, 40736487132944851731531, 41326782943303557383243, 42507374564020968686667, 43687966184738379990091, 44868557805455791293515, 46049149426173202596939, 47229741046890613900363, 48410332667608025203787, 49590924288325436507211, 75563939944108485182539, 77925123185543307789387, 80286306426978130396235, 82647489668412953003083, 94453405875587066037323, 96814589117021888644171, 99175772358456711251019, 101536955599891533857867, 151121803670022808601675, 152302395290740219905099, 155844170152892453815371, 157024761773609865118795, 170011269601501389456459, 174733636084371034670155, 188900735532979970311243, 190081327153697381614667, 193623102015849615524939, 194803693636567026828363, 226679667395937132020811, 231402033878806777234507, 245569133327415712875595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 117 (v := 6076218194161763403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 78 (v := 596372028552867415115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 13 (v := 1186667838911573066827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 166 (v := 2367259459628984370251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 132 (v := 2957555269987690021963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 27 (v := 3547851080346395673675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 92 (v := 4728442701063806977099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 10 (v := 5909034321781218280523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 136 (v := 7089625942498629583947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 122 (v := 8270217563216040887371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 10 (v := 9450809183933452190795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 64 (v := 10041104994292157842507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 88 (v := 10631400804650863494219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 132 (v := 11811992425368274797643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 30 (v := 12992584046085686101067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 68 (v := 14173175666803097404491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 9 (v := 15353767287520508707915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 122 (v := 16534358908237920011339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 42 (v := 17714950528955331314763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 4 (v := 18895542149672742618187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 103 (v := 19485837960031448269899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 136 (v := 21256725391107565225035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 53 (v := 21847021201466270876747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 171 (v := 23617908632542387831883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 102 (v := 25979091873977210438731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 183 (v := 28340275115412033045579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 164 (v := 28930570925770738697291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 115 (v := 30701458356846855652427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 112 (v := 37785008081151323472971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 42 (v := 38375303891510029124683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 39 (v := 38965599701868734776395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 105 (v := 40146191322586146079819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 66 (v := 40736487132944851731531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 127 (v := 41326782943303557383243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 11 (v := 42507374564020968686667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 17 (v := 43687966184738379990091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 107 (v := 44868557805455791293515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 60 (v := 46049149426173202596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 63 (v := 47229741046890613900363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 74 (v := 48410332667608025203787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 133 (v := 49590924288325436507211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 164 (v := 75563939944108485182539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 29 (v := 77925123185543307789387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 82 (v := 80286306426978130396235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 69 (v := 82647489668412953003083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 101 (v := 94453405875587066037323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 50 (v := 96814589117021888644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 7 (v := 99175772358456711251019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 50 (v := 101536955599891533857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 38 (v := 151121803670022808601675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 131 (v := 152302395290740219905099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 71 (v := 155844170152892453815371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 72 (v := 157024761773609865118795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 122 (v := 170011269601501389456459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 16 (v := 174733636084371034670155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 97 (v := 188900735532979970311243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 125 (v := 190081327153697381614667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 144 (v := 193623102015849615524939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 25 (v := 194803693636567026828363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 70 (v := 226679667395937132020811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 65 (v := 231402033878806777234507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 188 (v := 245569133327415712875595) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 10), (6, 10), (8, 11), (9, 12)]), (184, [(11, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (648, [(0, 7), (1, 10), (2, 12), (3, 12), (4, 10), (5, 11), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (664, [(11, 12)]), (680, [(11, 12)]), (688, [(0, 7), (1, 10), (2, 12), (3, 12), (4, 11), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (696, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (736, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (752, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (3392, [(0, 10), (1, 3), (2, 12), (3, 7), (5, 9), (6, 11), (7, 11), (8, 10), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6076218194161763403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6076218194161763403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6076218194161763403 keys moves eq walked)
end FjordLeaf0x16
namespace FjordLeaf0x17
def keys : List Nat := [6364448570313475147, 1186956069287724778571, 2367547690005136081995, 3548139310722547385419, 4728730931439958688843, 5909322552157369992267, 7089914172874781295691, 9451097414309603902539, 10631689035027015205963, 11812280655744426509387, 14173463897179249116235, 16534647138614071723083, 18895830380048894329931, 21257013621483716936779, 23618196862918539543627, 25979380104353362150475, 28340563345788184757323, 30701746587223007364171, 37785296311527475184715, 38965887932244886488139, 40146479552962297791563, 41327071173679709094987, 42507662794397120398411, 43688254415114531701835, 44868846035831943005259, 47230029277266765612107, 49591212518701588218955, 75564228174484636894283, 77925411415919459501131, 80286594657354282107979, 82647777898789104714827, 94453694105963217749067, 96814877347398040355915, 99176060588832862962763, 101537243830267685569611, 151122091900398960313419, 155844458383268605527115, 170011557831877541168203, 174733924314747186381899, 188901023763356122022987, 193623390246225767236683, 226679955626313283732555, 231402322109182928946251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 141 (v := 6364448570313475147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 35 (v := 1186956069287724778571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 183 (v := 2367547690005136081995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 48 (v := 3548139310722547385419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 115 (v := 4728730931439958688843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 28 (v := 5909322552157369992267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 152 (v := 7089914172874781295691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 27 (v := 9451097414309603902539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 104 (v := 10631689035027015205963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 144 (v := 11812280655744426509387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 80 (v := 14173463897179249116235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 127 (v := 16534647138614071723083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 28 (v := 18895830380048894329931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 151 (v := 21257013621483716936779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 191 (v := 23618196862918539543627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 113 (v := 25979380104353362150475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 7 (v := 28340563345788184757323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 125 (v := 30701746587223007364171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 133 (v := 37785296311527475184715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 45 (v := 38965887932244886488139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 118 (v := 40146479552962297791563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 131 (v := 41327071173679709094987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 30 (v := 42507662794397120398411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 22 (v := 43688254415114531701835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 118 (v := 44868846035831943005259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 79 (v := 47230029277266765612107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 141 (v := 49591212518701588218955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 184 (v := 75564228174484636894283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 35 (v := 77925411415919459501131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 100 (v := 80286594657354282107979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 74 (v := 82647777898789104714827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 117 (v := 94453694105963217749067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 56 (v := 96814877347398040355915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 18 (v := 99176060588832862962763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 54 (v := 101537243830267685569611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 62 (v := 151122091900398960313419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 94 (v := 155844458383268605527115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 146 (v := 170011557831877541168203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 36 (v := 174733924314747186381899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 117 (v := 188901023763356122022987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 162 (v := 193623390246225767236683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 87 (v := 226679955626313283732555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 79 (v := 231402322109182928946251) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 10), (6, 10), (8, 11), (9, 12), (10, 11)]), (208, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (624, [(11, 12)]), (656, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (688, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (736, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (752, [(11, 12)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 6364448570313475147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6364448570313475147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6364448570313475147 keys moves eq walked)
end FjordLeaf0x17
