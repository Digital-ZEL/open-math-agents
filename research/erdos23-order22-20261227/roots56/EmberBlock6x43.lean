import Batch008
import Batch012
import Batch016
import Batch017
import Batch023
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch060
import Batch065
import Batch069
import Batch076
import Batch078
import Batch080
import Batch089
import Batch091
import Batch098
import Batch116
import Batch119
import Batch120
import Batch121
import Batch124
import Batch126
import Batch130
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch150
import Batch151
import Batch154
import Batch157
import Batch168
import Batch169
import Batch173
import Batch181
import Batch184
import Batch198
import Batch200
import Batch203
import Batch204
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch260
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x39
def keys : List Nat := [28270502382500512843, 1208862123099911816267, 2389453743817323119691, 4750636985252145726539, 7111820226686968333387, 9473003468121790940235, 11834186709556613547083, 14195369950991436153931, 16556553192426258760779, 18917736433861081367627, 20098328054578492671051, 23640102916730726581323, 28362469399600371795019, 37807202365339662222411, 38987793986057073525835, 40168385606774484829259, 42529568848209307436107, 44890752089644130042955, 47251935331078952649803, 49613118572513775256651, 56696668296818243077195, 57877259917535654380619, 61419034779687888290891, 66141401262557533504587, 75586134228296823931979, 76766725849014235235403, 80308500711166469145675, 94475600159775404786763, 95656191780492816090187, 99197966642645050000459, 151143997954211147351115, 153505181195645969957963, 155866364437080792564811, 158227547678515615171659, 160588730919950437778507, 162949914161385260385355, 226701861680125470770251, 231424228162995115983947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 84 (v := 28270502382500512843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 190 (v := 1208862123099911816267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 145 (v := 2389453743817323119691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 58 (v := 4750636985252145726539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 93 (v := 7111820226686968333387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 16 (v := 9473003468121790940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 101 (v := 11834186709556613547083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 128 (v := 14195369950991436153931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 87 (v := 16556553192426258760779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 59 (v := 18917736433861081367627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 123 (v := 20098328054578492671051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 69 (v := 23640102916730726581323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 33 (v := 28362469399600371795019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 104 (v := 37807202365339662222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 183 (v := 38987793986057073525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 83 (v := 40168385606774484829259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 64 (v := 42529568848209307436107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 118 (v := 44890752089644130042955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 134 (v := 47251935331078952649803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 166 (v := 49613118572513775256651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 8 (v := 56696668296818243077195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 100 (v := 57877259917535654380619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 40 (v := 61419034779687888290891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 122 (v := 66141401262557533504587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 168 (v := 75586134228296823931979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 128 (v := 76766725849014235235403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 156 (v := 80308500711166469145675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 95 (v := 94475600159775404786763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 102 (v := 95656191780492816090187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 188 (v := 99197966642645050000459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 134 (v := 151143997954211147351115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 169 (v := 153505181195645969957963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 186 (v := 155866364437080792564811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 49 (v := 158227547678515615171659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 28 (v := 160588730919950437778507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 85 (v := 162949914161385260385355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 29 (v := 226701861680125470770251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 113 (v := 231424228162995115983947) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)])]
theorem walked : RowMask.check 28270502382500512843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28270502382500512843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28270502382500512843 keys moves eq walked)
end EmberLeaf6x39
namespace EmberLeaf6x40
def keys : List Nat := [29999884639410783307, 4752366367509055997003, 9474732850378701210699, 18919465816117991638091, 23641832298987636851787, 28364198781857282065483, 37808931747596572492875, 42531298230466217706571, 47253664713335862920267, 56698397679075153347659, 75587863610553734202443, 80310230093423379416139, 94477329542032315057227, 99199696024901960270923, 151145727336468057621579, 160590460302207348048971, 226703591062382381040715]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 107 (v := 29999884639410783307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 75 (v := 4752366367509055997003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 35 (v := 9474732850378701210699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 82 (v := 18919465816117991638091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 80 (v := 23641832298987636851787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 50 (v := 28364198781857282065483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 122 (v := 37808931747596572492875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 74 (v := 42531298230466217706571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 147 (v := 47253664713335862920267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 27 (v := 56698397679075153347659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 186 (v := 75587863610553734202443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 173 (v := 80310230093423379416139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 104 (v := 94477329542032315057227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 3 (v := 99199696024901960270923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 156 (v := 151145727336468057621579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 47 (v := 160590460302207348048971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 45 (v := 226703591062382381040715) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(0, 1), (1, 6), (2, 8), (3, 9), (4, 6), (5, 7), (6, 11), (7, 12), (10, 11), (11, 12)]), (896, [(0, 1), (1, 9), (2, 8), (3, 6), (4, 7), (5, 9), (6, 11), (7, 12), (8, 10), (9, 10), (10, 11), (11, 12)]), (960, [(11, 12)])]
theorem walked : RowMask.check 29999884639410783307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29999884639410783307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29999884639410783307 keys moves eq walked)
end EmberLeaf6x40
namespace EmberLeaf6x41
def keys : List Nat := [30576345391714206795, 1211167966109125510219, 2391759586826536813643, 4752942828261359420491, 5933534448978770723915, 7114126069696182027339, 9475309311131004634187, 11836492552565827241035, 18920042276870295061579, 20100633897587706365003, 23642408759739940275275, 24823000380457351578699, 28364775242609585488971, 37809508208348875916363, 38990099829066287219787, 40170691449783698523211, 42531874691218521130059, 43712466311935932433483, 44893057932653343736907, 47254241174088166343755, 49615424415522988950603, 56698974139827456771147, 57879565760544868074571, 75588440071306037625931, 76769031692023448929355, 80310806554175682839627, 81491398174893094143051, 94477906002784618480715, 95658497623502029784139, 99200272485654263694411, 100380864106371674997835, 151146303797220361045067, 153507487038655183651915, 160591036762959651472459, 162952220004394474079307, 226704167523134684464203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 111 (v := 30576345391714206795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 9 (v := 1211167966109125510219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 163 (v := 2391759586826536813643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 79 (v := 4752942828261359420491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 25 (v := 5933534448978770723915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 100 (v := 7114126069696182027339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 39 (v := 9475309311131004634187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 111 (v := 11836492552565827241035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 86 (v := 18920042276870295061579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 132 (v := 20100633897587706365003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 84 (v := 23642408759739940275275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 82 (v := 24823000380457351578699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 54 (v := 28364775242609585488971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 124 (v := 37809508208348875916363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 191 (v := 38990099829066287219787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 97 (v := 40170691449783698523211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 76 (v := 42531874691218521130059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 101 (v := 43712466311935932433483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 122 (v := 44893057932653343736907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 149 (v := 47254241174088166343755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 173 (v := 49615424415522988950603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 31 (v := 56698974139827456771147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 108 (v := 57879565760544868074571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 190 (v := 75588440071306037625931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 133 (v := 76769031692023448929355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 177 (v := 80310806554175682839627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 94 (v := 81491398174893094143051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 108 (v := 94477906002784618480715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 106 (v := 95658497623502029784139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 7 (v := 99200272485654263694411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 183 (v := 100380864106371674997835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 160 (v := 151146303797220361045067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 176 (v := 153507487038655183651915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 51 (v := 160591036762959651472459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 92 (v := 162952220004394474079307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 49 (v := 226704167523134684464203) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 12), (5, 11), (10, 12)]), (224, [(0, 6), (4, 12), (5, 11), (10, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (832, [(0, 1), (1, 6), (2, 8), (3, 9), (4, 6), (5, 7), (6, 11), (7, 12), (10, 11), (11, 12)]), (848, [(0, 1), (1, 6), (2, 8), (3, 9), (4, 6), (5, 7), (6, 11), (7, 12), (10, 11), (11, 12)]), (896, [(0, 1), (1, 9), (2, 8), (3, 6), (4, 7), (5, 9), (6, 11), (7, 12), (8, 10), (9, 10), (10, 11), (11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 30576345391714206795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 30576345391714206795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 30576345391714206795 keys moves eq walked)
end EmberLeaf6x41
namespace EmberLeaf6x42
def keys : List Nat := [32305727648624477259, 18921771659127205332043, 37811237590605786186827, 56700703522084367041611, 75590169453562947896395, 94479635385041528751179, 151148033179477271315531, 226705896905391594734667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 129 (v := 32305727648624477259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 95 (v := 18921771659127205332043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 140 (v := 37811237590605786186827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 40 (v := 56700703522084367041611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 16 (v := 75590169453562947896395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 114 (v := 94479635385041528751179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 178 (v := 151148033179477271315531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 67 (v := 226705896905391594734667) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 32305727648624477259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32305727648624477259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32305727648624477259 keys moves eq walked)
end EmberLeaf6x42
namespace EmberLeaf6x43
def keys : List Nat := [32593958024776189003, 622889768383481840715, 1213185578742187492427, 2393777199459598795851, 3574368820177010099275, 4754960440894421402699, 5935552061611832706123, 7116143682329244009547, 8296735303046655312971, 18922059889503357043787, 19512355699862062695499, 20102651510220768347211, 23644426372373002257483, 24825017993090413560907, 37811525820981937898571, 38401821631340643550283, 38992117441699349201995, 40172709062416760505419, 41353300683134171808843, 42533892303851583112267, 43714483924568994415691, 44895075545286405719115, 46075667166003817022539, 56700991752460518753355, 57291287562819224405067, 57881583373177930056779, 75590457683939099608139, 76771049304656510911563, 80312824166808744821835, 81493415787526156125259, 94479923615417680462923, 95660515236135091766347, 99202290098287325676619, 100382881719004736980043, 151148321409853423027275, 152328913030570834330699, 153509504651288245634123, 154690096272005656937547, 155870687892723068240971, 157051279513440479544395, 158231871134157890847819, 159412462754875302151243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 131 (v := 32593958024776189003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 173 (v := 622889768383481840715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 11 (v := 1213185578742187492427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 170 (v := 2393777199459598795851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 57 (v := 3574368820177010099275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 85 (v := 4754960440894421402699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 27 (v := 5935552061611832706123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 107 (v := 7116143682329244009547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 38 (v := 8296735303046655312971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 97 (v := 18922059889503357043787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 148 (v := 19512355699862062695499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 134 (v := 20102651510220768347211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 87 (v := 23644426372373002257483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 84 (v := 24825017993090413560907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 142 (v := 37811525820981937898571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 117 (v := 38401821631340643550283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 1 (v := 38992117441699349201995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 103 (v := 40172709062416760505419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 8 (v := 41353300683134171808843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 79 (v := 42533892303851583112267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 103 (v := 43714483924568994415691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 125 (v := 44895075545286405719115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 99 (v := 46075667166003817022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 42 (v := 56700991752460518753355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 2 (v := 57291287562819224405067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 110 (v := 57881583373177930056779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 17 (v := 75590457683939099608139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 134 (v := 76771049304656510911563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 180 (v := 80312824166808744821835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 95 (v := 81493415787526156125259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 115 (v := 94479923615417680462923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 107 (v := 95660515236135091766347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 10 (v := 99202290098287325676619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 184 (v := 100382881719004736980043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 180 (v := 151148321409853423027275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 63 (v := 152328913030570834330699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 177 (v := 153509504651288245634123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 91 (v := 154690096272005656937547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 3 (v := 155870687892723068240971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 153 (v := 157051279513440479544395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 51 (v := 158231871134157890847819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 33 (v := 159412462754875302151243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (792, [(11, 12)]), (832, [(0, 1), (1, 9), (2, 8), (3, 6), (4, 7), (5, 9), (6, 12), (7, 11), (8, 10), (9, 10), (10, 12)]), (848, [(0, 1), (1, 9), (2, 8), (3, 6), (4, 7), (5, 9), (6, 12), (7, 11), (8, 10), (9, 10), (10, 12)]), (3072, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3088, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)]), (3136, [(0, 10), (1, 3), (2, 7), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (8, 9), (9, 10), (10, 12)]), (3152, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 9), (7, 12), (8, 10), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 32593958024776189003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32593958024776189003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32593958024776189003 keys moves eq walked)
end EmberLeaf6x43
