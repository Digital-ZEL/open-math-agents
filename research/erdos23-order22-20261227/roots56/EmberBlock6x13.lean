import Batch003
import Batch012
import Batch014
import Batch015
import Batch020
import Batch027
import Batch031
import Batch037
import Batch038
import Batch041
import Batch045
import Batch072
import Batch073
import Batch078
import Batch079
import Batch087
import Batch090
import Batch112
import Batch119
import Batch120
import Batch122
import Batch125
import Batch127
import Batch128
import Batch132
import Batch133
import Batch135
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch164
import Batch172
import Batch179
import Batch183
import Batch196
import Batch200
import Batch202
import Batch203
import Batch204
import Batch231
import Batch232
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch266
import Batch270
import Batch272
import Batch273
import Batch274
import Batch283
import Batch287
import Batch288
import Batch289
import Batch290
import Batch292
import Batch298
import Batch299
import Batch303
import Batch304
import Batch308
import Batch311
import Batch312
import Batch317
import Batch319
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x10
def keys : List Nat := [4635611538060149835, 18894101543016641004619, 37783567474495221859403, 56673033405973802714187, 75562499337452383568971, 94451965268930964423755, 151120363063366706988107, 170009828994845287842891, 188899294926323868697675, 207788760857802449552459, 226678226789281030407243, 245567692720759611262027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 14 (v := 4635611538060149835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 97 (v := 18894101543016641004619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 18 (v := 37783567474495221859403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 114 (v := 56673033405973802714187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 75 (v := 75562499337452383568971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 42 (v := 94451965268930964423755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 129 (v := 151120363063366706988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 24 (v := 170009828994845287842891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 6 (v := 188899294926323868697675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 22 (v := 207788760857802449552459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 178 (v := 226678226789281030407243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 131 (v := 245567692720759611262027) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4635611538060149835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4635611538060149835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4635611538060149835 keys moves eq walked)
end EmberLeaf6x10
namespace EmberLeaf6x11
def keys : List Nat := [4923841914211861579, 595219652272917513291, 1185515462631623165003, 2366107083349034468427, 3546698704066445771851, 4727290324783857075275, 5907881945501268378699, 7088473566218679682123, 8269065186936090985547, 18894389773392792716363, 19484685583751498368075, 20074981394110204019787, 23616756256262437930059, 24797347876979849233483, 37783855704871373571147, 38374151515230079222859, 38964447325588784874571, 40145038946306196177995, 41325630567023607481419, 42506222187741018784843, 43686813808458430088267, 44867405429175841391691, 46047997049893252695115, 56673321636349954425931, 57263617446708660077643, 57853913257067365729355, 61395688119219599639627, 62576279739937010943051, 75562787567828535280715, 76743379188545946584139, 80285154050698180494411, 81465745671415591797835, 94452253499307116135499, 95632845120024527438923, 99174619982176761349195, 100355211602894172652619, 151120651293742858699851, 152301242914460270003275, 153481834535177681306699, 154662426155895092610123, 155843017776612503913547, 157023609397329915216971, 158204201018047326520395, 159384792638764737823819, 170010117225221439554635, 171190708845938850858059, 174732483708091084768331, 175913075328808496071755, 188899583156700020409419, 190080174777417431712843, 191260766398134843016267, 192441358018852254319691, 193621949639569665623115, 194802541260287076926539, 195983132881004488229963, 197163724501721899533387, 207789049088178601264203, 208969640708896012567627, 212511415571048246477899, 213692007191765657781323, 226678515019657182118987, 227859106640374593422411, 231400881502526827332683, 232581473123244238636107, 245567980951135762973771, 246748572571853174277195, 250290347434005408187467, 251470939054722819490891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 42 (v := 4923841914211861579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 67 (v := 595219652272917513291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 166 (v := 1185515462631623165003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 91 (v := 2366107083349034468427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 11 (v := 3546698704066445771851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 23 (v := 4727290324783857075275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 189 (v := 5907881945501268378699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 103 (v := 7088473566218679682123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 109 (v := 8269065186936090985547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 124 (v := 18894389773392792716363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 98 (v := 19484685583751498368075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 105 (v := 20074981394110204019787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 110 (v := 23616756256262437930059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 170 (v := 24797347876979849233483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 44 (v := 37783855704871373571147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 31 (v := 38374151515230079222859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 28 (v := 38964447325588784874571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 55 (v := 40145038946306196177995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 125 (v := 41325630567023607481419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 143 (v := 42506222187741018784843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 14 (v := 43686813808458430088267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 86 (v := 44867405429175841391691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 58 (v := 46047997049893252695115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 120 (v := 56673321636349954425931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 174 (v := 57263617446708660077643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 46 (v := 57853913257067365729355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 96 (v := 61395688119219599639627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 159 (v := 62576279739937010943051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 98 (v := 75562787567828535280715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 86 (v := 76743379188545946584139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 23 (v := 80285154050698180494411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 169 (v := 81465745671415591797835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 56 (v := 94452253499307116135499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 18 (v := 95632845120024527438923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 164 (v := 99174619982176761349195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 141 (v := 100355211602894172652619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 156 (v := 151120651293742858699851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 121 (v := 152301242914460270003275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 112 (v := 153481834535177681306699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 25 (v := 154662426155895092610123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 4 (v := 155843017776612503913547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 65 (v := 157023609397329915216971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 98 (v := 158204201018047326520395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 179 (v := 159384792638764737823819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 50 (v := 170010117225221439554635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 5 (v := 171190708845938850858059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 150 (v := 174732483708091084768331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 27 (v := 175913075328808496071755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 30 (v := 188899583156700020409419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 121 (v := 190080174777417431712843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 68 (v := 191260766398134843016267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 65 (v := 192441358018852254319691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 86 (v := 193621949639569665623115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 23 (v := 194802541260287076926539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 105 (v := 195983132881004488229963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 190 (v := 197163724501721899533387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 26 (v := 207789049088178601264203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 190 (v := 208969640708896012567627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 112 (v := 212511415571048246477899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 168 (v := 213692007191765657781323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 8 (v := 226678515019657182118987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 164 (v := 227859106640374593422411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 10 (v := 231400881502526827332683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 171 (v := 232581473123244238636107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 145 (v := 245567980951135762973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 8 (v := 246748572571853174277195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 141 (v := 250290347434005408187467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 39 (v := 251470939054722819490891) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (792, [(11, 12)])]
theorem walked : RowMask.check 4923841914211861579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4923841914211861579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4923841914211861579 keys moves eq walked)
end EmberLeaf6x11
namespace EmberLeaf6x12
def keys : List Nat := [5788533042666996811, 2366971774477489603659, 4728155015912312210507, 18895254464521247851595, 23617620947390893065291, 37784720395999828706379, 40145903637434651313227, 42507086878869473920075, 56674186327478409561163, 61396552810348054774859, 75563652258956990415947, 80286018741826635629643, 94453118190435571270731, 99175484673305216484427, 151121515984871313835083, 155843882467740959048779, 170010981916349894689867, 174733348399219539903563, 188900447847828475544651, 193622814330698120758347, 207789913779307056399435, 212512280262176701613131, 226679379710785637254219, 231401746193655282467915, 245568845642264218109003, 250291212125133863322699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 106 (v := 5788533042666996811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 155 (v := 2366971774477489603659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 82 (v := 4728155015912312210507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 185 (v := 18895254464521247851595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 163 (v := 23617620947390893065291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 101 (v := 37784720395999828706379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 95 (v := 40145903637434651313227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 2 (v := 42507086878869473920075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 143 (v := 56674186327478409561163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 114 (v := 61396552810348054774859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 156 (v := 75563652258956990415947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 75 (v := 80286018741826635629643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 95 (v := 94453118190435571270731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 2 (v := 99175484673305216484427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 27 (v := 151121515984871313835083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 62 (v := 155843882467740959048779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 111 (v := 170010981916349894689867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 9 (v := 174733348399219539903563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 87 (v := 188900447847828475544651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 136 (v := 193622814330698120758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 48 (v := 207789913779307056399435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 129 (v := 212512280262176701613131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 64 (v := 226679379710785637254219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 59 (v := 231401746193655282467915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 182 (v := 245568845642264218109003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 168 (v := 250291212125133863322699) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 5788533042666996811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5788533042666996811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5788533042666996811 keys moves eq walked)
end EmberLeaf6x12
namespace EmberLeaf6x13
def keys : List Nat := [6076763418818708555, 596372573777524360267, 1186668384136230011979, 2367260004853641315403, 3547851625571052618827, 4728443246288463922251, 5909034867005875225675, 7089626487723286529099, 8270218108440697832523, 18895542694897399563339, 19485838505256105215051, 20076134315614810866763, 23617909177767044777035, 24798500798484456080459, 37785008626375980418123, 38375304436734686069835, 38965600247093391721547, 40146191867810803024971, 41326783488528214328395, 42507375109245625631819, 43687966729963036935243, 44868558350680448238667, 46049149971397859542091, 56674474557854561272907, 57264770368213266924619, 57855066178571972576331, 61396841040724206486603, 62577432661441617790027, 75563940489333142127691, 76744532110050553431115, 80286306972202787341387, 81466898592920198644811, 94453406420811722982475, 95633998041529134285899, 99175772903681368196171, 100356364524398779499595, 151121804215247465546827, 152302395835964876850251, 155844170698117110760523, 157024762318834522063947, 170011270146726046401611, 171191861767443457705035, 174733636629595691615307, 175914228250313102918731, 188900736078204627256395, 190081327698922038559819, 193623102561074272470091, 194803694181791683773515, 207790202009683208111179, 208970793630400619414603, 212512568492552853324875, 213693160113270264628299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 119 (v := 6076763418818708555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 80 (v := 596372573777524360267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 15 (v := 1186668384136230011979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 168 (v := 2367260004853641315403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 29 (v := 3547851625571052618827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 94 (v := 4728443246288463922251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 12 (v := 5909034867005875225675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 138 (v := 7089626487723286529099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 124 (v := 8270218108440697832523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 6 (v := 18895542694897399563339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 105 (v := 19485838505256105215051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 133 (v := 20076134315614810866763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 173 (v := 23617909177767044777035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 179 (v := 24798500798484456080459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 114 (v := 37785008626375980418123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 44 (v := 38375304436734686069835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 41 (v := 38965600247093391721547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 106 (v := 40146191867810803024971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 128 (v := 41326783488528214328395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 13 (v := 42507375109245625631819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 19 (v := 43687966729963036935243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 108 (v := 44868558350680448238667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 61 (v := 46049149971397859542091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 146 (v := 56674474557854561272907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 175 (v := 57264770368213266924619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 48 (v := 57855066178571972576331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 116 (v := 61396841040724206486603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 160 (v := 62577432661441617790027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 166 (v := 75563940489333142127691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 109 (v := 76744532110050553431115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 84 (v := 80286306972202787341387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 177 (v := 81466898592920198644811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 103 (v := 94453406420811722982475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 28 (v := 95633998041529134285899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 9 (v := 99175772903681368196171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 145 (v := 100356364524398779499595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 40 (v := 151121804215247465546827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 133 (v := 152302395835964876850251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 73 (v := 155844170698117110760523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 74 (v := 157024762318834522063947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 124 (v := 170011270146726046401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 13 (v := 171191861767443457705035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 18 (v := 174733636629595691615307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 34 (v := 175914228250313102918731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 99 (v := 188900736078204627256395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 127 (v := 190081327698922038559819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 146 (v := 193623102561074272470091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 27 (v := 194803694181791683773515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 50 (v := 207790202009683208111179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 191 (v := 208970793630400619414603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 130 (v := 212512568492552853324875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 169 (v := 213693160113270264628299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (568, [(11, 12)]), (792, [(11, 12)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3152, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3344, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3392, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3408, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 6076763418818708555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6076763418818708555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6076763418818708555 keys moves eq walked)
end EmberLeaf6x13
