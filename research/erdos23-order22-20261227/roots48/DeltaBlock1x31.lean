import Batch010
import Batch017
import Batch024
import Batch028
import Batch053
import Batch056
import Batch061
import Batch062
import Batch077
import Batch080
import Batch081
import Batch084
import Batch085
import Batch086
import Batch099
import Batch101
import Batch104
import Batch117
import Batch118
import Batch124
import Batch125
import Batch140
import Batch144
import Batch170
import Batch174
import Batch176
import Batch177
import Batch190
import Batch191
import Batch192
import Batch199
import Batch200
import Batch201
import Batch202
import Batch207
import Batch208
import Batch209
import Batch215
import Batch217
import Batch222
import Batch223
import Batch238
import Batch244
import Batch257
import Batch258
import Batch260
import Batch269
import Batch286
import Batch287
import Batch289
import Batch295
import Batch296
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x27
def keys : List Nat := [43234857140828963915, 1223826477858240267339, 2404418098575651570763, 3585009719293062874187, 9487967822880119391307, 10668559443597530694731, 11849151064314941998155, 13029742685032353301579, 18932700788619409818699, 20113292409336821122123, 21293884030054232425547, 22474475650771643728971, 28377433754358700246091, 29558025375076111549515, 30738616995793522852939, 37822166720097990673483, 40183349961532813280331, 47266899685837281100875, 49628082927272103707723, 75601098583055152383051, 76781690203772563686475, 77962281824489974989899, 79142873445207386293323, 85045831548794442810443, 86226423169511854113867, 87407014790229265417291, 88587606410946676720715, 94490564514533733237835, 95671156135251144541259, 96851747755968555844683, 98032339376685967148107, 103935297480273023665227, 105115889100990434968651, 106296480721707846272075, 113380030446012314092619, 115741213687447136699467, 122824763411751604520011, 125185946653186427126859, 151158962308969475802187, 170048428240448056656971, 188937894171926637511755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 35 (v := 43234857140828963915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 127 (v := 1223826477858240267339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 140 (v := 2404418098575651570763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 98 (v := 3585009719293062874187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 54 (v := 9487967822880119391307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 133 (v := 10668559443597530694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 35 (v := 11849151064314941998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 161 (v := 13029742685032353301579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 80 (v := 18932700788619409818699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 185 (v := 20113292409336821122123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 178 (v := 21293884030054232425547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 42 (v := 22474475650771643728971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 24 (v := 28377433754358700246091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 52 (v := 29558025375076111549515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 29 (v := 30738616995793522852939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 142 (v := 37822166720097990673483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 186 (v := 40183349961532813280331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 84 (v := 47266899685837281100875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 42 (v := 49628082927272103707723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 37 (v := 75601098583055152383051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 18 (v := 76781690203772563686475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 115 (v := 77962281824489974989899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 62 (v := 79142873445207386293323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 4 (v := 85045831548794442810443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 90 (v := 86226423169511854113867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 82 (v := 87407014790229265417291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 120 (v := 88587606410946676720715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 25 (v := 94490564514533733237835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 140 (v := 95671156135251144541259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 168 (v := 96851747755968555844683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 21 (v := 98032339376685967148107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 172 (v := 103935297480273023665227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 129 (v := 105115889100990434968651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 26 (v := 106296480721707846272075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 114 (v := 113380030446012314092619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 61 (v := 115741213687447136699467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 150 (v := 122824763411751604520011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 80 (v := 125185946653186427126859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 75 (v := 151158962308969475802187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 51 (v := 170048428240448056656971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 143 (v := 188937894171926637511755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(432, [(11, 12)])]
theorem walked : RowMask.check 43234857140828963915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43234857140828963915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43234857140828963915 keys moves eq walked)
end DeltaLeaf1x27
namespace DeltaLeaf1x28
def keys : List Nat := [46117160902346081355, 18935583092380926936139, 37825049023859507790923, 75603980886816669500491, 94493446818295250355275, 113382912749773831210059, 151161844612730992919627, 188940776475688154629195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 61 (v := 46117160902346081355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 102 (v := 18935583092380926936139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 163 (v := 37825049023859507790923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 62 (v := 75603980886816669500491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 43 (v := 94493446818295250355275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 130 (v := 113382912749773831210059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 99 (v := 151161844612730992919627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 162 (v := 188940776475688154629195) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46117160902346081355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46117160902346081355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46117160902346081355 keys moves eq walked)
end DeltaLeaf1x28
namespace DeltaLeaf1x29
def keys : List Nat := [46693621654649504843, 1227285242372060808267, 2407876863089472111691, 9491426587393939932235, 11852609828828762539083, 18936159553133230359627, 20116751173850641663051, 21297342794568052966475, 28380892518872520787019, 30742075760307343393867, 37825625484611811214411, 40186808726046633821259, 47270358450351101641803, 49631541691785924248651, 75604557347568972923979, 76785148968286384227403, 77965740589003795530827, 85049290313308263351371, 87410473554743085958219, 94494023279047553778763, 95674614899764965082187, 96855206520482376385611, 103938756244786844206155, 106299939486221666813003, 113383489210526134633547, 115744672451960957240395, 122828222176265425060939, 125189405417700247667787, 151162421073483296343115, 153523604314918118949963, 160607154039222586770507, 162968337280657409377355, 188941352936440458052683, 191302536177875280659531, 198386085902179748480075, 200747269143614571086923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 86 (v := 46693621654649504843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 135 (v := 1227285242372060808267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 154 (v := 2407876863089472111691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 66 (v := 9491426587393939932235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 42 (v := 11852609828828762539083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 124 (v := 18936159553133230359627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 191 (v := 20116751173850641663051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 188 (v := 21297342794568052966475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 36 (v := 28380892518872520787019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 35 (v := 30742075760307343393867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 184 (v := 37825625484611811214411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 191 (v := 40186808726046633821259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 94 (v := 47270358450351101641803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 47 (v := 49631541691785924248651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 77 (v := 75604557347568972923979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 25 (v := 76785148968286384227403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 126 (v := 77965740589003795530827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 13 (v := 85049290313308263351371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 85 (v := 87410473554743085958219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 57 (v := 94494023279047553778763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 144 (v := 95674614899764965082187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 174 (v := 96855206520482376385611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 180 (v := 103938756244786844206155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 29 (v := 106299939486221666813003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 143 (v := 113383489210526134633547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 63 (v := 115744672451960957240395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 157 (v := 122828222176265425060939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 81 (v := 125189405417700247667787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 124 (v := 151162421073483296343115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 81 (v := 153523604314918118949963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 188 (v := 160607154039222586770507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 144 (v := 162968337280657409377355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 182 (v := 188941352936440458052683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 30 (v := 191302536177875280659531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 109 (v := 198386085902179748480075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 106 (v := 200747269143614571086923) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 46693621654649504843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46693621654649504843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46693621654649504843 keys moves eq walked)
end DeltaLeaf1x29
namespace DeltaLeaf1x30
def keys : List Nat := [47270082406952928331, 2408453323841775535179, 9492003048146243355723, 18936736013885533783115, 21297919255320356389963, 28381468979624824210507, 37826201945364114637899, 40187385186798937244747, 47270934911103405065291, 75605133808321276347467, 77966317049756098954315, 85049866774060566774859, 94494599739799857202251, 96855782981234679809099, 103939332705539147629643, 113384065671278438057035, 115745248912713260663883, 122828798637017728484427, 151162997534235599766603, 160607730499974890193995, 188941929397192761476171, 198386662362932051903563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 100 (v := 47270082406952928331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 168 (v := 2408453323841775535179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 78 (v := 9492003048146243355723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 136 (v := 18936736013885533783115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 5 (v := 21297919255320356389963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 46 (v := 28381468979624824210507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 4 (v := 37826201945364114637899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 6 (v := 40187385186798937244747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 103 (v := 47270934911103405065291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 86 (v := 75605133808321276347467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 131 (v := 77966317049756098954315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 18 (v := 85049866774060566774859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 65 (v := 94494599739799857202251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 178 (v := 96855782981234679809099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 184 (v := 103939332705539147629643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 152 (v := 113384065671278438057035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 65 (v := 115745248912713260663883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 161 (v := 122828798637017728484427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 137 (v := 151162997534235599766603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 7 (v := 160607730499974890193995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 2 (v := 188941929397192761476171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 116 (v := 198386662362932051903563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(160, [(11, 12)]), (416, [(11, 12)]), (672, [(11, 12)]), (1184, [(11, 12)]), (1440, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 47270082406952928331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47270082406952928331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47270082406952928331 keys moves eq walked)
end DeltaLeaf1x30
namespace DeltaLeaf1x31
def keys : List Nat := [47846543159256351819, 1228438163876667655243, 2409029784594078958667, 3589621405311490262091, 9492579508898546779211, 10673171129615958082635, 11853762750333369386059, 18937312474637837206603, 20117904095355248510027, 21298495716072659813451, 22479087336790071116875, 28382045440377127633995, 29562637061094538937419, 30743228681811950240843, 37826778406116418061387, 40187961647551240668235, 47271511371855708488779, 49632694613290531095627, 75605710269073579770955, 76786301889790991074379, 77966893510508402377803, 79147485131225813681227, 85050443234812870198347, 86231034855530281501771, 87411626476247692805195, 94495176200552160625739, 95675767821269571929163, 96856359441986983232587, 98036951062704394536011, 103939909166291451053131, 105120500787008862356555, 106301092407726273659979, 113384642132030741480523, 115745825373465564087371, 122829375097770031907915, 125190558339204854514763, 151163573994987903190091, 160608306960727193617483, 188942505857945064899659, 198387238823684355327051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 111 (v := 47846543159256351819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 149 (v := 1228438163876667655243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 178 (v := 2409029784594078958667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 101 (v := 3589621405311490262091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 85 (v := 9492579508898546779211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 140 (v := 10673171129615958082635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 54 (v := 11853762750333369386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 146 (v := 18937312474637837206603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 9 (v := 20117904095355248510027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 14 (v := 21298495716072659813451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 44 (v := 22479087336790071116875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 53 (v := 28382045440377127633995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 57 (v := 29562637061094538937419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 42 (v := 30743228681811950240843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 10 (v := 37826778406116418061387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 10 (v := 40187961647551240668235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 108 (v := 47271511371855708488779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 53 (v := 49632694613290531095627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 91 (v := 75605710269073579770955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 34 (v := 76786301889790991074379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 136 (v := 77966893510508402377803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 64 (v := 79147485131225813681227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 20 (v := 85050443234812870198347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 95 (v := 86231034855530281501771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 88 (v := 87411626476247692805195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 71 (v := 94495176200552160625739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 151 (v := 95675767821269571929163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 184 (v := 96856359441986983232587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 23 (v := 98036951062704394536011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 186 (v := 103939909166291451053131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 133 (v := 105120500787008862356555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 31 (v := 106301092407726273659979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 156 (v := 113384642132030741480523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 67 (v := 115745825373465564087371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 163 (v := 122829375097770031907915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 82 (v := 125190558339204854514763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 147 (v := 151163573994987903190091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 12 (v := 160608306960727193617483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 8 (v := 188942505857945064899659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 119 (v := 198387238823684355327051) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (432, [(11, 12)]), (1200, [(11, 12)])]
theorem walked : RowMask.check 47846543159256351819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47846543159256351819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47846543159256351819 keys moves eq walked)
end DeltaLeaf1x31
