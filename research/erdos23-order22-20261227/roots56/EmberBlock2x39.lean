import Batch006
import Batch007
import Batch016
import Batch022
import Batch023
import Batch033
import Batch038
import Batch042
import Batch043
import Batch051
import Batch056
import Batch059
import Batch060
import Batch065
import Batch069
import Batch075
import Batch083
import Batch084
import Batch088
import Batch089
import Batch092
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch167
import Batch168
import Batch175
import Batch176
import Batch180
import Batch181
import Batch185
import Batch197
import Batch235
import Batch243
import Batch248
import Batch252
import Batch256
import Batch260
import Batch262
import Batch263
import Batch267
import Batch273
import Batch276
import Batch277
import Batch280
import Batch307
import Group00
import Group02
import Group03
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group23
import Group24
import Group25
import Group26
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x36
def keys : List Nat := [19046587320012047435, 1199638208037423350859, 2380229828754834654283, 4741413070189657261131, 7102596311624479867979, 9463779553059302474827, 11824962794494125081675, 14186146035928947688523, 16547329277363770295371, 18908512518798592902219, 21269695760233415509067, 23630879001668238115915, 25992062243103060722763, 28353245484537883329611, 30714428725972705936459, 33075611967407528543307, 35436795208842351150155, 75576910313234335466571, 77938093554669158073419, 80299276796103980680267, 82660460037538803287115, 151134774039148658885707, 153495957280583481492555, 155857140522018304099403, 158218323763453126706251, 160579507004887949313099, 162940690246322771919947, 165301873487757594526795, 167663056729192417133643, 170024239970627239740491, 174746606453496884954187, 179468972936366530167883, 184191339419236175381579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 190 (v := 19046587320012047435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 97 (v := 1199638208037423350859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 171 (v := 2380229828754834654283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 60 (v := 4741413070189657261131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 180 (v := 7102596311624479867979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 2 (v := 9463779553059302474827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 184 (v := 11824962794494125081675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 44 (v := 14186146035928947688523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 40 (v := 16547329277363770295371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 15 (v := 18908512518798592902219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 182 (v := 21269695760233415509067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 156 (v := 23630879001668238115915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 189 (v := 25992062243103060722763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 62 (v := 28353245484537883329611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 77 (v := 30714428725972705936459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 129 (v := 33075611967407528543307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 28 (v := 35436795208842351150155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 114 (v := 75576910313234335466571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 179 (v := 77938093554669158073419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 180 (v := 80299276796103980680267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 146 (v := 82660460037538803287115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 69 (v := 151134774039148658885707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 120 (v := 153495957280583481492555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 99 (v := 155857140522018304099403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 23 (v := 158218323763453126706251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 88 (v := 160579507004887949313099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 57 (v := 162940690246322771919947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 81 (v := 165301873487757594526795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 152 (v := 167663056729192417133643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 73 (v := 170024239970627239740491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 50 (v := 174746606453496884954187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 175 (v := 179468972936366530167883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 31 (v := 184191339419236175381579) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (1280, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 8), (7, 12), (8, 12), (9, 11), (10, 11)]), (1312, [(0, 9), (1, 8), (2, 10), (3, 5), (4, 10), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)]), (1344, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 8), (7, 12), (8, 12), (9, 11), (10, 11)]), (1376, [(0, 9), (1, 8), (2, 10), (3, 5), (4, 10), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)]), (2336, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (2400, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (2464, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (2528, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (3072, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3104, [(0, 9), (1, 10), (2, 11), (3, 5), (4, 11), (5, 8), (6, 12), (7, 11), (8, 9), (9, 10), (11, 12)]), (3136, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3168, [(0, 9), (1, 10), (2, 11), (3, 5), (4, 11), (5, 8), (6, 12), (7, 11), (8, 9), (9, 10), (11, 12)]), (3328, [(0, 9), (1, 8), (2, 10), (3, 11), (4, 10), (6, 10), (7, 12), (8, 9), (10, 11)]), (3360, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)]), (3392, [(0, 9), (1, 8), (2, 10), (3, 11), (4, 10), (6, 10), (7, 12), (8, 9), (10, 11)]), (3424, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 19046587320012047435 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19046587320012047435) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19046587320012047435 keys moves eq walked)
end EmberLeaf2x36
namespace EmberLeaf2x37
def keys : List Nat := [19334817696163759179, 609630628054869410891, 2380518059130986366027, 2970813869489692017739, 4741701300565808972875, 7102884542000631579723, 9464067783435454186571, 10054363593794159838283, 11825251024870276793419, 12415546835228982445131, 14186434266305099400267, 16547617507739922007115, 18908800749174744613963, 19499096559533450265675, 21269983990609567220811, 21860279800968272872523, 23631167232044389827659, 25992350473479212434507, 28353533714914035041355, 28943829525272740693067, 30714716956348857648203, 31305012766707563299915, 33075900197783680255051, 35437083439218502861899, 151135062269524810597451, 153496245510959633204299, 155857428752394455811147, 158218611993829278417995, 160579795235264101024843, 162940978476698923631691, 165302161718133746238539, 167663344959568568845387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 45 (v := 19334817696163759179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 92 (v := 609630628054869410891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 32 (v := 2380518059130986366027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 71 (v := 2970813869489692017739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 80 (v := 4741701300565808972875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 5 (v := 7102884542000631579723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 4 (v := 9464067783435454186571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 33 (v := 10054363593794159838283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 91 (v := 11825251024870276793419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 17 (v := 12415546835228982445131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 59 (v := 14186434266305099400267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 7 (v := 16547617507739922007115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 68 (v := 18908800749174744613963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 90 (v := 19499096559533450265675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 54 (v := 21269983990609567220811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 69 (v := 21860279800968272872523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 19 (v := 23631167232044389827659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 75 (v := 25992350473479212434507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 16 (v := 28353533714914035041355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 38 (v := 28943829525272740693067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 71 (v := 30714716956348857648203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 88 (v := 31305012766707563299915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 12 (v := 33075900197783680255051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 41 (v := 35437083439218502861899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 34 (v := 151135062269524810597451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 22 (v := 153496245510959633204299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 91 (v := 155857428752394455811147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 56 (v := 158218611993829278417995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 94 (v := 160579795235264101024843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 37 (v := 162940978476698923631691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 61 (v := 165302161718133746238539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 82 (v := 167663344959568568845387) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (48, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (56, [(11, 12)]), (80, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (112, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (144, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (152, [(11, 12)]), (176, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (184, [(11, 12)]), (208, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (240, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (7, 9), (8, 10), (9, 11), (10, 12), (11, 12)]), (1024, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (1056, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (1088, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (1120, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (1280, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 8), (7, 12), (8, 11)]), (1312, [(0, 9), (1, 8), (2, 10), (3, 5), (4, 10), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)]), (1344, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 8), (7, 12), (8, 11)]), (1376, [(0, 9), (1, 8), (2, 10), (3, 5), (4, 10), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)]), (2304, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (2336, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (2368, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (2432, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (2496, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (3072, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (3104, [(0, 9), (1, 10), (2, 11), (3, 5), (4, 11), (5, 8), (6, 12), (7, 8), (8, 11), (11, 12)]), (3136, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 8), (9, 12), (10, 12), (11, 12)]), (3168, [(0, 9), (1, 10), (2, 11), (3, 5), (4, 11), (5, 8), (6, 12), (7, 8), (8, 11), (11, 12)]), (3328, [(0, 9), (1, 8), (2, 10), (3, 11), (4, 10), (6, 10), (7, 12), (8, 9), (10, 11)]), (3360, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)]), (3392, [(0, 9), (1, 8), (2, 10), (3, 11), (4, 10), (6, 10), (7, 12), (8, 9), (10, 11)]), (3424, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 19334817696163759179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19334817696163759179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19334817696163759179 keys moves eq walked)
end EmberLeaf2x37
namespace EmberLeaf2x38
def keys : List Nat := [20775969576922317899, 4743142452446567531595, 9465508935316212745291, 18910241901055503172683, 28354974866794793600075, 75578639695491245737035, 80301006178360890950731, 94468105626969826591819, 151136503421405569156171, 160581236387144859583563, 170025969352884150010955, 179470702318623440438347, 226694367147319892575307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 94 (v := 20775969576922317899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 143 (v := 4743142452446567531595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 86 (v := 9465508935316212745291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 89 (v := 18910241901055503172683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 132 (v := 28354974866794793600075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 11 (v := 75578639695491245737035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 65 (v := 80301006178360890950731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 186 (v := 94468105626969826591819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 160 (v := 151136503421405569156171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 167 (v := 160581236387144859583563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 144 (v := 170025969352884150010955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 48 (v := 179470702318623440438347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 79 (v := 226694367147319892575307) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1344, [(11, 12)]), (3328, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 12), (7, 8), (9, 11), (10, 11)])]
theorem walked : RowMask.check 20775969576922317899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20775969576922317899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20775969576922317899 keys moves eq walked)
end EmberLeaf2x38
namespace EmberLeaf2x39
def keys : List Nat := [21352430329225741387, 1201944051046637044811, 2382535671764048348235, 4743718913198870955083, 5924310533916282258507, 7104902154633693561931, 9466085396068516168779, 10646677016785927472203, 11827268637503338775627, 18910818361807806596171, 21272001603242629203019, 23633184844677451809867, 25994368086112274416715, 28355551327547097023563, 30716734568981919630411, 75579216156243549160523, 77940399397678371767371, 80301582639113194374219, 82662765880548016981067, 151137079882157872579659, 153498263123592695186507, 160581812847897163007051, 162942996089331985613899, 170026545813636453434443, 179471278779375743861835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 112 (v := 21352430329225741387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 142 (v := 1201944051046637044811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 49 (v := 2382535671764048348235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 161 (v := 4743718913198870955083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 186 (v := 5924310533916282258507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 28 (v := 7104902154633693561931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 101 (v := 9466085396068516168779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 51 (v := 10646677016785927472203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 28 (v := 11827268637503338775627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 101 (v := 18910818361807806596171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 17 (v := 21272001603242629203019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 3 (v := 23633184844677451809867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 13 (v := 25994368086112274416715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 145 (v := 28355551327547097023563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 105 (v := 30716734568981919630411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 29 (v := 75579216156243549160523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 6 (v := 77940399397678371767371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 83 (v := 80301582639113194374219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 158 (v := 82662765880548016981067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 178 (v := 151137079882157872579659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 142 (v := 153498263123592695186507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 182 (v := 160581812847897163007051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 73 (v := 162942996089331985613899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 156 (v := 170026545813636453434443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 61 (v := 179471278779375743861835) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1280, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 8), (7, 12), (8, 12), (9, 11), (10, 11)]), (1312, [(0, 9), (1, 8), (2, 10), (3, 5), (4, 10), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)]), (1344, [(0, 9), (1, 10), (2, 8), (3, 11), (4, 8), (6, 8), (7, 12), (8, 12), (9, 11), (10, 11)]), (1376, [(0, 9), (1, 8), (2, 10), (3, 5), (4, 10), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)]), (2336, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (2464, [(0, 9), (1, 8), (2, 11), (3, 5), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (3072, [(0, 9), (1, 10), (2, 11), (3, 8), (4, 11), (6, 11), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3104, [(0, 9), (1, 10), (2, 11), (3, 5), (4, 11), (5, 8), (6, 12), (7, 11), (8, 9), (9, 10), (11, 12)]), (3328, [(0, 9), (1, 8), (2, 10), (3, 11), (4, 10), (6, 10), (7, 12), (8, 9), (10, 11)]), (3360, [(0, 9), (1, 5), (2, 8), (3, 10), (4, 8), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 21352430329225741387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21352430329225741387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21352430329225741387 keys moves eq walked)
end EmberLeaf2x39
