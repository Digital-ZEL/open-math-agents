import Batch002
import Batch012
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch039
import Batch040
import Batch044
import Batch045
import Batch047
import Batch048
import Batch057
import Batch063
import Batch068
import Batch071
import Batch078
import Batch079
import Batch081
import Batch087
import Batch090
import Batch095
import Batch105
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch156
import Batch160
import Batch163
import Batch172
import Batch174
import Batch176
import Batch178
import Batch183
import Batch185
import Batch186
import Batch187
import Batch191
import Batch193
import Batch194
import Batch195
import Batch199
import Batch200
import Batch202
import Batch204
import Batch206
import Batch209
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch230
import Batch242
import Batch254
import Batch259
import Batch265
import Batch276
import Batch297
import Batch300
import Batch303
import Batch309
import Batch314
import Batch315
import Batch317
import Batch320
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x15
def keys : List Nat := [2882658226841617483, 1183474278944252920907, 2364065899661664224331, 4725249141096486831179, 5905840761813898134603, 7086432382531309438027, 9447615623966132044875, 11808798865400954651723, 14169982106835777258571, 16531165348270599865419, 18892348589705422472267, 20072940210422833775691, 23614715072575067685963, 28337081555444712899659, 33059448038314358113355, 56671280452662584181835, 57851872073379995485259, 61393646935532229395531, 66116013418401874609227, 70838379901271519822923, 75560746384141165036619, 76741338004858576340043, 77921929625575987643467, 80283112867010810250315, 82644296108445632857163, 85005479349880455464011, 87366662591315278070859, 89727845832750100677707, 92089029074184923284555, 94450212315619745891403, 95630803936337157194827, 99172578798489391105099, 103894945281359036318795, 108617311764228681532491, 132229144178576907600971, 133409735799294318904395, 136951510661446552814667, 141673877144316198028363, 146396243627185843242059, 151118610110055488455755, 153479793351490311062603, 160563343075794778883147, 162924526317229601489995, 170008076041534069310539, 179452809007273359737931, 207787007904491231020107, 217231740870230521447499, 226676473835969811874891, 229037657077404634481739, 236121206801709102302283, 238482390043143924909131, 245565939767448392729675, 255010672733187683157067, 283344871630405554439243, 292789604596144844866635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 15 (v := 2882658226841617483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 50 (v := 1183474278944252920907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 127 (v := 2364065899661664224331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 67 (v := 4725249141096486831179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 82 (v := 5905840761813898134603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 151 (v := 7086432382531309438027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 168 (v := 9447615623966132044875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 140 (v := 11808798865400954651723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 165 (v := 14169982106835777258571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 66 (v := 16531165348270599865419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 147 (v := 18892348589705422472267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 44 (v := 20072940210422833775691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 22 (v := 23614715072575067685963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 18 (v := 28337081555444712899659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 176 (v := 33059448038314358113355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 65 (v := 56671280452662584181835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 34 (v := 57851872073379995485259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 64 (v := 61393646935532229395531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 47 (v := 66116013418401874609227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 50 (v := 70838379901271519822923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 106 (v := 75560746384141165036619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 10 (v := 76741338004858576340043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 140 (v := 77921929625575987643467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 84 (v := 80283112867010810250315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 25 (v := 82644296108445632857163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 40 (v := 85005479349880455464011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 144 (v := 87366662591315278070859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 16 (v := 89727845832750100677707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 151 (v := 92089029074184923284555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 160 (v := 94450212315619745891403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 182 (v := 95630803936337157194827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 117 (v := 99172578798489391105099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 2 (v := 103894945281359036318795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 110 (v := 108617311764228681532491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 112 (v := 132229144178576907600971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 70 (v := 133409735799294318904395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 128 (v := 136951510661446552814667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 112 (v := 141673877144316198028363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 190 (v := 146396243627185843242059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 138 (v := 151118610110055488455755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 46 (v := 153479793351490311062603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 131 (v := 160563343075794778883147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 116 (v := 162924526317229601489995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 76 (v := 170008076041534069310539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 44 (v := 179452809007273359737931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 167 (v := 207787007904491231020107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 103 (v := 217231740870230521447499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 18 (v := 226676473835969811874891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 61 (v := 229037657077404634481739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 43 (v := 236121206801709102302283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 132 (v := 238482390043143924909131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 58 (v := 245565939767448392729675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 159 (v := 255010672733187683157067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 63 (v := 283344871630405554439243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 17 (v := 292789604596144844866635) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1360, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(11, 12)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1872, [(11, 12)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 2882658226841617483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2882658226841617483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2882658226841617483 keys moves eq walked)
end FjordLeaf7x15
namespace FjordLeaf7x16
def keys : List Nat := [3170888602993329227, 593466698961698980939, 1183762509320404632651, 1774058319679110284363, 2364354130037815936075, 2954649940396521587787, 3544945750755227239499, 4725537371472638542923, 5315833181831344194635, 5906128992190049846347, 6496424802548755498059, 7086720612907461149771, 7677016423266166801483, 8267312233624872453195, 9447903854342283756619, 11809087095777106363467, 14170270337211928970315, 16531453578646751577163, 18892636820081574184011, 19482932630440279835723, 20073228440798985487435, 20663524251157691139147, 23615003302951219397707, 24205299113309925049419, 24795594923668630701131, 28337369785820864611403, 33059736268690509825099, 56671568683038735893579, 57261864493397441545291, 57852160303756147197003, 58442456114114852848715, 61393935165908381107275, 61984230976267086758987, 62574526786625792410699, 66116301648778026320971, 70838668131647671534667, 75561034614517316748363, 76741626235234728051787, 77922217855952139355211, 79102809476669550658635, 80283401097386961962059, 81463992718104373265483, 82644584338821784568907, 83825175959539195872331, 85005767580256607175755, 87366950821691429782603, 89728134063126252389451, 92089317304561074996299, 94450500545995897603147, 95631092166713308906571, 99172867028865542816843, 100353458649582954120267, 103895233511735188030539, 108617599994604833244235, 132229432408953059312715, 133410024029670470616139, 136951798891822704526411, 138132390512540115829835, 141674165374692349740107, 146396531857561994953803, 151118898340431640167499, 153480081581866462774347, 160563631306170930594891, 162924814547605753201739, 170008364271910221022283, 179453097237649511449675, 207787296134867382731851, 217232029100606673159243, 226676762066345963586635, 229037945307780786193483, 236121495032085254014027, 238482678273520076620875, 245566227997824544441419, 255010960963563834868811, 283345159860781706150987, 292789892826520996578379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 57 (v := 3170888602993329227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 42 (v := 593466698961698980939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 91 (v := 1183762509320404632651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 38 (v := 1774058319679110284363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 169 (v := 2364354130037815936075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 111 (v := 2954649940396521587787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 136 (v := 3544945750755227239499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 106 (v := 4725537371472638542923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 84 (v := 5315833181831344194635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 122 (v := 5906128992190049846347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 145 (v := 6496424802548755498059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 191 (v := 7086720612907461149771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 117 (v := 7677016423266166801483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 48 (v := 8267312233624872453195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 13 (v := 9447903854342283756619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 178 (v := 11809087095777106363467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 178 (v := 14170270337211928970315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 75 (v := 16531453578646751577163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 176 (v := 18892636820081574184011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 91 (v := 19482932630440279835723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 65 (v := 20073228440798985487435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 40 (v := 20663524251157691139147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 43 (v := 23615003302951219397707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 62 (v := 24205299113309925049419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 142 (v := 24795594923668630701131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 47 (v := 28337369785820864611403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 184 (v := 33059736268690509825099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 76 (v := 56671568683038735893579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 170 (v := 57261864493397441545291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 37 (v := 57852160303756147197003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 131 (v := 58442456114114852848715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 72 (v := 61393935165908381107275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 119 (v := 61984230976267086758987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 151 (v := 62574526786625792410699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 58 (v := 66116301648778026320971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 58 (v := 70838668131647671534667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 146 (v := 75561034614517316748363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 39 (v := 76741626235234728051787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 155 (v := 77922217855952139355211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 191 (v := 79102809476669550658635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 122 (v := 80283401097386961962059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 125 (v := 81463992718104373265483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 36 (v := 82644584338821784568907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 70 (v := 83825175959539195872331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 58 (v := 85005767580256607175755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 149 (v := 87366950821691429782603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 24 (v := 89728134063126252389451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 152 (v := 92089317304561074996299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 176 (v := 94450500545995897603147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 0 (v := 95631092166713308906571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 127 (v := 99172867028865542816843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 128 (v := 100353458649582954120267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 14 (v := 103895233511735188030539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 118 (v := 108617599994604833244235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 114 (v := 132229432408953059312715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 71 (v := 133410024029670470616139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 129 (v := 136951798891822704526411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 30 (v := 138132390512540115829835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 119 (v := 141674165374692349740107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 4 (v := 146396531857561994953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 179 (v := 151118898340431640167499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 88 (v := 153480081581866462774347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 167 (v := 160563631306170930594891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 154 (v := 162924814547605753201739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 105 (v := 170008364271910221022283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 72 (v := 179453097237649511449675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 178 (v := 207787296134867382731851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 113 (v := 217232029100606673159243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 58 (v := 226676762066345963586635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 76 (v := 229037945307780786193483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 61 (v := 236121495032085254014027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 137 (v := 238482678273520076620875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 74 (v := 245566227997824544441419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 171 (v := 255010960963563834868811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 65 (v := 283345159860781706150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 24 (v := 292789892826520996578379) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (120, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 3170888602993329227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3170888602993329227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3170888602993329227 keys moves eq walked)
end FjordLeaf7x16
