import Batch003
import Batch012
import Batch014
import Batch015
import Batch020
import Batch027
import Batch031
import Batch037
import Batch038
import Batch041
import Batch045
import Batch072
import Batch073
import Batch078
import Batch079
import Batch087
import Batch088
import Batch090
import Batch112
import Batch119
import Batch120
import Batch122
import Batch125
import Batch127
import Batch128
import Batch132
import Batch133
import Batch135
import Batch164
import Batch165
import Batch172
import Batch179
import Batch183
import Batch196
import Batch200
import Batch202
import Batch203
import Batch204
import Batch231
import Batch232
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch266
import Batch270
import Batch272
import Batch273
import Batch274
import Batch283
import Batch287
import Batch288
import Batch289
import Batch290
import Batch292
import Batch304
import Batch308
import Batch311
import Batch312
import Batch317
import Batch318
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x11
def keys : List Nat := [4923859643836859467, 595219670002542511179, 1185515480361248162891, 2366107101078659466315, 3546698721796070769739, 4727290342513482073163, 5907881963230893376587, 7088473583948304680011, 8269065204665715983435, 18894389791122417714251, 19484685601481123365963, 20074981411839829017675, 23616756273992062927947, 24797347894709474231371, 37783855722600998569035, 38374151532959704220747, 38964447343318409872459, 40145038964035821175883, 41325630584753232479307, 42506222205470643782731, 43686813826188055086155, 44867405446905466389579, 46047997067622877693003, 75562787585558160278603, 76743379206275571582027, 80285154068427805492299, 81465745689145216795723, 94452253517036741133387, 95632845137754152436811, 99174619999906386347083, 100355211620623797650507, 151120651311472483697739, 152301242932189895001163, 153481834552907306304587, 154662426173624717608011, 155843017794342128911435, 157023609415059540214859, 158204201035776951518283, 159384792656494362821707, 170010117242951064552523, 171190708863668475855947, 174732483725820709766219, 175913075346538121069643, 188899583174429645407307, 190080174795147056710731, 191260766415864468014155, 192441358036581879317579, 193621949657299290621003, 194802541278016701924427, 195983132898734113227851, 197163724519451524531275, 226678515037386807116875, 227859106658104218420299, 231400881520256452330571, 232581473140973863633995, 245567980968865387971659, 246748572589582799275083, 250290347451735033185355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 43 (v := 4923859643836859467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 68 (v := 595219670002542511179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 167 (v := 1185515480361248162891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 92 (v := 2366107101078659466315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 12 (v := 3546698721796070769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 24 (v := 4727290342513482073163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 190 (v := 5907881963230893376587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 104 (v := 7088473583948304680011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 110 (v := 8269065204665715983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 125 (v := 18894389791122417714251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 99 (v := 19484685601481123365963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 106 (v := 20074981411839829017675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 111 (v := 23616756273992062927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 171 (v := 24797347894709474231371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 45 (v := 37783855722600998569035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 32 (v := 38374151532959704220747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 29 (v := 38964447343318409872459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 56 (v := 40145038964035821175883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 126 (v := 41325630584753232479307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 144 (v := 42506222205470643782731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 15 (v := 43686813826188055086155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 87 (v := 44867405446905466389579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 59 (v := 46047997067622877693003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 99 (v := 75562787585558160278603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 87 (v := 76743379206275571582027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 24 (v := 80285154068427805492299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 170 (v := 81465745689145216795723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 57 (v := 94452253517036741133387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 19 (v := 95632845137754152436811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 165 (v := 99174619999906386347083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 142 (v := 100355211620623797650507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 157 (v := 151120651311472483697739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 122 (v := 152301242932189895001163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 113 (v := 153481834552907306304587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 26 (v := 154662426173624717608011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 5 (v := 155843017794342128911435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 66 (v := 157023609415059540214859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 99 (v := 158204201035776951518283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 180 (v := 159384792656494362821707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 51 (v := 170010117242951064552523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 6 (v := 171190708863668475855947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 151 (v := 174732483725820709766219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 28 (v := 175913075346538121069643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 31 (v := 188899583174429645407307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 122 (v := 190080174795147056710731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 69 (v := 191260766415864468014155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 66 (v := 192441358036581879317579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 87 (v := 193621949657299290621003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 24 (v := 194802541278016701924427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 106 (v := 195983132898734113227851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 191 (v := 197163724519451524531275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 9 (v := 226678515037386807116875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 165 (v := 227859106658104218420299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 11 (v := 231400881520256452330571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 172 (v := 232581473140973863633995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 146 (v := 245567980968865387971659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 9 (v := 246748572589582799275083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 142 (v := 250290347451735033185355) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (3408, [(0, 12), (1, 10), (2, 11), (3, 4), (4, 6), (5, 8), (6, 7), (10, 12), (11, 12)])]
theorem walked : RowMask.check 4923859643836859467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4923859643836859467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4923859643836859467 keys moves eq walked)
end EmberLeaf0x11
namespace EmberLeaf0x12
def keys : List Nat := [5788550772291994699, 2366971792207114601547, 4728155033641937208395, 18895254482250872849483, 23617620965120518063179, 37784720413729453704267, 40145903655164276311115, 42507086896599098917963, 75563652276686615413835, 80286018759556260627531, 94453118208165196268619, 99175484691034841482315, 151121516002600938832971, 155843882485470584046667, 170010981934079519687755, 174733348416949164901451, 188900447865558100542539, 193622814348427745756235, 226679379728515262252107, 231401746211384907465803, 245568845659993843106891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 107 (v := 5788550772291994699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 156 (v := 2366971792207114601547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 83 (v := 4728155033641937208395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 186 (v := 18895254482250872849483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 164 (v := 23617620965120518063179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 102 (v := 37784720413729453704267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 96 (v := 40145903655164276311115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 3 (v := 42507086896599098917963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 157 (v := 75563652276686615413835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 76 (v := 80286018759556260627531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 96 (v := 94453118208165196268619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 3 (v := 99175484691034841482315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 28 (v := 151121516002600938832971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 63 (v := 155843882485470584046667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 112 (v := 170010981934079519687755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 10 (v := 174733348416949164901451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 88 (v := 188900447865558100542539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 137 (v := 193622814348427745756235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 65 (v := 226679379728515262252107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 60 (v := 231401746211384907465803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 183 (v := 245568845659993843106891) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (608, [(11, 12)]), (3392, [(0, 10), (1, 5), (2, 12), (3, 7), (4, 9), (5, 7), (6, 11), (7, 8), (8, 10), (9, 11), (11, 12)])]
theorem walked : RowMask.check 5788550772291994699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5788550772291994699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5788550772291994699 keys moves eq walked)
end EmberLeaf0x12
namespace EmberLeaf0x13
def keys : List Nat := [6076781148443706443, 596372591507149358155, 1186668401865855009867, 2367260022583266313291, 3547851643300677616715, 4728443264018088920139, 5909034884735500223563, 7089626505452911526987, 8270218126170322830411, 18895542712627024561227, 19485838522985730212939, 20076134333344435864651, 23617909195496669774923, 24798500816214081078347, 37785008644105605416011, 38375304454464311067723, 38965600264823016719435, 40146191885540428022859, 41326783506257839326283, 42507375126975250629707, 43687966747692661933131, 44868558368410073236555, 46049149989127484539979, 75563940507062767125579, 76744532127780178429003, 80286306989932412339275, 81466898610649823642699, 94453406438541347980363, 95633998059258759283787, 99175772921410993194059, 100356364542128404497483, 151121804232977090544715, 152302395853694501848139, 155844170715846735758411, 157024762336564147061835, 170011270164455671399499, 171191861785173082702923, 174733636647325316613195, 175914228268042727916619, 188900736095934252254283, 190081327716651663557707, 193623102578803897467979, 194803694199521308771403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 120 (v := 6076781148443706443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 81 (v := 596372591507149358155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 16 (v := 1186668401865855009867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 169 (v := 2367260022583266313291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 30 (v := 3547851643300677616715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 95 (v := 4728443264018088920139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 13 (v := 5909034884735500223563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 139 (v := 7089626505452911526987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 125 (v := 8270218126170322830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 7 (v := 18895542712627024561227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 106 (v := 19485838522985730212939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 134 (v := 20076134333344435864651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 174 (v := 23617909195496669774923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 180 (v := 24798500816214081078347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 115 (v := 37785008644105605416011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 45 (v := 38375304454464311067723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 42 (v := 38965600264823016719435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 107 (v := 40146191885540428022859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 129 (v := 41326783506257839326283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 14 (v := 42507375126975250629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 20 (v := 43687966747692661933131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 109 (v := 44868558368410073236555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 62 (v := 46049149989127484539979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 167 (v := 75563940507062767125579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 110 (v := 76744532127780178429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 85 (v := 80286306989932412339275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 178 (v := 81466898610649823642699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 104 (v := 94453406438541347980363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 29 (v := 95633998059258759283787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 10 (v := 99175772921410993194059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 146 (v := 100356364542128404497483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 41 (v := 151121804232977090544715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 134 (v := 152302395853694501848139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 74 (v := 155844170715846735758411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 75 (v := 157024762336564147061835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 125 (v := 170011270164455671399499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 14 (v := 171191861785173082702923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 19 (v := 174733636647325316613195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 35 (v := 175914228268042727916619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 100 (v := 188900736095934252254283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 128 (v := 190081327716651663557707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 147 (v := 193623102578803897467979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 28 (v := 194803694199521308771403) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (568, [(11, 12)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3152, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3344, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3392, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)]), (3408, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 6076781148443706443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6076781148443706443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6076781148443706443 keys moves eq walked)
end EmberLeaf0x13
namespace EmberLeaf0x14
def keys : List Nat := [6941472276898841675, 4729307955146544055371, 18896407403755479696459, 23618773886625124910155, 37785873335234060551243, 42508239818103705764939, 75564805198191222260811, 80287171681060867474507, 94454271129669803115595, 99176637612539448329291, 151122668924105545679947, 170012134855584126534731, 188901600787062707389515, 226680532650019869099083, 245569998581498449953867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 177 (v := 6941472276898841675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 133 (v := 4729307955146544055371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 63 (v := 18896407403755479696459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 12 (v := 23618773886625124910155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 165 (v := 37785873335234060551243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 46 (v := 42508239818103705764939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 21 (v := 75564805198191222260811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 114 (v := 80287171681060867474507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 139 (v := 94454271129669803115595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 23 (v := 99176637612539448329291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 98 (v := 151122668924105545679947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 181 (v := 170012134855584126534731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 149 (v := 188901600787062707389515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 116 (v := 226680532650019869099083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 28 (v := 245569998581498449953867) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 6941472276898841675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6941472276898841675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6941472276898841675 keys moves eq walked)
end EmberLeaf0x14
