import Batch001
import Batch002
import Batch012
import Batch014
import Batch019
import Batch026
import Batch030
import Batch036
import Batch037
import Batch040
import Batch045
import Batch047
import Batch057
import Batch063
import Batch068
import Batch071
import Batch079
import Batch081
import Batch085
import Batch087
import Batch090
import Batch092
import Batch093
import Batch094
import Batch095
import Batch102
import Batch105
import Batch108
import Batch111
import Batch119
import Batch121
import Batch125
import Batch127
import Batch131
import Batch132
import Batch133
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch148
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch178
import Batch187
import Batch193
import Batch195
import Batch202
import Batch205
import Batch206
import Batch209
import Batch230
import Batch240
import Batch242
import Batch245
import Batch246
import Batch254
import Batch259
import Batch262
import Batch265
import Batch269
import Batch270
import Batch271
import Batch272
import Batch275
import Batch276
import Batch278
import Batch280
import Batch282
import Batch287
import Batch288
import Batch289
import Batch290
import Batch293
import Batch294
import Batch296
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import Batch302
import Batch303
import Batch310
import Batch314
import Batch316
import Batch317
import Batch319
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x7
def keys : List Nat := [2037597772546344011, 592333408131251995723, 1182629218489957647435, 2363220839207368950859, 3543812459924780254283, 4724404080642191557707, 5314699891000897209419, 5904995701359602861131, 7085587322077014164555, 8266178942794425467979, 9446770563511836771403, 11807953804946659378251, 14169137046381481985099, 16530320287816304591947, 18891503529251127198795, 20072095149968538502219, 21252686770685949805643, 22433278391403361109067, 23613870012120772412491, 24794461632838183715915, 25975053253555595019339, 27155644874273006322763, 28336236494990417626187, 30697419736425240233035, 33058602977860062839883, 35419786219294885446731, 37780969460729708053579, 38371265271088413705291, 38961561081447119357003, 40142152702164530660427, 41322744322881941963851, 42503335943599353267275, 43093631753958058918987, 43683927564316764570699, 44864519185034175874123, 46045110805751587177547, 47225702426468998480971, 49586885667903821087819, 51948068909338643694667, 54309252150773466301515, 56670435392208288908363, 57851027012925700211787, 59031618633643111515211, 60212210254360522818635, 61392801875077934122059, 62573393495795345425483, 63753985116512756728907, 64934576737230168032331, 66115168357947579335755, 68476351599382401942603, 70837534840817224549451, 73198718082252047156299, 75559901323686869763147, 80282267806556514976843, 85004634289426160190539, 89727000772295805404235, 94449367255165450617931, 99171733738035095831627, 103894100220904741045323, 108616466703774386259019, 151117765049601193182283, 155840131532470838395979, 160562498015340483609675, 165284864498210128823371, 170007230981079774037067, 174729597463949419250763, 179451963946819064464459, 184174330429688709678155, 188896696912558354891851, 193619063395428000105547, 198341429878297645319243, 203063796361167290532939, 207786162844036935746635, 212508529326906580960331, 217230895809776226174027, 221953262292645871387723, 226675628775515516601419, 231397995258385161815115, 236120361741254807028811, 240842728224124452242507, 245565094706994097456203, 250287461189863742669899, 255009827672733387883595, 259732194155603033097291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 140 (v := 2037597772546344011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 28 (v := 592333408131251995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 35 (v := 1182629218489957647435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 115 (v := 2363220839207368950859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 123 (v := 3543812459924780254283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 11 (v := 4724404080642191557707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 72 (v := 5314699891000897209419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 70 (v := 5904995701359602861131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 141 (v := 7085587322077014164555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 35 (v := 8266178942794425467979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 107 (v := 9446770563511836771403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 129 (v := 11807953804946659378251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 154 (v := 14169137046381481985099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 57 (v := 16530320287816304591947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 101 (v := 18891503529251127198795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 37 (v := 20072095149968538502219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 162 (v := 21252686770685949805643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 96 (v := 22433278391403361109067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 16 (v := 23613870012120772412491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 138 (v := 24794461632838183715915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 25 (v := 25975053253555595019339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 111 (v := 27155644874273006322763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 163 (v := 28336236494990417626187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 0 (v := 30697419736425240233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 165 (v := 33058602977860062839883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 125 (v := 35419786219294885446731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 3 (v := 37780969460729708053579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 0 (v := 38371265271088413705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 187 (v := 38961561081447119357003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 152 (v := 40142152702164530660427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 111 (v := 41322744322881941963851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 12 (v := 42503335943599353267275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 122 (v := 43093631753958058918987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 190 (v := 43683927564316764570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 24 (v := 44864519185034175874123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 51 (v := 46045110805751587177547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 70 (v := 47225702426468998480971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 40 (v := 49586885667903821087819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 12 (v := 51948068909338643694667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 9 (v := 54309252150773466301515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 47 (v := 56670435392208288908363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 28 (v := 57851027012925700211787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 174 (v := 59031618633643111515211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 177 (v := 60212210254360522818635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 60 (v := 61392801875077934122059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 147 (v := 62573393495795345425483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 43 (v := 63753985116512756728907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 128 (v := 64934576737230168032331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 26 (v := 66115168357947579335755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 154 (v := 68476351599382401942603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 40 (v := 70837534840817224549451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 121 (v := 73198718082252047156299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 56 (v := 75559901323686869763147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 74 (v := 80282267806556514976843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 17 (v := 85004634289426160190539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 7 (v := 89727000772295805404235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 132 (v := 94449367255165450617931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 111 (v := 99171733738035095831627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 175 (v := 103894100220904741045323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 101 (v := 108616466703774386259019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 72 (v := 151117765049601193182283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 174 (v := 155840131532470838395979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 72 (v := 160562498015340483609675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 7 (v := 165284864498210128823371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 30 (v := 170007230981079774037067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 131 (v := 174729597463949419250763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 190 (v := 179451963946819064464459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 19 (v := 184174330429688709678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 0 (v := 188896696912558354891851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 69 (v := 193619063395428000105547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 162 (v := 198341429878297645319243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 2 (v := 203063796361167290532939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 149 (v := 207786162844036935746635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 110 (v := 212508529326906580960331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 83 (v := 217230895809776226174027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 104 (v := 221953262292645871387723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 161 (v := 226675628775515516601419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 188 (v := 231397995258385161815115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 20 (v := 236120361741254807028811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 41 (v := 240842728224124452242507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 31 (v := 245565094706994097456203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 133 (v := 250287461189863742669899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 140 (v := 255009827672733387883595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 159 (v := 259732194155603033097291) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (56, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (88, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (104, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (120, [(11, 12)]), (536, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (568, [(11, 12)]), (600, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (616, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 2037597772546344011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2037597772546344011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2037597772546344011 keys moves eq walked)
end FjordLeaf5x7
namespace FjordLeaf5x8
def keys : List Nat := [2325828148698055755, 4724692311018343269451, 9447058793887988483147, 18891791759627278910539, 28336524725366569337931, 37781257691105859765323, 47225990656845150192715, 56670723622584440620107, 66115456588323731047499, 75560189554063021474891, 85004922519802311902283, 94449655485541602329675, 103894388451280892757067, 151118053279977344894027, 160562786245716635321419, 170007519211455925748811, 179452252177195216176203, 188896985142934506603595, 198341718108673797030987, 207786451074413087458379, 217231184040152377885771, 226675917005891668313163, 236120649971630958740555, 245565382937370249167947, 255010115903109539595339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 184 (v := 2325828148698055755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 48 (v := 4724692311018343269451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 146 (v := 9447058793887988483147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 133 (v := 18891791759627278910539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 190 (v := 28336524725366569337931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 38 (v := 37781257691105859765323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 92 (v := 47225990656845150192715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 58 (v := 56670723622584440620107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 35 (v := 66115456588323731047499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 88 (v := 75560189554063021474891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 31 (v := 85004922519802311902283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 147 (v := 94449655485541602329675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 185 (v := 103894388451280892757067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 116 (v := 151118053279977344894027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 110 (v := 160562786245716635321419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 62 (v := 170007519211455925748811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 25 (v := 179452252177195216176203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 35 (v := 188896985142934506603595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 184 (v := 198341718108673797030987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 160 (v := 207786451074413087458379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 92 (v := 217231184040152377885771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 1 (v := 226675917005891668313163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 34 (v := 236120649971630958740555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 46 (v := 245565382937370249167947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 150 (v := 255010115903109539595339) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 2325828148698055755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2325828148698055755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2325828148698055755 keys moves eq walked)
end FjordLeaf5x8
namespace FjordLeaf5x9
def keys : List Nat := [2614058524849767499, 592909868883555419211, 1183205679242261070923, 2363797299959672374347, 3544388920677083677771, 4724980541394494981195, 5315276351753200632907, 5905572162111906284619, 7086163782829317588043, 8266755403546728891467, 9447347024264140194891, 11808530265698962801739, 14169713507133785408587, 16530896748568608015435, 18892079990003430622283, 20072671610720841925707, 21253263231438253229131, 22433854852155664532555, 23614446472873075835979, 24795038093590487139403, 25975629714307898442827, 27156221335025309746251, 28336812955742721049675, 30697996197177543656523, 33059179438612366263371, 35420362680047188870219, 37781545921482011477067, 38371841731840717128779, 38962137542199422780491, 40142729162916834083915, 41323320783634245387339, 42503912404351656690763, 43684504025069067994187, 44865095645786479297611, 46045687266503890601035, 47226278887221301904459, 49587462128656124511307, 51948645370090947118155, 54309828611525769725003, 56671011852960592331851, 57851603473678003635275, 59032195094395414938699, 60212786715112826242123, 61393378335830237545547, 62573969956547648848971, 63754561577265060152395, 64935153197982471455819, 66115744818699882759243, 68476928060134705366091, 70838111301569527972939, 73199294543004350579787, 75560477784439173186635, 80282844267308818400331, 85005210750178463614027, 89727577233048108827723, 94449943715917754041419, 99172310198787399255115, 103894676681657044468811, 108617043164526689682507, 151118341510353496605771, 152298933131070907909195, 153479524751788319212619, 154660116372505730516043, 160563074476092787033163, 162924257717527609640011, 170007807441832077460555, 171188399062549488763979, 172368990683266900067403, 173549582303984311370827, 179452540407571367887947, 181813723649006190494795, 188897273373310658315339, 190077864994028069618763, 191258456614745480922187, 192439048235462892225611, 198342006339049948742731, 200703189580484771349579, 207786739304789239170123, 208967330925506650473547, 210147922546224061776971, 211328514166941473080395, 217231472270528529597515, 219592655511963352204363, 226676205236267820024907, 236120938202007110452299, 245565671167746400879691, 255010404133485691307083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 12 (v := 2614058524849767499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 39 (v := 592909868883555419211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 47 (v := 1183205679242261070923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 125 (v := 2363797299959672374347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 132 (v := 3544388920677083677771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 65 (v := 4724980541394494981195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 82 (v := 5315276351753200632907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 80 (v := 5905572162111906284619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 149 (v := 7086163782829317588043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 44 (v := 8266755403546728891467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 166 (v := 9447347024264140194891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 139 (v := 11808530265698962801739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 164 (v := 14169713507133785408587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 65 (v := 16530896748568608015435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 145 (v := 18892079990003430622283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 42 (v := 20072671610720841925707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 166 (v := 21253263231438253229131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 97 (v := 22433854852155664532555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 20 (v := 23614446472873075835979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 141 (v := 24795038093590487139403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 27 (v := 25975629714307898442827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 112 (v := 27156221335025309746251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 16 (v := 28336812955742721049675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 8 (v := 30697996197177543656523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 175 (v := 33059179438612366263371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 131 (v := 35420362680047188870219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 54 (v := 37781545921482011477067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 8 (v := 38371841731840717128779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 190 (v := 38962137542199422780491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 159 (v := 40142729162916834083915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 113 (v := 41323320783634245387339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 19 (v := 42503912404351656690763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 0 (v := 43684504025069067994187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 29 (v := 44865095645786479297611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 53 (v := 46045687266503890601035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 106 (v := 47226278887221301904459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 48 (v := 49587462128656124511307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 20 (v := 51948645370090947118155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 15 (v := 54309828611525769725003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 63 (v := 56671011852960592331851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 32 (v := 57851603473678003635275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 176 (v := 59032195094395414938699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 178 (v := 60212786715112826242123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 63 (v := 61393378335830237545547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 150 (v := 62573969956547648848971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 44 (v := 63754561577265060152395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 129 (v := 64935153197982471455819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 45 (v := 66115744818699882759243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 160 (v := 68476928060134705366091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 49 (v := 70838111301569527972939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 126 (v := 73199294543004350579787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 104 (v := 75560477784439173186635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 82 (v := 80282844267308818400331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 39 (v := 85005210750178463614027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 15 (v := 89727577233048108827723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 158 (v := 94449943715917754041419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 115 (v := 99172310198787399255115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 1 (v := 103894676681657044468811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 109 (v := 108617043164526689682507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 136 (v := 151118341510353496605771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 87 (v := 152298933131070907909195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 44 (v := 153479524751788319212619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 6 (v := 154660116372505730516043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 130 (v := 160563074476092787033163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 115 (v := 162924257717527609640011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 74 (v := 170007807441832077460555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 178 (v := 171188399062549488763979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 130 (v := 172368990683266900067403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 143 (v := 173549582303984311370827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 43 (v := 179452540407571367887947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 160 (v := 181813723649006190494795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 51 (v := 188897273373310658315339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 114 (v := 190077864994028069618763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 29 (v := 191258456614745480922187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 63 (v := 192439048235462892225611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 6 (v := 198342006339049948742731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 21 (v := 200703189580484771349579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 165 (v := 207786739304789239170123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 186 (v := 208967330925506650473547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 30 (v := 210147922546224061776971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 63 (v := 211328514166941473080395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 102 (v := 217231472270528529597515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 23 (v := 219592655511963352204363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 16 (v := 226676205236267820024907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 42 (v := 236120938202007110452299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 56 (v := 245565671167746400879691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 158 (v := 255010404133485691307083) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (584, [(11, 12)]), (600, [(11, 12)]), (616, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 2614058524849767499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2614058524849767499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2614058524849767499 keys moves eq walked)
end FjordLeaf5x9
