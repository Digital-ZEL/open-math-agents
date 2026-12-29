import Batch002
import Batch003
import Batch004
import Batch020
import Batch021
import Batch031
import Batch041
import Batch048
import Batch049
import Batch058
import Batch064
import Batch068
import Batch072
import Batch073
import Batch087
import Batch088
import Batch095
import Batch096
import Batch106
import Batch148
import Batch153
import Batch156
import Batch160
import Batch164
import Batch165
import Batch175
import Batch179
import Batch185
import Batch187
import Batch191
import Batch193
import Batch196
import Batch202
import Batch203
import Batch206
import Batch209
import Batch224
import Batch225
import Batch231
import Batch232
import Batch247
import Batch265
import Batch266
import Batch267
import Batch272
import Batch298
import Batch299
import Batch303
import Batch304
import Batch311
import Batch317
import Batch318
import Batch319
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x21
def keys : List Nat := [4612040483751887947, 9449345006223042315339, 18894077971962332742731, 56673009834919494452299, 75562475766398075307083, 94451941697876656161867, 132230873560833817871435, 151120339492312398726219, 170009805423790979581003, 207788737286748141290571, 226678203218226722145355, 245567669149705303000139, 283346601012662464709707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 169 (v := 4612040483751887947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 113 (v := 9449345006223042315339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 61 (v := 18894077971962332742731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 107 (v := 56673009834919494452299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 45 (v := 75562475766398075307083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 31 (v := 94451941697876656161867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 123 (v := 132230873560833817871435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 93 (v := 151120339492312398726219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 180 (v := 170009805423790979581003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 15 (v := 207788737286748141290571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 148 (v := 226678203218226722145355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 120 (v := 245567669149705303000139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 73 (v := 283346601012662464709707) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (512, [(8, 9)]), (640, [(11, 12)]), (896, [(11, 12)]), (1152, [(11, 12)]), (1408, [(11, 12)]), (1536, [(8, 9)]), (1664, [(11, 12)]), (1920, [(11, 12)]), (2560, [(8, 9)]), (3584, [(8, 9)])]
theorem walked : RowMask.check 4612040483751887947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4612040483751887947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4612040483751887947 keys moves eq walked)
end FjordLeaf7x21
namespace FjordLeaf7x22
def keys : List Nat := [5764961988358734923, 2366948203423181341771, 4728131444858003948619, 9450497927727649162315, 11811681169162471769163, 14172864410597294376011, 18895230893466939589707, 23617597376336584803403, 28339963859206230017099, 33062330342075875230795, 56674162756424101299275, 61396529239293746512971, 66118895722163391726667, 70841262205033036940363, 75563628687902682154059, 77924811929337504760907, 80285995170772327367755, 85008361653641972581451, 89730728136511617795147, 94453094619381263008843, 99175461102250908222539, 103897827585120553436235, 108620194067990198649931, 132232026482338424718411, 136954392965208069932107, 151121492413817005573195, 155843858896686650786891, 170010958345295586427979, 174733324828165231641675, 207789890208252748137547, 212512256691122393351243, 226679356139731328992331, 231401722622600974206027, 245568822071209909847115, 250291188554079555060811, 283347753934167071556683, 288070120417036716770379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 79 (v := 5764961988358734923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 128 (v := 2366948203423181341771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 55 (v := 4728131444858003948619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 178 (v := 9450497927727649162315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 108 (v := 11811681169162471769163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 52 (v := 14172864410597294376011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 159 (v := 18895230893466939589707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 137 (v := 23617597376336584803403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 164 (v := 28339963859206230017099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 31 (v := 33062330342075875230795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 132 (v := 56674162756424101299275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 106 (v := 61396529239293746512971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 105 (v := 66118895722163391726667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 86 (v := 70841262205033036940363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 133 (v := 75563628687902682154059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 19 (v := 77924811929337504760907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 53 (v := 80285995170772327367755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 132 (v := 85008361653641972581451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 58 (v := 89730728136511617795147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 79 (v := 94453094619381263008843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 180 (v := 99175461102250908222539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 65 (v := 103897827585120553436235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 144 (v := 108620194067990198649931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 131 (v := 132232026482338424718411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 139 (v := 136954392965208069932107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 1 (v := 151121492413817005573195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 36 (v := 155843858896686650786891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 85 (v := 170010958345295586427979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 176 (v := 174733324828165231641675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 37 (v := 207789890208252748137547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 121 (v := 212512256691122393351243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 41 (v := 226679356139731328992331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 37 (v := 231401722622600974206027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 166 (v := 245568822071209909847115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 154 (v := 250291188554079555060811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 79 (v := 283347753934167071556683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 136 (v := 288070120417036716770379) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1920, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1984, [(0, 7), (5, 12), (6, 11), (11, 12)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (3584, [(8, 9)]), (3648, [(8, 9)])]
theorem walked : RowMask.check 5764961988358734923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5764961988358734923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5764961988358734923 keys moves eq walked)
end FjordLeaf7x22
namespace FjordLeaf7x23
def keys : List Nat := [6917883492965581899, 4729284366362610795595, 9451650849232256009291, 14174017332101901222987, 18896383814971546436683, 23618750297841191650379, 28341116780710836864075, 56675315677928708146251, 61397682160798353359947, 66120048643667998573643, 75564781609407289001035, 80287148092276934214731, 85009514575146579428427, 94454247540885869855819, 99176614023755515069515, 103898980506625160283211, 132233179403843031565387, 136955545886712676779083, 151122645335321612420171, 170012111266800193274955, 207791043129757354984523, 226680509061235935839307, 245569974992714516694091, 283348906855671678403659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 145 (v := 6917883492965581899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 118 (v := 4729284366362610795595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 31 (v := 9451650849232256009291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 82 (v := 14174017332101901222987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 32 (v := 18896383814971546436683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 1 (v := 23618750297841191650379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 11 (v := 28341116780710836864075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 156 (v := 56675315677928708146251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 125 (v := 61397682160798353359947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 122 (v := 66120048643667998573643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 187 (v := 75564781609407289001035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 103 (v := 80287148092276934214731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 153 (v := 85009514575146579428427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 120 (v := 94454247540885869855819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 20 (v := 99176614023755515069515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 80 (v := 103898980506625160283211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 139 (v := 132233179403843031565387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 146 (v := 136955545886712676779083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 66 (v := 151122645335321612420171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 150 (v := 170012111266800193274955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 60 (v := 207791043129757354984523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 90 (v := 226680509061235935839307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 9 (v := 245569974992714516694091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 87 (v := 283348906855671678403659) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1472, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(11, 12)]), (1920, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1984, [(11, 12)]), (2560, [(8, 9)]), (3584, [(8, 9)])]
theorem walked : RowMask.check 6917883492965581899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6917883492965581899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6917883492965581899 keys moves eq walked)
end FjordLeaf7x23
namespace FjordLeaf7x24
def keys : List Nat := [8070804997572428875, 2369254046432395035723, 4730437287867217642571, 7091620529302040249419, 9452803770736862856267, 11813987012171685463115, 14175170253606508069963, 16536353495041330676811, 18897536736476153283659, 23619903219345798497355, 28342269702215443711051, 33064636185085088924747, 56676468599433314993227, 61398835082302960206923, 66121201565172605420619, 70843568048042250634315, 75565934530911895848011, 77927117772346718454859, 80288301013781541061707, 82649484255216363668555, 85010667496651186275403, 87371850738086008882251, 89733033979520831489099, 94455400462390476702795, 99177766945260121916491, 103900133428129767130187, 108622499910999412343883, 132234332325347638412363, 136956698808217283626059, 151123798256826219267147, 170013264188304800121931, 207792196051261961831499, 226681661982740542686283, 245571127914219123541067, 283350059777176285250635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 8 (v := 8070804997572428875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 16 (v := 2369254046432395035723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 140 (v := 4730437287867217642571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 160 (v := 7091620529302040249419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 55 (v := 9452803770736862856267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 158 (v := 11813987012171685463115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 94 (v := 14175170253606508069963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 134 (v := 16536353495041330676811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 85 (v := 18897536736476153283659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 19 (v := 23619903219345798497355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 30 (v := 28342269702215443711051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 50 (v := 33064636185085088924747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 177 (v := 56676468599433314993227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 132 (v := 61398835082302960206923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 133 (v := 66121201565172605420619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 100 (v := 70843568048042250634315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 41 (v := 75565934530911895848011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 46 (v := 77927117772346718454859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 121 (v := 80288301013781541061707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 76 (v := 82649484255216363668555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 167 (v := 85010667496651186275403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 176 (v := 87371850738086008882251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 70 (v := 89733033979520831489099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 151 (v := 94455400462390476702795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 29 (v := 99177766945260121916491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 90 (v := 103900133428129767130187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 155 (v := 108622499910999412343883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 150 (v := 132234332325347638412363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 151 (v := 136956698808217283626059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 119 (v := 151123798256826219267147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 10 (v := 170013264188304800121931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 80 (v := 207792196051261961831499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 136 (v := 226681661982740542686283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 38 (v := 245571127914219123541067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 97 (v := 283350059777176285250635) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1248, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1920, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1984, [(0, 7), (5, 12), (6, 11), (11, 12)]), (2560, [(8, 9)]), (3584, [(8, 9)])]
theorem walked : RowMask.check 8070804997572428875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8070804997572428875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8070804997572428875 keys moves eq walked)
end FjordLeaf7x24
