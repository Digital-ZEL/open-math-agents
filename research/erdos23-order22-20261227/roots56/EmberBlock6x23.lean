import Batch005
import Batch006
import Batch015
import Batch022
import Batch032
import Batch038
import Batch042
import Batch050
import Batch059
import Batch064
import Batch068
import Batch074
import Batch080
import Batch088
import Batch091
import Batch096
import Batch114
import Batch115
import Batch120
import Batch123
import Batch128
import Batch129
import Batch132
import Batch133
import Batch138
import Batch143
import Batch149
import Batch151
import Batch153
import Batch156
import Batch166
import Batch167
import Batch173
import Batch180
import Batch184
import Batch197
import Batch200
import Batch203
import Batch233
import Batch234
import Batch235
import Batch243
import Batch256
import Batch260
import Batch284
import Batch285
import Batch288
import Batch294
import Batch295
import Batch296
import Batch305
import Batch306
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
import Group15
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group23
import Group24
import Group25
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x19
def keys : List Nat := [11553140565701231691, 4733919623435346445387, 9456286106304991659083, 18901019072044282086475, 23623385554913927300171, 28345752037783572513867, 37790485003522862941259, 42512851486392508154955, 47235217969262153368651, 56679950935001443796043, 66124683900740734223435, 75569416866480024650827, 80291783349349669864523, 94458882797958605505611, 151127280592394348069963, 160572013558133638497355, 188906212455351509779531, 198350945421090800206923, 226685144318308671489099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 66 (v := 11553140565701231691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 92 (v := 4733919623435346445387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 14 (v := 9456286106304991659083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 74 (v := 18901019072044282086475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 99 (v := 23623385554913927300171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 124 (v := 28345752037783572513867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 16 (v := 37790485003522862941259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 180 (v := 42512851486392508154955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 20 (v := 47235217969262153368651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 47 (v := 56679950935001443796043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 166 (v := 66124683900740734223435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 47 (v := 75569416866480024650827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 50 (v := 80291783349349669864523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 54 (v := 94458882797958605505611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 160 (v := 151127280592394348069963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 6 (v := 160572013558133638497355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 179 (v := 188906212455351509779531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 188 (v := 198350945421090800206923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 138 (v := 226685144318308671489099) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 11553140565701231691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11553140565701231691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11553140565701231691 keys moves eq walked)
end EmberLeaf6x19
namespace EmberLeaf6x20
def keys : List Nat := [12129601318004655179, 1192721222035415958603, 2373312842752827262027, 4734496084187649868875, 5915087704905061172299, 7095679325622472475723, 9456862567057295082571, 11818045808492117689419, 14179229049926940296267, 16540412291361762903115, 18901595532796585509963, 20082187153513996813387, 23623962015666230723659, 24804553636383642027083, 28346328498535875937355, 37791061464275166364747, 38971653084992577668171, 40152244705709988971595, 42513427947144811578443, 43694019567862222881867, 44874611188579634185291, 47235794430014456792139, 49596977671449279398987, 56680527395753747219531, 57861119016471158522955, 61402893878623392433227, 66125260361493037646923, 75569993327232328074315, 76750584947949739377739, 80292359810101973288011, 81472951430819384591435, 94459459258710908929099, 95640050879428320232523, 99181825741580554142795, 151127857053146651493451, 153489040294581474100299, 160572590018885941920843, 162933773260320764527691, 188906788916103813203019, 191267972157538635809867, 198351521881843103630411, 200712705123277926237259, 226685720779060974912587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 89 (v := 12129601318004655179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 181 (v := 1192721222035415958603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 3 (v := 2373312842752827262027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 108 (v := 4734496084187649868875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 97 (v := 5915087704905061172299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 72 (v := 7095679325622472475723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 35 (v := 9456862567057295082571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 73 (v := 11818045808492117689419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 168 (v := 14179229049926940296267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 187 (v := 16540412291361762903115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 89 (v := 18901595532796585509963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 42 (v := 20082187153513996813387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 106 (v := 23623962015666230723659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 35 (v := 24804553636383642027083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 136 (v := 28346328498535875937355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 37 (v := 37791061464275166364747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 93 (v := 38971653084992577668171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 43 (v := 40152244705709988971595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 3 (v := 42513427947144811578443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 48 (v := 43694019567862222881867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 178 (v := 44874611188579634185291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 36 (v := 47235794430014456792139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 14 (v := 49596977671449279398987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 53 (v := 56680527395753747219531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 64 (v := 57861119016471158522955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 165 (v := 61402893878623392433227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 170 (v := 66125260361493037646923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 69 (v := 75569993327232328074315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 28 (v := 76750584947949739377739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 65 (v := 80292359810101973288011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 39 (v := 81472951430819384591435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 67 (v := 94459459258710908929099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 68 (v := 95640050879428320232523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 86 (v := 99181825741580554142795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 183 (v := 151127857053146651493451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 49 (v := 153489040294581474100299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 27 (v := 160572590018885941920843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 32 (v := 162933773260320764527691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 8 (v := 188906788916103813203019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 143 (v := 191267972157538635809867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 12 (v := 198351521881843103630411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 77 (v := 200712705123277926237259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 160 (v := 226685720779060974912587) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 12129601318004655179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12129601318004655179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12129601318004655179 keys moves eq walked)
end EmberLeaf6x20
namespace EmberLeaf6x21
def keys : List Nat := [13858983574914925643, 18903324915053495780427, 37792790846532076635211, 56682256778010657489995, 75571722709489238344779, 94461188640967819199563, 151129586435403561763915, 188908518298360723473483, 226687450161317885183051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 169 (v := 13858983574914925643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 131 (v := 18903324915053495780427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 106 (v := 37792790846532076635211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 70 (v := 56682256778010657489995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 130 (v := 75571722709489238344779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 98 (v := 94461188640967819199563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 64 (v := 151129586435403561763915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 72 (v := 188908518298360723473483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 28 (v := 226687450161317885183051) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13858983574914925643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13858983574914925643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13858983574914925643 keys moves eq walked)
end EmberLeaf6x21
namespace EmberLeaf6x22
def keys : List Nat := [14147213951066637387, 604443024309772289099, 1194738834668477940811, 2375330455385889244235, 3555922076103300547659, 4736513696820711851083, 5917105317538123154507, 7097696938255534457931, 8278288558972945761355, 18903613145429647492171, 19493908955788353143883, 20084204766147058795595, 23625979628299292705867, 24806571249016704009291, 37793079076908228346955, 38383374887266933998667, 38973670697625639650379, 40154262318343050953803, 41334853939060462257227, 42515445559777873560651, 43696037180495284864075, 44876628801212696167499, 46057220421930107470923, 56682545008386809201739, 57272840818745514853451, 57863136629104220505163, 61404911491256454415435, 62585503111973865718859, 75572010939865390056523, 76752602560582801359947, 80294377422735035270219, 81474969043452446573643, 94461476871343970911307, 95642068492061382214731, 99183843354213616125003, 100364434974931027428427, 151129874665779713475659, 152310466286497124779083, 153491057907214536082507, 154671649527931947385931, 155852241148649358689355, 157032832769366769992779, 158213424390084181296203, 159394016010801592599627, 188908806528736875185227, 190089398149454286488651, 191269989770171697792075, 192450581390889109095499, 193631173011606520398923, 194811764632323931702347, 195992356253041343005771, 197172947873758754309195, 226687738391694036894795, 227868330012411448198219, 231410104874563682108491, 232590696495281093411915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 33 (v := 14147213951066637387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 86 (v := 604443024309772289099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 41 (v := 1194738834668477940811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 23 (v := 2375330455385889244235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 11 (v := 3555922076103300547659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 69 (v := 4736513696820711851083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 37 (v := 5917105317538123154507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 92 (v := 7097696938255534457931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 52 (v := 8278288558972945761355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 63 (v := 18903613145429647492171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 86 (v := 19493908955788353143883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 13 (v := 20084204766147058795595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 15 (v := 23625979628299292705867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 46 (v := 24806571249016704009291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 87 (v := 37793079076908228346955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 25 (v := 38383374887266933998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 43 (v := 38973670697625639650379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 71 (v := 40154262318343050953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 5 (v := 41334853939060462257227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 35 (v := 42515445559777873560651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 71 (v := 43696037180495284864075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 91 (v := 44876628801212696167499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 12 (v := 46057220421930107470923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 38 (v := 56682545008386809201739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 45 (v := 57272840818745514853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 48 (v := 57863136629104220505163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 74 (v := 61404911491256454415435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 78 (v := 62585503111973865718859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 66 (v := 75572010939865390056523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 25 (v := 76752602560582801359947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 9 (v := 80294377422735035270219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 48 (v := 81474969043452446573643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 55 (v := 94461476871343970911307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 74 (v := 95642068492061382214731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 94 (v := 99183843354213616125003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 10 (v := 100364434974931027428427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 25 (v := 151129874665779713475659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 81 (v := 152310466286497124779083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 18 (v := 153491057907214536082507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 54 (v := 154671649527931947385931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 82 (v := 155852241148649358689355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 25 (v := 157032832769366769992779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 52 (v := 158213424390084181296203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 76 (v := 159394016010801592599627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 73 (v := 188908806528736875185227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 91 (v := 190089398149454286488651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 6 (v := 191269989770171697792075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 14 (v := 192450581390889109095499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 34 (v := 193631173011606520398923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 46 (v := 194811764632323931702347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 55 (v := 195992356253041343005771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 59 (v := 197172947873758754309195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 22 (v := 226687738391694036894795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 49 (v := 227868330012411448198219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 80 (v := 231410104874563682108491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 2 (v := 232590696495281093411915) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (792, [(11, 12)])]
theorem walked : RowMask.check 14147213951066637387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14147213951066637387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14147213951066637387 keys moves eq walked)
end EmberLeaf6x22
namespace EmberLeaf6x23
def keys : List Nat := [18470669593342313547, 37797402532550504023115, 75576334395507665732683, 151134198121421989151819, 226692061847336312570955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 151 (v := 18470669593342313547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 58 (v := 37797402532550504023115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 78 (v := 75576334395507665732683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 30 (v := 151134198121421989151819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 155 (v := 226692061847336312570955) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18470669593342313547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18470669593342313547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18470669593342313547 keys moves eq walked)
end EmberLeaf6x23
