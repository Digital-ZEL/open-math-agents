import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch058
import Batch072
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch111
import Batch112
import Batch122
import Batch127
import Batch133
import Batch136
import Batch142
import Batch163
import Batch164
import Batch172
import Batch178
import Batch179
import Batch183
import Batch212
import Batch218
import Batch231
import Batch232
import Batch247
import Batch255
import Batch265
import Batch266
import Batch273
import Batch282
import Batch283
import Batch290
import Batch294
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
import Group17
import Group18
import Group19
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
namespace BirchLeaf6x8
def keys : List Nat := [3473701930696901707, 2364656943365519508555, 4725840184800342115403, 7087023426235164722251, 9448206667669987329099, 11809389909104809935947, 18892939633409277756491, 21254122874844100363339, 23615306116278922970187, 37782405564887858611275, 40143588806322681218123, 42504772047757503824971, 47227138530627149038667, 49588321772061971645515, 75561337427845020320843, 80283703910714665534539, 113340269290802182030411, 118062635773671827244107, 151119201153759343739979, 160563934119498634167371, 170008667085237924594763, 188898133016716505449547, 198342865982455795876939, 226677064879673667159115, 264455996742630828868683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 99 (v := 3473701930696901707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 19 (v := 2364656943365519508555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 137 (v := 4725840184800342115403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 34 (v := 7087023426235164722251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 50 (v := 9448206667669987329099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 20 (v := 11809389909104809935947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 13 (v := 18892939633409277756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 22 (v := 21254122874844100363339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 60 (v := 23615306116278922970187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 120 (v := 37782405564887858611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 11 (v := 40143588806322681218123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 77 (v := 42504772047757503824971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 156 (v := 47227138530627149038667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 82 (v := 49588321772061971645515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 178 (v := 75561337427845020320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 148 (v := 80283703910714665534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 6 (v := 113340269290802182030411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 44 (v := 118062635773671827244107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 25 (v := 151119201153759343739979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 10 (v := 160563934119498634167371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 133 (v := 170008667085237924594763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 113 (v := 188898133016716505449547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 53 (v := 198342865982455795876939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 90 (v := 226677064879673667159115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 19 (v := 264455996742630828868683) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 3473701930696901707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3473701930696901707) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3473701930696901707 keys moves eq walked)
end BirchLeaf6x8
namespace BirchLeaf6x9
def keys : List Nat := [4050162683000325195, 1184641783400411628619, 2365233404117822932043, 3545825024835234235467, 4726416645552645538891, 5907008266270056842315, 7087599886987468145739, 8268191507704879449163, 9448783128422290752587, 11809966369857113359435, 18893516094161581179979, 20074107714878992483403, 21254699335596403786827, 22435290956313815090251, 23615882577031226393675, 24796474197748637697099, 25977065818466049000523, 37782982025640162034763, 40144165267074984641611, 42505348508509807248459, 44866531749944629855307, 47227714991379452462155, 49588898232814275069003, 75561913888597323744331, 76742505509314735047755, 80284280371466968958027, 81464871992184380261451, 113340845751554485453899, 118063212234424130667595, 151119777614511647163467, 160564510580250937590859, 170009243545990228018251, 188898709477468808873035, 198343442443208099300427, 226677641340425970582603, 264456573203383132292171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 154 (v := 4050162683000325195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 131 (v := 1184641783400411628619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 63 (v := 2365233404117822932043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 174 (v := 3545825024835234235467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 181 (v := 4726416645552645538891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 157 (v := 5907008266270056842315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 76 (v := 7087599886987468145739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 83 (v := 8268191507704879449163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 98 (v := 9448783128422290752587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 61 (v := 11809966369857113359435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 50 (v := 18893516094161581179979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 83 (v := 20074107714878992483403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 47 (v := 21254699335596403786827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 110 (v := 22435290956313815090251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 83 (v := 23615882577031226393675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 153 (v := 24796474197748637697099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 57 (v := 25977065818466049000523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 163 (v := 37782982025640162034763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 39 (v := 40144165267074984641611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 112 (v := 42505348508509807248459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 70 (v := 44866531749944629855307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 190 (v := 47227714991379452462155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 106 (v := 49588898232814275069003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 31 (v := 75561913888597323744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 64 (v := 76742505509314735047755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 186 (v := 80284280371466968958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 149 (v := 81464871992184380261451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 35 (v := 113340845751554485453899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 65 (v := 118063212234424130667595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 78 (v := 151119777614511647163467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 58 (v := 160564510580250937590859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 169 (v := 170009243545990228018251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 151 (v := 188898709477468808873035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 86 (v := 198343442443208099300427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 134 (v := 226677641340425970582603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 44 (v := 264456573203383132292171) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 4050162683000325195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4050162683000325195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4050162683000325195 keys moves eq walked)
end BirchLeaf6x9
namespace BirchLeaf6x10
def keys : List Nat := [4626623435303748683, 18894092554913884603467, 37783558486392465458251, 75562490349349627167819, 113341422212306788877387, 151120354075263950586955, 170009820006742531441739, 188899285938221112296523, 226678217801178274006091, 264457149664135435715659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 6 (v := 4626623435303748683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 89 (v := 18894092554913884603467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 10 (v := 37783558486392465458251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 67 (v := 75562490349349627167819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 60 (v := 113341422212306788877387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 121 (v := 151120354075263950586955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 16 (v := 170009820006742531441739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 190 (v := 188899285938221112296523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 170 (v := 226678217801178274006091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 67 (v := 264457149664135435715659) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4626623435303748683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4626623435303748683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4626623435303748683 keys moves eq walked)
end BirchLeaf6x10
namespace BirchLeaf6x11
def keys : List Nat := [4914853811455460427, 1185506474528866763851, 2366098095246278067275, 3546689715963689370699, 4727281336681100674123, 5907872957398511977547, 7088464578115923280971, 8269056198833334584395, 18894380785290036315211, 20074972406007447618635, 21255564026724858922059, 22436155647442270225483, 23616747268159681528907, 24797338888877092832331, 25977930509594504135755, 27158522130311915439179, 37783846716768617169995, 40145029958203439776843, 42506213199638262383691, 44867396441073084990539, 75562778579725778879563, 76743370200443190182987, 80285145062595424093259, 81465736683312835396683, 113341710442682940589131, 118064076925552585802827, 151120642305640102298699, 152301233926357513602123, 153481825547074924905547, 154662417167792336208971, 155843008788509747512395, 157023600409227158815819, 158204192029944570119243, 159384783650661981422667, 170010108237118683153483, 171190699857836094456907, 172371291478553505760331, 173551883099270917063755, 174732474719988328367179, 175913066340705739670603, 177093657961423150974027, 178274249582140562277451, 188899574168597264008267, 191260757410032086615115, 193621940651466909221963, 195983123892901731828811, 226678506031554425717835, 231400872514424070931531, 264457437894511587427403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 13 (v := 4914853811455460427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 22 (v := 1185506474528866763851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 5 (v := 2366098095246278067275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 89 (v := 3546689715963689370699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 51 (v := 4727281336681100674123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 21 (v := 5907872957398511977547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 74 (v := 7088464578115923280971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 39 (v := 8269056198833334584395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 50 (v := 18894380785290036315211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 3 (v := 20074972406007447618635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 40 (v := 21255564026724858922059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 77 (v := 22436155647442270225483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 4 (v := 23616747268159681528907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 37 (v := 24797338888877092832331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 65 (v := 25977930509594504135755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 88 (v := 27158522130311915439179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 71 (v := 37783846716768617169995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 61 (v := 40145029958203439776843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 20 (v := 42506213199638262383691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 82 (v := 44867396441073084990539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 47 (v := 75562778579725778879563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 12 (v := 76743370200443190182987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 87 (v := 80285145062595424093259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 38 (v := 81465736683312835396683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 56 (v := 113341710442682940589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 12 (v := 118064076925552585802827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 9 (v := 151120642305640102298699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 67 (v := 152301233926357513602123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 10 (v := 153481825547074924905547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 46 (v := 154662417167792336208971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 67 (v := 155843008788509747512395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 13 (v := 157023600409227158815819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 43 (v := 158204192029944570119243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 69 (v := 159384783650661981422667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 3 (v := 170010108237118683153483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 26 (v := 171190699857836094456907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 42 (v := 172371291478553505760331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 56 (v := 173551883099270917063755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 64 (v := 174732474719988328367179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 79 (v := 175913066340705739670603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 93 (v := 177093657961423150974027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 5 (v := 178274249582140562277451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 59 (v := 188899574168597264008267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 2 (v := 191260757410032086615115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 22 (v := 193621940651466909221963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 52 (v := 195983123892901731828811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 7 (v := 226678506031554425717835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 70 (v := 231400872514424070931531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 51 (v := 264457437894511587427403) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(3088, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3152, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4914853811455460427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4914853811455460427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4914853811455460427 keys moves eq walked)
end BirchLeaf6x11
namespace BirchLeaf6x12
def keys : List Nat := [5779544939910595659, 2366962786374733202507, 4728146027809555809355, 18895245476418491450443, 21256428717853314057291, 23617611959288136664139, 37784711407897072305227, 40145894649331894912075, 42507077890766717518923, 75563643270854234014795, 80286009753723879228491, 113342575133811395724363, 118064941616681040938059, 151121506996768557433931, 155843873479638202647627, 170010972928247138288715, 174733339411116783502411, 188900438859725719143499, 193622805342595364357195, 226679370722682880853067, 231401737205552526066763, 264458302585640042562635, 269180669068509687776331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 99 (v := 5779544939910595659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 148 (v := 2366962786374733202507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 75 (v := 4728146027809555809355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 178 (v := 18895245476418491450443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 120 (v := 21256428717853314057291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 156 (v := 23617611959288136664139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 94 (v := 37784711407897072305227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 90 (v := 40145894649331894912075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 187 (v := 42507077890766717518923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 149 (v := 75563643270854234014795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 69 (v := 80286009753723879228491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 111 (v := 113342575133811395724363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 106 (v := 118064941616681040938059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 20 (v := 151121506996768557433931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 55 (v := 155843873479638202647627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 104 (v := 170010972928247138288715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 2 (v := 174733339411116783502411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 80 (v := 188900438859725719143499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 129 (v := 193622805342595364357195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 57 (v := 226679370722682880853067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 53 (v := 231401737205552526066763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 109 (v := 264458302585640042562635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 150 (v := 269180669068509687776331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 5779544939910595659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5779544939910595659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5779544939910595659 keys moves eq walked)
end BirchLeaf6x12
