import Batch004
import Batch015
import Batch021
import Batch027
import Batch031
import Batch032
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch073
import Batch074
import Batch079
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch113
import Batch122
import Batch123
import Batch128
import Batch133
import Batch137
import Batch142
import Batch149
import Batch152
import Batch153
import Batch165
import Batch172
import Batch179
import Batch184
import Batch213
import Batch218
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch259
import Batch260
import Batch284
import Batch288
import Batch290
import Batch291
import Batch292
import Batch294
import Batch296
import Batch305
import Batch308
import Batch311
import Batch312
import Batch324
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x15
def keys : List Nat := [9526522237696803915, 1190118142955108107339, 2370709763672519410763, 3551301384389930714187, 4731893005107342017611, 5912484625824753321035, 7093076246542164624459, 8273667867259575927883, 9454259487976987231307, 11815442729411809838155, 18898992453716277658699, 20079584074433688962123, 21260175695151100265547, 22440767315868511568971, 23621358936585922872395, 24801950557303334175819, 37788458385194858513483, 40149641626629681120331, 42510824868064503727179, 44872008109499326334027, 47233191350934148940875, 49594374592368971547723, 56677924316673439368267, 59039107558108261975115, 61400290799543084581963, 75567390248152020223051, 76747981868869431526475, 80289756731021665436747, 81470348351739076740171, 113346322111109181932619, 118068688593978827146315, 151125253974066343642187, 152305845594783754945611, 153486437215501166249035, 154667028836218577552459, 155847620456935988855883, 157028212077653400159307, 158208803698370811462731, 159389395319088222766155, 160569986939805634069579, 162931170181240456676427, 188904185837023505351755, 191265369078458327958603, 193626552319893150565451, 195987735561327973172299, 198348918802762795779147, 200710102044197618385995, 226683117699980667061323, 227863709320698078364747, 231405484182850312275019, 232586075803567723578443, 264462049562937828770891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 112 (v := 9526522237696803915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 88 (v := 1190118142955108107339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 67 (v := 2370709763672519410763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 77 (v := 3551301384389930714187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 168 (v := 4731893005107342017611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 48 (v := 5912484625824753321035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 191 (v := 7093076246542164624459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 139 (v := 8273667867259575927883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 84 (v := 9454259487976987231307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 183 (v := 11815442729411809838155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 168 (v := 18898992453716277658699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 183 (v := 20079584074433688962123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 23 (v := 21260175695151100265547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 162 (v := 22440767315868511568971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 38 (v := 23621358936585922872395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 15 (v := 24801950557303334175819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 75 (v := 37788458385194858513483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 160 (v := 40149641626629681120331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 77 (v := 42510824868064503727179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 139 (v := 44872008109499326334027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 120 (v := 47233191350934148940875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 162 (v := 49594374592368971547723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 8 (v := 56677924316673439368267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 48 (v := 59039107558108261975115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 143 (v := 61400290799543084581963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 119 (v := 75567390248152020223051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 154 (v := 76747981868869431526475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 142 (v := 80289756731021665436747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 6 (v := 81470348351739076740171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 27 (v := 113346322111109181932619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 150 (v := 118068688593978827146315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 20 (v := 151125253974066343642187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 150 (v := 152305845594783754945611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 178 (v := 153486437215501166249035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 36 (v := 154667028836218577552459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 107 (v := 155847620456935988855883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 84 (v := 157028212077653400159307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 135 (v := 158208803698370811462731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 188 (v := 159389395319088222766155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 81 (v := 160569986939805634069579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 171 (v := 162931170181240456676427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 56 (v := 188904185837023505351755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 106 (v := 191265369078458327958603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 174 (v := 193626552319893150565451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 124 (v := 195987735561327973172299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 101 (v := 198348918802762795779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 48 (v := 200710102044197618385995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 20 (v := 226683117699980667061323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 175 (v := 227863709320698078364747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 92 (v := 231405484182850312275019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 179 (v := 232586075803567723578443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 7 (v := 264462049562937828770891) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (352, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (368, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (864, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9526522237696803915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9526522237696803915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9526522237696803915 keys moves eq walked)
end DeltaLeaf2x15
namespace DeltaLeaf2x16
def keys : List Nat := [9814752613848515659, 1190406373331259819083, 2370997994048671122507, 4732181235483493729355, 7093364476918316336203, 9454547718353138943051, 11815730959787961549899, 18899280684092429370443, 20079872304809840673867, 21260463925527251977291, 23621647166962074584139, 37788746615571010225227, 40149929857005832832075, 42511113098440655438923, 44872296339875478045771, 47233479581310300652619, 49594662822745123259467, 56678212547049591080011, 59039395788484413686859, 61400579029919236293707, 75567678478528171934795, 76748270099245583238219, 80290044961397817148491, 113346610341485333644363, 118068976824354978858059, 151125542204442495353931, 153486725445877317960779, 155847908687312140567627, 158209091928746963174475, 160570275170181785781323, 162931458411616608388171, 188904474067399657063499, 191265657308834479670347, 193626840550269302277195, 195988023791704124884043, 198349207033138947490891, 200710390274573770097739, 226683405930356818773067, 231405772413226463986763, 264462337793313980482635, 269184704276183625696331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 143 (v := 9814752613848515659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 116 (v := 1190406373331259819083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 98 (v := 2370997994048671122507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 1 (v := 4732181235483493729355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 21 (v := 7093364476918316336203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 110 (v := 9454547718353138943051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 13 (v := 11815730959787961549899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 187 (v := 18899280684092429370443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 5 (v := 20079872304809840673867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 38 (v := 21260463925527251977291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 51 (v := 23621647166962074584139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 104 (v := 37788746615571010225227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 177 (v := 40149929857005832832075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 101 (v := 42511113098440655438923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 151 (v := 44872296339875478045771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 141 (v := 47233479581310300652619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 173 (v := 49594662822745123259467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 15 (v := 56678212547049591080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 52 (v := 59039395788484413686859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 147 (v := 61400579029919236293707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 147 (v := 75567678478528171934795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 175 (v := 76748270099245583238219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 166 (v := 80290044961397817148491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 48 (v := 113346610341485333644363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 166 (v := 118068976824354978858059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 50 (v := 151125542204442495353931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 16 (v := 153486725445877317960779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 132 (v := 155847908687312140567627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 157 (v := 158209091928746963174475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 107 (v := 160570275170181785781323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 1 (v := 162931458411616608388171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 84 (v := 188904474067399657063499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 123 (v := 191265657308834479670347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 4 (v := 193626840550269302277195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 135 (v := 195988023791704124884043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 122 (v := 198349207033138947490891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 59 (v := 200710390274573770097739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 48 (v := 226683405930356818773067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 115 (v := 231405772413226463986763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 25 (v := 264462337793313980482635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 175 (v := 269184704276183625696331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (864, [(0, 8), (3, 10), (4, 12), (5, 11), (6, 7), (9, 11), (11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (1104, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9814752613848515659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9814752613848515659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9814752613848515659 keys moves eq walked)
end DeltaLeaf2x16
namespace DeltaLeaf2x17
def keys : List Nat := [10391213366151939147, 2371574454800974545995, 4732757696235797152843, 9455124179105442366539, 18899857144844732793931, 21261040386279555400779, 23622223627714378007627, 37789323076323313648715, 40150506317758136255563, 42511689559192958862411, 47234056042062604076107, 56678789007801894503499, 61401155490671539717195, 75568254939280475358283, 80290621422150120571979, 113347186802237637067851, 118069553285107282281547, 151126118665194798777419, 155848485148064443991115, 160570851630934089204811, 188905050528151960486987, 193627417011021605700683, 198349783493891250914379, 226683982391109122196555, 231406348873978767410251, 264462914254066283906123, 269185280736935929119819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 177 (v := 10391213366151939147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 130 (v := 2371574454800974545995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 30 (v := 4732757696235797152843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 135 (v := 9455124179105442366539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 19 (v := 18899857144844732793931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 59 (v := 21261040386279555400779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 69 (v := 23622223627714378007627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 135 (v := 37789323076323313648715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 3 (v := 40150506317758136255563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 126 (v := 42511689559192958862411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 159 (v := 47234056042062604076107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 24 (v := 56678789007801894503499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 153 (v := 61401155490671539717195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 174 (v := 75568254939280475358283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 189 (v := 80290621422150120571979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 69 (v := 113347186802237637067851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 178 (v := 118069553285107282281547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 83 (v := 151126118665194798777419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 161 (v := 155848485148064443991115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 131 (v := 160570851630934089204811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 114 (v := 188905050528151960486987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 29 (v := 193627417011021605700683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 140 (v := 198349783493891250914379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 75 (v := 226683982391109122196555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 137 (v := 231406348873978767410251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 46 (v := 264462914254066283906123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 187 (v := 269185280736935929119819) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (928, [(11, 12)]), (960, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (992, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10391213366151939147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10391213366151939147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10391213366151939147 keys moves eq walked)
end DeltaLeaf2x17
