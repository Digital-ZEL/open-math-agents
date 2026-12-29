import Batch008
import Batch011
import Batch013
import Batch017
import Batch023
import Batch025
import Batch034
import Batch043
import Batch044
import Batch052
import Batch053
import Batch056
import Batch060
import Batch061
import Batch065
import Batch069
import Batch098
import Batch099
import Batch101
import Batch103
import Batch104
import Batch106
import Batch109
import Batch116
import Batch118
import Batch119
import Batch124
import Batch125
import Batch130
import Batch134
import Batch135
import Batch139
import Batch140
import Batch143
import Batch144
import Batch146
import Batch147
import Batch157
import Batch158
import Batch159
import Batch161
import Batch162
import Batch169
import Batch176
import Batch181
import Batch185
import Batch189
import Batch192
import Batch194
import Batch195
import Batch207
import Batch209
import Batch210
import Batch214
import Batch216
import Batch217
import Batch219
import Batch220
import Batch222
import Batch223
import Batch224
import Batch227
import Batch236
import Batch237
import Batch239
import Batch241
import Batch244
import Batch249
import Batch252
import Batch258
import Batch259
import Batch260
import Batch263
import Batch277
import Batch278
import Batch279
import Batch280
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x20
def keys : List Nat := [32282577700793648203, 9477015543440084075595, 28366481474918664930379, 37811214440657955357771, 47255947406397245785163, 66145413337875826639947, 75590146303615117067339, 85034879269354407494731, 103924345200832988349515, 113369078166572278776907, 122813811132311569204299, 151148010029529440486475, 226705873755443763905611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 119 (v := 32282577700793648203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 47 (v := 9477015543440084075595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 60 (v := 28366481474918664930379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 130 (v := 37811214440657955357771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 154 (v := 47255947406397245785163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 142 (v := 66145413337875826639947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 6 (v := 75590146303615117067339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 66 (v := 85034879269354407494731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 82 (v := 103924345200832988349515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 176 (v := 113369078166572278776907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 80 (v := 122813811132311569204299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 168 (v := 151148010029529440486475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 57 (v := 226705873755443763905611) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 32282577700793648203 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32282577700793648203) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32282577700793648203 keys moves eq walked)
end CedarLeaf5x20
namespace CedarLeaf5x21
def keys : List Nat := [33435499205400495179, 2394618740640223102027, 4755801982075045708875, 9478168464944690922571, 11839351706379513529419, 14200534947814336136267, 28367634396423271777355, 30728817637858094384203, 33090000879292916991051, 37812367362162562204747, 40173550603597384811595, 42534733845032207418443, 47257100327901852632139, 49618283569336675238987, 51979466810771497845835, 66146566259380433486923, 68507749500815256093771, 70868932742250078700619, 75591299225119723914315, 77952482466554546521163, 80313665707989369128011, 85036032190859014341707, 87397215432293836948555, 89758398673728659555403, 103925498122337595196491, 106286681363772417803339, 108647864605207240410187, 113370231088076885623883, 115731414329511708230731, 118092597570946530837579, 122814964053816176051275, 125176147295250998658123, 127537330536685821264971, 141704429985294756906059, 151149162951034047333451, 155871529433903692547147, 226707026676948370752587, 231429393159818015966283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 133 (v := 33435499205400495179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 172 (v := 2394618740640223102027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 87 (v := 4755801982075045708875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 58 (v := 9478168464944690922571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 119 (v := 11839351706379513529419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 140 (v := 14200534947814336136267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 70 (v := 28367634396423271777355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 161 (v := 30728817637858094384203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 191 (v := 33090000879292916991051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 144 (v := 37812367362162562204747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 105 (v := 40173550603597384811595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 81 (v := 42534733845032207418443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 164 (v := 47257100327901852632139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 179 (v := 49618283569336675238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 42 (v := 51979466810771497845835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 150 (v := 66146566259380433486923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 116 (v := 68507749500815256093771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 7 (v := 70868932742250078700619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 19 (v := 75591299225119723914315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 35 (v := 77952482466554546521163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 182 (v := 80313665707989369128011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 75 (v := 85036032190859014341707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 45 (v := 87397215432293836948555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 1 (v := 89758398673728659555403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 91 (v := 103925498122337595196491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 12 (v := 106286681363772417803339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 55 (v := 108647864605207240410187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 182 (v := 113370231088076885623883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 48 (v := 115731414329511708230731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 134 (v := 118092597570946530837579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 85 (v := 122814964053816176051275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 75 (v := 125176147295250998658123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 32 (v := 127537330536685821264971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 47 (v := 141704429985294756906059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 182 (v := 151149162951034047333451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 5 (v := 155871529433903692547147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 69 (v := 226707026676948370752587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 122 (v := 231429393159818015966283) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1504, [(11, 12)]), (1632, [(11, 12)]), (1760, [(11, 12)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(11, 12)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 33435499205400495179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33435499205400495179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33435499205400495179 keys moves eq walked)
end CedarLeaf5x21
namespace CedarLeaf5x22
def keys : List Nat := [35741342214614189131, 2396924583649436795979, 7119291066519082009675, 9480474307953904616523, 11841657549388727223371, 16564024032258372437067, 28369940239432485471307, 30731123480867308078155, 35453489963736953291851, 37814673205171775898699, 40175856446606598505547, 44898222929476243719243, 47259406170911066326091, 49620589412345888932939, 54342955895215534146635, 66148872102389647180875, 68510055343824469787723, 75593605068128937608267, 77954788309563760215115, 82677154792433405428811, 85038338033868228035659, 87399521275303050642507, 92121887758172695856203, 103927803965346808890443, 106288987206781631497291, 113372536931086099317835, 115733720172520921924683, 120456086655390567138379, 122817269896825389745227, 125178453138260212352075, 141706735828303970600011, 151151468794043261027403, 226709332519957584446539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 151 (v := 35741342214614189131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 181 (v := 2396924583649436795979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 109 (v := 7119291066519082009675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 72 (v := 9480474307953904616523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 126 (v := 11841657549388727223371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 95 (v := 16564024032258372437067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 83 (v := 28369940239432485471307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 168 (v := 30731123480867308078155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 62 (v := 35453489963736953291851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 161 (v := 37814673205171775898699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 114 (v := 40175856446606598505547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 127 (v := 44898222929476243719243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 176 (v := 47259406170911066326091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 185 (v := 49620589412345888932939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 133 (v := 54342955895215534146635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 161 (v := 66148872102389647180875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 121 (v := 68510055343824469787723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 36 (v := 75593605068128937608267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 37 (v := 77954788309563760215115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 178 (v := 82677154792433405428811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 87 (v := 85038338033868228035659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 47 (v := 87399521275303050642507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 0 (v := 92121887758172695856203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 103 (v := 103927803965346808890443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 14 (v := 106288987206781631497291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 191 (v := 113372536931086099317835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 49 (v := 115733720172520921924683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 124 (v := 120456086655390567138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 92 (v := 122817269896825389745227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 76 (v := 125178453138260212352075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 54 (v := 141706735828303970600011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 6 (v := 151151468794043261027403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 83 (v := 226709332519957584446539) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (448, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1472, [(5, 6)]), (1600, [(5, 6)]), (1728, [(5, 6)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 35741342214614189131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35741342214614189131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35741342214614189131 keys moves eq walked)
end CedarLeaf5x22
namespace CedarLeaf5x23
def keys : List Nat := [55629238169082299467, 645925048527787951179, 1236220858886493602891, 2416812479603904906315, 7139178962473550120011, 9500362203908372726859, 10680953824625784030283, 11861545445343195333707, 16583911928212840547403, 28389828135386953581643, 29570419756104364885067, 30751011376821776188491, 35473377859691421402187, 37834561101126244009035, 38424856911484949660747, 40195744342561066615883, 44918110825430711829579, 47279294066865534436427, 49640477308300357043275, 54362843791170002256971, 66168759998344115291211, 68529943239778937898059, 73252309722648583111755, 113392424827040567428171, 113982720637399273079883, 115753608068475390035019, 120475974551345035248715, 122837157792779857855563, 125198341034214680462411, 129920707517084325676107, 141726623724258438710347, 144087806965693261317195, 151171356689997729137739, 152351948310715140441163, 153532539931432551744587, 158254906414302196958283, 160616089655737019565131, 161796681276454430868555, 162977272897171842171979, 167699639380041487385675, 179505555587215600419915, 180686147207933011723339, 181866738828650423026763, 186589105311520068240459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 27 (v := 55629238169082299467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 10 (v := 645925048527787951179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 173 (v := 1236220858886493602891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 20 (v := 2416812479603904906315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 62 (v := 7139178962473550120011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 143 (v := 9500362203908372726859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 155 (v := 10680953824625784030283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 82 (v := 11861545445343195333707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 150 (v := 16583911928212840547403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 102 (v := 28389828135386953581643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 70 (v := 29570419756104364885067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 62 (v := 30751011376821776188491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 88 (v := 35473377859691421402187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 94 (v := 37834561101126244009035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 134 (v := 38424856911484949660747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 30 (v := 40195744342561066615883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 3 (v := 44918110825430711829579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 155 (v := 47279294066865534436427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 69 (v := 49640477308300357043275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 158 (v := 54362843791170002256971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 38 (v := 66168759998344115291211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 148 (v := 68529943239778937898059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 21 (v := 73252309722648583111755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 20 (v := 113392424827040567428171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 106 (v := 113982720637399273079883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 74 (v := 115753608068475390035019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 129 (v := 120475974551345035248715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 189 (v := 122837157792779857855563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 85 (v := 125198341034214680462411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 87 (v := 129920707517084325676107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 99 (v := 141726623724258438710347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 137 (v := 144087806965693261317195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 55 (v := 151171356689997729137739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 83 (v := 152351948310715140441163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 113 (v := 153532539931432551744587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 108 (v := 158254906414302196958283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 38 (v := 160616089655737019565131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 15 (v := 161796681276454430868555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 159 (v := 162977272897171842171979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 182 (v := 167699639380041487385675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 188 (v := 179505555587215600419915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 90 (v := 180686147207933011723339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 54 (v := 181866738828650423026763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 150 (v := 186589105311520068240459) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 9), (8, 10), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 9), (8, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 9), (8, 10), (11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 9), (8, 10), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (432, [(3, 4), (7, 9), (8, 10), (11, 12)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (552, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (616, [(11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1056, [(9, 10)]), (1064, [(11, 12)]), (1088, [(9, 10)]), (1096, [(11, 12)]), (1120, [(9, 10)]), (1128, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1576, [(11, 12)]), (1600, [(5, 6)]), (1608, [(11, 12)]), (1640, [(11, 12)]), (1728, [(5, 6)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (1984, [(5, 6)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2096, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2160, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2224, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2288, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2480, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2496, [(5, 6)]), (2512, [(5, 6)]), (2544, [(3, 4), (7, 9), (8, 10), (11, 12)])]
theorem walked : RowMask.check 55629238169082299467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55629238169082299467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55629238169082299467 keys moves eq walked)
end CedarLeaf5x23
