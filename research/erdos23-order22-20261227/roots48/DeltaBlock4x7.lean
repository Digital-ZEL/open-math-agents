import Batch001
import Batch002
import Batch003
import Batch013
import Batch014
import Batch019
import Batch020
import Batch026
import Batch029
import Batch031
import Batch040
import Batch041
import Batch047
import Batch048
import Batch054
import Batch055
import Batch057
import Batch058
import Batch071
import Batch072
import Batch079
import Batch081
import Batch082
import Batch094
import Batch095
import Batch100
import Batch101
import Batch102
import Batch110
import Batch111
import Batch112
import Batch126
import Batch127
import Batch136
import Batch137
import Batch163
import Batch164
import Batch171
import Batch172
import Batch174
import Batch175
import Batch178
import Batch179
import Batch185
import Batch186
import Batch187
import Batch190
import Batch191
import Batch195
import Batch196
import Batch199
import Batch200
import Batch201
import Batch205
import Batch206
import Batch208
import Batch211
import Batch212
import Batch220
import Batch221
import Batch230
import Batch231
import Batch242
import Batch246
import Batch247
import Batch251
import Batch254
import Batch264
import Batch265
import Batch266
import Batch270
import Batch275
import Batch276
import Batch281
import Batch282
import Batch283
import Batch290
import Batch293
import Batch294
import Batch302
import Batch303
import Batch304
import Batch309
import Batch310
import Batch311
import Batch313
import Batch314
import Batch317
import Batch319
import Batch320
import Batch322
import Batch323
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x3
def keys : List Nat := [1729685174004679755, 1182321305891415983179, 2362912926608827286603, 3543504547326238590027, 4724096168043649893451, 7085279409478472500299, 9446462650913295107147, 10627054271630706410571, 11807645892348117713995, 18891195616652585534539, 20071787237369996837963, 21252378858087408141387, 28335928582391875961931, 29516520203109287265355, 30697111823826698568779, 37780661548131166389323, 42503028031000811603019, 47225394513870456816715, 75559593411088328098891, 76740185031805739402315, 77920776652523150705739, 80281959893957973312587, 82643143135392795919435, 85004326376827618526283, 86184917997545029829707, 87365509618262441133131, 94449059342566908953675, 95629650963284320257099, 96810242584001731560523, 103893792308306199381067, 105074383929023610684491, 106254975549741021987915, 113338525274045489808459, 122783258239784780235851, 151117457137002651518027, 155839823619872296731723, 160562190102741941945419, 170006923068481232372811, 179451656034220522800203, 188896388999959813227595, 193618755482829458441291, 198341121965699103654987, 226675320862916974937163, 231397687345786620150859, 236120053828656265364555, 245564786794395555791947, 255009519760134846219339, 264454252725874136646731, 273898985691613427074123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 83 (v := 1729685174004679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 177 (v := 1182321305891415983179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 75 (v := 2362912926608827286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 79 (v := 3543504547326238590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 148 (v := 4724096168043649893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 102 (v := 7085279409478472500299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 60 (v := 9446462650913295107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 154 (v := 10627054271630706410571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 94 (v := 11807645892348117713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 65 (v := 18891195616652585534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 11 (v := 20071787237369996837963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 138 (v := 21252378858087408141387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 121 (v := 28335928582391875961931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 21 (v := 29516520203109287265355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 167 (v := 30697111823826698568779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 147 (v := 37780661548131166389323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 159 (v := 42503028031000811603019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 36 (v := 47225394513870456816715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 12 (v := 75559593411088328098891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 162 (v := 76740185031805739402315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 125 (v := 77920776652523150705739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 31 (v := 80281959893957973312587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 11 (v := 82643143135392795919435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 189 (v := 85004326376827618526283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 138 (v := 86184917997545029829707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 137 (v := 87365509618262441133131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 112 (v := 94449059342566908953675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 166 (v := 95629650963284320257099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 1 (v := 96810242584001731560523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 158 (v := 103893792308306199381067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 59 (v := 105074383929023610684491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 159 (v := 106254975549741021987915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 77 (v := 113338525274045489808459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 183 (v := 122783258239784780235851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 18 (v := 151117457137002651518027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 122 (v := 155839823619872296731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 28 (v := 160562190102741941945419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 187 (v := 170006923068481232372811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 151 (v := 179451656034220522800203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 150 (v := 188896388999959813227595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 30 (v := 193618755482829458441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 132 (v := 198341121965699103654987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 117 (v := 226675320862916974937163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 145 (v := 231397687345786620150859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 0 (v := 236120053828656265364555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 11 (v := 245564786794395555791947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 123 (v := 255009519760134846219339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 94 (v := 264454252725874136646731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 81 (v := 273898985691613427074123) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3520, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)]), (3776, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1729685174004679755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1729685174004679755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1729685174004679755 keys moves eq walked)
end DeltaLeaf4x3
namespace DeltaLeaf4x4
def keys : List Nat := [2306145926308103243, 9447039111665598530635, 18891772077404888958027, 28336505043144179385419, 37781238008883469812811, 47225970974622760240203, 75560169871840631522379, 85004902837579921949771, 94449635803319212377163, 103894368769058502804555, 113339101734797793231947, 122783834700537083659339, 151118033597754954941515, 160562766563494245368907, 170007499529233535796299, 179452232494972826223691, 188896965460712116651083, 198341698426451407078475, 226675897323669278360651, 236120630289408568788043, 245565363255147859215435, 255010096220887149642827, 264454829186626440070219, 273899562152365730497611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 143 (v := 2306145926308103243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 109 (v := 9447039111665598530635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 104 (v := 18891772077404888958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 165 (v := 28336505043144179385419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 5 (v := 37781238008883469812811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 72 (v := 47225970974622760240203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 58 (v := 75560169871840631522379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 18 (v := 85004902837579921949771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 134 (v := 94449635803319212377163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 176 (v := 103894368769058502804555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 110 (v := 113339101734797793231947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 7 (v := 122783834700537083659339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 75 (v := 151118033597754954941515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 74 (v := 160562766563494245368907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 33 (v := 170007499529233535796299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 0 (v := 179452232494972826223691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 2 (v := 188896965460712116651083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 164 (v := 198341698426451407078475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 163 (v := 226675897323669278360651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 21 (v := 236120630289408568788043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 33 (v := 245565363255147859215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 141 (v := 255010096220887149642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 124 (v := 264454829186626440070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 96 (v := 273899562152365730497611) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 2306145926308103243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2306145926308103243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2306145926308103243 keys moves eq walked)
end DeltaLeaf4x4
namespace DeltaLeaf4x5
def keys : List Nat := [3459067430914950219, 2364642308865737557067, 9448192033170205377611, 11809375274605027984459, 18892924998909495805003, 21254108240344318411851, 28337657964648786232395, 30698841206083608839243, 37782390930388076659787, 47227123896127367087179, 75561322793345238369355, 77922506034780060976203, 85006055759084528796747, 87367239000519351403595, 94450788724823819224139, 96811971966258641830987, 103895521690563109651531, 106256704931997932258379, 113340254656302400078923, 122784987622041690506315, 151119186519259561788491, 160563919484998852215883, 170008652450738142643275, 179453385416477433070667, 188898118382216723498059, 198342851347956013925451, 226677050245173885207627, 236121783210913175635019, 245566516176652466062411, 255011249142391756489803, 264455982108131046917195, 273900715073870337344587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 66 (v := 3459067430914950219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 178 (v := 2364642308865737557067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 20 (v := 9448192033170205377611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 185 (v := 11809375274605027984459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 180 (v := 18892924998909495805003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 0 (v := 21254108240344318411851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 54 (v := 28337657964648786232395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 38 (v := 30698841206083608839243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 96 (v := 37782390930388076659787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 138 (v := 47227123896127367087179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 153 (v := 75561322793345238369355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 157 (v := 77922506034780060976203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 64 (v := 85006055759084528796747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 150 (v := 87367239000519351403595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 179 (v := 94450788724823819224139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 15 (v := 96811971966258641830987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 20 (v := 103895521690563109651531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 163 (v := 106256704931997932258379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 175 (v := 113340254656302400078923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 37 (v := 122784987622041690506315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 185 (v := 151119186519259561788491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 173 (v := 160563919484998852215883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 108 (v := 170008652450738142643275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 78 (v := 179453385416477433070667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 90 (v := 188898118382216723498059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 35 (v := 198342851347956013925451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 65 (v := 226677050245173885207627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 67 (v := 236121783210913175635019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 77 (v := 245566516176652466062411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 177 (v := 255011249142391756489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 188 (v := 264455982108131046917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 126 (v := 273900715073870337344587) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 3459067430914950219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3459067430914950219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3459067430914950219 keys moves eq walked)
end DeltaLeaf4x5
namespace DeltaLeaf4x6
def keys : List Nat := [4611988935521797195, 9449344954674812224587, 18894077920414102651979, 37783543851892683506763, 75562475714849845216331, 94451941646328426071115, 113341407577807006925899, 151120339440764168635467, 170009805372242749490251, 188899271303721330345035, 226678203166678492054603, 245567669098157072909387, 264457135029635653764171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 168 (v := 4611988935521797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 112 (v := 9449344954674812224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 60 (v := 18894077920414102651979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 176 (v := 37783543851892683506763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 44 (v := 75562475714849845216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 30 (v := 94451941646328426071115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 37 (v := 113341407577807006925899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 92 (v := 151120339440764168635467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 179 (v := 170009805372242749490251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 164 (v := 188899271303721330345035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 147 (v := 226678203166678492054603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 119 (v := 245567669098157072909387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 46 (v := 264457135029635653764171) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1152, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 4611988935521797195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4611988935521797195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4611988935521797195 keys moves eq walked)
end DeltaLeaf4x6
namespace DeltaLeaf4x7
def keys : List Nat := [5188449687825220683, 1185780070405236524107, 2366371691122647827531, 4727554932557470434379, 7088738173992293041227, 9449921415427115648075, 10630513036144526951499, 11811104656861938254923, 18894654381166406075467, 20075246001883817378891, 21255837622601228682315, 28339387346905696502859, 30700570588340519109707, 37784120312644986930251, 42506486795514632143947, 47228853278384277357643, 75563052175602148639819, 76743643796319559943243, 77924235417036971246667, 80285418658471793853515, 82646601899906616460363, 85007785141341439067211, 87368968382776261674059, 94452518107080729494603, 95633109727798140798027, 96813701348515552101451, 103897251072820019921995, 106258434314254842528843, 113341984038559310349387, 122786717004298600776779, 151120915901516472058955, 153482099142951294665803, 155843282384386117272651, 158204465625820939879499, 170010381832995052913739, 172371565074429875520587, 188899847764473633768523, 226678779627430795478091, 229039962868865618084939, 231401146110300440691787, 233762329351735263298635, 245568245558909376332875, 247929428800344198939723, 264457711490387957187659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 47 (v := 5188449687825220683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 171 (v := 1185780070405236524107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 96 (v := 2366371691122647827531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 26 (v := 4727554932557470434379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 107 (v := 7088738173992293041227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 151 (v := 9449921415427115648075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 63 (v := 10630513036144526951499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 82 (v := 11811104656861938254923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 128 (v := 18894654381166406075467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 109 (v := 20075246001883817378891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 72 (v := 21255837622601228682315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 140 (v := 28339387346905696502859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 97 (v := 30700570588340519109707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 48 (v := 37784120312644986930251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 146 (v := 42506486795514632143947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 19 (v := 47228853278384277357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 103 (v := 75563052175602148639819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 90 (v := 76743643796319559943243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 4 (v := 77924235417036971246667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 26 (v := 80285418658471793853515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 58 (v := 82646601899906616460363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 113 (v := 85007785141341439067211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 167 (v := 87368968382776261674059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 60 (v := 94452518107080729494603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 22 (v := 95633109727798140798027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 37 (v := 96813701348515552101451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 53 (v := 103897251072820019921995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 172 (v := 106258434314254842528843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 75 (v := 113341984038559310349387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 69 (v := 122786717004298600776779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 161 (v := 151120915901516472058955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 117 (v := 153482099142951294665803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 7 (v := 155843282384386117272651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 102 (v := 158204465625820939879499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 54 (v := 170010381832995052913739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 173 (v := 172371565074429875520587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 34 (v := 188899847764473633768523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 13 (v := 226678779627430795478091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 86 (v := 229039962868865618084939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 13 (v := 231401146110300440691787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 49 (v := 233762329351735263298635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 149 (v := 245568245558909376332875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 41 (v := 247929428800344198939723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 79 (v := 264457711490387957187659) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3424, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)])]
theorem walked : RowMask.check 5188449687825220683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5188449687825220683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5188449687825220683 keys moves eq walked)
end DeltaLeaf4x7
