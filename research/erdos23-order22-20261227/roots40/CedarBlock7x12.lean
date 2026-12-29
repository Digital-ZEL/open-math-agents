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
import Batch095
import Batch102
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
import Batch276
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
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf7x8
def keys : List Nat := [3473701929623159883, 2364656943364445766731, 4725840184799268373579, 7087023426234090980427, 9448206667668913587275, 11809389909103736194123, 18892939633408204014667, 21254122874843026621515, 23615306116277849228363, 28337672599147494442059, 30698855840582317048907, 37782405564886784869451, 40143588806321607476299, 42504772047756430083147, 47227138530626075296843, 49588321772060897903691, 75561337427843946579019, 80283703910713591792715, 113340269290801108288587, 118062635773670753502283, 151119201153758269998155, 160563934119497560425547, 170008667085236850852939, 179453400050976141280331, 188898133016715431707723, 198342865982454722135115, 226677064879672593417291, 264455996742629755126859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 98 (v := 3473701929623159883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 18 (v := 2364656943364445766731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 136 (v := 4725840184799268373579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 33 (v := 7087023426234090980427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 49 (v := 9448206667668913587275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 19 (v := 11809389909103736194123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 12 (v := 18892939633408204014667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 21 (v := 21254122874843026621515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 59 (v := 23615306116277849228363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 78 (v := 28337672599147494442059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 53 (v := 30698855840582317048907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 119 (v := 37782405564886784869451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 10 (v := 40143588806321607476299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 76 (v := 42504772047756430083147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 155 (v := 47227138530626075296843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 81 (v := 49588321772060897903691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 177 (v := 75561337427843946579019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 147 (v := 80283703910713591792715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 5 (v := 113340269290801108288587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 43 (v := 118062635773670753502283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 24 (v := 151119201153758269998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 9 (v := 160563934119497560425547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 132 (v := 170008667085236850852939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 102 (v := 179453400050976141280331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 112 (v := 188898133016715431707723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 52 (v := 198342865982454722135115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 89 (v := 226677064879672593417291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 18 (v := 264455996742629755126859) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(11, 12)])]
theorem walked : RowMask.check 3473701929623159883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3473701929623159883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3473701929623159883 keys moves eq walked)
end CedarLeaf7x8
namespace CedarLeaf7x9
def keys : List Nat := [4050162681926583371, 1184641783399337886795, 2365233404116749190219, 3545825024834160493643, 4726416645551571797067, 5907008266268983100491, 7087599886986394403915, 8268191507703805707339, 9448783128421217010763, 11809966369856039617611, 18893516094160507438155, 20074107714877918741579, 21254699335595330045003, 22435290956312741348427, 23615882577030152651851, 24796474197747563955275, 25977065818464975258699, 28338249059899797865547, 30699432301334620472395, 37782982025639088292939, 40144165267073910899787, 42505348508508733506635, 44866531749943556113483, 47227714991378378720331, 49588898232813201327179, 75561913888596250002507, 76742505509313661305931, 80284280371465895216203, 81464871992183306519627, 113340845751553411712075, 118063212234423056925771, 151119777614510573421643, 160564510580249863849035, 170009243545989154276427, 179453976511728444703819, 188898709477467735131211, 198343442443207025558603, 226677641340424896840779, 264456573203382058550347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 153 (v := 4050162681926583371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 130 (v := 1184641783399337886795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 62 (v := 2365233404116749190219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 173 (v := 3545825024834160493643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 180 (v := 4726416645551571797067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 156 (v := 5907008266268983100491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 75 (v := 7087599886986394403915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 82 (v := 8268191507703805707339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 97 (v := 9448783128421217010763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 60 (v := 11809966369856039617611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 49 (v := 18893516094160507438155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 82 (v := 20074107714877918741579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 46 (v := 21254699335595330045003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 109 (v := 22435290956312741348427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 82 (v := 23615882577030152651851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 152 (v := 24796474197747563955275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 56 (v := 25977065818464975258699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 119 (v := 28338249059899797865547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 82 (v := 30699432301334620472395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 162 (v := 37782982025639088292939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 38 (v := 40144165267073910899787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 111 (v := 42505348508508733506635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 69 (v := 44866531749943556113483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 189 (v := 47227714991378378720331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 105 (v := 49588898232813201327179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 30 (v := 75561913888596250002507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 63 (v := 76742505509313661305931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 185 (v := 80284280371465895216203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 148 (v := 81464871992183306519627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 34 (v := 113340845751553411712075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 64 (v := 118063212234423056925771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 77 (v := 151119777614510573421643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 57 (v := 160564510580249863849035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 168 (v := 170009243545989154276427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 143 (v := 179453976511728444703819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 150 (v := 188898709477467735131211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 85 (v := 198343442443207025558603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 133 (v := 226677641340424896840779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 43 (v := 264456573203382058550347) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 4050162681926583371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4050162681926583371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4050162681926583371 keys moves eq walked)
end CedarLeaf7x9
namespace CedarLeaf7x10
def keys : List Nat := [4626623434230006859, 18894092554912810861643, 37783558486391391716427, 75562490349348553425995, 113341422212305715135563, 151120354075262876845131, 170009820006741457699915, 188899285938220038554699, 226678217801177200264267, 264457149664134361973835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 5 (v := 4626623434230006859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 88 (v := 18894092554912810861643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 9 (v := 37783558486391391716427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 66 (v := 75562490349348553425995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 59 (v := 113341422212305715135563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 120 (v := 151120354075262876845131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 15 (v := 170009820006741457699915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 189 (v := 188899285938220038554699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 169 (v := 226678217801177200264267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 66 (v := 264457149664134361973835) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4626623434230006859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4626623434230006859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4626623434230006859 keys moves eq walked)
end CedarLeaf7x10
namespace CedarLeaf7x11
def keys : List Nat := [4914853810381718603, 1185506474527793022027, 2366098095245204325451, 3546689715962615628875, 4727281336680026932299, 5907872957397438235723, 7088464578114849539147, 8269056198832260842571, 18894380785288962573387, 20074972406006373876811, 21255564026723785180235, 22436155647441196483659, 23616747268158607787083, 24797338888876019090507, 25977930509593430393931, 27158522130310841697355, 37783846716767543428171, 40145029958202366035019, 42506213199637188641867, 44867396441072011248715, 75562778579724705137739, 76743370200442116441163, 80285145062594350351435, 81465736683311761654859, 113341710442681866847307, 118064076925551512061003, 151120642305639028556875, 152301233926356439860299, 153481825547073851163723, 154662417167791262467147, 155843008788508673770571, 157023600409226085073995, 158204192029943496377419, 159384783650660907680843, 170010108237117609411659, 171190699857835020715083, 172371291478552432018507, 173551883099269843321931, 174732474719987254625355, 175913066340704665928779, 177093657961422077232203, 178274249582139488535627, 188899574168596190266443, 191260757410031012873291, 193621940651465835480139, 195983123892900658086987, 226678506031553351976011, 227859097652270763279435, 231400872514422997189707, 232581464135140408493131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 12 (v := 4914853810381718603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 21 (v := 1185506474527793022027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 4 (v := 2366098095245204325451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 88 (v := 3546689715962615628875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 50 (v := 4727281336680026932299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 20 (v := 5907872957397438235723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 73 (v := 7088464578114849539147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 38 (v := 8269056198832260842571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 49 (v := 18894380785288962573387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 2 (v := 20074972406006373876811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 39 (v := 21255564026723785180235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 76 (v := 22436155647441196483659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 3 (v := 23616747268158607787083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 36 (v := 24797338888876019090507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 64 (v := 25977930509593430393931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 87 (v := 27158522130310841697355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 70 (v := 37783846716767543428171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 60 (v := 40145029958202366035019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 19 (v := 42506213199637188641867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 81 (v := 44867396441072011248715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 46 (v := 75562778579724705137739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 11 (v := 76743370200442116441163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 86 (v := 80285145062594350351435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 37 (v := 81465736683311761654859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 55 (v := 113341710442681866847307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 11 (v := 118064076925551512061003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 8 (v := 151120642305639028556875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 66 (v := 152301233926356439860299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 9 (v := 153481825547073851163723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 45 (v := 154662417167791262467147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 66 (v := 155843008788508673770571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 12 (v := 157023600409226085073995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 42 (v := 158204192029943496377419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 68 (v := 159384783650660907680843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 2 (v := 170010108237117609411659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 25 (v := 171190699857835020715083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 41 (v := 172371291478552432018507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 55 (v := 173551883099269843321931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 63 (v := 174732474719987254625355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 78 (v := 175913066340704665928779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 92 (v := 177093657961422077232203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 4 (v := 178274249582139488535627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 58 (v := 188899574168596190266443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 1 (v := 191260757410031012873291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 21 (v := 193621940651465835480139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 51 (v := 195983123892900658086987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 6 (v := 226678506031553351976011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 42 (v := 227859097652270763279435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 69 (v := 231400872514422997189707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 95 (v := 232581464135140408493131) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(3584, [(0, 10), (1, 3), (2, 12), (3, 7), (4, 8), (6, 11), (7, 9), (8, 10), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4914853810381718603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4914853810381718603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4914853810381718603 keys moves eq walked)
end CedarLeaf7x11
namespace CedarLeaf7x12
def keys : List Nat := [5779544938836853835, 2366962786373659460683, 4728146027808482067531, 18895245476417417708619, 21256428717852240315467, 23617611959287062922315, 37784711407895998563403, 40145894649330821170251, 42507077890765643777099, 75563643270853160272971, 80286009753722805486667, 113342575133810321982539, 118064941616679967196235, 151121506996767483692107, 155843873479637128905803, 170010972928246064546891, 174733339411115709760587, 188900438859724645401675, 193622805342594290615371, 226679370722681807111243, 231401737205551452324939, 264458302585638968820811, 269180669068508614034507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 98 (v := 5779544938836853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 147 (v := 2366962786373659460683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 74 (v := 4728146027808482067531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 177 (v := 18895245476417417708619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 119 (v := 21256428717852240315467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 155 (v := 23617611959287062922315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 93 (v := 37784711407895998563403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 89 (v := 40145894649330821170251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 186 (v := 42507077890765643777099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 148 (v := 75563643270853160272971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 68 (v := 80286009753722805486667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 110 (v := 113342575133810321982539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 105 (v := 118064941616679967196235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 19 (v := 151121506996767483692107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 54 (v := 155843873479637128905803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 103 (v := 170010972928246064546891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 1 (v := 174733339411115709760587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 79 (v := 188900438859724645401675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 128 (v := 193622805342594290615371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 56 (v := 226679370722681807111243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 52 (v := 231401737205551452324939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 108 (v := 264458302585638968820811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 149 (v := 269180669068508614034507) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 5779544938836853835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5779544938836853835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5779544938836853835 keys moves eq walked)
end CedarLeaf7x12
