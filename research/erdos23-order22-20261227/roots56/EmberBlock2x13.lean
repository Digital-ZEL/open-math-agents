import Batch002
import Batch003
import Batch012
import Batch014
import Batch020
import Batch026
import Batch027
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch072
import Batch078
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch111
import Batch112
import Batch119
import Batch120
import Batch127
import Batch132
import Batch137
import Batch164
import Batch174
import Batch175
import Batch178
import Batch179
import Batch185
import Batch196
import Batch201
import Batch202
import Batch205
import Batch231
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch265
import Batch266
import Batch270
import Batch271
import Batch272
import Batch274
import Batch276
import Batch282
import Batch283
import Batch287
import Batch290
import Batch292
import Batch294
import Batch303
import Batch304
import Batch309
import Batch311
import Batch313
import Batch317
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x10
def keys : List Nat := [4058607760123036747, 1184650228477534340171, 2365241849194945643595, 3545833469912356947019, 4726425090629768250443, 5907016711347179553867, 7087608332064590857291, 8268199952782002160715, 9448791573499413464139, 10629383194216824767563, 11809974814934236070987, 12990566435651647374411, 18893524539238703891531, 21254707780673526498379, 23615891022108349105227, 25977074263543171712075, 28338257504977994318923, 30699440746412816925771, 37782990470717284746315, 38963582091434696049739, 42505356953586929960011, 43685948574304341263435, 47227723436456575173707, 75561922333674446455883, 77923105575109269062731, 80284288816544091669579, 82645472057978914276427, 94451388265153027310667, 96812571506587849917515, 99173754748022672524363, 151119786059588769875019, 160564519025328060302411, 170009251991067350729803, 179453984956806641157195, 188898717922545931584587, 198343450888285222011979, 226677649785503093294155, 245567115716981674148939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 160 (v := 4058607760123036747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 137 (v := 1184650228477534340171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 68 (v := 2365241849194945643595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 179 (v := 3545833469912356947019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 186 (v := 4726425090629768250443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 162 (v := 5907016711347179553867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 81 (v := 7087608332064590857291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 87 (v := 8268199952782002160715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 104 (v := 9448791573499413464139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 49 (v := 10629383194216824767563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 66 (v := 11809974814934236070987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 12 (v := 12990566435651647374411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 54 (v := 18893524539238703891531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 51 (v := 21254707780673526498379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 87 (v := 23615891022108349105227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 61 (v := 25977074263543171712075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 124 (v := 28338257504977994318923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 86 (v := 30699440746412816925771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 169 (v := 37782990470717284746315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 20 (v := 38963582091434696049739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 117 (v := 42505356953586929960011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 9 (v := 43685948574304341263435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 4 (v := 47227723436456575173707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 37 (v := 75561922333674446455883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 186 (v := 77923105575109269062731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 191 (v := 80284288816544091669579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 49 (v := 82645472057978914276427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 25 (v := 94451388265153027310667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 30 (v := 96812571506587849917515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 150 (v := 99173754748022672524363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 84 (v := 151119786059588769875019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 64 (v := 160564519025328060302411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 173 (v := 170009251991067350729803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 148 (v := 179453984956806641157195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 157 (v := 188898717922545931584587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 92 (v := 198343450888285222011979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 140 (v := 226677649785503093294155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 114 (v := 245567115716981674148939) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 10), (1, 12), (2, 9), (3, 4), (5, 7), (6, 8)])]
theorem walked : RowMask.check 4058607760123036747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4058607760123036747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4058607760123036747 keys moves eq walked)
end EmberLeaf2x10
namespace EmberLeaf2x11
def keys : List Nat := [4635068512426460235, 9449368034251716887627, 18894100999991007315019, 37783566931469588169803, 75562498794426749879371, 94451964725905330734155, 151120362520341073298507, 170009828451819654153291, 188899294383298235008075, 226678226246255396717643, 245567692177733977572427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 13 (v := 4635068512426460235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 134 (v := 9449368034251716887627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 96 (v := 18894100999991007315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 17 (v := 37783566931469588169803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 74 (v := 75562498794426749879371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 41 (v := 94451964725905330734155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 128 (v := 151120362520341073298507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 23 (v := 170009828451819654153291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 5 (v := 188899294383298235008075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 177 (v := 226678226246255396717643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 130 (v := 245567692177733977572427) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)])]
theorem walked : RowMask.check 4635068512426460235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4635068512426460235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4635068512426460235 keys moves eq walked)
end EmberLeaf2x11
namespace EmberLeaf2x12
def keys : List Nat := [4923298888578171979, 595219109247283823691, 1185514919605989475403, 2366106540323400778827, 3546698161040812082251, 4727289781758223385675, 5907881402475634689099, 7088473023193045992523, 8269064643910457295947, 9449656264627868599371, 10039952074986574251083, 10630247885345279902795, 11810839506062691206219, 12991431126780102509643, 14172022747497513813067, 15352614368214925116491, 16533205988932336419915, 17713797609649747723339, 18894389230367159026763, 19484685040725864678475, 21255572471801981633611, 23616755713236804240459, 25977938954671626847307, 28339122196106449454155, 30700305437541272061003, 37783855161845739881547, 38374150972204445533259, 38964446782563151184971, 42506221644715385095243, 43686813265432796398667, 47228588127585030308939, 75562787024802901591115, 77923970266237724197963, 80285153507672546804811, 82646336749107369411659, 94452252956281482445899, 96813436197716305052747, 99174619439151127659595, 101535802680585950266443, 151120650750717225010251, 152301242371434636313675, 153481833992152047617099, 154662425612869458920523, 155843017233586870223947, 157023608854304281527371, 158204200475021692830795, 159384792095739104134219, 170010116682195805865035, 172371299923630628471883, 174732483165065451078731, 177093666406500273685579, 188899582613674386719819, 190080174234391798023243, 193621949096544031933515, 194802540717261443236939, 226678514476631548429387, 229039697718066371036235, 231400880959501193643083, 245567980408110129284171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 41 (v := 4923298888578171979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 66 (v := 595219109247283823691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 165 (v := 1185514919605989475403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 90 (v := 2366106540323400778827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 10 (v := 3546698161040812082251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 22 (v := 4727289781758223385675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 188 (v := 5907881402475634689099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 102 (v := 7088473023193045992523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 108 (v := 8269064643910457295947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 149 (v := 9449656264627868599371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 57 (v := 10039952074986574251083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 61 (v := 10630247885345279902795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 80 (v := 11810839506062691206219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 22 (v := 12991431126780102509643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 34 (v := 14172022747497513813067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 3 (v := 15352614368214925116491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 109 (v := 16533205988932336419915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 39 (v := 17713797609649747723339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 123 (v := 18894389230367159026763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 97 (v := 19484685040725864678475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 69 (v := 21255572471801981633611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 109 (v := 23616755713236804240459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 77 (v := 25977938954671626847307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 138 (v := 28339122196106449454155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 95 (v := 30700305437541272061003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 43 (v := 37783855161845739881547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 30 (v := 38374150972204445533259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 27 (v := 38964446782563151184971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 142 (v := 42506221644715385095243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 13 (v := 43686813265432796398667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 17 (v := 47228588127585030308939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 97 (v := 75562787024802901591115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 1 (v := 77923970266237724197963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 22 (v := 80285153507672546804811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 56 (v := 82646336749107369411659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 55 (v := 94452252956281482445899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 35 (v := 96813436197716305052747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 163 (v := 99174619439151127659595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 44 (v := 101535802680585950266443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 155 (v := 151120650750717225010251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 120 (v := 152301242371434636313675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 111 (v := 153481833992152047617099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 24 (v := 154662425612869458920523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 3 (v := 155843017233586870223947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 64 (v := 157023608854304281527371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 97 (v := 158204200475021692830795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 178 (v := 159384792095739104134219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 49 (v := 170010116682195805865035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 170 (v := 172371299923630628471883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 149 (v := 174732483165065451078731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 120 (v := 177093666406500273685579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 29 (v := 188899582613674386719819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 120 (v := 190080174234391798023243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 85 (v := 193621949096544031933515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 22 (v := 194802540717261443236939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 7 (v := 226678514476631548429387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 83 (v := 229039697718066371036235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 9 (v := 231400880959501193643083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 144 (v := 245567980408110129284171) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (536, [(11, 12)]), (648, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (3168, [(0, 10), (1, 12), (2, 3), (3, 7), (4, 9), (5, 9), (6, 11), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)]), (3360, [(0, 10), (1, 9), (2, 12), (3, 4), (4, 7), (5, 7), (6, 8), (8, 12), (9, 11)]), (3392, [(0, 10), (1, 3), (2, 12), (3, 7), (5, 9), (6, 11), (7, 11), (8, 10), (9, 10), (10, 11), (11, 12)]), (3424, [(0, 10), (1, 3), (2, 12), (3, 7), (5, 9), (6, 11), (7, 11), (8, 10)])]
theorem walked : RowMask.check 4923298888578171979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4923298888578171979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4923298888578171979 keys moves eq walked)
end EmberLeaf2x12
namespace EmberLeaf2x13
def keys : List Nat := [5211529264729883723, 1185803149982141187147, 2366394770699552490571, 4727578012134375097419, 7088761253569197704267, 9449944495004020311115, 10630536115721431614539, 11811127736438842917963, 14172310977873665524811, 16533494219308488131659, 18894677460743310738507, 21255860702178133345355, 23617043943612955952203, 25978227185047778559051, 28339410426482601165899, 30700593667917423772747, 37784143392221891593291, 38964735012939302896715, 42506509875091536806987, 47228876357961182020683, 75563075255179053302859, 77924258496613875909707, 80285441738048698516555, 82646624979483521123403, 94452541186657634157643, 96813724428092456764491, 99174907669527279371339, 151120938981093376721995, 153482122222528199328843, 155843305463963021935691, 158204488705397844542539, 170010404912571957576779, 172371588154006780183627, 174732771395441602790475, 177093954636876425397323, 188899870844050538431563, 193622237326920183645259, 226678802707007700141131, 229039985948442522747979, 231401169189877345354827, 233762352431312167961675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 68 (v := 5211529264729883723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 190 (v := 1185803149982141187147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 117 (v := 2366394770699552490571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 46 (v := 4727578012134375097419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 122 (v := 7088761253569197704267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 167 (v := 9449944495004020311115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 77 (v := 10630536115721431614539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 98 (v := 11811127736438842917963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 45 (v := 14172310977873665524811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 114 (v := 16533494219308488131659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 149 (v := 18894677460743310738507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 92 (v := 21255860702178133345355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 131 (v := 23617043943612955952203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 91 (v := 25978227185047778559051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 154 (v := 28339410426482601165899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 105 (v := 30700593667917423772747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 67 (v := 37784143392221891593291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 34 (v := 38964735012939302896715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 164 (v := 42506509875091536806987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 33 (v := 47228876357961182020683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 123 (v := 75563075255179053302859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 12 (v := 77924258496613875909707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 45 (v := 80285441738048698516555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 64 (v := 82646624979483521123403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 74 (v := 94452541186657634157643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 43 (v := 96813724428092456764491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 178 (v := 99174907669527279371339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 182 (v := 151120938981093376721995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 138 (v := 153482122222528199328843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 27 (v := 155843305463963021935691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 117 (v := 158204488705397844542539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 75 (v := 170010404912571957576779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 1 (v := 172371588154006780183627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 170 (v := 174732771395441602790475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 134 (v := 177093954636876425397323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 53 (v := 188899870844050538431563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 106 (v := 193622237326920183645259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 33 (v := 226678802707007700141131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 94 (v := 229039985948442522747979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 32 (v := 231401169189877345354827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 55 (v := 233762352431312167961675) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (592, [(11, 12)]), (656, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(11, 12)]), (1376, [(0, 10), (1, 12), (2, 9), (3, 4), (5, 7), (6, 8)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3360, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3424, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 5211529264729883723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5211529264729883723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5211529264729883723 keys moves eq walked)
end EmberLeaf2x13
