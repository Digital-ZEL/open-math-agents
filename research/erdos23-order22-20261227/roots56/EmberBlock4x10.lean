import Batch002
import Batch003
import Batch012
import Batch014
import Batch020
import Batch027
import Batch031
import Batch037
import Batch045
import Batch048
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch066
import Batch070
import Batch072
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch093
import Batch095
import Batch100
import Batch104
import Batch106
import Batch107
import Batch109
import Batch112
import Batch119
import Batch127
import Batch137
import Batch164
import Batch171
import Batch172
import Batch175
import Batch177
import Batch179
import Batch183
import Batch186
import Batch187
import Batch190
import Batch192
import Batch212
import Batch216
import Batch218
import Batch221
import Batch231
import Batch240
import Batch242
import Batch245
import Batch246
import Batch247
import Batch250
import Batch252
import Batch266
import Batch269
import Batch270
import Batch271
import Batch272
import Batch274
import Batch282
import Batch283
import Batch290
import Batch303
import Batch304
import Batch308
import Batch309
import Batch311
import Batch312
import Batch313
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x8
def keys : List Nat := [4620855123466716235, 9449353820862757143627, 18894086786602047571019, 37783552718080628425803, 75562484581037790135371, 113341416443994951844939, 151120348306952113554507, 170009814238430694409291, 188899280169909275264075, 226678212032866436973643, 264457143895823598683211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 188 (v := 4620855123466716235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 124 (v := 9449353820862757143627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 79 (v := 18894086786602047571019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 0 (v := 37783552718080628425803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 60 (v := 75562484581037790135371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 50 (v := 113341416443994951844939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 111 (v := 151120348306952113554507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 6 (v := 170009814238430694409291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 180 (v := 188899280169909275264075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 163 (v := 226678212032866436973643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 59 (v := 264457143895823598683211) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1152, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 4620855123466716235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4620855123466716235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4620855123466716235 keys moves eq walked)
end EmberLeaf4x8
namespace EmberLeaf4x9
def keys : List Nat := [4909085499618427979, 595204895858324079691, 1185500706217029731403, 3546683947651852338251, 4727275568369263641675, 5907867189086674945099, 8269050430521497551947, 9449642051238908855371, 10039937861597614507083, 10630233671956320158795, 12991416913391142765643, 14172008534108554069067, 15352600154825965372491, 17713783396260787979339, 18894375016978199282763, 20074966637695610586187, 22436149879130433193035, 23616741499847844496459, 24797333120565255799883, 27158516362000078406731, 28339107982717489710155, 29519699603434901013579, 31880882844869723620427, 33061474465587134923851, 34242066086304546227275, 36603249327739368834123, 37783840948456780137547, 38374136758815485789259, 42506207431326425351243, 47228573914196070564939, 75562772811413941847115, 76153068621772647498827, 76743364432131353150539, 79104547673566175757387, 80285139294283587060811, 81465730915000998364235, 83826914156435820971083, 85007505777153232274507, 86188097397870643577931, 88549280639305466184779, 113341704674371103556683, 113932000484729809208395, 118064071157240748770379, 122786437640110393984075, 151120636537328265266251, 152301228158045676569675, 154662411399480499176523, 155843003020197910479947, 157023594640915321783371, 159384777882350144390219, 170010102468806846121035, 171190694089524257424459, 173551877330959080031307, 174732468951676491334731, 175913060572393902638155, 178274243813828725245003, 188899568400285426975819, 193621934883155072189515, 226678500263242588685387, 227859091883959999988811, 230220275125394822595659, 231400866746112233899083, 232581458366829645202507, 234942641608264467809355, 264457432126199750394955, 269179798609069395608651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 29 (v := 4909085499618427979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 62 (v := 595204895858324079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 153 (v := 1185500706217029731403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 1 (v := 3546683947651852338251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 10 (v := 4727275568369263641675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 178 (v := 5907867189086674945099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 101 (v := 8269050430521497551947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 142 (v := 9449642051238908855371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 53 (v := 10039937861597614507083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 56 (v := 10630233671956320158795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 17 (v := 12991416913391142765643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 28 (v := 14172008534108554069067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 191 (v := 15352600154825965372491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 36 (v := 17713783396260787979339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 112 (v := 18894375016978199282763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 98 (v := 20074966637695610586187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 118 (v := 22436149879130433193035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 99 (v := 23616741499847844496459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 167 (v := 24797333120565255799883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 119 (v := 27158516362000078406731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 131 (v := 28339107982717489710155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 87 (v := 29519699603434901013579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 148 (v := 31880882844869723620427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 19 (v := 33061474465587134923851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 156 (v := 34242066086304546227275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 136 (v := 36603249327739368834123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 31 (v := 37783840948456780137547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 26 (v := 38374136758815485789259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 130 (v := 42506207431326425351243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 10 (v := 47228573914196070564939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 89 (v := 75562772811413941847115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 57 (v := 76153068621772647498827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 79 (v := 76743364432131353150539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 11 (v := 79104547673566175757387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 14 (v := 80285139294283587060811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 163 (v := 81465730915000998364235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 75 (v := 83826914156435820971083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 110 (v := 85007505777153232274507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 172 (v := 86188097397870643577931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 108 (v := 88549280639305466184779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 68 (v := 113341704674371103556683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 81 (v := 113932000484729809208395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 71 (v := 118064071157240748770379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 64 (v := 122786437640110393984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 143 (v := 151120636537328265266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 108 (v := 152301228158045676569675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 15 (v := 154662411399480499176523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 183 (v := 155843003020197910479947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 54 (v := 157023594640915321783371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 171 (v := 159384777882350144390219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 38 (v := 170010102468806846121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 190 (v := 171190694089524257424459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 148 (v := 173551877330959080031307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 139 (v := 174732468951676491334731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 24 (v := 175913060572393902638155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 190 (v := 178274243813828725245003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 18 (v := 188899568400285426975819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 75 (v := 193621934883155072189515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 0 (v := 226678500263242588685387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 158 (v := 227859091883959999988811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 183 (v := 230220275125394822595659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 4 (v := 231400866746112233899083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 168 (v := 232581458366829645202507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 102 (v := 234942641608264467809355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 73 (v := 264457432126199750394955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 123 (v := 269179798609069395608651) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (416, [(4, 5)]), (480, [(4, 5)]), (648, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2336, [(4, 5)]), (2400, [(4, 5)]), (3104, [(4, 5)]), (3168, [(4, 5)])]
theorem walked : RowMask.check 4909085499618427979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4909085499618427979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4909085499618427979 keys moves eq walked)
end EmberLeaf4x9
namespace EmberLeaf4x10
def keys : List Nat := [5197315875770139723, 1185788936593181443147, 2366380557310592746571, 4727563798745415353419, 9449930281615060567115, 10630521902332471870539, 11811113523049883173963, 14172296764484705780811, 18894663247354350994507, 20075254868071762297931, 21255846488789173601355, 23617029730223996208203, 28339396213093641421899, 33061762695963286635595, 37784129178832931849291, 42506495661702577062987, 47228862144572222276683, 75563061041790093558859, 76743652662507504862283, 77924244283224916165707, 80285427524659738772555, 85007794007529383986251, 113341992904747255268427, 118064359387616900482123, 122786725870486545695819, 151120924767704416977995, 153482108009139239584843, 155843291250574062191691, 170010390699182997832779, 172371573940617820439627, 174732757182052643046475, 188899856630661578687563, 193622223113531223901259, 226678788493618740397131, 229039971735053563003979, 231401154976488385610827, 264457720356575902106699, 269180086839445547320395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 58 (v := 5197315875770139723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 180 (v := 1185788936593181443147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 107 (v := 2366380557310592746571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 37 (v := 4727563798745415353419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 160 (v := 9449930281615060567115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 70 (v := 10630521902332471870539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 91 (v := 11811113523049883173963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 40 (v := 14172296764484705780811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 139 (v := 18894663247354350994507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 118 (v := 20075254868071762297931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 82 (v := 21255846488789173601355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 123 (v := 23617029730223996208203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 147 (v := 28339396213093641421899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 26 (v := 33061762695963286635595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 57 (v := 37784129178832931849291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 155 (v := 42506495661702577062987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 26 (v := 47228862144572222276683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 114 (v := 75563061041790093558859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 95 (v := 76743652662507504862283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 9 (v := 77924244283224916165707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 37 (v := 80285427524659738772555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 122 (v := 85007794007529383986251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 84 (v := 113341992904747255268427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 85 (v := 118064359387616900482123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 76 (v := 122786725870486545695819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 172 (v := 151120924767704416977995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 128 (v := 153482108009139239584843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 18 (v := 155843291250574062191691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 65 (v := 170010390699182997832779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 183 (v := 172371573940617820439627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 162 (v := 174732757182052643046475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 43 (v := 188899856630661578687563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 97 (v := 193622223113531223901259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 24 (v := 226678788493618740397131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 91 (v := 229039971735053563003979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 24 (v := 231401154976488385610827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 86 (v := 264457720356575902106699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 132 (v := 269180086839445547320395) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1168, [(11, 12)]), (1184, [(4, 5), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)]), (3168, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 5197315875770139723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5197315875770139723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5197315875770139723 keys moves eq walked)
end EmberLeaf4x10
