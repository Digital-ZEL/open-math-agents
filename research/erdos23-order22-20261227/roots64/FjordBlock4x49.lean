import Batch009
import Batch012
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch054
import Batch056
import Batch060
import Batch061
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
import Batch107
import Batch108
import Batch109
import Batch116
import Batch117
import Batch119
import Batch124
import Batch125
import Batch130
import Batch134
import Batch139
import Batch140
import Batch141
import Batch144
import Batch169
import Batch171
import Batch173
import Batch174
import Batch182
import Batch184
import Batch189
import Batch190
import Batch191
import Batch198
import Batch200
import Batch204
import Batch207
import Batch208
import Batch215
import Batch216
import Batch219
import Batch222
import Batch223
import Batch237
import Batch243
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch271
import Batch273
import Batch274
import Batch277
import Batch279
import Batch280
import Batch285
import Batch286
import Batch288
import Batch291
import Batch292
import Batch295
import Batch296
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x48
def keys : List Nat := [37471234506390701131, 1218062855223802004555, 2398654475941213307979, 4759837717376035914827, 7121020958810858521675, 9482204200245681128523, 11843387441680503735371, 14204570683115326342219, 16565753924550148949067, 18926937165984971555915, 21288120407419794162763, 23649303648854616769611, 26010486890289439376459, 28371670131724261983307, 30732853373159084590155, 33094036614593907197003, 35455219856028729803851, 37816403097463552410699, 40177586338898375017547, 42538769580333197624395, 44899952821768020231243, 47261136063202842838091, 49622319304637665444939, 75595334960420714120267, 76775926581138125423691, 80317701443290359333963, 85040067926160004547659, 94484800891899294975051, 99207167374768940188747, 103929533857638585402443, 113374266823377875829835, 118096633306247521043531, 122818999789117166257227, 151153198686335037539403, 153514381927769860146251, 155875565169204682753099, 158236748410639505359947, 160597931652074327966795, 162959114893509150573643, 165320298134943973180491, 170042664617813618394187, 172403847859248441001035, 174765031100683263607883, 177126214342118086214731, 179487397583552908821579, 181848580824987731428427, 184209764066422554035275, 188932130549292199248971, 191293313790727021855819, 193654497032161844462667, 196015680273596667069515, 198376863515031489676363, 200738046756466312283211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 24 (v := 37471234506390701131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 28 (v := 1218062855223802004555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 7 (v := 2398654475941213307979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 118 (v := 4759837717376035914827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 126 (v := 7121020958810858521675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 87 (v := 9482204200245681128523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 139 (v := 11843387441680503735371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 161 (v := 14204570683115326342219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 107 (v := 16565753924550148949067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 112 (v := 18926937165984971555915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 113 (v := 21288120407419794162763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 97 (v := 23649303648854616769611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 44 (v := 26010486890289439376459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 97 (v := 28371670131724261983307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 179 (v := 30732853373159084590155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 20 (v := 33094036614593907197003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 70 (v := 35455219856028729803851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 176 (v := 37816403097463552410699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 125 (v := 40177586338898375017547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 107 (v := 42538769580333197624395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 137 (v := 44899952821768020231243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 187 (v := 47261136063202842838091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 2 (v := 49622319304637665444939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 82 (v := 75595334960420714120267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 143 (v := 76775926581138125423691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 18 (v := 80317701443290359333963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 101 (v := 85040067926160004547659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 127 (v := 94484800891899294975051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 19 (v := 99207167374768940188747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 116 (v := 103929533857638585402443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 9 (v := 113374266823377875829835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 149 (v := 118096633306247521043531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 102 (v := 122818999789117166257227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 69 (v := 151153198686335037539403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 191 (v := 153514381927769860146251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 23 (v := 155875565169204682753099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 62 (v := 158236748410639505359947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 68 (v := 160597931652074327966795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 101 (v := 162959114893509150573643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 127 (v := 165320298134943973180491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 87 (v := 170042664617813618394187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 73 (v := 172403847859248441001035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 110 (v := 174765031100683263607883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 156 (v := 177126214342118086214731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 95 (v := 179487397583552908821579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 34 (v := 181848580824987731428427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 58 (v := 184209764066422554035275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 184 (v := 188932130549292199248971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 172 (v := 191293313790727021855819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 110 (v := 193654497032161844462667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 154 (v := 196015680273596667069515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 42 (v := 198376863515031489676363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 84 (v := 200738046756466312283211) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2272, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (2528, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 37471234506390701131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37471234506390701131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37471234506390701131 keys moves eq walked)
end FjordLeaf4x48
namespace FjordLeaf4x49
def keys : List Nat := [37759464882542412875, 628055275241248064587, 1218351085599953716299, 1808646895958659368011, 2398942706317365019723, 2989238516676070671435, 3579534327034776323147, 4760125947752187626571, 5940717568469598929995, 7121309189187010233419, 8301900809904421536843, 9482492430621832840267, 10072788240980538491979, 10663084051339244143691, 11843675672056655447115, 12433971482415361098827, 13024267292774066750539, 14204858913491478053963, 15385450534208889357387, 16566042154926300660811, 18927225396361123267659, 20107817017078534571083, 21288408637795945874507, 22469000258513357177931, 23649591879230768481355, 24830183499948179784779, 26010775120665591088203, 27191366741383002391627, 28371958362100413695051, 29552549982817824998475, 30733141603535236301899, 31913733224252647605323, 33094324844970058908747, 34274916465687470212171, 35455508086404881515595, 37816691327839704122443, 38406987138198409774155, 40177874569274526729291, 40768170379633232381003, 42539057810709349336139, 44900241052144171942987, 47261424293578994549835, 47851720103937700201547, 49622607535013817156683, 50212903345372522808395, 75595623190796865832011, 76185919001155571483723, 76776214811514277135435, 77366510621872982787147, 80317989673666511045707, 81498581294383922349131, 85040356156536156259403, 85630651966894861911115, 86220947777253567562827, 94485089122275446686795, 95665680742992857990219, 99207455605145091900491, 100388047225862503203915, 103929822088014737114187, 105110413708732148417611, 113374555053754027541579, 113964850864112733193291, 118096921536623672755275, 122819288019493317968971, 123409583829852023620683, 151153486916711189251147, 153514670158146011857995, 155875853399580834464843, 158237036641015657071691, 160598219882450479678539, 162959403123885302285387, 165320586365320124892235, 167681769606754947499083, 170042952848189770105931, 172404136089624592712779, 174765319331059415319627, 177126502572494237926475, 179487685813929060533323, 181848869055363883140171, 184210052296798705747019, 188932418779668350960715, 191293602021103173567563, 193654785262537996174411, 196015968503972818781259, 198377151745407641388107, 200738334986842463994955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 54 (v := 37759464882542412875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 184 (v := 628055275241248064587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 56 (v := 1218351085599953716299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 56 (v := 1808646895958659368011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 37 (v := 2398942706317365019723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 165 (v := 2989238516676070671435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 69 (v := 3579534327034776323147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 146 (v := 4760125947752187626571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 39 (v := 5940717568469598929995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 148 (v := 7121309189187010233419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 47 (v := 8301900809904421536843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 111 (v := 9482492430621832840267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 82 (v := 10072788240980538491979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 92 (v := 10663084051339244143691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 157 (v := 11843675672056655447115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 111 (v := 12433971482415361098827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 149 (v := 13024267292774066750539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 178 (v := 14204858913491478053963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 105 (v := 15385450534208889357387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 116 (v := 16566042154926300660811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 136 (v := 18927225396361123267659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 138 (v := 20107817017078534571083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 129 (v := 21288408637795945874507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 33 (v := 22469000258513357177931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 118 (v := 23649591879230768481355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 88 (v := 24830183499948179784779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 55 (v := 26010775120665591088203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 153 (v := 27191366741383002391627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 116 (v := 28371958362100413695051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 29 (v := 29552549982817824998475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 187 (v := 30733141603535236301899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 28 (v := 31913733224252647605323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 29 (v := 33094324844970058908747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 27 (v := 34274916465687470212171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 73 (v := 35455508086404881515595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 11 (v := 37816691327839704122443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 121 (v := 38406987138198409774155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 144 (v := 40177874569274526729291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 85 (v := 40768170379633232381003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 132 (v := 42539057810709349336139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 151 (v := 44900241052144171942987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 11 (v := 47261424293578994549835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 35 (v := 47851720103937700201547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 12 (v := 49622607535013817156683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 78 (v := 50212903345372522808395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 99 (v := 75595623190796865832011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 94 (v := 76185919001155571483723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 159 (v := 76776214811514277135435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 70 (v := 77366510621872982787147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 34 (v := 80317989673666511045707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 101 (v := 81498581294383922349131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 111 (v := 85040356156536156259403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 110 (v := 85630651966894861911115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 61 (v := 86220947777253567562827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 134 (v := 94485089122275446686795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 110 (v := 95665680742992857990219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 26 (v := 99207455605145091900491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 187 (v := 100388047225862503203915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 122 (v := 103929822088014737114187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 118 (v := 105110413708732148417611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 24 (v := 113374555053754027541579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 97 (v := 113964850864112733193291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 163 (v := 118096921536623672755275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 108 (v := 122819288019493317968971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 37 (v := 123409583829852023620683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 98 (v := 151153486916711189251147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 28 (v := 153514670158146011857995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 50 (v := 155875853399580834464843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 83 (v := 158237036641015657071691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 87 (v := 160598219882450479678539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 114 (v := 162959403123885302285387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 141 (v := 165320586365320124892235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 174 (v := 167681769606754947499083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 110 (v := 170042952848189770105931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 89 (v := 172404136089624592712779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 130 (v := 174765319331059415319627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 167 (v := 177126502572494237926475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 109 (v := 179487685813929060533323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 39 (v := 181848869055363883140171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 65 (v := 184210052296798705747019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 19 (v := 188932418779668350960715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 190 (v := 191293602021103173567563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 135 (v := 193654785262537996174411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 167 (v := 196015968503972818781259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 56 (v := 198377151745407641388107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 89 (v := 200738334986842463994955) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (152, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (9, 12), (10, 11), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 37759464882542412875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37759464882542412875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37759464882542412875 keys moves eq walked)
end FjordLeaf4x49
