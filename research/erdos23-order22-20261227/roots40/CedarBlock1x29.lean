import Batch008
import Batch012
import Batch016
import Batch023
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch076
import Batch078
import Batch084
import Batch116
import Batch119
import Batch120
import Batch124
import Batch125
import Batch126
import Batch130
import Batch132
import Batch134
import Batch135
import Batch168
import Batch171
import Batch173
import Batch181
import Batch184
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch308
import Batch309
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x27
def keys : List Nat := [27698404488024360011, 18917164335966605214795, 37806630267445186069579, 75585562130402347779147, 151143425856316671198283, 226701289582230994617419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 73 (v := 27698404488024360011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 49 (v := 18917164335966605214795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 96 (v := 37806630267445186069579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 160 (v := 75585562130402347779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 124 (v := 151143425856316671198283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 21 (v := 226701289582230994617419) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(768, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)])]
theorem walked : RowMask.check 27698404488024360011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27698404488024360011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27698404488024360011 keys moves eq walked)
end CedarLeaf1x27
namespace CedarLeaf1x28
def keys : List Nat := [27842519676100215883, 618138330034805867595, 1208434140393511519307, 3569617381828334126155, 4750209002545745429579, 5930800623263156733003, 8291983864697979339851, 18917308451154681070667, 19507604261513386722379, 37806774382633261925451, 38397070192991967577163, 38987366003350673228875, 41348549244785495835723, 42529140865502907139147, 43709732486220318442571, 46070915727655141049419, 76766297866307834938443, 152324161592222158357579, 157046528075091803571275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 75 (v := 27842519676100215883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 165 (v := 618138330034805867595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 181 (v := 1208434140393511519307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 44 (v := 3569617381828334126155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 51 (v := 4750209002545745429579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 15 (v := 5930800623263156733003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 30 (v := 8291983864697979339851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 51 (v := 18917308451154681070667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 140 (v := 19507604261513386722379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 98 (v := 37806774382633261925451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 112 (v := 38397070192991967577163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 177 (v := 38987366003350673228875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 191 (v := 41348549244785495835723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 60 (v := 42529140865502907139147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 95 (v := 43709732486220318442571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 95 (v := 46070915727655141049419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 122 (v := 76766297866307834938443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 54 (v := 152324161592222158357579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 148 (v := 157046528075091803571275) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(24, [(2, 3), (10, 12), (11, 12)]), (32, [(1, 2), (4, 5), (8, 10), (9, 11)]), (40, [(1, 2), (4, 5), (8, 10), (9, 11)]), (56, [(2, 3), (10, 12), (11, 12)]), (96, [(1, 2), (4, 5), (8, 10), (9, 11)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(1, 2), (4, 5), (8, 10), (9, 11)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (288, [(1, 2), (4, 5), (8, 10), (9, 11)]), (296, [(1, 2), (4, 5), (8, 10), (9, 11)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(1, 2), (4, 5), (8, 10), (9, 11)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(1, 2), (4, 5), (8, 10), (9, 11)]), (536, [(2, 3), (10, 12), (11, 12)]), (544, [(1, 2), (4, 5), (8, 10), (9, 11)]), (552, [(1, 2), (4, 5), (8, 10), (9, 11)]), (568, [(2, 3), (10, 12), (11, 12)]), (608, [(1, 2), (4, 5), (8, 10), (9, 11)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(1, 2), (4, 5), (8, 10), (9, 11)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (768, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (776, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (800, [(1, 2), (4, 5), (8, 10), (9, 11)]), (808, [(1, 2), (4, 5), (8, 10), (9, 11)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(1, 2), (4, 5), (8, 10), (9, 11)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1024, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1032, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1048, [(2, 3), (10, 12), (11, 12)]), (1088, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1104, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(1, 2), (4, 5), (8, 10), (9, 11)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2048, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2056, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2072, [(2, 3), (10, 12), (11, 12)]), (2080, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2088, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2096, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2104, [(2, 3), (10, 12), (11, 12)]), (2112, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2144, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2160, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(1, 2), (4, 5), (8, 10), (9, 11)]), (2288, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3072, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3080, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3088, [(0, 10), (1, 2), (2, 8), (3, 9), (4, 5), (5, 12), (6, 11), (7, 10), (10, 12)]), (3096, [(2, 3), (10, 12), (11, 12)]), (3136, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3152, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(1, 2), (4, 5), (8, 10), (9, 11)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 27842519676100215883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27842519676100215883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27842519676100215883 keys moves eq walked)
end CedarLeaf1x28
namespace CedarLeaf1x29
def keys : List Nat := [27986634864176071755, 618282445222881723467, 1208578255581587375179, 2389169876298998678603, 3569761497016409982027, 4750353117733821285451, 5930944738451232588875, 7111536359168643892299, 8292127979886055195723, 18917452566342756926539, 19507748376701462578251, 21278635807777579533387, 37806918497821337781323, 38397214308180043433035, 38987510118538749084747, 40168101739256160388171, 41348693359973571691595, 42529284980690982995019, 43709876601408394298443, 44890468222125805601867, 46071059842843216905291, 75585850360778499490891, 76176146171137205142603, 76766441981495910794315, 80308216843648144704587, 81488808464365556008011, 151143714086692822910027, 152324305707410234213451, 153504897328127645516875, 154685488948845056820299, 155866080569562468123723, 157046672190279879427147, 158227263810997290730571, 159407855431714702033995, 226701577812607146329163, 227882169433324557632587, 231423944295476791542859, 232604535916194202846283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 79 (v := 27986634864176071755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 169 (v := 618282445222881723467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 185 (v := 1208578255581587375179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 140 (v := 2389169876298998678603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 47 (v := 3569761497016409982027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 54 (v := 4750353117733821285451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 18 (v := 5930944738451232588875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 89 (v := 7111536359168643892299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 33 (v := 8292127979886055195723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 55 (v := 18917452566342756926539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 144 (v := 19507748376701462578251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 83 (v := 21278635807777579533387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 101 (v := 37806918497821337781323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 115 (v := 38397214308180043433035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 180 (v := 38987510118538749084747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 80 (v := 40168101739256160388171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 1 (v := 41348693359973571691595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 62 (v := 42529284980690982995019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 97 (v := 43709876601408394298443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 116 (v := 44890468222125805601867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 97 (v := 46071059842843216905291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 164 (v := 75585850360778499490891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 89 (v := 76176146171137205142603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 125 (v := 76766441981495910794315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 152 (v := 80308216843648144704587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 89 (v := 81488808464365556008011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 129 (v := 151143714086692822910027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 58 (v := 152324305707410234213451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 164 (v := 153504897328127645516875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 88 (v := 154685488948845056820299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 182 (v := 155866080569562468123723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 151 (v := 157046672190279879427147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 45 (v := 158227263810997290730571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 32 (v := 159407855431714702033995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 25 (v := 226701577812607146329163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 16 (v := 227882169433324557632587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 109 (v := 231423944295476791542859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 9 (v := 232604535916194202846283) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (296, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (768, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (776, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (800, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 27986634864176071755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27986634864176071755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27986634864176071755 keys moves eq walked)
end CedarLeaf1x29
