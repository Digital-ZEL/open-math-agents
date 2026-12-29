import Batch009
import Batch010
import Batch013
import Batch017
import Batch024
import Batch028
import Batch034
import Batch035
import Batch039
import Batch043
import Batch044
import Batch046
import Batch052
import Batch053
import Batch054
import Batch056
import Batch060
import Batch061
import Batch062
import Batch066
import Batch076
import Batch077
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch098
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch117
import Batch119
import Batch124
import Batch130
import Batch131
import Batch134
import Batch140
import Batch144
import Batch169
import Batch170
import Batch171
import Batch173
import Batch174
import Batch182
import Batch184
import Batch189
import Batch190
import Batch191
import Batch198
import Batch199
import Batch200
import Batch204
import Batch205
import Batch207
import Batch208
import Batch215
import Batch216
import Batch220
import Batch222
import Batch237
import Batch238
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch260
import Batch268
import Batch269
import Batch270
import Batch271
import Batch273
import Batch274
import Batch275
import Batch277
import Batch279
import Batch286
import Batch289
import Batch291
import Batch292
import Batch295
import Batch296
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x50
def keys : List Nat := [39200616763300971595, 4761567099632946185291, 9483933582502591398987, 18928666548241881826379, 28373399513981172253771, 37818132479720462681163, 47262865445459753108555, 75597064342677624390731, 85041797308416914818123, 94486530274156205245515, 103931263239895495672907, 113375996205634786100299, 122820729171374076527691, 151154928068591947809867, 160599661034331238237259, 170044394000070528664651, 179489126965809819092043, 188933859931549109519435, 198378592897288399946827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 101 (v := 39200616763300971595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 186 (v := 4761567099632946185291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 139 (v := 9483933582502591398987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 169 (v := 18928666548241881826379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 141 (v := 28373399513981172253771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 40 (v := 37818132479720462681163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 24 (v := 47262865445459753108555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 135 (v := 75597064342677624390731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 131 (v := 85041797308416914818123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 156 (v := 94486530274156205245515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 138 (v := 103931263239895495672907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 48 (v := 113375996205634786100299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 118 (v := 122820729171374076527691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 144 (v := 151154928068591947809867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 115 (v := 160599661034331238237259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 143 (v := 170044394000070528664651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 134 (v := 179489126965809819092043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 45 (v := 188933859931549109519435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 67 (v := 198378592897288399946827) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 39200616763300971595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39200616763300971595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39200616763300971595 keys moves eq walked)
end FjordLeaf4x50
namespace FjordLeaf4x51
def keys : List Nat := [39777077515604395083, 1220368698233015698507, 2400960318950427001931, 4762143560385249608779, 5942735181102660912203, 7123326801820072215627, 9484510043254894822475, 10665101663972306125899, 11845693284689717429323, 18929243008994185249867, 20109834629711596553291, 21290426250429007856715, 28373975974733475677259, 29554567595450886980683, 30735159216168298284107, 37818708940472766104651, 40179892181907588711499, 42541075423342411318347, 44902258664777233925195, 47263441906212056532043, 49624625147646879138891, 75597640803429927814219, 76778232424147339117643, 85042373769169218241611, 86222965389886629545035, 94487106734908508669003, 95667698355625919972427, 103931839700647799096395, 105112431321365210399819, 113376572666387089523787, 122821305632126379951179, 151155504529344251233355, 153516687770779073840203, 160600237495083541660747, 162961420736518364267595, 170044970460822832088139, 172406153702257654694987, 179489703426562122515531, 181850886667996945122379, 188934436392301412942923, 191295619633736235549771, 198379169358040703370315, 200740352599475525977163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 138 (v := 39777077515604395083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 79 (v := 1220368698233015698507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 75 (v := 2400960318950427001931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 28 (v := 4762143560385249608779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 59 (v := 5942735181102660912203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 165 (v := 7123326801820072215627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 172 (v := 9484510043254894822475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 104 (v := 10665101663972306125899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 171 (v := 11845693284689717429323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 6 (v := 18929243008994185249867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 152 (v := 20109834629711596553291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 136 (v := 21290426250429007856715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 167 (v := 28373975974733475677259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 40 (v := 29554567595450886980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 4 (v := 30735159216168298284107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 72 (v := 37818708940472766104651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 152 (v := 40179892181907588711499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 157 (v := 42541075423342411318347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 158 (v := 44902258664777233925195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 45 (v := 47263441906212056532043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 19 (v := 49624625147646879138891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 158 (v := 75597640803429927814219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 177 (v := 76778232424147339117643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 147 (v := 85042373769169218241611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 69 (v := 86222965389886629545035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 168 (v := 94487106734908508669003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 121 (v := 95667698355625919972427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 149 (v := 103931839700647799096395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 123 (v := 105112431321365210399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 64 (v := 113376572666387089523787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 126 (v := 122821305632126379951179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 180 (v := 151155504529344251233355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 38 (v := 153516687770779073840203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 147 (v := 160600237495083541660747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 123 (v := 162961420736518364267595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 171 (v := 170044970460822832088139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 92 (v := 172406153702257654694987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 158 (v := 179489703426562122515531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 46 (v := 181850886667996945122379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 76 (v := 188934436392301412942923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 4 (v := 191295619633736235549771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 86 (v := 198379169358040703370315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 95 (v := 200740352599475525977163) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 39777077515604395083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39777077515604395083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39777077515604395083 keys moves eq walked)
end FjordLeaf4x51
namespace FjordLeaf4x52
def keys : List Nat := [41506459772514665547, 9486239425511805092939, 18930972391251095520331, 37820438322729676375115, 75599370185686838084683, 85044103151426128512075, 94488836117165418939467, 113378302048643999794251, 151157233911601161503819, 170046699843079742358603, 188936165774558323213387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 5 (v := 41506459772514665547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 28 (v := 9486239425511805092939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 51 (v := 18930972391251095520331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 115 (v := 37820438322729676375115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 8 (v := 75599370185686838084683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 172 (v := 85044103151426128512075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 1 (v := 94488836117165418939467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 93 (v := 113378302048643999794251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 46 (v := 151157233911601161503819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 23 (v := 170046699843079742358603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 117 (v := 188936165774558323213387) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 41506459772514665547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41506459772514665547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41506459772514665547 keys moves eq walked)
end FjordLeaf4x52
namespace FjordLeaf4x53
def keys : List Nat := [41794690148666377291, 632090500507372029003, 1222386310866077680715, 2402977931583488984139, 3583569552300900287563, 4764161173018311590987, 5944752793735722894411, 7125344414453134197835, 8305936035170545501259, 9486527655887956804683, 10076823466246662456395, 10667119276605368108107, 11847710897322779411531, 13028302518040190714955, 14208894138757602018379, 18931260621627247232075, 20111852242344658535499, 21292443863062069838923, 22473035483779481142347, 23653627104496892445771, 24834218725214303749195, 26014810345931715052619, 27195401966649126356043, 28375993587366537659467, 29556585208083948962891, 30737176828801360266315, 31917768449518771569739, 33098360070236182873163, 37820726553105828086859, 38411022363464533738571, 40181909794540650693707, 42543093035975473300555, 44904276277410295907403, 47265459518845118514251, 49626642760279941121099, 75599658416062989796427, 76189954226421695448139, 76780250036780401099851, 80322024898932635010123, 81502616519650046313547, 85044391381802280223819, 85634687192160985875531, 86224983002519691527243, 94489124347541570651211, 95669715968258981954635, 99211490830411215864907, 100392082451128627168331, 103933857313280861078603, 105114448933998272382027, 113378590279020151505995, 113968886089378857157707, 118100956761889796719691, 122823323244759441933387, 151157522141977313215563, 152338113762694724518987, 153518705383412135822411, 154699297004129547125835, 155879888624846958429259, 157060480245564369732683, 158241071866281781036107, 159421663486999192339531, 170046988073455894070347, 171227579694173305373771, 172408171314890716677195, 173588762935608127980619, 174769354556325539284043, 175949946177042950587467, 177130537797760361890891, 178311129418477773194315, 188936454004934474925131, 191297637246369297531979, 193658820487804120138827, 196020003729238942745675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 17 (v := 41794690148666377291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 4 (v := 632090500507372029003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 115 (v := 1222386310866077680715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 123 (v := 2402977931583488984139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 94 (v := 3583569552300900287563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 78 (v := 4764161173018311590987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 95 (v := 5944752793735722894411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 19 (v := 7125344414453134197835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 63 (v := 8305936035170545501259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 37 (v := 9486527655887956804683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 86 (v := 10076823466246662456395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 122 (v := 10667119276605368108107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 19 (v := 11847710897322779411531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 158 (v := 13028302518040190714955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 27 (v := 14208894138757602018379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 63 (v := 18931260621627247232075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 174 (v := 20111852242344658535499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 163 (v := 21292443863062069838923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 39 (v := 22473035483779481142347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 172 (v := 23653627104496892445771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 102 (v := 24834218725214303749195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 69 (v := 26014810345931715052619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 156 (v := 27195401966649126356043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 9 (v := 28375993587366537659467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 49 (v := 29556585208083948962891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 23 (v := 30737176828801360266315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 36 (v := 31917768449518771569739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 53 (v := 33098360070236182873163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 127 (v := 37820726553105828086859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 130 (v := 38411022363464533738571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 175 (v := 40181909794540650693707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 1 (v := 42543093035975473300555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 175 (v := 44904276277410295907403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 70 (v := 47265459518845118514251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 34 (v := 49626642760279941121099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 20 (v := 75599658416062989796427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 101 (v := 76189954226421695448139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 7 (v := 76780250036780401099851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 115 (v := 80322024898932635010123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 132 (v := 81502616519650046313547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 180 (v := 85044391381802280223819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 113 (v := 85634687192160985875531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 79 (v := 86224983002519691527243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 11 (v := 94489124347541570651211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 132 (v := 95669715968258981954635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 51 (v := 99211490830411215864907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 4 (v := 100392082451128627168331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 161 (v := 103933857313280861078603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 127 (v := 105114448933998272382027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 101 (v := 113378590279020151505995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 103 (v := 113968886089378857157707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 0 (v := 118100956761889796719691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 139 (v := 122823323244759441933387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 57 (v := 151157522141977313215563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 79 (v := 152338113762694724518987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 65 (v := 153518705383412135822411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 104 (v := 154699297004129547125835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 85 (v := 155879888624846958429259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 162 (v := 157060480245564369732683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 87 (v := 158241071866281781036107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 41 (v := 159421663486999192339531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 34 (v := 170046988073455894070347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 53 (v := 171227579694173305373771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 106 (v := 172408171314890716677195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 168 (v := 173588762935608127980619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 152 (v := 174769354556325539284043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 52 (v := 175949946177042950587467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 168 (v := 177130537797760361890891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 3 (v := 178311129418477773194315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 128 (v := 188936454004934474925131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 20 (v := 191297637246369297531979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 154 (v := 193658820487804120138827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 170 (v := 196020003729238942745675) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 41794690148666377291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41794690148666377291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41794690148666377291 keys moves eq walked)
end FjordLeaf4x53
