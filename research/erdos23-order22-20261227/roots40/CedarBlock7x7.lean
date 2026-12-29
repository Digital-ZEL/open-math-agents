import Batch001
import Batch002
import Batch013
import Batch014
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch045
import Batch047
import Batch057
import Batch071
import Batch079
import Batch081
import Batch085
import Batch086
import Batch087
import Batch090
import Batch091
import Batch092
import Batch093
import Batch094
import Batch095
import Batch101
import Batch102
import Batch110
import Batch111
import Batch121
import Batch126
import Batch127
import Batch132
import Batch133
import Batch136
import Batch142
import Batch162
import Batch163
import Batch171
import Batch172
import Batch178
import Batch183
import Batch211
import Batch217
import Batch218
import Batch230
import Batch240
import Batch242
import Batch246
import Batch250
import Batch254
import Batch259
import Batch264
import Batch265
import Batch269
import Batch270
import Batch272
import Batch274
import Batch275
import Batch276
import Batch278
import Batch281
import Batch282
import Batch288
import Batch290
import Batch293
import Batch294
import Batch296
import Batch302
import Batch303
import Batch308
import Batch310
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf7x4
def keys : List Nat := [1456089296561177675, 1182047710013972481099, 2362639330731383784523, 3543230951448795087947, 4723822572166206391371, 5904414192883617694795, 7085005813601028998219, 8265597434318440301643, 9446189055035851605067, 11807372296470674211915, 18890922020775142032459, 20071513641492553335883, 21252105262209964639307, 22432696882927375942731, 23613288503644787246155, 24793880124362198549579, 25974471745079609853003, 27155063365797021156427, 28335654986514432459851, 30696838227949255066699, 37780387952253722887243, 40141571193688545494091, 42502754435123368100939, 44863937676558190707787, 47225120917993013314635, 49586304159427835921483, 75559319815210884596811, 76739911435928295900235, 80281686298080529810507, 81462277918797941113931, 113338251678168046306379, 118060618161037691520075, 151117183541125208015947, 152297775161842619319371, 155839550023994853229643, 157020141644712264533067, 160561916506864498443339, 170006649472603788870731, 171187241093321200174155, 174729015955473434084427, 175909607576190845387851, 179451382438343079298123, 188896115404082369725515, 193618481886952014939211, 198340848369821660152907, 226675047267039531435083, 227855638887756942738507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 65 (v := 1456089296561177675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 159 (v := 1182047710013972481099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 59 (v := 2362639330731383784523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 63 (v := 3543230951448795087947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 132 (v := 4723822572166206391371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 12 (v := 5904414192883617694795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 88 (v := 7085005813601028998219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 19 (v := 8265597434318440301643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 45 (v := 9446189055035851605067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 81 (v := 11807372296470674211915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 50 (v := 18890922020775142032459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 1 (v := 20071513641492553335883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 126 (v := 21252105262209964639307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 90 (v := 22432696882927375942731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 167 (v := 23613288503644787246155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 110 (v := 24793880124362198549579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 190 (v := 25974471745079609853003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 107 (v := 27155063365797021156427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 109 (v := 28335654986514432459851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 157 (v := 30696838227949255066699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 131 (v := 37780387952253722887243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 114 (v := 40141571193688545494091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 146 (v := 42502754435123368100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 183 (v := 44863937676558190707787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 24 (v := 47225120917993013314635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 9 (v := 49586304159427835921483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 189 (v := 75559319815210884596811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 152 (v := 76739911435928295900235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 18 (v := 80281686298080529810507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 83 (v := 81462277918797941113931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 74 (v := 113338251678168046306379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 167 (v := 118060618161037691520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 0 (v := 151117183541125208015947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 61 (v := 152297775161842619319371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 106 (v := 155839550023994853229643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 33 (v := 157020141644712264533067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 13 (v := 160561916506864498443339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 172 (v := 170006649472603788870731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 167 (v := 171187241093321200174155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 91 (v := 174729015955473434084427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 12 (v := 175909607576190845387851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 139 (v := 179451382438343079298123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 134 (v := 188896115404082369725515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 17 (v := 193618481886952014939211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 120 (v := 198340848369821660152907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 102 (v := 226675047267039531435083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 135 (v := 227855638887756942738507) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 12), (8, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1456089296561177675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1456089296561177675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1456089296561177675 keys moves eq walked)
end CedarLeaf7x4
namespace CedarLeaf7x5
def keys : List Nat := [1744319672712889419, 1182335940390124192843, 2362927561107535496267, 3543519181824946799691, 4724110802542358103115, 5904702423259769406539, 7085294043977180709963, 9446477285412003316811, 11807660526846825923659, 18891210251151293744203, 20071801871868705047627, 21252393492586116351051, 23613576734020938957899, 24794168354738350261323, 25974759975455761564747, 28335943216890584171595, 30697126458325406778443, 37780676182629874598987, 40141859424064697205835, 42503042665499519812683, 44864225906934342419531, 47225409148369165026379, 49586592389803987633227, 75559608045587036308555, 76740199666304447611979, 80281974528456681522251, 81462566149174092825675, 113338539908544198018123, 118060906391413843231819, 151117471771501359727691, 155839838254371004941387, 160562204737240650155083, 170006937702979940582475, 174729304185849585796171, 179451670668719231009867, 188896403634458521437259, 193618770117328166650955, 198341136600197811864651, 226675335497415683146827, 231397701980285328360523, 264454267360372844856395, 269176633843242490070091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 115 (v := 1744319672712889419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 11 (v := 1182335940390124192843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 96 (v := 2362927561107535496267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 102 (v := 3543519181824946799691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 179 (v := 4724110802542358103115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 49 (v := 5904702423259769406539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 123 (v := 7085294043977180709963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 85 (v := 9446477285412003316811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 111 (v := 11807660526846825923659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 88 (v := 18891210251151293744203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 26 (v := 20071801871868705047627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 152 (v := 21252393492586116351051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 6 (v := 23613576734020938957899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 129 (v := 24794168354738350261323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 18 (v := 25974759975455761564747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 143 (v := 28335943216890584171595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 179 (v := 30697126458325406778443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 173 (v := 37780676182629874598987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 137 (v := 40141859424064697205835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 184 (v := 42503042665499519812683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 11 (v := 44864225906934342419531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 51 (v := 47225409148369165026379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 26 (v := 49586592389803987633227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 35 (v := 75559608045587036308555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 182 (v := 76740199666304447611979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 54 (v := 80281974528456681522251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 108 (v := 81462566149174092825675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 103 (v := 113338539908544198018123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 191 (v := 118060906391413843231819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 49 (v := 151117471771501359727691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 152 (v := 155839838254371004941387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 52 (v := 160562204737240650155083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 17 (v := 170006937702979940582475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 121 (v := 174729304185849585796171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 172 (v := 179451670668719231009867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 172 (v := 188896403634458521437259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 51 (v := 193618770117328166650955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 145 (v := 198341136600197811864651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 140 (v := 226675335497415683146827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 168 (v := 231397701980285328360523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 117 (v := 264454267360372844856395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 115 (v := 269176633843242490070091) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1744319672712889419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1744319672712889419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1744319672712889419 keys moves eq walked)
end CedarLeaf7x5
namespace CedarLeaf7x6
def keys : List Nat := [2320780425016312907, 4724687263294661526603, 9447053746164306740299, 18891786711903597167691, 28336519677642887595083, 37781252643382178022475, 47225985609121468449867, 75560184506339339732043, 113339116369296501441611, 151118048232253663151179, 160562781197992953578571, 170007514163732244005963, 179452247129471534433355, 188896980095210824860747, 198341713060950115288139, 226675911958167986570315, 264454843821125148279883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 180 (v := 2320780425016312907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 44 (v := 4724687263294661526603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 142 (v := 9447053746164306740299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 130 (v := 18891786711903597167691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 188 (v := 28336519677642887595083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 34 (v := 37781252643382178022475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 88 (v := 47225985609121468449867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 84 (v := 75560184506339339732043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 138 (v := 113339116369296501441611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 112 (v := 151118048232253663151179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 106 (v := 160562781197992953578571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 59 (v := 170007514163732244005963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 23 (v := 179452247129471534433355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 31 (v := 188896980095210824860747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 180 (v := 198341713060950115288139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 189 (v := 226675911958167986570315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 152 (v := 264454843821125148279883) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 2320780425016312907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2320780425016312907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2320780425016312907 keys moves eq walked)
end CedarLeaf7x6
namespace CedarLeaf7x7
def keys : List Nat := [2897241177319736395, 1183488861894731039819, 2364080482612142343243, 4725263724046964950091, 5905855344764376253515, 7086446965481787556939, 9447630206916610163787, 11808813448351432770635, 18892363172655900591179, 20072954793373311894603, 21253546414090723198027, 23614729655525545804875, 25975912896960368411723, 28337096138395191018571, 30698279379830013625419, 37781829104134481445963, 40143012345569304052811, 42504195587004126659659, 44865378828438949266507, 47226562069873771873355, 49587745311308594480203, 75560760967091643155531, 76741352587809054458955, 80283127449961288369227, 113339692830048804865099, 118062059312918450078795, 151118624693005966574667, 153479807934440789181515, 160563357658745257002059, 162924540900180079608907, 170008090624484547429451, 172369273865919370036299, 179452823590223837856843, 181814006831658660463691, 188897556555963128284235, 191258739797397950891083, 198342289521702418711627, 200703472763137241318475, 226676488418920289993803, 264455420281877451703371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 41 (v := 2897241177319736395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 76 (v := 1183488861894731039819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 153 (v := 2364080482612142343243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 93 (v := 4725263724046964950091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 108 (v := 5905855344764376253515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 177 (v := 7086446965481787556939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 190 (v := 9447630206916610163787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 162 (v := 11808813448351432770635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 165 (v := 18892363172655900591179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 57 (v := 20072954793373311894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 182 (v := 21253546414090723198027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 33 (v := 23614729655525545804875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 36 (v := 25975912896960368411723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 36 (v := 28337096138395191018571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 24 (v := 30698279379830013625419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 77 (v := 37781829104134481445963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 173 (v := 40143012345569304052811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 41 (v := 42504195587004126659659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 38 (v := 44865378828438949266507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 121 (v := 47226562069873771873355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 58 (v := 49587745311308594480203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 131 (v := 75560760967091643155531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 29 (v := 76741352587809054458955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 109 (v := 80283127449961288369227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 168 (v := 113339692830048804865099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 26 (v := 118062059312918450078795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 164 (v := 151118624693005966574667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 72 (v := 153479807934440789181515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 153 (v := 160563357658745257002059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 138 (v := 162924540900180079608907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 94 (v := 170008090624484547429451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 146 (v := 172369273865919370036299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 62 (v := 179452823590223837856843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 175 (v := 181814006831658660463691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 73 (v := 188897556555963128284235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 43 (v := 191258739797397950891083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 20 (v := 198342289521702418711627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 31 (v := 200703472763137241318475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 43 (v := 226676488418920289993803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 181 (v := 264455420281877451703371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1104, [(11, 12)])]
theorem walked : RowMask.check 2897241177319736395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2897241177319736395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2897241177319736395 keys moves eq walked)
end CedarLeaf7x7
