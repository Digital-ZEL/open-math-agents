import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch029
import Batch040
import Batch046
import Batch047
import Batch057
import Batch063
import Batch067
import Batch070
import Batch071
import Batch081
import Batch086
import Batch091
import Batch094
import Batch101
import Batch110
import Batch126
import Batch147
import Batch148
import Batch153
import Batch162
import Batch174
import Batch177
import Batch184
import Batch211
import Batch228
import Batch229
import Batch241
import Batch246
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch270
import Batch272
import Batch274
import Batch275
import Batch278
import Batch281
import Batch289
import Batch297
import Batch299
import Batch302
import Batch309
import Batch310
import Batch313
import Batch322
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
import Group14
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
import Group27
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf5x0
def keys : List Nat := [13804923087422539, 151115741256751734260811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 37 (v := 13804923087422539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 165 (v := 151115741256751734260811) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13804923087422539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13804923087422539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13804923087422539 keys moves eq walked)
end BirchLeaf5x0
namespace BirchLeaf5x1
def keys : List Nat := [302035299239134283, 1180893656016650437707, 2361485276734061741131, 3542076897451473044555, 4722668518168884347979, 5903260138886295651403, 7083851759603706954827, 8264443380321118258251, 9445035001038529561675, 10625626621755940865099, 11806218242473352168523, 12986809863190763471947, 14167401483908174775371, 15347993104625586078795, 16528584725342997382219, 17709176346060408685643, 18889767966777819989067, 21250951208212642595915, 23612134449647465202763, 25973317691082287809611, 28334500932517110416459, 30695684173951933023307, 37779233898256400843851, 42501600381126046057547, 56668699829734981698635, 61391066312604626912331, 75558165761213562553419, 76738757381930973856843, 77919349002648385160267, 79099940623365796463691, 80280532244083207767115, 81461123864800619070539, 82641715485518030373963, 83822307106235441677387, 113337097624170724262987, 151116029487127885972555, 152296621107845297275979, 153477212728562708579403, 154657804349280119882827, 155838395969997531186251, 157018987590714942489675, 158199579211432353793099, 159380170832149765096523, 160560762452867176399947, 161741354073584587703371, 162921945694301999006795, 164102537315019410310219, 165283128935736821613643, 166463720556454232917067, 167644312177171644220491, 168824903797889055523915, 170005495418606466827339, 172366678660041289434187, 174727861901476112041035, 177089045142910934647883, 179450228384345757254731, 181811411625780579861579, 188894961350085047682123, 193617327832954692895819, 207784427281563628536907, 212506793764433273750603, 226673893213042209391691, 227854484833759620695115, 229035076454477031998539, 230215668075194443301963, 231396259695911854605387, 232576851316629265908811, 233757442937346677212235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 1 (v := 302035299239134283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 13 (v := 1180893656016650437707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 90 (v := 2361485276734061741131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 81 (v := 3542076897451473044555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 43 (v := 4722668518168884347979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 14 (v := 5903260138886295651403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 65 (v := 7083851759603706954827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 31 (v := 8264443380321118258251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 74 (v := 9445035001038529561675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 39 (v := 10625626621755940865099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 70 (v := 11806218242473352168523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 21 (v := 12986809863190763471947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 46 (v := 14167401483908174775371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 74 (v := 15347993104625586078795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 92 (v := 16528584725342997382219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 22 (v := 17709176346060408685643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 41 (v := 18889767966777819989067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 31 (v := 21250951208212642595915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 94 (v := 23612134449647465202763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 56 (v := 25973317691082287809611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 1 (v := 28334500932517110416459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 59 (v := 30695684173951933023307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 62 (v := 37779233898256400843851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 13 (v := 42501600381126046057547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 28 (v := 56668699829734981698635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 66 (v := 61391066312604626912331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 40 (v := 75558165761213562553419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 7 (v := 76738757381930973856843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 47 (v := 77919349002648385160267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 70 (v := 79099940623365796463691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 81 (v := 80280532244083207767115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 33 (v := 81461123864800619070539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 59 (v := 82641715485518030373963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 74 (v := 83822307106235441677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 49 (v := 113337097624170724262987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 94 (v := 151116029487127885972555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 60 (v := 152296621107845297275979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 2 (v := 153477212728562708579403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 39 (v := 154657804349280119882827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 60 (v := 155838395969997531186251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 7 (v := 157018987590714942489675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 36 (v := 158199579211432353793099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 62 (v := 159380170832149765096523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 80 (v := 160560762452867176399947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 15 (v := 161741354073584587703371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 29 (v := 162921945694301999006795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 45 (v := 164102537315019410310219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 53 (v := 165283128935736821613643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 67 (v := 166463720556454232917067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 75 (v := 167644312177171644220491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 84 (v := 168824903797889055523915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 91 (v := 170005495418606466827339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 35 (v := 172366678660041289434187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 59 (v := 174727861901476112041035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 86 (v := 177089045142910934647883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 7 (v := 179450228384345757254731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 29 (v := 181811411625780579861579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 50 (v := 188894961350085047682123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 16 (v := 193617327832954692895819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 79 (v := 207784427281563628536907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 88 (v := 212506793764433273750603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 0 (v := 226673893213042209391691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 39 (v := 227854484833759620695115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 54 (v := 229035076454477031998539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 61 (v := 230215668075194443301963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 64 (v := 231396259695911854605387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 91 (v := 232576851316629265908811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 6 (v := 233757442937346677212235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 12), (9, 11), (10, 11)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3184, [(1, 4), (2, 5), (6, 9), (7, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 302035299239134283 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 302035299239134283) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 302035299239134283 keys moves eq walked)
end BirchLeaf5x1
namespace BirchLeaf5x2
def keys : List Nat := [590265675390846027, 1181181886392802149451, 2361773507110213452875, 4722956748545036059723, 7084139989979858666571, 9445323231414681273419, 11806506472849503880267, 14167689714284326487115, 16528872955719149093963, 18890056197153971700811, 21251239438588794307659, 23612422680023616914507, 25973605921458439521355, 28334789162893262128203, 30695972404328084735051, 37779522128632552555595, 42501888611502197769291, 56668988060111133410379, 61391354542980778624075, 75558453991589714265163, 77919637233024536872011, 80280820474459359478859, 82642003715894182085707, 113337385854546875974731, 151116317717504037684299, 153477500958938860291147, 155838684200373682897995, 158199867441808505504843, 160561050683243328111691, 162922233924678150718539, 165283417166112973325387, 167644600407547795932235, 170005783648982618539083, 172366966890417441145931, 174728150131852263752779, 177089333373287086359627, 179450516614721908966475, 181811699856156731573323, 188895249580461199393867, 193617616063330844607563, 207784715511939780248651, 212507081994809425462347, 226674181443418361103435, 229035364684853183710283, 231396547926288006317131, 233757731167722828923979, 264453113306375522813003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 140 (v := 590265675390846027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 101 (v := 1181181886392802149451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 137 (v := 2361773507110213452875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 25 (v := 4722956748545036059723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 30 (v := 7084139989979858666571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 143 (v := 9445323231414681273419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 29 (v := 11806506472849503880267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 35 (v := 14167689714284326487115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 171 (v := 16528872955719149093963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 158 (v := 18890056197153971700811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 90 (v := 21251239438588794307659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 98 (v := 23612422680023616914507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 160 (v := 25973605921458439521355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 28 (v := 28334789162893262128203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 116 (v := 30695972404328084735051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 40 (v := 37779522128632552555595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 68 (v := 42501888611502197769291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 187 (v := 56668988060111133410379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 22 (v := 61391354542980778624075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 93 (v := 75558453991589714265163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 101 (v := 77919637233024536872011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 127 (v := 80280820474459359478859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 182 (v := 82642003715894182085707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 20 (v := 113337385854546875974731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 77 (v := 151116317717504037684299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 186 (v := 153477500958938860291147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 0 (v := 155838684200373682897995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 45 (v := 158199867441808505504843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 113 (v := 160561050683243328111691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 74 (v := 162922233924678150718539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 87 (v := 165283417166112973325387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 93 (v := 167644600407547795932235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 89 (v := 170005783648982618539083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 105 (v := 172366966890417441145931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 23 (v := 174728150131852263752779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 88 (v := 177089333373287086359627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 60 (v := 179450516614721908966475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 129 (v := 181811699856156731573323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 43 (v := 188895249580461199393867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 131 (v := 193617616063330844607563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 100 (v := 207784715511939780248651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 75 (v := 212507081994809425462347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 8 (v := 226674181443418361103435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 46 (v := 229035364684853183710283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 56 (v := 231396547926288006317131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 34 (v := 233757731167722828923979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 41 (v := 264453113306375522813003) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 590265675390846027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 590265675390846027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 590265675390846027 keys moves eq walked)
end BirchLeaf5x2
namespace BirchLeaf5x3
def keys : List Nat := [1166726427694269515, 2362349967862516876363, 4723533209297339483211, 9445899692166984696907, 14168266175036629910603, 18890632657906275124299, 23612999140775920337995, 28335365623645565551691, 37780098589384855979083, 42502465072254501192779, 56669564520863436833867, 61391931003733082047563, 75559030452342017688651, 80281396935211662902347, 113337962315299179398219, 151116894178256341107787, 155839260661125986321483, 160561627143995631535179, 165283993626865276748875, 170006360109734921962571, 174728726592604567176267, 179451093075474212389963, 188895826041213502817355, 193618192524083148031051, 207785291972692083672139, 212507658455561728885835, 226674757904170664526923, 231397124387040309740619, 264453689767127826236491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 23 (v := 1166726427694269515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 19 (v := 2362349967862516876363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 92 (v := 4723533209297339483211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 9 (v := 9445899692166984696907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 79 (v := 14168266175036629910603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 18 (v := 18890632657906275124299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 139 (v := 23612999140775920337995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 78 (v := 28335365623645565551691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 96 (v := 37780098589384855979083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 115 (v := 42502465072254501192779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 12 (v := 56669564520863436833867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 33 (v := 61391931003733082047563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 154 (v := 75559030452342017688651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 180 (v := 80281396935211662902347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 53 (v := 113337962315299179398219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 150 (v := 151116894178256341107787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 66 (v := 155839260661125986321483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 169 (v := 160561627143995631535179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 128 (v := 165283993626865276748875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 140 (v := 170006360109734921962571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 63 (v := 174728726592604567176267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 108 (v := 179451093075474212389963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 99 (v := 188895826041213502817355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 178 (v := 193618192524083148031051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 116 (v := 207785291972692083672139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 85 (v := 212507658455561728885835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 68 (v := 226674757904170664526923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 105 (v := 231397124387040309740619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 74 (v := 264453689767127826236491) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1600, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 12), (3, 7), (6, 10), (7, 10), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1166726427694269515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1166726427694269515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1166726427694269515 keys moves eq walked)
end BirchLeaf5x3
