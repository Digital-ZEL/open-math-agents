import Batch009
import Batch012
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch034
import Batch036
import Batch039
import Batch043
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
import Batch117
import Batch119
import Batch124
import Batch125
import Batch130
import Batch131
import Batch134
import Batch139
import Batch140
import Batch144
import Batch146
import Batch147
import Batch157
import Batch159
import Batch161
import Batch162
import Batch169
import Batch173
import Batch182
import Batch184
import Batch189
import Batch191
import Batch194
import Batch207
import Batch208
import Batch210
import Batch215
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch237
import Batch239
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch277
import Batch279
import Batch280
import Batch285
import Batch286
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
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x34
def keys : List Nat := [37471428158966236235, 1218063048876377539659, 2398654669593788843083, 4759837911028611449931, 9482204393898256663627, 14204570876767901877323, 28371670325376837518411, 33094036808246482732107, 37816403291116127945803, 40177586532550950552651, 42538769773985773159499, 47261136256855418373195, 51983502739725063586891, 66150602188333999227979, 70872968671203644441675, 75595335154073289655371, 76775926774790700958795, 80317701636942934869067, 85040068119812580082763, 89762434602682225296459, 103929534051291160937547, 108651900534160806151243, 113374267017030451364939, 118096633499900096578635, 122818999982769741792331, 127541366465639387006027, 141708465914248322647115, 146430832397117967860811, 151153198879987613074507, 153514382121422435681355, 155875565362857258288203, 160597931845726903501899, 165320298328596548715595, 179487397777205484356683, 184209764260075129570379, 188932130742944774784075, 191293313984379597390923, 193654497225814419997771, 198376863708684065211467, 203099230191553710425163, 217266329640162646066251, 221988696123032291279947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 27 (v := 37471428158966236235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 31 (v := 1218063048876377539659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 10 (v := 2398654669593788843083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 121 (v := 4759837911028611449931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 90 (v := 9482204393898256663627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 163 (v := 14204570876767901877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 99 (v := 28371670325376837518411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 22 (v := 33094036808246482732107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 179 (v := 37816403291116127945803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 127 (v := 40177586532550950552651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 110 (v := 42538769773985773159499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 189 (v := 47261136256855418373195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 59 (v := 51983502739725063586891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 171 (v := 66150602188333999227979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 26 (v := 70872968671203644441675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 85 (v := 75595335154073289655371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 146 (v := 76775926774790700958795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 21 (v := 80317701636942934869067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 104 (v := 85040068119812580082763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 20 (v := 89762434602682225296459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 118 (v := 103929534051291160937547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 74 (v := 108651900534160806151243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 12 (v := 113374267017030451364939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 152 (v := 118096633499900096578635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 104 (v := 122818999982769741792331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 45 (v := 127541366465639387006027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 63 (v := 141708465914248322647115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 94 (v := 146430832397117967860811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 72 (v := 151153198879987613074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 2 (v := 153514382121422435681355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 26 (v := 155875565362857258288203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 71 (v := 160597931845726903501899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 129 (v := 165320298328596548715595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 97 (v := 179487397777205484356683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 60 (v := 184209764260075129570379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 187 (v := 188932130742944774784075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 174 (v := 191293313984379597390923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 113 (v := 193654497225814419997771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 44 (v := 198376863708684065211467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 33 (v := 203099230191553710425163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 156 (v := 217266329640162646066251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 111 (v := 221988696123032291279947) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(2, 3), (4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(2, 3), (4, 5), (9, 10), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(2, 3), (4, 5), (9, 10), (11, 12)]), (672, [(2, 3), (4, 5), (9, 10), (11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10), (11, 12)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(11, 12)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2144, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2208, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2272, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2464, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2528, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2656, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2720, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2784, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (2976, [(2, 3), (4, 5), (9, 10), (11, 12)]), (3040, [(2, 3), (4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 37471428158966236235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37471428158966236235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37471428158966236235 keys moves eq walked)
end FjordLeaf2x34
namespace FjordLeaf2x35
def keys : List Nat := [37615543347042092107, 627911353705747743819, 1218207164064453395531, 1808502974423159047243, 2398798784781864698955, 2989094595140570350667, 3579390405499276002379, 4759982026216687305803, 5350277836575392957515, 5940573646934098609227, 6530869457292804260939, 7121165267651509912651, 8301756888368921216075, 9482348509086332519499, 10662940129803743822923, 11843531750521155126347, 13024123371238566429771, 14204714991955977733195, 15385306612673389036619, 16565898233390800340043, 17746489854108211643467, 28371814440564913374283, 29552406061282324677707, 30732997681999735981131, 31913589302717147284555, 33094180923434558587979, 34274772544151969891403, 35455364164869381194827, 36635955785586792498251, 37816547406304203801675, 38406843216662909453387, 40177730647739026408523, 40768026458097732060235, 42538913889173849015371, 43129209699532554667083, 44900097130608671622219, 47261280372043494229067, 49622463613478316835915, 51983646854913139442763, 54344830096347962049611, 66150746303522075083851, 68511929544956897690699, 70873112786391720297547, 73234296027826542904395, 75595479269261365511243, 76776070889978776814667, 80317845752131010724939, 81498437372848422028363, 85040212235000655938635, 86220803855718067242059, 89762578717870301152331, 90943170338587712455755, 103929678166479236793419, 105110269787196648096843, 108652044649348882007115, 109832636270066293310539, 113374411132218527220811, 118096777615088172434507, 122819144097957817648203, 127541510580827462861899, 141708610029436398502987, 146430976512306043716683, 151153342995175688930379, 151743638805534394582091, 153514526236610511537227, 154104822046969217188939, 155875709478045334144075, 156466005288404039795787, 158236892719480156750923, 160598075960914979357771, 162959259202349801964619, 165320442443784624571467, 167681625685219447178315, 179487541892393560212555, 181848725133828382819403, 184209908375263205426251, 186571091616698028033099, 188932274858132850639947, 189522570668491556291659, 191293458099567673246795, 191883753909926378898507, 193654641341002495853643, 194244937151361201505355, 196015824582437318460491, 198377007823872141067339, 200738191065306963674187, 203099374306741786281035, 205460557548176608887883, 217266473755350721922123, 219627656996785544528971, 221988840238220367135819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 53 (v := 37615543347042092107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 183 (v := 627911353705747743819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 55 (v := 1218207164064453395531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 55 (v := 1808502974423159047243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 36 (v := 2398798784781864698955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 164 (v := 2989094595140570350667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 68 (v := 3579390405499276002379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 145 (v := 4759982026216687305803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 126 (v := 5350277836575392957515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 38 (v := 5940573646934098609227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 156 (v := 6530869457292804260939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 147 (v := 7121165267651509912651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 46 (v := 8301756888368921216075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 110 (v := 9482348509086332519499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 91 (v := 10662940129803743822923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 156 (v := 11843531750521155126347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 148 (v := 13024123371238566429771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 177 (v := 14204714991955977733195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 104 (v := 15385306612673389036619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 115 (v := 16565898233390800340043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 85 (v := 17746489854108211643467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 115 (v := 28371814440564913374283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 28 (v := 29552406061282324677707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 186 (v := 30732997681999735981131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 27 (v := 31913589302717147284555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 28 (v := 33094180923434558587979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 26 (v := 34274772544151969891403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 72 (v := 35455364164869381194827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 155 (v := 36635955785586792498251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 10 (v := 37816547406304203801675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 120 (v := 38406843216662909453387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 143 (v := 40177730647739026408523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 84 (v := 40768026458097732060235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 131 (v := 42538913889173849015371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 154 (v := 43129209699532554667083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 150 (v := 44900097130608671622219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 10 (v := 47261280372043494229067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 11 (v := 49622463613478316835915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 62 (v := 51983646854913139442763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 142 (v := 54344830096347962049611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 176 (v := 66150746303522075083851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 129 (v := 68511929544956897690699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 29 (v := 70873112786391720297547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 14 (v := 73234296027826542904395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 98 (v := 75595479269261365511243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 158 (v := 76776070889978776814667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 33 (v := 80317845752131010724939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 100 (v := 81498437372848422028363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 110 (v := 85040212235000655938635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 60 (v := 86220803855718067242059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 24 (v := 89762578717870301152331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 112 (v := 90943170338587712455755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 121 (v := 103929678166479236793419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 117 (v := 105110269787196648096843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 76 (v := 108652044649348882007115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 141 (v := 109832636270066293310539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 23 (v := 113374411132218527220811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 162 (v := 118096777615088172434507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 107 (v := 122819144097957817648203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 46 (v := 127541510580827462861899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 65 (v := 141708610029436398502987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 96 (v := 146430976512306043716683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 97 (v := 151153342995175688930379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 179 (v := 151743638805534394582091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 27 (v := 153514526236610511537227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 147 (v := 154104822046969217188939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 49 (v := 155875709478045334144075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 172 (v := 156466005288404039795787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 82 (v := 158236892719480156750923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 86 (v := 160598075960914979357771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 113 (v := 162959259202349801964619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 140 (v := 165320442443784624571467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 173 (v := 167681625685219447178315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 108 (v := 179487541892393560212555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 38 (v := 181848725133828382819403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 64 (v := 184209908375263205426251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 148 (v := 186571091616698028033099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 18 (v := 188932274858132850639947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 85 (v := 189522570668491556291659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 189 (v := 191293458099567673246795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 52 (v := 191883753909926378898507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 134 (v := 193654641341002495853643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 5 (v := 194244937151361201505355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 166 (v := 196015824582437318460491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 55 (v := 198377007823872141067339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 88 (v := 200738191065306963674187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 36 (v := 203099374306741786281035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 78 (v := 205460557548176608887883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 158 (v := 217266473755350721922123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 41 (v := 219627656996785544528971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 112 (v := 221988840238220367135819) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2152, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2664, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 37615543347042092107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37615543347042092107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37615543347042092107 keys moves eq walked)
end FjordLeaf2x35
