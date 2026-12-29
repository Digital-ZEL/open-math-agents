import Batch007
import Batch012
import Batch016
import Batch023
import Batch025
import Batch027
import Batch033
import Batch036
import Batch038
import Batch043
import Batch051
import Batch056
import Batch060
import Batch065
import Batch069
import Batch075
import Batch078
import Batch083
import Batch088
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch115
import Batch119
import Batch120
import Batch123
import Batch124
import Batch125
import Batch129
import Batch131
import Batch132
import Batch134
import Batch139
import Batch141
import Batch143
import Batch145
import Batch147
import Batch149
import Batch150
import Batch152
import Batch153
import Batch155
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch168
import Batch176
import Batch181
import Batch185
import Batch188
import Batch192
import Batch193
import Batch194
import Batch197
import Batch201
import Batch203
import Batch205
import Batch207
import Batch209
import Batch210
import Batch235
import Batch236
import Batch241
import Batch248
import Batch250
import Batch256
import Batch257
import Batch258
import Batch262
import Batch267
import Batch273
import Batch277
import Batch280
import Batch307
import Batch312
import Batch315
import Batch316
import Batch318
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x20
def keys : List Nat := [19906755196159558731, 610202565554865210443, 1200498375913570862155, 2381089996630982165579, 2971385806989687817291, 3561681617348393469003, 4742273238065804772427, 5332569048424510424139, 5922864858783216075851, 7103456479500627379275, 9464639720935449986123, 10645231341652861289547, 11825822962370272592971, 14187006203805095199819, 16548189445239917806667, 18909372686674740413515, 19499668497033446065227, 21270555928109563020363, 23631739169544385627211, 25992922410979208234059, 28354105652414030840907, 30715288893848853447755, 33076472135283676054603, 35437655376718498661451, 37798838618153321268299, 38389134428512026920011, 38979430238870732571723, 40160021859588143875147, 40750317669946849526859, 41340613480305555178571, 42521205101022966481995, 43111500911381672133707, 43701796721740377785419, 44882388342457789088843, 47243571583892611695691, 48424163204610022999115, 49604754825327434302539, 51965938066762256909387, 54327121308197079516235, 56688304549631902123083, 57278600359990607774795, 59049487791066724729931, 61410671032501547336779, 63771854273936369943627, 66133037515371192550475, 68494220756806015157323, 70855403998240837764171, 73216587239675660371019, 75577770481110482977867, 77938953722545305584715, 80300136963980128191563, 82661320205414950798411, 85022503446849773405259, 87383686688284596012107, 89744869929719418618955, 92106053171154241225803, 94467236412589063832651, 96828419654023886439499, 99189602895458709046347, 101550786136893531653195, 103911969378328354260043, 106273152619763176866891, 108634335861197999473739, 110995519102632822080587, 151135634207024806397003, 152316225827742217700427, 155858000689894451610699, 157038592310611862914123, 160580367172764096824395, 161760958793481508127819, 165302733655633742038091, 170025100138503387251787, 174747466621373032465483, 179469833104242677679179, 184192199587112322892875, 226693497932939129816139, 231415864415808775029835, 236138230898678420243531, 240860597381548065457227, 245582963864417710670923, 250305330347287355884619, 255027696830157001098315, 259750063313026646312011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 40 (v := 19906755196159558731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 133 (v := 610202565554865210443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 112 (v := 1200498375913570862155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 21 (v := 2381089996630982165579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 149 (v := 2971385806989687817291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 186 (v := 3561681617348393469003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 96 (v := 4742273238065804772427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 109 (v := 5332569048424510424139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 159 (v := 5922864858783216075851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 3 (v := 7103456479500627379275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 38 (v := 9464639720935449986123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 36 (v := 10645231341652861289547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 5 (v := 11825822962370272592971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 69 (v := 14187006203805095199819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 50 (v := 16548189445239917806667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 45 (v := 18909372686674740413515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 128 (v := 19499668497033446065227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 191 (v := 21270555928109563020363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 179 (v := 23631739169544385627211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 2 (v := 25992922410979208234059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 94 (v := 28354105652414030840907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 87 (v := 30715288893848853447755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 144 (v := 33076472135283676054603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 37 (v := 35437655376718498661451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 123 (v := 37798838618153321268299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 90 (v := 38389134428512026920011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 134 (v := 38979430238870732571723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 187 (v := 40160021859588143875147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 74 (v := 40750317669946849526859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 165 (v := 41340613480305555178571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 153 (v := 42521205101022966481995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 143 (v := 43111500911381672133707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 65 (v := 43701796721740377785419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 64 (v := 44882388342457789088843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 12 (v := 47243571583892611695691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 105 (v := 48424163204610022999115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 99 (v := 49604754825327434302539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 188 (v := 51965938066762256909387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 105 (v := 54327121308197079516235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 107 (v := 56688304549631902123083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 184 (v := 57278600359990607774795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 89 (v := 59049487791066724729931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 190 (v := 61410671032501547336779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 92 (v := 63771854273936369943627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 53 (v := 66133037515371192550475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 75 (v := 68494220756806015157323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 160 (v := 70855403998240837764171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 186 (v := 73216587239675660371019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 152 (v := 75577770481110482977867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 0 (v := 77938953722545305584715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 20 (v := 80300136963980128191563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 152 (v := 82661320205414950798411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 143 (v := 85022503446849773405259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 25 (v := 87383686688284596012107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 145 (v := 89744869929719418618955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 180 (v := 92106053171154241225803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 164 (v := 94467236412589063832651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 126 (v := 96828419654023886439499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 133 (v := 99189602895458709046347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 76 (v := 101550786136893531653195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 4 (v := 103911969378328354260043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 2 (v := 106273152619763176866891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 16 (v := 108634335861197999473739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 157 (v := 110995519102632822080587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 110 (v := 151135634207024806397003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 25 (v := 152316225827742217700427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 135 (v := 155858000689894451610699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 133 (v := 157038592310611862914123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 122 (v := 160580367172764096824395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 181 (v := 161760958793481508127819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 103 (v := 165302733655633742038091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 103 (v := 170025100138503387251787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 73 (v := 174747466621373032465483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 13 (v := 179469833104242677679179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 46 (v := 184192199587112322892875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 34 (v := 226693497932939129816139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 77 (v := 231415864415808775029835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 10 (v := 236138230898678420243531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 74 (v := 240860597381548065457227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 83 (v := 245582963864417710670923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 4 (v := 250305330347287355884619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 40 (v := 255027696830157001098315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 173 (v := 259750063313026646312011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (11, 12)]), (208, [(3, 4), (5, 6), (7, 8), (11, 12)]), (240, [(3, 4), (7, 8), (11, 12)]), (296, [(11, 12)]), (328, [(5, 6), (11, 12)]), (360, [(11, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (688, [(3, 4), (7, 8), (11, 12)]), (720, [(3, 4), (5, 6), (7, 8), (11, 12)]), (752, [(3, 4), (7, 8), (11, 12)]), (808, [(11, 12)]), (840, [(5, 6), (11, 12)]), (872, [(11, 12)]), (2256, [(3, 4), (5, 6), (7, 8), (11, 12)])]
theorem walked : RowMask.check 19906755196159558731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19906755196159558731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19906755196159558731 keys moves eq walked)
end EmberLeaf5x20
namespace EmberLeaf5x21
def keys : List Nat := [21924367829221540939, 2383107609264044147787, 7105474092133689361483, 9466657333568511968331, 11827840575003334575179, 28356123265047092823115, 30717306506481915429963, 37800856230786383250507, 40162039472221205857355, 44884405955090851071051, 47245589196525673677899, 49606772437960496284747, 66135055128004254532683, 68496238369439077139531, 75579788093743544960075, 77940971335178367566923, 82663337818048012780619, 85024521059482835387467, 87385704300917657994315, 103913986990961416242251, 106275170232396238849099, 151137651819657868379211, 160582384785397158806603, 179471850716875739661387, 226695515545572191798347, 236140248511311482225739, 255029714442790063080523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 131 (v := 21924367829221540939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 68 (v := 2383107609264044147787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 44 (v := 7105474092133689361483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 119 (v := 9466657333568511968331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 45 (v := 11827840575003334575179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 160 (v := 28356123265047092823115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 115 (v := 30717306506481915429963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 191 (v := 37800856230786383250507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 30 (v := 40162039472221205857355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 92 (v := 44884405955090851071051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 71 (v := 47245589196525673677899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 129 (v := 49606772437960496284747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 84 (v := 66135055128004254532683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 92 (v := 68496238369439077139531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 48 (v := 75579788093743544960075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 10 (v := 77940971335178367566923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 161 (v := 82663337818048012780619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 189 (v := 85024521059482835387467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 29 (v := 87385704300917657994315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 34 (v := 103913986990961416242251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 4 (v := 106275170232396238849099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 3 (v := 151137651819657868379211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 6 (v := 160582384785397158806603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 73 (v := 179471850716875739661387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 114 (v := 226695515545572191798347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 55 (v := 236140248511311482225739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 69 (v := 255029714442790063080523) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (352, [(11, 12)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (864, [(11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(11, 12)]), (1472, [(5, 6)]), (1504, [(11, 12)]), (2304, [(3, 4), (7, 8)]), (3328, [(3, 4), (7, 8)])]
theorem walked : RowMask.check 21924367829221540939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21924367829221540939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21924367829221540939 keys moves eq walked)
end EmberLeaf5x21
