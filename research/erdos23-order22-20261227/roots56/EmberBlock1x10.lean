import Batch002
import Batch003
import Batch012
import Batch014
import Batch020
import Batch027
import Batch031
import Batch037
import Batch045
import Batch048
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch070
import Batch072
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch093
import Batch095
import Batch100
import Batch104
import Batch106
import Batch107
import Batch109
import Batch112
import Batch119
import Batch122
import Batch127
import Batch137
import Batch164
import Batch172
import Batch179
import Batch183
import Batch187
import Batch190
import Batch212
import Batch216
import Batch218
import Batch221
import Batch231
import Batch240
import Batch242
import Batch245
import Batch246
import Batch247
import Batch250
import Batch252
import Batch266
import Batch270
import Batch271
import Batch272
import Batch274
import Batch282
import Batch283
import Batch288
import Batch290
import Batch304
import Batch308
import Batch311
import Batch312
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x8
def keys : List Nat := [4621978824350303307, 9449354944563640730699, 18894087910302931158091, 37783553841781512012875, 113341417567695835432011, 151120349430652997141579, 170009815362131577996363, 188899281293610158851147, 264457145019524482270283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 189 (v := 4621978824350303307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 125 (v := 9449354944563640730699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 80 (v := 18894087910302931158091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 1 (v := 37783553841781512012875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 51 (v := 113341417567695835432011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 112 (v := 151120349430652997141579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 7 (v := 170009815362131577996363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 181 (v := 188899281293610158851147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 60 (v := 264457145019524482270283) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1152, [(11, 12)]), (1664, [(11, 12)]), (3072, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 4621978824350303307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4621978824350303307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4621978824350303307 keys moves eq walked)
end EmberLeaf1x8
namespace EmberLeaf1x9
def keys : List Nat := [4910209200502015051, 595206019559207666763, 1185501829917913318475, 3546685071352735925323, 4727276692070147228747, 5907868312787558532171, 8269051554222381139019, 9449643174939792442443, 10039938985298498094155, 10630234795657203745867, 12991418037092026352715, 14172009657809437656139, 15352601278526848959563, 17713784519961671566411, 18894376140679082869835, 20074967761396494173259, 22436151002831316780107, 23616742623548728083531, 24797334244266139386955, 27158517485700961993803, 28339109106418373297227, 29519700727135784600651, 31880883968570607207499, 33061475589288018510923, 34242067210005429814347, 36603250451440252421195, 37783842072157663724619, 38374137882516369376331, 42506208555027308938315, 47228575037896954152011, 76743365555832236737611, 81465732038701881951307, 86188098521571527165003, 113341705798071987143755, 113932001608430692795467, 118064072280941632357451, 122786438763811277571147, 151120637661029148853323, 152301229281746560156747, 154662412523181382763595, 155843004143898794067019, 157023595764616205370443, 159384779006051027977291, 170010103592507729708107, 171190695213225141011531, 173551878454659963618379, 174732470075377374921803, 175913061696094786225227, 178274244937529608832075, 188899569523986310562891, 193621936006855955776587, 227859093007660883575883, 232581459490530528789579, 264457433249900633982027, 269179799732770279195723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 32 (v := 4910209200502015051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 63 (v := 595206019559207666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 156 (v := 1185501829917913318475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 2 (v := 3546685071352735925323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 13 (v := 4727276692070147228747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 181 (v := 5907868312787558532171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 102 (v := 8269051554222381139019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 145 (v := 9449643174939792442443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 54 (v := 10039938985298498094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 57 (v := 10630234795657203745867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 18 (v := 12991418037092026352715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 31 (v := 14172009657809437656139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 0 (v := 15352601278526848959563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 37 (v := 17713784519961671566411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 115 (v := 18894376140679082869835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 101 (v := 20074967761396494173259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 119 (v := 22436151002831316780107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 102 (v := 23616742623548728083531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 168 (v := 24797334244266139386955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 120 (v := 27158517485700961993803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 134 (v := 28339109106418373297227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 88 (v := 29519700727135784600651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 149 (v := 31880883968570607207499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 20 (v := 33061475589288018510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 157 (v := 34242067210005429814347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 137 (v := 36603250451440252421195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 34 (v := 37783842072157663724619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 27 (v := 38374137882516369376331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 133 (v := 42506208555027308938315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 13 (v := 47228575037896954152011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 80 (v := 76743365555832236737611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 164 (v := 81465732038701881951307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 173 (v := 86188098521571527165003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 70 (v := 113341705798071987143755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 82 (v := 113932001608430692795467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 73 (v := 118064072280941632357451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 66 (v := 122786438763811277571147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 146 (v := 151120637661029148853323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 111 (v := 152301229281746560156747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 16 (v := 154662412523181382763595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 186 (v := 155843004143898794067019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 57 (v := 157023595764616205370443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 172 (v := 159384779006051027977291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 41 (v := 170010103592507729708107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 1 (v := 171190695213225141011531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 149 (v := 173551878454659963618379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 142 (v := 174732470075377374921803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 25 (v := 175913061696094786225227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 191 (v := 178274244937529608832075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 21 (v := 188899569523986310562891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 78 (v := 193621936006855955776587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 159 (v := 227859093007660883575883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 169 (v := 232581459490530528789579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 75 (v := 264457433249900633982027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 124 (v := 269179799732770279195723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5), (9, 10)]), (152, [(11, 12)]), (160, [(4, 5), (9, 10)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5), (9, 10)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (608, [(4, 5), (9, 10)]), (648, [(11, 12)]), (672, [(4, 5), (9, 10)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5), (9, 10)]), (2144, [(4, 5), (9, 10)]), (2336, [(4, 5), (9, 10)]), (2400, [(4, 5), (9, 10)]), (2592, [(4, 5), (9, 10)]), (2656, [(4, 5), (9, 10)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 4910209200502015051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4910209200502015051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4910209200502015051 keys moves eq walked)
end EmberLeaf1x9
namespace EmberLeaf1x10
def keys : List Nat := [5198439576653726795, 1185790060294065030219, 2366381681011476333643, 4727564922446298940491, 9449931405315944154187, 10630523026033355457611, 11811114646750766761035, 14172297888185589367883, 18894664371055234581579, 20075255991772645885003, 21255847612490057188427, 23617030853924879795275, 28339397336794525008971, 33061763819664170222667, 37784130302533815436363, 40145313543968638043211, 42506496785403460650059, 47228863268273105863755, 75563062165490977145931, 76743653786208388449355, 80285428648360622359627, 85007795131230267573323, 113341994028448138855499, 118064360511317784069195, 122786726994187429282891, 151120925891405300565067, 153482109132840123171915, 155843292374274945778763, 170010391822883881419851, 172371575064318704026699, 174732758305753526633547, 188899857754362462274635, 191261040995797284881483, 193622224237232107488331, 226678789617319623984203, 231401156100189269197899, 264457721480276785693771, 269180087963146430907467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 59 (v := 5198439576653726795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 181 (v := 1185790060294065030219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 108 (v := 2366381681011476333643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 38 (v := 4727564922446298940491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 161 (v := 9449931405315944154187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 71 (v := 10630523026033355457611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 92 (v := 11811114646750766761035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 41 (v := 14172297888185589367883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 140 (v := 18894664371055234581579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 119 (v := 20075255991772645885003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 83 (v := 21255847612490057188427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 124 (v := 23617030853924879795275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 148 (v := 28339397336794525008971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 27 (v := 33061763819664170222667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 58 (v := 37784130302533815436363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 66 (v := 40145313543968638043211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 156 (v := 42506496785403460650059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 27 (v := 47228863268273105863755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 115 (v := 75563062165490977145931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 96 (v := 76743653786208388449355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 38 (v := 80285428648360622359627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 123 (v := 85007795131230267573323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 85 (v := 113341994028448138855499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 86 (v := 118064360511317784069195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 77 (v := 122786726994187429282891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 173 (v := 151120925891405300565067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 129 (v := 153482109132840123171915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 19 (v := 155843292374274945778763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 66 (v := 170010391822883881419851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 184 (v := 172371575064318704026699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 163 (v := 174732758305753526633547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 44 (v := 188899857754362462274635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 79 (v := 191261040995797284881483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 98 (v := 193622224237232107488331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 25 (v := 226678789617319623984203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 25 (v := 231401156100189269197899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 87 (v := 264457721480276785693771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 133 (v := 269180087963146430907467) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (672, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2400, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 5198439576653726795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5198439576653726795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5198439576653726795 keys moves eq walked)
end EmberLeaf1x10
