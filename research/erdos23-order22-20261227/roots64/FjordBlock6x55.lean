import Batch008
import Batch009
import Batch012
import Batch017
import Batch018
import Batch023
import Batch025
import Batch028
import Batch034
import Batch036
import Batch039
import Batch043
import Batch044
import Batch046
import Batch052
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch098
import Batch101
import Batch103
import Batch105
import Batch107
import Batch108
import Batch109
import Batch116
import Batch119
import Batch124
import Batch125
import Batch130
import Batch131
import Batch134
import Batch135
import Batch139
import Batch143
import Batch146
import Batch147
import Batch157
import Batch159
import Batch161
import Batch162
import Batch169
import Batch171
import Batch182
import Batch183
import Batch189
import Batch194
import Batch207
import Batch210
import Batch214
import Batch215
import Batch216
import Batch219
import Batch220
import Batch222
import Batch224
import Batch227
import Batch228
import Batch237
import Batch239
import Batch241
import Batch243
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch277
import Batch278
import Batch279
import Batch280
import Batch285
import Batch287
import Batch288
import Batch289
import Batch291
import Batch292
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x52
def keys : List Nat := [34589405872425829451, 4756955888742071043147, 9479322371611716256843, 14201688854481361470539, 28368788303090297111627, 33091154785959942325323, 37813521268829587539019, 42535887751699232752715, 47258254234568877966411, 51980620717438523180107, 66147720166047458821195, 70870086648917104034891, 75592453131786749248587, 80314819614656394462283, 85037186097526039675979, 89759552580395684889675, 103926652029004620530763, 108649018511874265744459, 113371384994743910958155, 118093751477613556171851, 122816117960483201385547, 127538484443352846599243, 141705583891961782240331, 151150316857701072667723, 226708180583615396086859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 145 (v := 34589405872425829451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 98 (v := 4756955888742071043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 68 (v := 9479322371611716256843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 148 (v := 14201688854481361470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 79 (v := 28368788303090297111627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 7 (v := 33091154785959942325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 155 (v := 37813521268829587539019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 91 (v := 42535887751699232752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 172 (v := 47258254234568877966411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 49 (v := 51980620717438523180107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 157 (v := 66147720166047458821195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 14 (v := 70870086648917104034891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 30 (v := 75592453131786749248587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 0 (v := 80314819614656394462283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 83 (v := 85037186097526039675979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 8 (v := 89759552580395684889675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 99 (v := 103926652029004620530763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 62 (v := 108649018511874265744459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 188 (v := 113371384994743910958155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 140 (v := 118093751477613556171851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 90 (v := 122816117960483201385547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 37 (v := 127538484443352846599243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 52 (v := 141705583891961782240331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 1 (v := 151150316857701072667723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 78 (v := 226708180583615396086859) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 34589405872425829451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34589405872425829451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34589405872425829451 keys moves eq walked)
end FjordLeaf6x52
namespace FjordLeaf6x53
def keys : List Nat := [35742327377032676427, 2396925568811855283275, 4758108810246677890123, 7119292051681500496971, 9480475293116323103819, 11841658534551145710667, 14202841775985968317515, 16564025017420790924363, 28369941224594903958603, 30731124466029726565451, 33092307707464549172299, 35453490948899371779147, 37814674190334194385995, 40175857431769016992843, 42537040673203839599691, 44898223914638662206539, 47259407156073484813387, 49620590397508307420235, 51981773638943130027083, 54342956880377952633931, 66148873087552065668171, 68510056328986888275019, 70871239570421710881867, 75593606053291356095563, 80315972536161001309259, 85038339019030646522955, 89760705501900291736651, 103927804950509227377739, 108650171433378872591435, 113372537916248517805131, 118094904399118163018827, 122817270881987808232523, 127539637364857453446219, 141706736813466389087307, 151151469779205679514699, 226709333505120002933835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 153 (v := 35742327377032676427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 183 (v := 2396925568811855283275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 103 (v := 4758108810246677890123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 111 (v := 7119292051681500496971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 73 (v := 9480475293116323103819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 127 (v := 11841658534551145710667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 152 (v := 14202841775985968317515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 97 (v := 16564025017420790924363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 84 (v := 28369941224594903958603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 169 (v := 30731124466029726565451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 11 (v := 33092307707464549172299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 63 (v := 35453490948899371779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 162 (v := 37814674190334194385995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 115 (v := 40175857431769016992843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 96 (v := 42537040673203839599691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 128 (v := 44898223914638662206539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 177 (v := 47259407156073484813387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 186 (v := 49620590397508307420235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 53 (v := 51981773638943130027083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 134 (v := 54342956880377952633931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 162 (v := 66148873087552065668171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 122 (v := 68510056328986888275019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 18 (v := 70871239570421710881867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 38 (v := 75593606053291356095563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 5 (v := 80315972536161001309259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 88 (v := 85038339019030646522955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 12 (v := 89760705501900291736651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 104 (v := 103927804950509227377739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 66 (v := 108650171433378872591435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 0 (v := 113372537916248517805131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 142 (v := 118094904399118163018827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 93 (v := 122817270881987808232523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 39 (v := 127539637364857453446219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 55 (v := 141706736813466389087307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 8 (v := 151151469779205679514699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 85 (v := 226709333505120002933835) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 35742327377032676427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35742327377032676427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35742327377032676427 keys moves eq walked)
end FjordLeaf6x53
namespace FjordLeaf6x54
def keys : List Nat := [36895248881639523403, 75594758974795962942539, 151152622700710286361675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 169 (v := 36895248881639523403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 54 (v := 75594758974795962942539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 22 (v := 151152622700710286361675) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36895248881639523403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36895248881639523403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36895248881639523403 keys moves eq walked)
end FjordLeaf6x54
namespace FjordLeaf6x55
def keys : List Nat := [37039364069715379275, 627335174428421030987, 1217630984787126682699, 1807926795145832334411, 2398222605504537986123, 2988518415863243637835, 3578814226221949289547, 4169110036580654941259, 4759405846939360592971, 5349701657298066244683, 5939997467656771896395, 6530293278015477548107, 7120589088374183199819, 7710884898732888851531, 8301180709091594503243, 9481772329809005806667, 10662363950526417110091, 11842955571243828413515, 13023547191961239716939, 14204138812678651020363, 15384730433396062323787, 16565322054113473627211, 17745913674830884930635, 28371238261287586661451, 29551829882004997964875, 30732421502722409268299, 31913013123439820571723, 33093604744157231875147, 34274196364874643178571, 35454787985592054481995, 36635379606309465785419, 37815971227026877088843, 38406267037385582740555, 40177154468461699695691, 40767450278820405347403, 42538337709896522302539, 43128633520255227954251, 44899520951331344909387, 45489816761690050561099, 47260704192766167516235, 49621887434200990123083, 51983070675635812729931, 54344253917070635336779, 66150170124244748371019, 68511353365679570977867, 70872536607114393584715, 73233719848549216191563, 75594903089984038798411, 76185198900342744450123, 80317269572853684012107, 80907565383212389663819, 85039636055723329225803, 89762002538592974439499, 103929101987201910080587, 108651468470071555294283, 113373834952941200507979, 113964130763299906159691, 118096201435810845721675, 118686497246169551373387, 122818567918680490935371, 127540934401550136149067, 141708033850159071790155, 146430400333028717003851, 151152766815898362217547, 151743062626257067869259, 152333358436615773520971, 152923654246974479172683, 153513950057333184824395, 154104245867691890476107, 154694541678050596127819, 155284837488409301779531, 155875133298768007431243, 156465429109126713082955, 157055724919485418734667, 157646020729844124386379, 158236316540202830038091, 158826612350561535689803, 159416908160920241341515, 160597499781637652644939, 161778091402355063948363, 162958683023072475251787, 164139274643789886555211, 165319866264507297858635, 166500457885224709162059, 167681049505942120465483, 168861641126659531768907, 179486965713116233499723, 180667557333833644803147, 181848148954551056106571, 183028740575268467409995, 184209332195985878713419, 185389923816703290016843, 186570515437420701320267, 187751107058138112623691, 188931698678855523927115, 189521994489214229578827, 191292881920290346533963, 191883177730649052185675, 193654065161725169140811, 194244360972083874792523, 196015248403159991747659, 196605544213518697399371, 198376431644594814354507, 200737614886029636961355, 203098798127464459568203, 205459981368899282175051, 217265897576073395209291, 219627080817508217816139, 221988264058943040422987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 14 (v := 37039364069715379275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 176 (v := 627335174428421030987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 18 (v := 1217630984787126682699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 53 (v := 1807926795145832334411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 190 (v := 2398222605504537986123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 162 (v := 2988518415863243637835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 62 (v := 3578814226221949289547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 140 (v := 4169110036580654941259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 109 (v := 4759405846939360592971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 124 (v := 5349701657298066244683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 33 (v := 5939997467656771896395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 154 (v := 6530293278015477548107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 118 (v := 7120589088374183199819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 142 (v := 7710884898732888851531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 41 (v := 8301180709091594503243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 79 (v := 9481772329809005806667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 87 (v := 10662363950526417110091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 133 (v := 11842955571243828413515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 144 (v := 13023547191961239716939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 156 (v := 14204138812678651020363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 100 (v := 15384730433396062323787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 103 (v := 16565322054113473627211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 82 (v := 17745913674830884930635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 90 (v := 28371238261287586661451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 24 (v := 29551829882004997964875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 174 (v := 30732421502722409268299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 23 (v := 31913013123439820571723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 15 (v := 33093604744157231875147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 22 (v := 34274196364874643178571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 67 (v := 35454787985592054481995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 152 (v := 36635379606309465785419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 168 (v := 37815971227026877088843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 119 (v := 38406267037385582740555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 120 (v := 40177154468461699695691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 83 (v := 40767450278820405347403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 100 (v := 42538337709896522302539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 153 (v := 43128633520255227954251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 133 (v := 44899520951331344909387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 32 (v := 45489816761690050561099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 181 (v := 47260704192766167516235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 190 (v := 49621887434200990123083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 56 (v := 51983070675635812729931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 138 (v := 54344253917070635336779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 167 (v := 66150170124244748371019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 126 (v := 68511353365679570977867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 22 (v := 70872536607114393584715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 11 (v := 73233719848549216191563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 74 (v := 75594903089984038798411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 90 (v := 76185198900342744450123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 11 (v := 80317269572853684012107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 40 (v := 80907565383212389663819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 94 (v := 85039636055723329225803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 16 (v := 89762002538592974439499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 110 (v := 103929101987201910080587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 70 (v := 108651468470071555294283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 3 (v := 113373834952941200507979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 96 (v := 113964130763299906159691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 145 (v := 118096201435810845721675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 75 (v := 118686497246169551373387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 96 (v := 122818567918680490935371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 42 (v := 127540934401550136149067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 59 (v := 141708033850159071790155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 90 (v := 146430400333028717003851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 59 (v := 151152766815898362217547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 177 (v := 151743062626257067869259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 66 (v := 152333358436615773520971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 110 (v := 152923654246974479172683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 182 (v := 153513950057333184824395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 145 (v := 154104245867691890476107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 94 (v := 154694541678050596127819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 119 (v := 155284837488409301779531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 14 (v := 155875133298768007431243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 170 (v := 156465429109126713082955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 156 (v := 157055724919485418734667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 176 (v := 157646020729844124386379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 54 (v := 158236316540202830038091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 128 (v := 158826612350561535689803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 36 (v := 159416908160920241341515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 60 (v := 160597499781637652644939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 6 (v := 161778091402355063948363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 95 (v := 162958683023072475251787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 26 (v := 164139274643789886555211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 122 (v := 165319866264507297858635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 48 (v := 166500457885224709162059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 164 (v := 167681049505942120465483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 26 (v := 168861641126659531768907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 88 (v := 179486965713116233499723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 83 (v := 180667557333833644803147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 29 (v := 181848148954551056106571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 95 (v := 183028740575268467409995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 54 (v := 184209332195985878713419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 97 (v := 185389923816703290016843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 145 (v := 186570515437420701320267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 165 (v := 187751107058138112623691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 176 (v := 188931698678855523927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 84 (v := 189521994489214229578827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 167 (v := 191292881920290346533963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 51 (v := 191883177730649052185675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 104 (v := 193654065161725169140811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 4 (v := 194244360972083874792523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 150 (v := 196015248403159991747659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 181 (v := 196605544213518697399371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 36 (v := 198376431644594814354507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 80 (v := 200737614886029636961355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 30 (v := 203098798127464459568203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 74 (v := 205459981368899282175051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 152 (v := 217265897576073395209291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 38 (v := 219627080817508217816139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 107 (v := 221988264058943040422987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1036, [(11, 12)]), (1092, [(11, 12)]), (1100, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2168, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 37039364069715379275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37039364069715379275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37039364069715379275 keys moves eq walked)
end FjordLeaf6x55
