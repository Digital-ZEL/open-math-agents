import Batch008
import Batch012
import Batch017
import Batch023
import Batch028
import Batch034
import Batch036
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
import Batch090
import Batch091
import Batch098
import Batch106
import Batch150
import Batch151
import Batch154
import Batch157
import Batch161
import Batch168
import Batch173
import Batch176
import Batch177
import Batch181
import Batch184
import Batch185
import Batch186
import Batch189
import Batch192
import Batch193
import Batch194
import Batch198
import Batch200
import Batch204
import Batch207
import Batch210
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch236
import Batch241
import Batch243
import Batch245
import Batch257
import Batch260
import Batch308
import Batch309
import Batch315
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x39
def keys : List Nat := [29976313585102521419, 4752342796454747735115, 9474709279324392948811, 18919442245063683376203, 23641808727933328589899, 28364175210802973803595, 56698374108020845085771, 61420740590890490299467, 66143107073760135513163, 75587840039499425940555, 80310206522369071154251, 85032573005238716367947, 94477305970978006795339, 99199672453847652009035, 103922038936717297222731, 132256237833935168504907, 141700970799674458932299, 151145703765413749359691, 160590436731153039787083, 226703567491328072778827, 236148300457067363206219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 99 (v := 29976313585102521419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 68 (v := 4752342796454747735115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 28 (v := 9474709279324392948811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 74 (v := 18919442245063683376203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 77 (v := 23641808727933328589899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 44 (v := 28364175210802973803595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 21 (v := 56698374108020845085771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 48 (v := 61420740590890490299467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 132 (v := 66143107073760135513163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 178 (v := 75587840039499425940555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 166 (v := 80310206522369071154251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 58 (v := 85032573005238716367947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 100 (v := 94477305970978006795339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 1 (v := 99199672453847652009035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 74 (v := 103922038936717297222731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 191 (v := 132256237833935168504907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 43 (v := 141700970799674458932299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 148 (v := 151145703765413749359691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 40 (v := 160590436731153039787083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 37 (v := 226703567491328072778827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 73 (v := 236148300457067363206219) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1472, [(11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(11, 12)]), (1856, [(11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 29976313585102521419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29976313585102521419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29976313585102521419 keys moves eq walked)
end FjordLeaf7x39
namespace FjordLeaf7x40
def keys : List Nat := [30264543961254233163, 620560354319959884875, 1210856164678665536587, 2391447785396076840011, 3572039406113488143435, 4752631026830899446859, 5342926837189605098571, 5933222647548310750283, 7113814268265722053707, 8294405888983133357131, 9474997509700544660555, 11836180751135367267403, 14197363992570189874251, 16558547234005012481099, 18919730475439835087947, 19510026285798540739659, 20100322096157246391371, 23642096958309480301643, 24232392768668185953355, 24822688579026891605067, 28364463441179125515339, 33086829924048770729035, 56698662338396996797515, 57288958148755702449227, 57879253959114408100939, 61421028821266642011211, 62011324631625347662923, 62601620441984053314635, 66143395304136287224907, 70865761787005932438603, 75588128269875577652299, 76768719890592988955723, 77949311511310400259147, 79129903132027811562571, 80310494752745222865995, 81491086373462634169419, 82671677994180045472843, 83852269614897456776267, 85032861235614868079691, 87394044477049690686539, 89755227718484513293387, 92116410959919335900235, 94477594201354158507083, 95658185822071569810507, 99199960684223803720779, 100380552304941215024203, 103922327167093448934475, 108644693649963094148171, 132256526064311320216651, 133437117685028731520075, 136978892547180965430347, 138159484167898376733771, 141701259030050610644043, 146423625512920255857739, 151145991995789901071435, 152326583616507312374859, 153507175237224723678283, 154687766857942134981707, 160590724961529191498827, 162951908202964014105675, 226703855721704224490571, 227884447342421635793995, 229065038963139047097419, 230245630583856458400843, 236148588687443514917963, 238509771928878337524811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 108 (v := 30264543961254233163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 172 (v := 620560354319959884875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 6 (v := 1210856164678665536587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 160 (v := 2391447785396076840011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 55 (v := 3572039406113488143435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 76 (v := 4752631026830899446859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 122 (v := 5342926837189605098571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 22 (v := 5933222647548310750283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 97 (v := 7113814268265722053707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 36 (v := 8294405888983133357131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 36 (v := 9474997509700544660555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 108 (v := 11836180751135367267403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 134 (v := 14197363992570189874251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 90 (v := 16558547234005012481099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 83 (v := 18919730475439835087947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 147 (v := 19510026285798540739659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 129 (v := 20100322096157246391371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 81 (v := 23642096958309480301643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 73 (v := 24232392768668185953355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 79 (v := 24822688579026891605067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 51 (v := 28364463441179125515339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 185 (v := 33086829924048770729035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 28 (v := 56698662338396996797515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 1 (v := 57288958148755702449227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 105 (v := 57879253959114408100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 50 (v := 61421028821266642011211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 126 (v := 62011324631625347662923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 189 (v := 62601620441984053314635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 135 (v := 66143395304136287224907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 2 (v := 70865761787005932438603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 187 (v := 75588128269875577652299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 131 (v := 76768719890592988955723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 32 (v := 77949311511310400259147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 42 (v := 79129903132027811562571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 174 (v := 80310494752745222865995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 92 (v := 81491086373462634169419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 175 (v := 82671677994180045472843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 91 (v := 83852269614897456776267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 60 (v := 85032861235614868079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 42 (v := 87394044477049690686539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 187 (v := 89755227718484513293387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 190 (v := 92116410959919335900235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 105 (v := 94477594201354158507083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 104 (v := 95658185822071569810507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 4 (v := 99199960684223803720779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 181 (v := 100380552304941215024203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 76 (v := 103922327167093448934475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 50 (v := 108644693649963094148171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 0 (v := 132256526064311320216651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 82 (v := 133437117685028731520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 175 (v := 136978892547180965430347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 40 (v := 138159484167898376733771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 44 (v := 141701259030050610644043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 84 (v := 146423625512920255857739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 157 (v := 151145991995789901071435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 62 (v := 152326583616507312374859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 173 (v := 153507175237224723678283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 90 (v := 154687766857942134981707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 48 (v := 160590724961529191498827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 89 (v := 162951908202964014105675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 46 (v := 226703855721704224490571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 17 (v := 227884447342421635793995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 167 (v := 229065038963139047097419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 191 (v := 230245630583856458400843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 75 (v := 236148588687443514917963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 158 (v := 238509771928878337524811) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (280, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(11, 12)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (792, [(11, 12)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)])]
theorem walked : RowMask.check 30264543961254233163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 30264543961254233163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 30264543961254233163 keys moves eq walked)
end FjordLeaf7x40
namespace FjordLeaf7x41
def keys : List Nat := [30552774337405944907, 1211144395054817248331, 2391736015772228551755, 4752919257207051158603, 5933510877924462462027, 7114102498641873765451, 9475285740076696372299, 11836468981511518979147, 14197652222946341585995, 16558835464381164192843, 18920018705815986799691, 20100610326533398103115, 23642385188685632013387, 24822976809403043316811, 28364751671555277227083, 33087118154424922440779, 56698950568773148509259, 57879542189490559812683, 61421317051642793722955, 62601908672360205026379, 66143683534512438936651, 70866050017382084150347, 75588416500251729364043, 76769008120969140667467, 77949599741686551970891, 80310782983121374577739, 81491374603838785881163, 82671966224556197184587, 85033149465991019791435, 87394332707425842398283, 89755515948860665005131, 92116699190295487611979, 94477882431730310218827, 95658474052447721522251, 99200248914599955432523, 100380840535317366735947, 103922615397469600646219, 108644981880339245859915, 132256814294687471928395, 133437405915404883231819, 136979180777557117142091, 141701547260426762355787, 146423913743296407569483, 151146280226166052783179, 153507463467600875390027, 160591013191905343210571, 162952196433340165817419, 226704143952080376202315, 229065327193515198809163, 236148876917819666629707, 238510060159254489236555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 109 (v := 30552774337405944907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 7 (v := 1211144395054817248331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 161 (v := 2391736015772228551755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 77 (v := 4752919257207051158603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 23 (v := 5933510877924462462027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 98 (v := 7114102498641873765451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 37 (v := 9475285740076696372299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 109 (v := 11836468981511518979147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 135 (v := 14197652222946341585995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 91 (v := 16558835464381164192843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 84 (v := 18920018705815986799691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 130 (v := 20100610326533398103115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 82 (v := 23642385188685632013387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 80 (v := 24822976809403043316811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 52 (v := 28364751671555277227083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 186 (v := 33087118154424922440779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 29 (v := 56698950568773148509259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 106 (v := 57879542189490559812683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 51 (v := 61421317051642793722955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 190 (v := 62601908672360205026379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 136 (v := 66143683534512438936651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 3 (v := 70866050017382084150347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 188 (v := 75588416500251729364043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 132 (v := 76769008120969140667467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 33 (v := 77949599741686551970891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 175 (v := 80310782983121374577739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 93 (v := 81491374603838785881163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 176 (v := 82671966224556197184587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 61 (v := 85033149465991019791435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 43 (v := 87394332707425842398283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 188 (v := 89755515948860665005131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 191 (v := 92116699190295487611979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 106 (v := 94477882431730310218827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 105 (v := 95658474052447721522251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 5 (v := 99200248914599955432523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 182 (v := 100380840535317366735947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 77 (v := 103922615397469600646219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 51 (v := 108644981880339245859915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 1 (v := 132256814294687471928395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 83 (v := 133437405915404883231819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 176 (v := 136979180777557117142091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 45 (v := 141701547260426762355787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 85 (v := 146423913743296407569483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 158 (v := 151146280226166052783179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 174 (v := 153507463467600875390027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 49 (v := 160591013191905343210571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 90 (v := 162952196433340165817419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 47 (v := 226704143952080376202315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 168 (v := 229065327193515198809163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 76 (v := 236148876917819666629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 159 (v := 238510060159254489236555) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1072, [(11, 12)]), (1136, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1872, [(11, 12)])]
theorem walked : RowMask.check 30552774337405944907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 30552774337405944907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 30552774337405944907 keys moves eq walked)
end FjordLeaf7x41
