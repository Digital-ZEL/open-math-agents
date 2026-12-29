import Batch010
import Batch017
import Batch024
import Batch035
import Batch039
import Batch044
import Batch053
import Batch061
import Batch066
import Batch077
import Batch081
import Batch090
import Batch091
import Batch099
import Batch118
import Batch121
import Batch125
import Batch131
import Batch132
import Batch134
import Batch140
import Batch144
import Batch150
import Batch151
import Batch154
import Batch158
import Batch238
import Batch244
import Batch258
import Batch260
import Batch287
import Batch289
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x50
def keys : List Nat := [48446628713120334923, 4770813111582765548619, 9493179594452410762315, 18937912560191701189707, 23660279043061346403403, 28382645525930991617099, 37827378491670282044491, 42549744974539927258187, 47272111457409572471883, 56716844423148862899275, 66161577388888153326667, 151164174080541767173195, 160608907046281057600587, 188943105943498928882763, 198387838909238219310155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 130 (v := 48446628713120334923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 140 (v := 4770813111582765548619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 101 (v := 9493179594452410762315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 162 (v := 18937912560191701189707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 23 (v := 23660279043061346403403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 66 (v := 28382645525930991617099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 27 (v := 37827378491670282044491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 51 (v := 42549744974539927258187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 119 (v := 47272111457409572471883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 124 (v := 56716844423148862899275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 25 (v := 66161577388888153326667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 164 (v := 151164174080541767173195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 25 (v := 160608907046281057600587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 21 (v := 188943105943498928882763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 126 (v := 198387838909238219310155) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)])]
theorem walked : RowMask.check 48446628713120334923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48446628713120334923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48446628713120334923 keys moves eq walked)
end EmberLeaf6x50
namespace EmberLeaf6x51
def keys : List Nat := [49023089465423758411, 1229614710182835061835, 2410206330900246365259, 4771389572335068972107, 5951981193052480275531, 7132572813769891578955, 9493756055204714185803, 11854939296639536792651, 14216122538074359399499, 18938489020944004613195, 20119080641661415916619, 23660855503813649826891, 24841447124531061130315, 28383221986683295040587, 37827954952422585467979, 39008546573139996771403, 40189138193857408074827, 42550321435292230681675, 43730913056009641985099, 44911504676727053288523, 47272687918161875895371, 49633871159596698502219, 56717420883901166322763, 57898012504618577626187, 61439787366770811536459, 66162153849640456750155, 151164750541294070596683, 153525933782728893203531, 160609483507033361024075, 162970666748468183630923, 188943682404251232306251, 191304865645686054913099, 198388415369990522733643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 141 (v := 49023089465423758411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 161 (v := 1229614710182835061835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 189 (v := 2410206330900246365259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 147 (v := 4771389572335068972107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 108 (v := 5951981193052480275531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 51 (v := 7132572813769891578955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 111 (v := 9493756055204714185803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 64 (v := 11854939296639536792651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 63 (v := 14216122538074359399499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 171 (v := 18938489020944004613195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 17 (v := 20119080641661415916619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 27 (v := 23660855503813649826891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 110 (v := 24841447124531061130315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 73 (v := 28383221986683295040587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 37 (v := 37827954952422585467979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 27 (v := 39008546573139996771403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 15 (v := 40189138193857408074827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 57 (v := 42550321435292230681675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 112 (v := 43730913056009641985099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 188 (v := 44911504676727053288523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 125 (v := 47272687918161875895371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 57 (v := 49633871159596698502219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 127 (v := 56717420883901166322763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 122 (v := 57898012504618577626187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 99 (v := 61439787366770811536459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 27 (v := 66162153849640456750155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 175 (v := 151164750541294070596683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 103 (v := 153525933782728893203531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 33 (v := 160609483507033361024075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 158 (v := 162970666748468183630923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 31 (v := 188943682404251232306251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 38 (v := 191304865645686054913099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 130 (v := 198388415369990522733643) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 9), (7, 11), (8, 12), (9, 11)])]
theorem walked : RowMask.check 49023089465423758411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49023089465423758411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49023089465423758411 keys moves eq walked)
end EmberLeaf6x51
