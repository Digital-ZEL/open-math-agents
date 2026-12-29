import Batch002
import Batch003
import Batch014
import Batch019
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch058
import Batch071
import Batch072
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch093
import Batch111
import Batch112
import Batch120
import Batch127
import Batch132
import Batch163
import Batch164
import Batch172
import Batch178
import Batch179
import Batch183
import Batch187
import Batch195
import Batch196
import Batch200
import Batch202
import Batch204
import Batch211
import Batch212
import Batch216
import Batch218
import Batch220
import Batch231
import Batch240
import Batch242
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch254
import Batch255
import Batch265
import Batch266
import Batch269
import Batch270
import Batch271
import Batch272
import Batch274
import Batch282
import Batch283
import Batch303
import Batch308
import Batch311
import Batch312
import Batch314
import Batch317
import Batch319
import Batch320
import Batch323
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x7
def keys : List Nat := [3460201027419440203, 2364643442462242047051, 4725826683897064653899, 7087009925331887260747, 9448193166766709867595, 11809376408201532474443, 18892926132506000294987, 21254109373940822901835, 23615292615375645508683, 37782392063984581149771, 42504758546854226363467, 75561323926941742859339, 80283690409811388073035, 85006056892681033286731, 94450789858420323714123, 113340255789898904568907, 118062622272768549782603, 151119187652856066278475, 160563920618595356705867, 170008653584334647133259, 188898119515813227988043, 226677051378770389697611, 236121784344509680125003, 245566517310248970552395, 264455983241727551407179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 74 (v := 3460201027419440203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 186 (v := 2364643442462242047051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 118 (v := 4725826683897064653899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 14 (v := 7087009925331887260747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 28 (v := 9448193166766709867595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 1 (v := 11809376408201532474443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 185 (v := 18892926132506000294987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 4 (v := 21254109373940822901835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 48 (v := 23615292615375645508683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 100 (v := 37782392063984581149771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 61 (v := 42504758546854226363467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 159 (v := 75561323926941742859339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 133 (v := 80283690409811388073035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 70 (v := 85006056892681033286731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 183 (v := 94450789858420323714123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 179 (v := 113340255789898904568907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 33 (v := 118062622272768549782603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 1 (v := 151119187652856066278475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 181 (v := 160563920618595356705867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 113 (v := 170008653584334647133259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 94 (v := 188898119515813227988043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 71 (v := 226677051378770389697611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 73 (v := 236121784344509680125003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 81 (v := 245566517310248970552395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 0 (v := 264455983241727551407179) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1216, [(0, 6), (4, 12), (5, 11), (9, 10), (10, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (7, 8), (9, 10), (10, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 3460201027419440203 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3460201027419440203) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3460201027419440203 keys moves eq walked)
end CedarLeaf2x7
namespace CedarLeaf2x8
def keys : List Nat := [4036661779722863691, 1184628282497134167115, 2365219903214545470539, 3545811523931956773963, 4726403144649368077387, 5906994765366779380811, 7087586386084190684235, 8268178006801601987659, 9448769627519013291083, 11809952868953835897931, 18893502593258303718475, 20074094213975715021899, 21254685834693126325323, 22435277455410537628747, 23615869076127948932171, 24796460696845360235595, 25977052317562771539019, 37782968524736884573259, 38963560145454295876683, 42505335007606529786955, 43685926628323941090379, 75561900387694046282827, 76742492008411457586251, 80284266870563691496523, 81464858491281102799947, 85006633353433336710219, 94451366319172627137611, 95631957939890038441035, 113340832250651207992395, 114521423871368619295819, 118063198733520853206091, 119243790354238264509515, 151119764113608369701963, 160564497079347660129355, 170009230045086950556747, 188898695976565531411531, 226677627839522693121099, 236122360805261983548491, 245567093771001273975883, 264456559702479854830667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 132 (v := 4036661779722863691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 114 (v := 1184628282497134167115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 50 (v := 2365219903214545470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 159 (v := 3545811523931956773963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 160 (v := 4726403144649368077387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 140 (v := 5906994765366779380811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 63 (v := 7087586386084190684235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 70 (v := 8268178006801601987659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 81 (v := 9448769627519013291083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 50 (v := 11809952868953835897931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 34 (v := 18893502593258303718475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 74 (v := 20074094213975715021899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 37 (v := 21254685834693126325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 102 (v := 22435277455410537628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 74 (v := 23615869076127948932171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 149 (v := 24796460696845360235595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 49 (v := 25977052317562771539019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 144 (v := 37782968524736884573259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 14 (v := 38963560145454295876683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 94 (v := 42505335007606529786955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 4 (v := 43685926628323941090379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 14 (v := 75561900387694046282827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 49 (v := 76742492008411457586251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 169 (v := 80284266870563691496523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 134 (v := 81464858491281102799947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 95 (v := 85006633353433336710219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 16 (v := 94451366319172627137611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 6 (v := 95631957939890038441035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 16 (v := 113340832250651207992395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 122 (v := 114521423871368619295819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 51 (v := 118063198733520853206091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 83 (v := 119243790354238264509515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 58 (v := 151119764113608369701963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 41 (v := 160564497079347660129355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 154 (v := 170009230045086950556747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 137 (v := 188898695976565531411531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 117 (v := 226677627839522693121099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 98 (v := 236122360805261983548491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 105 (v := 245567093771001273975883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 28 (v := 264456559702479854830667) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 12), (5, 11), (9, 10), (10, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (7, 8), (9, 10), (10, 12)]), (1360, [(0, 6), (4, 12), (5, 11), (7, 8), (9, 10), (10, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (3456, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 4036661779722863691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4036661779722863691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4036661779722863691 keys moves eq walked)
end CedarLeaf2x8
namespace CedarLeaf2x9
def keys : List Nat := [4613122532026287179, 18894079054010607141963, 37783544985489187996747, 75562476848446349706315, 94451942779924930561099, 113341408711403511415883, 151120340574360673125451, 170009806505839253980235, 188899272437317834835019, 226678204300274996544587, 245567670231753577399371, 264457136163232158254155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 175 (v := 4613122532026287179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 67 (v := 18894079054010607141963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 181 (v := 37783544985489187996747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 49 (v := 75562476848446349706315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 33 (v := 94451942779924930561099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 41 (v := 113341408711403511415883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 99 (v := 151120340574360673125451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 186 (v := 170009806505839253980235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 169 (v := 188899272437317834835019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 152 (v := 226678204300274996544587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 122 (v := 245567670231753577399371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 50 (v := 264457136163232158254155) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4613122532026287179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4613122532026287179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4613122532026287179 keys moves eq walked)
end CedarLeaf2x9
namespace CedarLeaf2x10
def keys : List Nat := [4901352908177998923, 1185492973625589302347, 2366084594343000605771, 3546676215060411909195, 4727267835777823212619, 5907859456495234516043, 7088451077212645819467, 8269042697930057122891, 18894367284386758853707, 20074958905104170157131, 21255550525821581460555, 22436142146538992763979, 23616733767256404067403, 24797325387973815370827, 25977917008691226674251, 27158508629408637977675, 37783833215865339708491, 42506199698734984922187, 75562765078822501418059, 76743356699539912721483, 80285131561692146631755, 81465723182409557935179, 94452231010301082272843, 95632822631018493576267, 99174597493170727486539, 100355189113888138789963, 113341696941779663127627, 118064063424649308341323, 151120628804736824837195, 152301220425454236140619, 153481812046171647444043, 154662403666889058747467, 155842995287606470050891, 157023586908323881354315, 158204178529041292657739, 159384770149758703961163, 170010094736215405691979, 171190686356932816995403, 172371277977650228298827, 173551869598367639602251, 174732461219085050905675, 175913052839802462209099, 177093644460519873512523, 178274236081237284815947, 188899560667693986546763, 226678492530651148256331, 227859084151368559559755, 231400859013520793470027, 232581450634238204773451, 245567958462129729111115, 246748550082847140414539, 250290324944999374324811, 251470916565716785628235, 264457424393608309965899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 25 (v := 4901352908177998923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 149 (v := 1185492973625589302347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 77 (v := 2366084594343000605771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 189 (v := 3546676215060411909195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 6 (v := 4727267835777823212619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 174 (v := 5907859456495234516043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 90 (v := 7088451077212645819467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 97 (v := 8269042697930057122891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 108 (v := 18894367284386758853707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 94 (v := 20074958905104170157131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 58 (v := 21255550525821581460555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 115 (v := 22436142146538992763979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 95 (v := 23616733767256404067403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 163 (v := 24797325387973815370827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 67 (v := 25977917008691226674251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 117 (v := 27158508629408637977675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 27 (v := 37783833215865339708491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 126 (v := 42506199698734984922187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 85 (v := 75562765078822501418059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 75 (v := 76743356699539912721483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 10 (v := 80285131561692146631755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 159 (v := 81465723182409557935179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 50 (v := 94452231010301082272843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 14 (v := 95632822631018493576267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 158 (v := 99174597493170727486539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 137 (v := 100355189113888138789963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 64 (v := 113341696941779663127627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 68 (v := 118064063424649308341323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 140 (v := 151120628804736824837195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 105 (v := 152301220425454236140619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 98 (v := 153481812046171647444043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 12 (v := 154662403666889058747467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 180 (v := 155842995287606470050891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 51 (v := 157023586908323881354315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 85 (v := 158204178529041292657739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 168 (v := 159384770149758703961163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 35 (v := 170010094736215405691979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 187 (v := 171190686356932816995403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 159 (v := 172371277977650228298827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 146 (v := 173551869598367639602251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 136 (v := 174732461219085050905675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 21 (v := 175913052839802462209099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 110 (v := 177093644460519873512523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 189 (v := 178274236081237284815947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 15 (v := 188899560667693986546763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 188 (v := 226678492530651148256331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 154 (v := 227859084151368559559755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 1 (v := 231400859013520793470027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 165 (v := 232581450634238204773451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 139 (v := 245567958462129729111115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 4 (v := 246748550082847140414539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 138 (v := 250290324944999374324811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 36 (v := 251470916565716785628235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 70 (v := 264457424393608309965899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(528, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (9, 12), (10, 12)]), (592, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (9, 12), (10, 12)]), (1552, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (9, 12), (10, 12)]), (1616, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (9, 12), (10, 12)]), (2576, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (9, 12), (10, 12)]), (2624, [(0, 7), (3, 9), (5, 11), (6, 8), (10, 12)]), (2640, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (9, 12), (10, 12)]), (3600, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (9, 12), (10, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3664, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4901352908177998923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4901352908177998923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4901352908177998923 keys moves eq walked)
end CedarLeaf2x10
