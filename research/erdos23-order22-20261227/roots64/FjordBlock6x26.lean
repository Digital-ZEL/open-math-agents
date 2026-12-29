import Batch003
import Batch015
import Batch020
import Batch027
import Batch031
import Batch038
import Batch041
import Batch048
import Batch049
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch072
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch088
import Batch090
import Batch092
import Batch095
import Batch096
import Batch100
import Batch102
import Batch106
import Batch107
import Batch108
import Batch112
import Batch122
import Batch127
import Batch128
import Batch133
import Batch137
import Batch142
import Batch145
import Batch147
import Batch148
import Batch152
import Batch153
import Batch155
import Batch156
import Batch159
import Batch160
import Batch161
import Batch164
import Batch165
import Batch179
import Batch187
import Batch193
import Batch196
import Batch202
import Batch203
import Batch206
import Batch209
import Batch212
import Batch218
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch232
import Batch247
import Batch266
import Batch272
import Batch273
import Batch283
import Batch290
import Batch298
import Batch299
import Batch304
import Batch311
import Batch317
import Batch318
import Batch319
import Batch323
import Batch325
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x24
def keys : List Nat := [5766368257254655051, 2366949609692077261899, 4728132851126899868747, 9450499333996545082443, 11811682575431367689291, 14172865816866190296139, 18895232299735835509835, 21256415541170658116683, 23617598782605480723531, 28339965265475125937227, 33062331748344771150923, 37784698231214416364619, 40145881472649238971467, 42507064714084061578315, 47229431196953706792011, 51951797679823352005707, 56674164162692997219403, 61396530645562642433099, 66118897128432287646795, 70841263611301932860491, 75563630094171578074187, 80285996577041223287883, 85008363059910868501579, 89730729542780513715275, 94453096025650158928971, 99175462508519804142667, 103897828991389449356363, 108620195474259094570059, 113342561957128739783755, 118064928439998384997451, 122787294922868030211147, 127509661405737675424843, 132232027888607320638539, 136954394371476965852235, 141676760854346611065931, 146399127337216256279627, 151121493820085901493323, 155843860302955546707019, 170010959751564482348107, 174733326234434127561803, 188900425683043063202891, 193622792165912708416587, 207789891614521644057675, 212512258097391289271371, 226679357546000224912459, 231401724028869870126155, 245568823477478805767243, 250291189960348450980939, 264458289408957386622027, 269180655891827031835723, 283347755340435967476811, 288070121823305612690507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 86 (v := 5766368257254655051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 135 (v := 2366949609692077261899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 62 (v := 4728132851126899868747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 184 (v := 9450499333996545082443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 114 (v := 11811682575431367689291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 55 (v := 14172865816866190296139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 166 (v := 18895232299735835509835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 107 (v := 21256415541170658116683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 144 (v := 23617598782605480723531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 168 (v := 28339965265475125937227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 33 (v := 33062331748344771150923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 83 (v := 37784698231214416364619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 83 (v := 40145881472649238971467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 177 (v := 42507064714084061578315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 47 (v := 47229431196953706792011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 67 (v := 51951797679823352005707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 134 (v := 56674164162692997219403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 107 (v := 61396530645562642433099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 107 (v := 66118897128432287646795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 87 (v := 70841263611301932860491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 139 (v := 75563630094171578074187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 59 (v := 80285996577041223287883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 137 (v := 85008363059910868501579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 59 (v := 89730729542780513715275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 85 (v := 94453096025650158928971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 186 (v := 99175462508519804142667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 68 (v := 103897828991389449356363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 145 (v := 108620195474259094570059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 100 (v := 113342561957128739783755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 97 (v := 118064928439998384997451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 86 (v := 122787294922868030211147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 155 (v := 127509661405737675424843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 133 (v := 132232027888607320638539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 140 (v := 136954394371476965852235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 147 (v := 141676760854346611065931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 25 (v := 146399127337216256279627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 8 (v := 151121493820085901493323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 43 (v := 155843860302955546707019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 92 (v := 170010959751564482348107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 183 (v := 174733326234434127561803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 69 (v := 188900425683043063202891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 119 (v := 193622792165912708416587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 39 (v := 207789891614521644057675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 122 (v := 212512258097391289271371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 47 (v := 226679357546000224912459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 43 (v := 231401724028869870126155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 172 (v := 245568823477478805767243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 160 (v := 250291189960348450980939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 100 (v := 264458289408957386622027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 142 (v := 269180655891827031835723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 81 (v := 283347755340435967476811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 137 (v := 288070121823305612690507) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(7, 8), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 5766368257254655051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5766368257254655051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5766368257254655051 keys moves eq walked)
end FjordLeaf6x24
namespace FjordLeaf6x25
def keys : List Nat := [6342829009558078539, 1186934449726969381963, 2367526070444380685387, 3548117691161791988811, 4728709311879203292235, 5909300932596614595659, 7089892553314025899083, 9451075794748848505931, 10631667415466259809355, 11812259036183671112779, 12992850656901082416203, 14173442277618493719627, 15354033898335905023051, 16534625519053316326475, 18895808760488138933323, 20076400381205550236747, 21256992001922961540171, 22437583622640372843595, 23618175243357784147019, 24798766864075195450443, 25979358484792606753867, 28340541726227429360715, 29521133346944840664139, 30701724967662251967563, 33062908209097074574411, 34243499829814485877835, 35424091450531897181259, 37785274691966719788107, 40146457933401542394955, 42507641174836365001803, 44868824416271187608651, 47230007657706010215499, 49591190899140832822347, 51952374140575655429195, 54313557382010478036043, 56674740623445300642891, 59035923864880123249739, 61397107106314945856587, 63758290347749768463435, 66119473589184591070283, 68480656830619413677131, 70841840072054236283979, 73203023313489058890827, 75564206554923881497675, 80286573037793526711371, 85008939520663171925067, 89731306003532817138763, 94453672486402462352459, 99176038969272107566155, 103898405452141752779851, 108620771935011397993547, 113343138417881043207243, 118065504900750688420939, 122787871383620333634635, 127510237866489978848331, 132232604349359624062027, 136954970832229269275723, 141677337315098914489419, 146399703797968559703115, 151122070280838204916811, 155844436763707850130507, 170011536212316785771595, 174733902695186430985291, 188901002143795366626379, 193623368626665011840075, 207790468075273947481163, 212512834558143592694859, 226679934006752528335947, 231402300489622173549643, 245569399938231109190731, 250291766421100754404427, 264458865869709690045515, 269181232352579335259211, 283348331801188270900299, 288070698284057916113995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 129 (v := 6342829009558078539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 25 (v := 1186934449726969381963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 176 (v := 2367526070444380685387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 39 (v := 3548117691161791988811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 103 (v := 4728709311879203292235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 19 (v := 5909300932596614595659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 145 (v := 7089892553314025899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 19 (v := 9451075794748848505931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 96 (v := 10631667415466259809355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 139 (v := 11812259036183671112779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 38 (v := 12992850656901082416203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 73 (v := 14173442277618493719627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 13 (v := 15354033898335905023051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 124 (v := 16534625519053316326475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 16 (v := 18895808760488138933323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 143 (v := 20076400381205550236747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 144 (v := 21256992001922961540171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 139 (v := 22437583622640372843595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 180 (v := 23618175243357784147019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 186 (v := 24798766864075195450443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 107 (v := 25979358484792606753867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 191 (v := 28340541726227429360715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 100 (v := 29521133346944840664139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 121 (v := 30701724967662251967563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 39 (v := 33062908209097074574411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 163 (v := 34243499829814485877835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 165 (v := 35424091450531897181259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 124 (v := 37785274691966719788107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 113 (v := 40146457933401542394955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 21 (v := 42507641174836365001803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 113 (v := 44868824416271187608651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 71 (v := 47230007657706010215499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 137 (v := 49591190899140832822347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 75 (v := 51952374140575655429195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 45 (v := 54313557382010478036043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 149 (v := 56674740623445300642891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 20 (v := 59035923864880123249739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 119 (v := 61397107106314945856587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 66 (v := 63758290347749768463435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 116 (v := 66119473589184591070283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 10 (v := 68480656830619413677131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 91 (v := 70841840072054236283979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 153 (v := 73203023313489058890827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 174 (v := 75564206554923881497675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 91 (v := 80286573037793526711371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 148 (v := 85008939520663171925067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 62 (v := 89731306003532817138763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 111 (v := 94453672486402462352459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 13 (v := 99176038969272107566155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 76 (v := 103898405452141752779851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 147 (v := 108620771935011397993547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 123 (v := 113343138417881043207243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 115 (v := 118065504900750688420939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 98 (v := 122787871383620333634635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 160 (v := 127510237866489978848331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 137 (v := 132232604349359624062027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 144 (v := 136954970832229269275723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 151 (v := 141677337315098914489419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 29 (v := 146399703797968559703115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 50 (v := 151122070280838204916811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 82 (v := 155844436763707850130507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 134 (v := 170011536212316785771595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 25 (v := 174733902695186430985291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 109 (v := 188901002143795366626379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 154 (v := 193623368626665011840075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 53 (v := 207790468075273947481163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 133 (v := 212512834558143592694859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 77 (v := 226679934006752528335947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 70 (v := 231402300489622173549643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 2 (v := 245569399938231109190731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 174 (v := 250291766421100754404427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 118 (v := 264458865869709690045515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 156 (v := 269181232352579335259211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 85 (v := 283348331801188270900299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 141 (v := 288070698284057916113995) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (240, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)])]
theorem walked : RowMask.check 6342829009558078539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6342829009558078539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6342829009558078539 keys moves eq walked)
end FjordLeaf6x25
namespace FjordLeaf6x26
def keys : List Nat := [6919289761861502027, 4729285772631506715723, 9451652255501151929419, 14174018738370797143115, 18896385221240442356811, 23618751704110087570507, 28341118186979732784203, 37785851152719023211595, 42508217635588668425291, 47230584118458313638987, 56675317084197604066379, 66120050049936894493771, 75564783015676184921163, 80287149498545830134859, 85009515981415475348555, 94454248947154765775947, 103898981912894056203339, 113343714878633346630731, 118066081361502991844427, 122788447844372637058123, 132233180810111927485515, 141677913775851217912907, 151122646741590508340299, 170012112673069089195083, 188901578604547670049867, 207791044536026250904651, 226680510467504831759435, 245569976398983412614219, 264459442330461993469003, 283348908261940574323787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 152 (v := 6919289761861502027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 122 (v := 4729285772631506715723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 35 (v := 9451652255501151929419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 85 (v := 14174018738370797143115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 39 (v := 18896385221240442356811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 4 (v := 23618751704110087570507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 15 (v := 28341118186979732784203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 142 (v := 37785851152719023211595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 35 (v := 42508217635588668425291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 86 (v := 47230584118458313638987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 159 (v := 56675317084197604066379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 125 (v := 66120050049936894493771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 0 (v := 75564783015676184921163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 105 (v := 80287149498545830134859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 155 (v := 85009515981415475348555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 125 (v := 94454248947154765775947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 82 (v := 103898981912894056203339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 135 (v := 113343714878633346630731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 125 (v := 118066081361502991844427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 105 (v := 122788447844372637058123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 142 (v := 132233180810111927485515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 155 (v := 141677913775851217912907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 73 (v := 151122646741590508340299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 157 (v := 170012112673069089195083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 126 (v := 188901578604547670049867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 63 (v := 207791044536026250904651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 95 (v := 226680510467504831759435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 14 (v := 245569976398983412614219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 128 (v := 264459442330461993469003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 90 (v := 283348908261940574323787) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1344, [(7, 8), (11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 6919289761861502027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6919289761861502027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6919289761861502027 keys moves eq walked)
end FjordLeaf6x26
