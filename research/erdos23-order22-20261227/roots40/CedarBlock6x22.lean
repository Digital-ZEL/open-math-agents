import Batch004
import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch049
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch073
import Batch074
import Batch083
import Batch088
import Batch096
import Batch113
import Batch123
import Batch128
import Batch149
import Batch153
import Batch165
import Batch179
import Batch213
import Batch218
import Batch232
import Batch233
import Batch247
import Batch255
import Batch262
import Batch284
import Batch291
import Batch304
import Batch305
import Batch311
import Batch323
import Batch324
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
import Group16
import Group17
import Group18
import Group19
import Group21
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
namespace CedarLeaf6x19
def keys : List Nat := [9238300660825785419, 18898704232139406640203, 37788170163617987494987, 75567102026575149204555, 113346033889532310914123, 151124965752489472623691, 188903897615446634333259, 226682829478403796042827, 264461761341360957752395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 86 (v := 9238300660825785419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 149 (v := 18898704232139406640203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 51 (v := 37788170163617987494987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 96 (v := 75567102026575149204555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 16 (v := 113346033889532310914123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 188 (v := 151124965752489472623691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 33 (v := 188903897615446634333259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 190 (v := 226682829478403796042827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 191 (v := 264461761341360957752395) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(768, [(11, 12)])]
theorem walked : RowMask.check 9238300660825785419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9238300660825785419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9238300660825785419 keys moves eq walked)
end CedarLeaf6x19
namespace CedarLeaf6x20
def keys : List Nat := [9526531036977497163, 1190118151754388800587, 2370709772471800104011, 3551301393189211407435, 4731893013906622710859, 5912484634624034014283, 7093076255341445317707, 8273667876058856621131, 9454259496776267924555, 10634851117493679227979, 11815442738211090531403, 12996034358928501834827, 14176625979645913138251, 15357217600363324441675, 16537809221080735745099, 17718400841798147048523, 18898992462515558351947, 21260175703950380958795, 23621358945385203565643, 25982542186820026172491, 28343725428254848779339, 30704908669689671386187, 37788458393994139206731, 40149641635428961813579, 42510824876863784420427, 44872008118298607027275, 56677924325472720061515, 59039107566907542668363, 61400290808342365275211, 63761474049777187882059, 75567390256951300916299, 76747981877668712219723, 80289756739820946129995, 81470348360538357433419, 113346322119908462625867, 151125253982865624335435, 152305845603583035638859, 153486437224300446942283, 154667028845017858245707, 155847620465735269549131, 157028212086452680852555, 158208803707170092155979, 159389395327887503459403, 160569986948604914762827, 161750578569322326066251, 162931170190039737369675, 164111761810757148673099, 165292353431474559976523, 166472945052191971279947, 167653536672909382583371, 168834128293626793886795, 188904185845822786045003, 191265369087257608651851, 193626552328692431258699, 195987735570127253865547, 226683117708779947754571, 227863709329497359057995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 25 (v := 9526531036977497163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 34 (v := 1190118151754388800587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 15 (v := 2370709772471800104011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 4 (v := 3551301393189211407435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 61 (v := 4731893013906622710859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 31 (v := 5912484634624034014283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 84 (v := 7093076255341445317707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 48 (v := 8273667876058856621131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 86 (v := 9454259496776267924555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 44 (v := 10634851117493679227979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 80 (v := 11815442738211090531403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 26 (v := 12996034358928501834827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 54 (v := 14176625979645913138251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 78 (v := 15357217600363324441675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 5 (v := 16537809221080735745099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 27 (v := 17718400841798147048523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 60 (v := 18898992462515558351947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 49 (v := 21260175703950380958795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 13 (v := 23621358945385203565643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 73 (v := 25982542186820026172491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 10 (v := 28343725428254848779339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 67 (v := 30704908669689671386187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 81 (v := 37788458393994139206731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 66 (v := 40149641635428961813579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 29 (v := 42510824876863784420427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 86 (v := 44872008118298607027275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 36 (v := 56677924325472720061515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 59 (v := 59039107566907542668363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 72 (v := 61400290808342365275211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 86 (v := 63761474049777187882059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 58 (v := 75567390256951300916299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 20 (v := 76747981877668712219723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 1 (v := 80289756739820946129995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 44 (v := 81470348360538357433419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 64 (v := 113346322119908462625867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 20 (v := 151125253982865624335435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 78 (v := 152305845603583035638859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 16 (v := 153486437224300446942283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 52 (v := 154667028845017858245707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 77 (v := 155847620465735269549131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 21 (v := 157028212086452680852555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 49 (v := 158208803707170092155979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 73 (v := 159389395327887503459403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 88 (v := 160569986948604914762827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 18 (v := 161750578569322326066251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 35 (v := 162931170190039737369675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 48 (v := 164111761810757148673099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 58 (v := 165292353431474559976523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 70 (v := 166472945052191971279947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 80 (v := 167653536672909382583371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 88 (v := 168834128293626793886795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 69 (v := 188904185845822786045003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 5 (v := 191265369087257608651851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 31 (v := 193626552328692431258699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 54 (v := 195987735570127253865547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 16 (v := 226683117708779947754571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 47 (v := 227863709329497359057995) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9526531036977497163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9526531036977497163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9526531036977497163 keys moves eq walked)
end CedarLeaf6x20
namespace CedarLeaf6x21
def keys : List Nat := [10391222165432632395, 2371574463600255239243, 4732757705035077846091, 9455124187904723059787, 14177490670774368273483, 18899857153644013487179, 21261040395078836094027, 23622223636513658700875, 28344590119383303914571, 37789323085122594341963, 40150506326557416948811, 42511689567992239555659, 56678789016601175196747, 61401155499470820410443, 75568254948079756051531, 80290621430949401265227, 113347186811036917761099, 118069553293906562974795, 151126118673994079470667, 155848485156863724684363, 160570851639733369898059, 165293218122603015111755, 188905050536951241180235, 193627417019820886393931, 226683982399908402889803, 231406348882778048103499, 264462914262865564599371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 179 (v := 10391222165432632395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 132 (v := 2371574463600255239243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 32 (v := 4732757705035077846091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 137 (v := 9455124187904723059787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 141 (v := 14177490670774368273483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 21 (v := 18899857153644013487179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 61 (v := 21261040395078836094027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 71 (v := 23622223636513658700875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 81 (v := 28344590119383303914571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 137 (v := 37789323085122594341963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 5 (v := 40150506326557416948811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 128 (v := 42511689567992239555659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 26 (v := 56678789016601175196747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 155 (v := 61401155499470820410443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 176 (v := 75568254948079756051531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 191 (v := 80290621430949401265227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 71 (v := 113347186811036917761099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 180 (v := 118069553293906562974795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 85 (v := 151126118673994079470667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 163 (v := 155848485156863724684363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 133 (v := 160570851639733369898059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 44 (v := 165293218122603015111755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 116 (v := 188905050536951241180235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 31 (v := 193627417019820886393931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 77 (v := 226683982399908402889803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 139 (v := 231406348882778048103499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 48 (v := 264462914262865564599371) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (3648, [(0, 10), (1, 3), (2, 12), (3, 7), (4, 5), (5, 8), (6, 9), (7, 9), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 10391222165432632395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10391222165432632395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10391222165432632395 keys moves eq walked)
end CedarLeaf6x21
namespace CedarLeaf6x22
def keys : List Nat := [10679452541584344139, 1191271073258995647563, 2371862693976406950987, 3552454314693818254411, 5913637556128640861259, 7094229176846052164683, 8274820797563463468107, 9455412418280874771531, 10636004038998286074955, 11816595659715697378379, 12997187280433108681803, 15358370521867931288651, 16538962142585342592075, 17719553763302753895499, 21261328625454987805771, 28344878349759455626315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 4 (v := 10679452541584344139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 135 (v := 1191271073258995647563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 149 (v := 2371862693976406950987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 95 (v := 3552454314693818254411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 64 (v := 5913637556128640861259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 37 (v := 7094229176846052164683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 151 (v := 8274820797563463468107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 153 (v := 9455412418280874771531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 137 (v := 10636004038998286074955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 32 (v := 11816595659715697378379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 62 (v := 12997187280433108681803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 37 (v := 15358370521867931288651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 173 (v := 16538962142585342592075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 52 (v := 17719553763302753895499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 74 (v := 21261328625454987805771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 92 (v := 28344878349759455626315) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (192, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (256, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (320, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (352, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (416, [(0, 8), (1, 10), (2, 11), (3, 12), (4, 10), (5, 10), (6, 10), (7, 12), (8, 12), (9, 12), (10, 11)]), (448, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (512, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (544, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (576, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (608, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (768, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (800, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (832, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (864, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1024, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1040, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1088, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (1104, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (1536, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 12)]), (2048, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2064, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2112, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2128, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2176, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2192, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2240, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2256, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2560, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (2624, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8)]), (3072, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3088, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 8), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 10679452541584344139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10679452541584344139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10679452541584344139 keys moves eq walked)
end CedarLeaf6x22
