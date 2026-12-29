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
import Batch055
import Batch058
import Batch061
import Batch063
import Batch064
import Batch066
import Batch068
import Batch072
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch106
import Batch108
import Batch111
import Batch112
import Batch122
import Batch127
import Batch136
import Batch137
import Batch141
import Batch142
import Batch144
import Batch145
import Batch146
import Batch147
import Batch164
import Batch175
import Batch179
import Batch196
import Batch201
import Batch202
import Batch205
import Batch212
import Batch218
import Batch231
import Batch232
import Batch240
import Batch247
import Batch254
import Batch255
import Batch258
import Batch265
import Batch266
import Batch272
import Batch276
import Batch282
import Batch283
import Batch290
import Batch294
import Batch295
import Batch303
import Batch304
import Batch311
import Batch317
import Batch319
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x8
def keys : List Nat := [3463990222562460747, 2364647231657385067595, 4725830473092207674443, 7087013714527030281291, 9448196955961852888139, 11809380197396675494987, 14170563438831498101835, 28337662887440433742923, 30698846128875256349771, 33060029370310078956619, 47227128818919014597707, 49588312060353837204555, 51949495301788659811403, 151119191442051209299019, 160563924407790499726411, 179453390339269080581195, 198342856270747661435979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 82 (v := 3463990222562460747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 2 (v := 2364647231657385067595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 125 (v := 4725830473092207674443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 21 (v := 7087013714527030281291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 34 (v := 9448196955961852888139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 6 (v := 11809380197396675494987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 189 (v := 14170563438831498101835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 65 (v := 28337662887440433742923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 45 (v := 30698846128875256349771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 1 (v := 33060029370310078956619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 145 (v := 47227128818919014597707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 78 (v := 49588312060353837204555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 38 (v := 51949495301788659811403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 8 (v := 151119191442051209299019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 186 (v := 160563924407790499726411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 89 (v := 179453390339269080581195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 42 (v := 198342856270747661435979) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (256, [(3, 4), (7, 8), (9, 10)]), (288, [(3, 4), (7, 8), (9, 10)]), (320, [(3, 4), (7, 8), (9, 10)]), (352, [(11, 12)]), (480, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (608, [(11, 12)]), (736, [(11, 12)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1056, [(3, 4), (7, 8), (9, 10)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1120, [(11, 12)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1312, [(3, 4), (7, 8), (9, 10)]), (1344, [(3, 4), (7, 8), (9, 10)]), (1376, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(11, 12)]), (2304, [(3, 4), (7, 8), (9, 10)]), (2560, [(1, 2), (7, 9), (8, 10)]), (3072, [(3, 4), (7, 8), (9, 10)]), (3328, [(3, 4), (7, 8), (9, 10)]), (3584, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 3463990222562460747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3463990222562460747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3463990222562460747 keys moves eq walked)
end BirchLeaf4x8
namespace BirchLeaf4x9
def keys : List Nat := [3752220598714172491, 1184343841316125475915, 2364935462033536779339, 3545527082750948082763, 4726118703468359386187, 5906710324185770689611, 7087301944903181993035, 8267893565620593296459, 9448485186338004599883, 10629076807055415903307, 11809668427772827206731, 12990260048490238510155, 14170851669207649813579, 15351443289925061117003, 16532034910642472420427, 18893218152077295027275, 21254401393512117634123, 23615584634946940240971, 25976767876381762847819, 28337951117816585454667, 30699134359251408061515, 33060317600686230668363, 35421500842121053275211, 47227417049295166309451, 48408008670012577612875, 49588600290729988916299, 50769191911447400219723, 51949783532164811523147, 53130375152882222826571, 54310966773599634129995, 94451081877991618446411, 96812265119426441053259, 99173448360861263660107, 101534631602296086266955, 151119479672427361010763, 152300071293144772314187, 160564212638166651438155, 161744804258884062741579, 170008945603905941865547, 179453678569645232292939, 198343144501123813147723, 199523736121841224451147, 245566809329820265284683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 121 (v := 3752220598714172491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 104 (v := 1184343841316125475915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 40 (v := 2364935462033536779339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 149 (v := 3545527082750948082763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 152 (v := 4726118703468359386187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 133 (v := 5906710324185770689611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 54 (v := 7087301944903181993035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 61 (v := 8267893565620593296459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 71 (v := 9448485186338004599883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 29 (v := 10629076807055415903307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 41 (v := 11809668427772827206731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 185 (v := 12990260048490238510155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 10 (v := 14170851669207649813579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 182 (v := 15351443289925061117003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 91 (v := 16532034910642472420427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 27 (v := 18893218152077295027275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 32 (v := 21254401393512117634123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 70 (v := 23615584634946940240971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 46 (v := 25976767876381762847819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 97 (v := 28337951117816585454667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 68 (v := 30699134359251408061515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 9 (v := 33060317600686230668363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 150 (v := 35421500842121053275211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 172 (v := 47227417049295166309451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 63 (v := 48408008670012577612875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 95 (v := 49588600290729988916299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 89 (v := 50769191911447400219723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 47 (v := 51949783532164811523147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 124 (v := 53130375152882222826571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 32 (v := 54310966773599634129995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 9 (v := 94451081877991618446411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 23 (v := 96812265119426441053259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 142 (v := 99173448360861263660107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 37 (v := 101534631602296086266955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 47 (v := 151119479672427361010763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 95 (v := 152300071293144772314187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 31 (v := 160564212638166651438155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 140 (v := 161744804258884062741579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 147 (v := 170008945603905941865547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 121 (v := 179453678569645232292939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 69 (v := 198343144501123813147723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 147 (v := 199523736121841224451147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 99 (v := 245566809329820265284683) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (56, [(11, 12)]), (72, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (88, [(11, 12)]), (104, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (120, [(11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (296, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (328, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (360, [(11, 12)]), (512, [(1, 2), (7, 9), (8, 10)]), (528, [(1, 2), (7, 9), (8, 10)]), (544, [(1, 2), (7, 9), (8, 10)]), (560, [(1, 2), (7, 9), (8, 10)]), (576, [(1, 2), (7, 9), (8, 10)]), (592, [(1, 2), (7, 9), (8, 10)]), (608, [(1, 2), (7, 9), (8, 10)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1024, [(1, 2), (7, 9), (8, 10)]), (1032, [(1, 2), (7, 9), (8, 10)]), (1056, [(1, 2), (7, 9), (8, 10)]), (1064, [(1, 2), (7, 9), (8, 10)]), (1088, [(1, 2), (7, 9), (8, 10)]), (1096, [(1, 2), (7, 9), (8, 10)]), (1120, [(1, 2), (7, 9), (8, 10)]), (1128, [(11, 12)]), (1288, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1320, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1352, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1384, [(11, 12)]), (1536, [(1, 2), (7, 9), (8, 10)]), (1568, [(1, 2), (7, 9), (8, 10)]), (1600, [(1, 2), (7, 9), (8, 10)]), (1632, [(1, 2), (7, 9), (8, 10)]), (2560, [(1, 2), (7, 9), (8, 10)]), (2576, [(1, 2), (7, 9), (8, 10)]), (3072, [(1, 2), (7, 9), (8, 10)]), (3584, [(1, 2), (7, 9), (8, 10)])]
theorem walked : RowMask.check 3752220598714172491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3752220598714172491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3752220598714172491 keys moves eq walked)
end BirchLeaf4x9
namespace BirchLeaf4x10
def keys : List Nat := [4616911727169307723, 9449349877466459735115, 18894082843205750162507, 37783548774684331017291, 75562480637641492726859, 151120344363555816145995, 170009810295034397000779, 188899276226512977855563, 226678208089470139565131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 183 (v := 4616911727169307723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 123 (v := 9449349877466459735115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 74 (v := 18894082843205750162507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 188 (v := 37783548774684331017291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 55 (v := 75562480637641492726859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 106 (v := 151120344363555816145995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 1 (v := 170009810295034397000779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 176 (v := 188899276226512977855563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 158 (v := 226678208089470139565131) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1280, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1536, [(1, 2), (7, 9), (8, 10), (11, 12)]), (3328, [(3, 4), (7, 8), (9, 10), (11, 12)]), (3584, [(1, 2), (7, 9), (8, 10), (11, 12)])]
theorem walked : RowMask.check 4616911727169307723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4616911727169307723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4616911727169307723 keys moves eq walked)
end BirchLeaf4x10
namespace BirchLeaf4x11
def keys : List Nat := [5769833231776154699, 2366953074666598761547, 4728136316101421368395, 9450502798971066582091, 11811686040405889188939, 14172869281840711795787, 18895235764710357009483, 21256419006145179616331, 23617602247580002223179, 28339968730449647436875, 37784701696188937864267, 40145884937623760471115, 42507068179058583077963, 47229434661928228291659, 51951801144797873505355, 75563633559146099573835, 77924816800580922180683, 80286000042015744787531, 94453099490624680428619, 99175465973494325642315, 113342565422103261283403, 118064931904972906497099, 151121497285060422992971, 155843863767930068206667, 170010963216539003847755, 174733329699408649061451, 188900429148017584702539, 193622795630887229916235, 226679361010974746412107, 231401727493844391625803, 245568826942453327266891, 250291193425322972480587, 264458292873931908121675, 269180659356801553335371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 89 (v := 5769833231776154699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 138 (v := 2366953074666598761547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 65 (v := 4728136316101421368395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 186 (v := 9450502798971066582091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 116 (v := 11811686040405889188939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 57 (v := 14172869281840711795787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 168 (v := 18895235764710357009483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 110 (v := 21256419006145179616331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 147 (v := 23617602247580002223179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 170 (v := 28339968730449647436875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 85 (v := 37784701696188937864267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 85 (v := 40145884937623760471115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 179 (v := 42507068179058583077963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 49 (v := 47229434661928228291659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 69 (v := 51951801144797873505355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 141 (v := 75563633559146099573835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 22 (v := 77924816800580922180683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 61 (v := 80286000042015744787531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 87 (v := 94453099490624680428619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 188 (v := 99175465973494325642315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 102 (v := 113342565422103261283403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 99 (v := 118064931904972906497099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 10 (v := 151121497285060422992971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 45 (v := 155843863767930068206667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 94 (v := 170010963216539003847755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 185 (v := 174733329699408649061451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 71 (v := 188900429148017584702539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 121 (v := 193622795630887229916235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 49 (v := 226679361010974746412107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 45 (v := 231401727493844391625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 174 (v := 245568826942453327266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 162 (v := 250291193425322972480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 102 (v := 264458292873931908121675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 144 (v := 269180659356801553335371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (2, 3), (3, 12), (4, 10), (5, 11), (6, 7), (9, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (1120, [(11, 12)]), (1312, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1376, [(11, 12)]), (1568, [(1, 2), (7, 9), (8, 10), (11, 12)]), (1632, [(11, 12)])]
theorem walked : RowMask.check 5769833231776154699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5769833231776154699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5769833231776154699 keys moves eq walked)
end BirchLeaf4x11
