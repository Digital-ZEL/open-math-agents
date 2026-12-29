import Batch011
import Batch013
import Batch017
import Batch028
import Batch035
import Batch036
import Batch039
import Batch046
import Batch053
import Batch054
import Batch056
import Batch062
import Batch066
import Batch067
import Batch070
import Batch077
import Batch078
import Batch081
import Batch090
import Batch091
import Batch099
import Batch101
import Batch107
import Batch108
import Batch170
import Batch171
import Batch174
import Batch177
import Batch182
import Batch183
import Batch184
import Batch186
import Batch190
import Batch191
import Batch192
import Batch239
import Batch241
import Batch249
import Batch250
import Batch258
import Batch259
import Batch262
import Batch263
import Batch269
import Batch278
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x46
def keys : List Nat := [55349401326167983179, 75613213127240491402315, 151171076853154814821451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 13 (v := 55349401326167983179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 168 (v := 75613213127240491402315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 41 (v := 151171076853154814821451) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55349401326167983179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55349401326167983179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55349401326167983179 keys moves eq walked)
end EmberLeaf4x46
namespace EmberLeaf4x47
def keys : List Nat := [55637631702319694923, 645933442061025346635, 1236229252419730998347, 3597412493854553605195, 4778004114571964908619, 5958595735289376212043, 8319778976724198818891, 9500370597441610122315, 10680962218159021425739, 13042145459593844032587, 14222737080311255336011, 15403328701028666639435, 17764511942463489246283, 18945103563180900549707, 20125695183898311853131, 23667470046050545763403, 24848061666767957066827, 28389836528920190977099, 29570428149637602280523, 33112203011789836190795, 34292794632507247494219, 75613501357616643114059, 76203797167975348765771, 76794092978334054417483, 79155276219768877024331, 80335867840486288327755, 81516459461203699631179, 83877642702638522238027, 85058234323355933541451, 86238825944073344844875, 88600009185508167451723, 151171365083530966533195, 152351956704248377836619, 155893731566400611746891, 157074323187118023050315, 160616098049270256960587, 161796689669987668264011, 165338464532139902174283, 166519056152857313477707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 31 (v := 55637631702319694923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 14 (v := 645933442061025346635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 177 (v := 1236229252419730998347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 109 (v := 3597412493854553605195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 170 (v := 4778004114571964908619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 116 (v := 5958595735289376212043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 69 (v := 8319778976724198818891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 147 (v := 9500370597441610122315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 159 (v := 10680962218159021425739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 168 (v := 13042145459593844032587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 78 (v := 14222737080311255336011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 130 (v := 15403328701028666639435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 96 (v := 17764511942463489246283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 190 (v := 18945103563180900549707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 24 (v := 20125695183898311853131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 33 (v := 23667470046050545763403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 113 (v := 24848061666767957066827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 106 (v := 28389836528920190977099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 74 (v := 29570428149637602280523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 82 (v := 33112203011789836190795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 44 (v := 34292794632507247494219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 174 (v := 75613501357616643114059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 106 (v := 76203797167975348765771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 56 (v := 76794092978334054417483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 68 (v := 79155276219768877024331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 186 (v := 80335867840486288327755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 147 (v := 81516459461203699631179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 102 (v := 83877642702638522238027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 58 (v := 85058234323355933541451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 108 (v := 86238825944073344844875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 122 (v := 88600009185508167451723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 59 (v := 151171365083530966533195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 87 (v := 152351956704248377836619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 138 (v := 155893731566400611746891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 167 (v := 157074323187118023050315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 42 (v := 160616098049270256960587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 19 (v := 161796689669987668264011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 177 (v := 165338464532139902174283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 55 (v := 166519056152857313477707) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (136, [(11, 12)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (288, [(4, 5)]), (304, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (352, [(4, 5)]), (368, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (416, [(4, 5)]), (432, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (480, [(4, 5)]), (496, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5)]), (2096, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2144, [(4, 5)]), (2160, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2208, [(4, 5)]), (2224, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2272, [(4, 5)]), (2288, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2304, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2320, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2336, [(4, 5)]), (2352, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2432, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2448, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2464, [(4, 5)]), (2480, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2512, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(4, 5)])]
theorem walked : RowMask.check 55637631702319694923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55637631702319694923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55637631702319694923 keys moves eq walked)
end EmberLeaf4x47
namespace EmberLeaf4x48
def keys : List Nat := [57655244335381677131, 4780021727205026890827, 9502388210074672104523, 18947121175813962531915, 28391854141553252959307, 75615518970249705096267, 85060251935988995523659, 151173382696164028515403, 160618115661903318942795, 170062848627642609370187, 179507581593381899797579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 57 (v := 57655244335381677131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 0 (v := 4780021727205026890827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 165 (v := 9502388210074672104523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 16 (v := 18947121175813962531915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 122 (v := 28391854141553252959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 0 (v := 75615518970249705096267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 68 (v := 85060251935988995523659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 85 (v := 151173382696164028515403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 60 (v := 160618115661903318942795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 87 (v := 170062848627642609370187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 11 (v := 179507581593381899797579) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1088, [(0, 2), (1, 10), (2, 6), (3, 9), (4, 6), (5, 7), (6, 11), (7, 12), (9, 10)]), (1216, [(11, 12)])]
theorem walked : RowMask.check 57655244335381677131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57655244335381677131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57655244335381677131 keys moves eq walked)
end EmberLeaf4x48
namespace EmberLeaf4x49
def keys : List Nat := [59961087344595371083, 9504694053083885798475, 18949427018823176225867, 75617824813258918790219, 85062557778998209217611, 151175688539173242209355, 170065154470651823064139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 84 (v := 59961087344595371083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 189 (v := 9504694053083885798475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 39 (v := 18949427018823176225867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 14 (v := 75617824813258918790219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 79 (v := 85062557778998209217611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 109 (v := 151175688539173242209355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 107 (v := 170065154470651823064139) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(384, [(11, 12)])]
theorem walked : RowMask.check 59961087344595371083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59961087344595371083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59961087344595371083 keys moves eq walked)
end EmberLeaf4x49
namespace EmberLeaf4x50
def keys : List Nat := [60249317720747082827, 650545128079452734539, 1240840938438158386251, 3602024179872980993099, 4782615800590392296523, 5963207421307803599947, 8324390662742626206795, 9504982283460037510219, 10095278093818743161931, 10685573904177448813643, 13046757145612271420491, 14227348766329682723915, 15407940387047094027339, 17769123628481916634187, 76208408853993776153675, 80340479526504715715659, 81521071147222127019083, 83882254388656949625931, 85653141819733066581067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 89 (v := 60249317720747082827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 19 (v := 650545128079452734539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 190 (v := 1240840938438158386251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 114 (v := 3602024179872980993099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 13 (v := 4782615800590392296523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 122 (v := 5963207421307803599947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 73 (v := 8324390662742626206795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 2 (v := 9504982283460037510219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 91 (v := 10095278093818743161931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 165 (v := 10685573904177448813643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 173 (v := 13046757145612271420491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 84 (v := 14227348766329682723915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 132 (v := 15407940387047094027339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 99 (v := 17769123628481916634187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 108 (v := 76208408853993776153675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 11 (v := 80340479526504715715659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 153 (v := 81521071147222127019083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 103 (v := 83882254388656949625931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 117 (v := 85653141819733066581067) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5)]), (152, [(11, 12)]), (160, [(4, 5)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5)]), (256, [(0, 9), (1, 11), (3, 8), (6, 10)]), (272, [(0, 9), (1, 11), (3, 8), (6, 10)]), (288, [(4, 5)]), (304, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (320, [(0, 9), (1, 11), (3, 8), (6, 10)]), (336, [(0, 9), (1, 11), (3, 8), (6, 10)]), (352, [(4, 5)]), (368, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (384, [(0, 9), (1, 11), (3, 8), (6, 10)]), (400, [(0, 9), (1, 11), (3, 8), (6, 10)]), (416, [(4, 5)]), (432, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (448, [(0, 9), (1, 11), (3, 8), (6, 10)]), (464, [(0, 9), (1, 11), (3, 8), (6, 10)]), (480, [(4, 5)]), (496, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (1024, [(0, 9), (1, 11), (3, 8), (6, 10)]), (1040, [(0, 9), (1, 11), (3, 8), (6, 10)]), (1048, [(11, 12)]), (1056, [(4, 5)]), (1064, [(11, 12)]), (1072, [(0, 9), (1, 11), (3, 8), (6, 10)]), (1080, [(11, 12)]), (1120, [(4, 5)]), (1152, [(0, 9), (1, 11), (3, 8), (6, 10)]), (1168, [(0, 9), (1, 11), (3, 8), (6, 10)]), (1176, [(11, 12)]), (1184, [(4, 5)]), (1192, [(11, 12)]), (1200, [(0, 9), (1, 11), (3, 8), (6, 10)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2048, [(0, 9), (1, 11), (3, 8), (6, 10)]), (2064, [(0, 9), (1, 11), (3, 8), (6, 10)]), (2080, [(4, 5)]), (2096, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2112, [(0, 9), (1, 11), (3, 8), (6, 10)]), (2128, [(0, 9), (1, 11), (3, 8), (6, 10)]), (2144, [(4, 5)]), (2160, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 11), (6, 9), (7, 12), (9, 11), (10, 11), (11, 12)]), (2304, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2320, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2336, [(4, 5)]), (2352, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 60249317720747082827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 60249317720747082827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 60249317720747082827 keys moves eq walked)
end EmberLeaf4x50
