import Batch004
import Batch015
import Batch021
import Batch027
import Batch073
import Batch082
import Batch083
import Batch113
import Batch122
import Batch148
import Batch149
import Batch152
import Batch165
import Batch172
import Batch212
import Batch213
import Batch232
import Batch267
import Batch283
import Batch284
import Batch298
import Batch304
import Batch323
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group21
import Group22
import Group23
import Group24
import Group25
import Group26
import Group28
import Group29
import Group30
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x18
def keys : List Nat := [8085370360125916235, 2369268611794948523083, 18897551301838706771019, 21258734543273529377867, 37787017233317287625803, 40148200474752110232651, 56676483164795868480587, 59037666406230691087435, 75565949096274449335371, 113344880959231611044939, 151123812822188772754507, 170013278753667353609291, 188902744685145934464075, 207792210616624515318859, 226681676548103096173643, 264460608411060257883211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 26 (v := 8085370360125916235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 34 (v := 2369268611794948523083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 102 (v := 18897551301838706771019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 191 (v := 21258734543273529377867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 4 (v := 37787017233317287625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 140 (v := 40148200474752110232651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 183 (v := 56676483164795868480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 37 (v := 59037666406230691087435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 53 (v := 75565949096274449335371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 176 (v := 113344880959231611044939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 136 (v := 151123812822188772754507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 27 (v := 170013278753667353609291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 180 (v := 188902744685145934464075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 86 (v := 207792210616624515318859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 148 (v := 226681676548103096173643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 162 (v := 264460608411060257883211) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (160, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (672, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (928, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 8085370360125916235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8085370360125916235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8085370360125916235 keys moves eq walked)
end EmberLeaf3x18
namespace EmberLeaf3x19
def keys : List Nat := [8661831112429339723, 1189253451829840643147, 2369845072547251946571, 3550436693264663249995, 18898127762591010194507, 21259311004025832801355, 37787593694069591049291, 40148776935504413656139, 56677059625548171904075, 59038242866982994510923, 75566525557026752758859, 76747117177744164062283, 113345457419983914468427, 151124389282941076177995, 170013855214419657032779, 188903321145898237887563, 207792787077376818742347, 226682253008855399597131, 264461184871812561306699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 49 (v := 8661831112429339723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 69 (v := 1189253451829840643147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 50 (v := 2369845072547251946571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 62 (v := 3550436693264663249995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 124 (v := 18898127762591010194507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 12 (v := 21259311004025832801355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 19 (v := 37787593694069591049291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 152 (v := 40148776935504413656139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 2 (v := 56677059625548171904075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 45 (v := 59038242866982994510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 67 (v := 75566525557026752758859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 143 (v := 76747117177744164062283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 185 (v := 113345457419983914468427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 153 (v := 151124389282941076177995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 45 (v := 170013855214419657032779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 1 (v := 188903321145898237887563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 96 (v := 207792787077376818742347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 161 (v := 226682253008855399597131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 168 (v := 264461184871812561306699) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (144, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (160, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (176, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 9), (6, 9), (7, 9), (8, 9), (9, 11), (10, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (672, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 12), (10, 11)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (928, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 8661831112429339723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8661831112429339723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8661831112429339723 keys moves eq walked)
end EmberLeaf3x19
namespace EmberLeaf3x20
def keys : List Nat := [9238291864732763211, 18898704223343313617995, 37788170154821894472779, 75567102017779056182347, 113346033880736217891915, 151124965743693379601483, 188903897606650541311051, 226682829469607703020619, 264461761332564864730187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 85 (v := 9238291864732763211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 148 (v := 18898704223343313617995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 50 (v := 37788170154821894472779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 95 (v := 75567102017779056182347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 15 (v := 113346033880736217891915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 187 (v := 151124965743693379601483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 32 (v := 188903897606650541311051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 189 (v := 226682829469607703020619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 190 (v := 264461761332564864730187) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(768, [(11, 12)])]
theorem walked : RowMask.check 9238291864732763211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9238291864732763211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9238291864732763211 keys moves eq walked)
end EmberLeaf3x20
namespace EmberLeaf3x21
def keys : List Nat := [9526522240884474955, 1190118142958295778379, 2370709763675707081803, 3551301384393118385227, 4731893005110529688651, 5912484625827940992075, 7093076246545352295499, 8273667867262763598923, 9454259487980174902347, 10634851108697586205771, 11815442729414997509195, 12996034350132408812619, 14176625970849820116043, 15357217591567231419467, 16537809212284642722891, 17718400833002054026315, 18898992453719465329739, 21260175695154287936587, 23621358936589110543435, 25982542178023933150283, 28343725419458755757131, 30704908660893578363979, 33066091902328400970827, 37788458385198046184523, 40149641626632868791371, 42510824868067691398219, 44872008109502514005067, 47233191350937336611915, 49594374592372159218763, 51955557833806981825611, 54316741075241804432459, 56677924316676627039307, 59039107558111449646155, 61400290799546272253003, 63761474040981094859851, 66122657282415917466699, 75567390248155207894091, 76747981868872619197515, 80289756731024853107787, 81470348351742264411211, 113346322111112369603659, 118068688593982014817355, 151125253974069531313227, 152305845594786942616651, 153486437215504353920075, 154667028836221765223499, 155847620456939176526923, 157028212077656587830347, 158208803698373999133771, 159389395319091410437195, 160569986939808821740619, 161750578560526233044043, 162931170181243644347467, 164111761801961055650891, 165292353422678466954315, 166472945043395878257739, 167653536664113289561163, 168834128284830700864587, 188904185837026693022795, 191265369078461515629643, 193626552319896338236491, 195987735561331160843339, 198348918802765983450187, 200710102044200806057035, 203071285285635628663883, 205432468527070451270731, 226683117699983854732363, 227863709320701266035787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 24 (v := 9526522240884474955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 33 (v := 1190118142958295778379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 14 (v := 2370709763675707081803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 3 (v := 3551301384393118385227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 60 (v := 4731893005110529688651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 30 (v := 5912484625827940992075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 83 (v := 7093076246545352295499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 47 (v := 8273667867262763598923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 85 (v := 9454259487980174902347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 43 (v := 10634851108697586205771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 79 (v := 11815442729414997509195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 25 (v := 12996034350132408812619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 53 (v := 14176625970849820116043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 77 (v := 15357217591567231419467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 4 (v := 16537809212284642722891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 26 (v := 17718400833002054026315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 59 (v := 18898992453719465329739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 48 (v := 21260175695154287936587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 12 (v := 23621358936589110543435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 72 (v := 25982542178023933150283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 9 (v := 28343725419458755757131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 66 (v := 30704908660893578363979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 9 (v := 33066091902328400970827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 80 (v := 37788458385198046184523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 65 (v := 40149641626632868791371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 28 (v := 42510824868067691398219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 85 (v := 44872008109502514005067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 26 (v := 47233191350937336611915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 69 (v := 49594374592372159218763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 1 (v := 51955557833806981825611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 15 (v := 54316741075241804432459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 35 (v := 56677924316676627039307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 58 (v := 59039107558111449646155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 71 (v := 61400290799546272253003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 85 (v := 63761474040981094859851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 89 (v := 66122657282415917466699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 57 (v := 75567390248155207894091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 19 (v := 76747981868872619197515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 0 (v := 80289756731024853107787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 43 (v := 81470348351742264411211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 63 (v := 113346322111112369603659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 19 (v := 118068688593982014817355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 19 (v := 151125253974069531313227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 77 (v := 152305845594786942616651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 15 (v := 153486437215504353920075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 51 (v := 154667028836221765223499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 76 (v := 155847620456939176526923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 20 (v := 157028212077656587830347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 48 (v := 158208803698373999133771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 72 (v := 159389395319091410437195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 87 (v := 160569986939808821740619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 17 (v := 161750578560526233044043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 34 (v := 162931170181243644347467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 47 (v := 164111761801961055650891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 57 (v := 165292353422678466954315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 69 (v := 166472945043395878257739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 79 (v := 167653536664113289561163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 87 (v := 168834128284830700864587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 68 (v := 188904185837026693022795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 4 (v := 191265369078461515629643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 30 (v := 193626552319896338236491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 53 (v := 195987735561331160843339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 65 (v := 198348918802765983450187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 73 (v := 200710102044200806057035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 76 (v := 203071285285635628663883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 78 (v := 205432468527070451270731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 15 (v := 226683117699983854732363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 46 (v := 227863709320701266035787) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(480, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (9, 11), (10, 12), (11, 12)]), (928, [(0, 8), (1, 10), (2, 12), (3, 10), (4, 11), (5, 11), (6, 7), (7, 11), (8, 10), (11, 12)]), (960, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (10, 12), (11, 12)]), (992, [(0, 8), (2, 12), (3, 10), (5, 11), (6, 7), (9, 11), (10, 12), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 10), (2, 11), (3, 9), (4, 9), (5, 6), (6, 12), (7, 8), (8, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9526522240884474955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9526522240884474955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9526522240884474955 keys moves eq walked)
end EmberLeaf3x21
