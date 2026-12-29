import Batch003
import Batch004
import Batch020
import Batch031
import Batch072
import Batch073
import Batch082
import Batch087
import Batch112
import Batch113
import Batch122
import Batch127
import Batch148
import Batch152
import Batch153
import Batch164
import Batch165
import Batch179
import Batch212
import Batch213
import Batch218
import Batch231
import Batch232
import Batch247
import Batch266
import Batch272
import Batch282
import Batch283
import Batch284
import Batch290
import Batch298
import Batch299
import Batch303
import Batch304
import Batch311
import Batch323
import Batch325
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group08
import Group09
import Group10
import Group12
import Group13
import Group14
import Group16
import Group17
import Group18
import Group21
import Group22
import Group23
import Group24
import Group25
import Group27
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x10
def keys : List Nat := [4626605843117704267, 18894092537321698559051, 37783558468800279413835, 56673024400278860268619, 75562490331757441123403, 113341422194714602832971, 151120354057671764542539, 170009819989150345397323, 188899285920628926252107, 207788751852107507106891, 226678217783586087961675, 264457149646543249671243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 2 (v := 4626605843117704267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 85 (v := 18894092537321698559051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 6 (v := 37783558468800279413835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 110 (v := 56673024400278860268619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 63 (v := 75562490331757441123403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 56 (v := 113341422194714602832971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 117 (v := 151120354057671764542539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 12 (v := 170009819989150345397323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 186 (v := 188899285920628926252107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 18 (v := 207788751852107507106891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 166 (v := 226678217783586087961675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 64 (v := 264457149646543249671243) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4626605843117704267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4626605843117704267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4626605843117704267 keys moves eq walked)
end DeltaLeaf2x10
namespace DeltaLeaf2x11
def keys : List Nat := [4914836219269416011, 1185506456936680719435, 2366098077654092022859, 3546689698371503326283, 4727281319088914629707, 5907872939806325933131, 7088464560523737236555, 8269056181241148539979, 18894380767697850270795, 20074972388415261574219, 21255564009132672877643, 22436155629850084181067, 23616747250567495484491, 24797338871284906787915, 25977930492002318091339, 27158522112719729394763, 37783846699176431125579, 40145029940611253732427, 42506213182046076339275, 44867396423480898946123, 56673312630655011980363, 59034495872089834587211, 61395679113524657194059, 63756862354959479800907, 75562778562133592835147, 76743370182851004138571, 80285145045003238048843, 113341710425090754544715, 118064076907960399758411, 151120642288047916254283, 152301233908765327557707, 153481825529482738861131, 154662417150200150164555, 155843008770917561467979, 157023600391634972771403, 158204192012352384074827, 159384783633069795378251, 170010108219526497109067, 171190699840243908412491, 172371291460961319715915, 173551883081678731019339, 174732474702396142322763, 175913066323113553626187, 177093657943830964929611, 178274249564548376233035, 188899574151005077963851, 191260757392439900570699, 193621940633874723177547, 195983123875309545784395, 207789040082483658818635, 210150223323918481425483, 212511406565353304032331, 214872589806788126639179, 226678506013962239673419, 231400872496831884887115, 264457437876919401382987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 11 (v := 4914836219269416011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 20 (v := 1185506456936680719435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 3 (v := 2366098077654092022859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 87 (v := 3546689698371503326283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 49 (v := 4727281319088914629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 19 (v := 5907872939806325933131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 72 (v := 7088464560523737236555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 37 (v := 8269056181241148539979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 48 (v := 18894380767697850270795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 1 (v := 20074972388415261574219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 38 (v := 21255564009132672877643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 75 (v := 22436155629850084181067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 2 (v := 23616747250567495484491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 35 (v := 24797338871284906787915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 63 (v := 25977930492002318091339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 86 (v := 27158522112719729394763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 69 (v := 37783846699176431125579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 59 (v := 40145029940611253732427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 18 (v := 42506213182046076339275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 80 (v := 44867396423480898946123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 32 (v := 56673312630655011980363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 56 (v := 59034495872089834587211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 68 (v := 61395679113524657194059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 83 (v := 63756862354959479800907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 45 (v := 75562778562133592835147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 10 (v := 76743370182851004138571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 85 (v := 80285145045003238048843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 54 (v := 113341710425090754544715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 10 (v := 118064076907960399758411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 7 (v := 151120642288047916254283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 65 (v := 152301233908765327557707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 8 (v := 153481825529482738861131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 44 (v := 154662417150200150164555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 65 (v := 155843008770917561467979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 11 (v := 157023600391634972771403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 41 (v := 158204192012352384074827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 67 (v := 159384783633069795378251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 1 (v := 170010108219526497109067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 24 (v := 171190699840243908412491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 40 (v := 172371291460961319715915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 54 (v := 173551883081678731019339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 62 (v := 174732474702396142322763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 77 (v := 175913066323113553626187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 91 (v := 177093657943830964929611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 3 (v := 178274249564548376233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 57 (v := 188899574151005077963851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 0 (v := 191260757392439900570699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 20 (v := 193621940633874723177547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 50 (v := 195983123875309545784395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 82 (v := 207789040082483658818635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 87 (v := 210150223323918481425483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 89 (v := 212511406565353304032331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 92 (v := 214872589806788126639179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 5 (v := 226678506013962239673419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 68 (v := 231400872496831884887115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 50 (v := 264457437876919401382987) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(1104, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3088, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3152, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4914836219269416011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4914836219269416011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4914836219269416011 keys moves eq walked)
end DeltaLeaf2x11
namespace DeltaLeaf2x12
def keys : List Nat := [5779527347724551243, 2366962768782547158091, 4728146010217369764939, 18895245458826305406027, 21256428700261128012875, 23617611941695950619723, 37784711390304886260811, 40145894631739708867659, 42507077873174531474507, 56674177321783467115595, 59035360563218289722443, 61396543804653112329291, 75563643253262047970379, 80286009736131693184075, 113342575116219209679947, 118064941599088854893643, 151121506979176371389515, 155843873462046016603211, 170010972910654952244299, 174733339393524597457995, 188900438842133533099083, 193622805325003178312779, 207789904773612113953867, 212512271256481759167563, 226679370705090694808651, 231401737187960340022347, 264458302568047856518219, 269180669050917501731915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 95 (v := 5779527347724551243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 144 (v := 2366962768782547158091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 71 (v := 4728146010217369764939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 174 (v := 18895245458826305406027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 116 (v := 21256428700261128012875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 152 (v := 23617611941695950619723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 90 (v := 37784711390304886260811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 86 (v := 40145894631739708867659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 183 (v := 42507077873174531474507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 137 (v := 56674177321783467115595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 14 (v := 59035360563218289722443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 110 (v := 61396543804653112329291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 145 (v := 75563643253262047970379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 65 (v := 80286009736131693184075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 107 (v := 113342575116219209679947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 102 (v := 118064941599088854893643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 16 (v := 151121506979176371389515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 51 (v := 155843873462046016603211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 100 (v := 170010972910654952244299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 190 (v := 174733339393524597457995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 76 (v := 188900438842133533099083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 125 (v := 193622805325003178312779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 42 (v := 207789904773612113953867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 125 (v := 212512271256481759167563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 53 (v := 226679370705090694808651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 49 (v := 231401737187960340022347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 106 (v := 264458302568047856518219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 147 (v := 269180669050917501731915) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)]), (864, [(11, 12)])]
theorem walked : RowMask.check 5779527347724551243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5779527347724551243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5779527347724551243 keys moves eq walked)
end DeltaLeaf2x12
namespace DeltaLeaf2x13
def keys : List Nat := [6067757723876262987, 1186659378441287566411, 2367250999158698869835, 3547842619876110173259, 4728434240593521476683, 5909025861310932780107, 7089617482028344083531, 8270209102745755386955, 18895533689202457117771, 20076125309919868421195, 21256716930637279724619, 22437308551354691028043, 23617900172072102331467, 24798491792789513634891, 25979083413506924938315, 27159675034224336241739, 37784999620681037972555, 40146182862115860579403, 42507366103550683186251, 44868549344985505793099, 56674465552159618827339, 59035648793594441434187, 61396832035029264041035, 63758015276464086647883, 75563931483638199682123, 76744523104355610985547, 80286297966507844895819, 113342863346595361391691, 118065229829465006605387, 151121795209552523101259, 152302386830269934404683, 155844161692422168314955, 157024753313139579618379, 170011261141031103956043, 171191852761748515259467, 174733627623900749169739, 175914219244618160473163, 188900727072509684810827, 193623093555379330024523, 207790193003988265665611, 212512559486857910879307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 18 (v := 6067757723876262987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 27 (v := 1186659378441287566411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 10 (v := 2367250999158698869835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 94 (v := 3547842619876110173259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 56 (v := 4728434240593521476683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 25 (v := 5909025861310932780107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 79 (v := 7089617482028344083531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 43 (v := 8270209102745755386955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 55 (v := 18895533689202457117771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 8 (v := 20076125309919868421195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 45 (v := 21256716930637279724619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 82 (v := 22437308551354691028043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 8 (v := 23617900172072102331467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 41 (v := 24798491792789513634891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 69 (v := 25979083413506924938315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 90 (v := 27159675034224336241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 76 (v := 37784999620681037972555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 63 (v := 40146182862115860579403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 24 (v := 42507366103550683186251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 83 (v := 44868549344985505793099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 33 (v := 56674465552159618827339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 57 (v := 59035648793594441434187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 69 (v := 61396832035029264041035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 84 (v := 63758015276464086647883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 52 (v := 75563931483638199682123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 15 (v := 76744523104355610985547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 92 (v := 80286297966507844895819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 59 (v := 113342863346595361391691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 15 (v := 118065229829465006605387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 14 (v := 151121795209552523101259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 71 (v := 152302386830269934404683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 72 (v := 155844161692422168314955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 16 (v := 157024753313139579618379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 8 (v := 170011261141031103956043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 30 (v := 171191852761748515259467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 68 (v := 174733627623900749169739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 82 (v := 175914219244618160473163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 64 (v := 188900727072509684810827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 26 (v := 193623093555379330024523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 83 (v := 207790193003988265665611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 90 (v := 212512559486857910879307) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(1104, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 8), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12)]), (3088, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 12), (8, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6067757723876262987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6067757723876262987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6067757723876262987 keys moves eq walked)
end DeltaLeaf2x13
namespace DeltaLeaf2x14
def keys : List Nat := [9238291861545092171, 18898704223340125946955, 37788170154818706801739, 75567102017775868511307, 113346033880733030220875, 151124965743690191930443, 188903897606647353640011, 226682829469604515349579, 264461761332561677059147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 84 (v := 9238291861545092171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 147 (v := 18898704223340125946955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 49 (v := 37788170154818706801739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 94 (v := 75567102017775868511307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 14 (v := 113346033880733030220875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 186 (v := 151124965743690191930443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 31 (v := 188903897606647353640011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 188 (v := 226682829469604515349579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 189 (v := 264461761332561677059147) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(768, [(11, 12)])]
theorem walked : RowMask.check 9238291861545092171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9238291861545092171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9238291861545092171 keys moves eq walked)
end DeltaLeaf2x14
