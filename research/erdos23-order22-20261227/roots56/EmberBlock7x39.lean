import Batch008
import Batch016
import Batch023
import Batch028
import Batch034
import Batch039
import Batch043
import Batch052
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch076
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch098
import Batch101
import Batch103
import Batch105
import Batch106
import Batch108
import Batch116
import Batch120
import Batch124
import Batch125
import Batch130
import Batch132
import Batch134
import Batch139
import Batch141
import Batch143
import Batch144
import Batch146
import Batch147
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch157
import Batch158
import Batch159
import Batch160
import Batch168
import Batch181
import Batch189
import Batch193
import Batch198
import Batch203
import Batch207
import Batch210
import Batch236
import Batch243
import Batch268
import Batch271
import Batch307
import Batch308
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x37
def keys : List Nat := [25384258240801440843, 4747750741110446654539, 9470117223980091868235, 14192483706849737081931, 18914850189719382295627, 23637216672589027509323, 28359583155458672723019, 37804316121197963150411, 42526682604067608364107, 47249049086937253577803, 51971415569806898791499, 56693782052676544005195, 61416148535546189218891, 66138515018415834432587, 75583247984155124859979, 80305614467024770073675, 85027980949894415287371, 89750347432764060501067, 94472713915633705714763, 99195080398503350928459, 103917446881372996142155, 151141111710069448279115, 170030577641548029133899, 226698975435983771698251, 245588441367462352553035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 43 (v := 25384258240801440843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 42 (v := 4747750741110446654539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 1 (v := 9470117223980091868235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 119 (v := 14192483706849737081931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 21 (v := 18914850189719382295627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 57 (v := 23637216672589027509323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 18 (v := 28359583155458672723019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 75 (v := 37804316121197963150411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 53 (v := 42526682604067608364107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 123 (v := 47249049086937253577803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 29 (v := 51971415569806898791499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 175 (v := 56693782052676544005195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 29 (v := 61416148535546189218891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 109 (v := 66138515018415834432587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 134 (v := 75583247984155124859979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 142 (v := 80305614467024770073675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 43 (v := 85027980949894415287371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 176 (v := 89750347432764060501067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 70 (v := 94472713915633705714763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 176 (v := 99195080398503350928459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 59 (v := 103917446881372996142155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 97 (v := 151141111710069448279115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 64 (v := 170030577641548029133899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 190 (v := 226698975435983771698251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 162 (v := 245588441367462352553035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 25384258240801440843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25384258240801440843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25384258240801440843 keys moves eq walked)
end EmberLeaf7x37
namespace EmberLeaf7x38
def keys : List Nat := [25960718993104864331, 1206552339710516167755, 2387143960427927471179, 4748327201862750078027, 5928918822580161381451, 7109510443297572684875, 9470693684732395291723, 10651285305449806595147, 11831876926167217898571, 14193060167602040505419, 15373651788319451808843, 16554243409036863112267, 18915426650471685719115, 20096018271189097022539, 21276609891906508325963, 23637793133341330932811, 24818384754058742236235, 25998976374776153539659, 28360159616210976146507, 29540751236928387449931, 30721342857645798753355, 33082526099080621360203, 37804892581950266573899, 38985484202667677877323, 40166075823385089180747, 42527259064819911787595, 43707850685537323091019, 44888442306254734394443, 47249625547689557001291, 48430217168406968304715, 49610808789124379608139, 51971992030559202214987, 53152583651276613518411, 54333175271994024821835, 56694358513428847428683, 57874950134146258732107, 59055541754863670035531, 61416724996298492642379, 62597316617015903945803, 63777908237733315249227, 66139091479168137856075, 67319683099885549159499, 68500274720602960462923, 70861457962037783069771, 75583824444907428283467, 80306190927777073497163, 85028557410646718710859, 89750923893516363924555, 94473290376386009138251, 99195656859255654351947, 103918023342125299565643, 108640389824994944779339, 151141688170821751702603, 153502871412256574309451, 170031154102300332557387, 172392337343735155164235, 226699551896736075121739, 245589017828214655976523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 48 (v := 25960718993104864331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 178 (v := 1206552339710516167755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 125 (v := 2387143960427927471179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 44 (v := 4748327201862750078027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 13 (v := 5928918822580161381451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 77 (v := 7109510443297572684875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 2 (v := 9470693684732395291723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 75 (v := 10651285305449806595147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 88 (v := 11831876926167217898571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 120 (v := 14193060167602040505419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 94 (v := 15373651788319451808843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 76 (v := 16554243409036863112267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 26 (v := 18915426650471685719115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 116 (v := 20096018271189097022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 70 (v := 21276609891906508325963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 59 (v := 23637793133341330932811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 74 (v := 24818384754058742236235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 26 (v := 25998976374776153539659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 19 (v := 28360159616210976146507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 14 (v := 29540751236928387449931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 141 (v := 30721342857645798753355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 174 (v := 33082526099080621360203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 79 (v := 37804892581950266573899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 175 (v := 38985484202667677877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 69 (v := 40166075823385089180747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 55 (v := 42527259064819911787595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 93 (v := 43707850685537323091019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 108 (v := 44888442306254734394443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 124 (v := 47249625547689557001291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 123 (v := 48430217168406968304715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 157 (v := 49610808789124379608139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 30 (v := 51971992030559202214987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 140 (v := 53152583651276613518411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 123 (v := 54333175271994024821835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 177 (v := 56694358513428847428683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 93 (v := 57874950134146258732107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 121 (v := 59055541754863670035531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 31 (v := 61416724996298492642379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 184 (v := 62597316617015903945803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 102 (v := 63777908237733315249227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 110 (v := 66139091479168137856075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 101 (v := 67319683099885549159499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 102 (v := 68500274720602960462923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 184 (v := 70861457962037783069771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 138 (v := 75583824444907428283467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 144 (v := 80306190927777073497163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 44 (v := 85028557410646718710859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 177 (v := 89750923893516363924555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 74 (v := 94473290376386009138251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 178 (v := 99195656859255654351947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 60 (v := 103918023342125299565643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 40 (v := 108640389824994944779339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 101 (v := 151141688170821751702603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 160 (v := 153502871412256574309451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 68 (v := 170031154102300332557387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 68 (v := 172392337343735155164235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 1 (v := 226699551896736075121739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 164 (v := 245589017828214655976523) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (752, [(11, 12)]), (816, [(11, 12)]), (880, [(11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 25960718993104864331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25960718993104864331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25960718993104864331 keys moves eq walked)
end EmberLeaf7x38
namespace EmberLeaf7x39
def keys : List Nat := [27113640497711711307, 1207705261215123014731, 3568888502649945621579, 4749480123367356925003, 5930071744084768228427, 9471846606237002138699, 10652438226954413442123, 13013621468389236048971, 14194213089106647352395, 15374804709824058655819, 18916579571976292566091, 20097171192693703869515, 22458354434128526476363, 23638946054845937779787, 24819537675563349083211, 28361312537715582993483, 29541904158432994296907, 31903087399867816903755, 33083679020585228207179, 34264270641302639510603, 37806045503454873420875, 38986637124172284724299, 41347820365607107331147, 42528411986324518634571, 43709003607041929937995, 47250778469194163848267, 48431370089911575151691, 50792553331346397758539, 51973144952063809061963, 53153736572781220365387, 56695511434933454275659, 57876103055650865579083, 60237286297085688185931, 61417877917803099489355, 62598469538520510792779, 66140244400672744703051, 67320836021390156006475, 70862610883542389916747, 75584977366412035130443, 80307343849281680344139, 85029710332151325557835, 89752076815020970771531, 94474443297890615985227, 99196809780760261198923, 103919176263629906412619, 108641542746499551626315, 151142841092326358549579, 170032307023804939404363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 60 (v := 27113640497711711307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 180 (v := 1207705261215123014731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 43 (v := 3568888502649945621579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 50 (v := 4749480123367356925003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 14 (v := 5930071744084768228427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 9 (v := 9471846606237002138699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 76 (v := 10652438226954413442123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 137 (v := 13013621468389236048971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 123 (v := 14194213089106647352395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 95 (v := 15374804709824058655819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 38 (v := 18916579571976292566091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 117 (v := 20097171192693703869515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 26 (v := 22458354434128526476363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 64 (v := 23638946054845937779787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 75 (v := 24819537675563349083211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 26 (v := 28361312537715582993483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 15 (v := 29541904158432994296907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 19 (v := 31903087399867816903755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 177 (v := 33083679020585228207179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 18 (v := 34264270641302639510603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 88 (v := 37806045503454873420875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 176 (v := 38986637124172284724299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 190 (v := 41347820365607107331147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 59 (v := 42528411986324518634571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 94 (v := 43709003607041929937995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 129 (v := 47250778469194163848267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 124 (v := 48431370089911575151691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 113 (v := 50792553331346397758539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 33 (v := 51973144952063809061963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 141 (v := 53153736572781220365387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 184 (v := 56695511434933454275659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 94 (v := 57876103055650865579083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 8 (v := 60237286297085688185931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 35 (v := 61417877917803099489355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 185 (v := 62598469538520510792779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 115 (v := 66140244400672744703051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 102 (v := 67320836021390156006475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 187 (v := 70862610883542389916747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 147 (v := 75584977366412035130443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 149 (v := 80307343849281680344139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 50 (v := 85029710332151325557835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 180 (v := 89752076815020970771531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 83 (v := 94474443297890615985227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 183 (v := 99196809780760261198923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 66 (v := 103919176263629906412619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 43 (v := 108641542746499551626315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 111 (v := 151142841092326358549579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 78 (v := 170032307023804939404363) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (416, [(4, 5)]), (480, [(4, 5)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (800, [(4, 5)]), (864, [(4, 5)]), (928, [(4, 5)]), (3072, [(0, 11), (1, 4), (2, 5), (3, 9), (4, 6), (5, 7), (6, 12), (7, 10), (8, 11), (9, 12), (11, 12)]), (3328, [(0, 11), (1, 4), (2, 5), (3, 9), (4, 6), (5, 7), (6, 12), (7, 10), (8, 11), (9, 12), (11, 12)])]
theorem walked : RowMask.check 27113640497711711307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27113640497711711307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27113640497711711307 keys moves eq walked)
end EmberLeaf7x39
