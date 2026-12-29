import Batch004
import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch042
import Batch049
import Batch050
import Batch059
import Batch074
import Batch083
import Batch113
import Batch114
import Batch122
import Batch123
import Batch128
import Batch133
import Batch165
import Batch166
import Batch173
import Batch175
import Batch177
import Batch179
import Batch180
import Batch184
import Batch185
import Batch197
import Batch201
import Batch213
import Batch217
import Batch218
import Batch220
import Batch233
import Batch243
import Batch247
import Batch255
import Batch256
import Batch260
import Batch284
import Batch288
import Batch291
import Batch305
import Batch309
import Batch311
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x14
def keys : List Nat := [10381106655235867723, 2371564348090058474571, 4732747589524881081419, 9455114072394526295115, 18899847038133816722507, 21261030279568639329355, 37789312969612397577291, 40150496211047220184139, 42511679452482042790987, 75568244832569559286859, 77929428074004381893707, 80290611315439204500555, 94457710764048140141643, 113347176695526720996427, 115708359936961543603275, 118069543178396366210123, 151126108558483882705995, 155848475041353527919691, 188905040421441044415563, 193627406904310689629259, 226683972284398206125131, 231406338767267851338827, 264462904147355367834699, 269185270630225013048395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 162 (v := 10381106655235867723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 117 (v := 2371564348090058474571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 17 (v := 4732747589524881081419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 127 (v := 9455114072394526295115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 11 (v := 18899847038133816722507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 51 (v := 21261030279568639329355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 123 (v := 37789312969612397577291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 191 (v := 40150496211047220184139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 116 (v := 42511679452482042790987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 163 (v := 75568244832569559286859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 89 (v := 77929428074004381893707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 181 (v := 80290611315439204500555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 13 (v := 94457710764048140141643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 58 (v := 113347176695526720996427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 16 (v := 115708359936961543603275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 173 (v := 118069543178396366210123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 69 (v := 151126108558483882705995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 148 (v := 155848475041353527919691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 103 (v := 188905040421441044415563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 19 (v := 193627406904310689629259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 64 (v := 226683972284398206125131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 129 (v := 231406338767267851338827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 35 (v := 264462904147355367834699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 182 (v := 269185270630225013048395) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(11, 12)]), (320, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1344, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1376, [(11, 12)]), (1632, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)])]
theorem walked : RowMask.check 10381106655235867723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10381106655235867723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10381106655235867723 keys moves eq walked)
end CedarLeaf3x14
namespace CedarLeaf3x15
def keys : List Nat := [10957567407539291211, 1191549188124950594635, 2372140808842361898059, 3552732429559773201483, 4733324050277184504907, 5913915670994595808331, 7094507291712007111755, 9455690533146829718603, 11816873774581652325451, 18900423498886120145995, 21261606740320942752843, 37789889430364701000779, 40151072671799523607627, 42512255913234346214475, 44873439154669168821323, 75568821293321862710347, 76749412914039274013771, 77930004534756685317195, 79110596155474096620619, 80291187776191507924043, 81471779396908919227467, 82652371017626330530891, 94458287224800443565131, 96819470466235266171979, 113347753156279024419915, 115708936397713847026763, 118070119639148669633611, 120431302880583492240459, 151126685019236186129483, 155849051502105831343179, 160571417984975476556875, 188905616882193347839051, 193627983365062993052747, 226684548745150509548619, 231406915228020154762315, 264463480608107671258187, 269185847090977316471883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 16 (v := 10957567407539291211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 147 (v := 1191549188124950594635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 160 (v := 2372140808842361898059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 107 (v := 3552732429559773201483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 56 (v := 4733324050277184504907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 73 (v := 5913915670994595808331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 46 (v := 7094507291712007111755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 164 (v := 9455690533146829718603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 42 (v := 11816873774581652325451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 44 (v := 18900423498886120145995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 84 (v := 21261606740320942752843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 164 (v := 37789889430364701000779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 24 (v := 40151072671799523607627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 151 (v := 42512255913234346214475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 166 (v := 44873439154669168821323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 8 (v := 75568821293321862710347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 1 (v := 76749412914039274013771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 106 (v := 77930004534756685317195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 28 (v := 79110596155474096620619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 21 (v := 80291187776191507924043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 19 (v := 81471779396908919227467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 105 (v := 82652371017626330530891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 33 (v := 94458287224800443565131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 93 (v := 96819470466235266171979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 83 (v := 113347753156279024419915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 21 (v := 115708936397713847026763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 189 (v := 118070119639148669633611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 114 (v := 120431302880583492240459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 112 (v := 151126685019236186129483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 186 (v := 155849051502105831343179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 158 (v := 160571417984975476556875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 139 (v := 188905616882193347839051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 50 (v := 193627983365062993052747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 99 (v := 226684548745150509548619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 160 (v := 231406915228020154762315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 55 (v := 264463480608107671258187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 1 (v := 269185847090977316471883) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (304, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (320, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (336, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (352, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1136, [(11, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1360, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1376, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1392, [(11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)])]
theorem walked : RowMask.check 10957567407539291211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10957567407539291211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10957567407539291211 keys moves eq walked)
end CedarLeaf3x15
namespace CedarLeaf3x16
def keys : List Nat := [11534028159842714699, 9456266993899133142091, 37790465891117004424267, 75569397754074166133835, 113348329617031327843403, 151127261479988489552971, 188906193342945651262539, 226685125205902812972107, 264464057068859974681675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 43 (v := 11534028159842714699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 185 (v := 9456266993899133142091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 187 (v := 37790465891117004424267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 29 (v := 75569397754074166133835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 100 (v := 113348329617031327843403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 137 (v := 151127261479988489552971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 158 (v := 188906193342945651262539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 120 (v := 226685125205902812972107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 69 (v := 264464057068859974681675) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1344, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)])]
theorem walked : RowMask.check 11534028159842714699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11534028159842714699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11534028159842714699 keys moves eq walked)
end CedarLeaf3x16
namespace CedarLeaf3x17
def keys : List Nat := [12110488912146138187, 1192702109629557441611, 2373293730346968745035, 9456843454651436565579, 11818026696086259172427, 37791042351869307847755, 40152225593304130454603, 75569974214826469557323, 76750565835543880860747, 77931157456261292164171, 113348906077783631266891, 115710089319218453873739, 151127837940740792976459, 153489021182175615583307, 160572570906480083403851, 162933754147914906010699, 188906769803697954686027, 191267953045132777292875, 226685701666655116395595, 229046884908089939002443, 264464633529612278105163, 266825816771047100712011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 76 (v := 12110488912146138187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 168 (v := 1192702109629557441611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 182 (v := 2373293730346968745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 23 (v := 9456843454651436565579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 61 (v := 11818026696086259172427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 26 (v := 37791042351869307847755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 35 (v := 40152225593304130454603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 57 (v := 75569974214826469557323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 18 (v := 76750565835543880860747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 114 (v := 77931157456261292164171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 123 (v := 113348906077783631266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 23 (v := 115710089319218453873739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 170 (v := 151127837940740792976459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 36 (v := 153489021182175615583307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 15 (v := 160572570906480083403851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 20 (v := 162933754147914906010699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 189 (v := 188906769803697954686027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 135 (v := 191267953045132777292875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 148 (v := 226685701666655116395595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 133 (v := 229046884908089939002443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 91 (v := 264464633529612278105163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 28 (v := 266825816771047100712011) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1072, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1136, [(11, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1312, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 12110488912146138187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12110488912146138187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12110488912146138187 keys moves eq walked)
end CedarLeaf3x17
