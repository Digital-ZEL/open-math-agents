import Batch007
import Batch012
import Batch016
import Batch023
import Batch025
import Batch027
import Batch028
import Batch033
import Batch036
import Batch038
import Batch042
import Batch043
import Batch044
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch097
import Batch100
import Batch101
import Batch103
import Batch105
import Batch106
import Batch109
import Batch115
import Batch116
import Batch119
import Batch123
import Batch124
import Batch125
import Batch129
import Batch131
import Batch134
import Batch135
import Batch139
import Batch143
import Batch145
import Batch147
import Batch157
import Batch159
import Batch160
import Batch161
import Batch162
import Batch167
import Batch168
import Batch171
import Batch175
import Batch176
import Batch181
import Batch183
import Batch185
import Batch186
import Batch188
import Batch189
import Batch192
import Batch193
import Batch194
import Batch207
import Batch209
import Batch210
import Batch214
import Batch216
import Batch217
import Batch219
import Batch220
import Batch222
import Batch223
import Batch224
import Batch227
import Batch228
import Batch235
import Batch236
import Batch241
import Batch248
import Batch250
import Batch256
import Batch257
import Batch258
import Batch262
import Batch263
import Batch277
import Batch278
import Batch280
import Batch307
import Batch312
import Batch315
import Batch316
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x15
def keys : List Nat := [19888671526270043211, 610184481884975694923, 1200480292243681346635, 2381071912961092650059, 2971367723319798301771, 3561663533678503953483, 4742255154395915256907, 5332550964754620908619, 5922846775113326560331, 7103438395830737863755, 9464621637265560470603, 10645213257982971774027, 11825804878700383077451, 13006396499417794380875, 14186988120135205684299, 15367579740852616987723, 16548171361570028291147, 28354087568744141325387, 29534679189461552628811, 30715270810178963932235, 33076454051613786539083, 35437637293048609145931, 37798820534483431752779, 38389116344842137404491, 40160003775918254359627, 40750299586276960011339, 42521187017353076966475, 43111482827711782618187, 44882370258787899573323, 47243553500222722180171, 49604736741657544787019, 51965919983092367393867, 54327103224527190000715, 66133019431701303034955, 68494202673136125641803, 70855385914570948248651, 73216569156005770855499, 75577752397440593462347, 76168048207799299114059, 77938935638875416069195, 78529231449234121720907, 80300118880310238676043, 80890414690668944327755, 82661302121745061282891, 85022485363179883889739, 87383668604614706496587, 89744851846049529103435, 92106035087484351710283, 103911951294658464744523, 106273134536093287351371, 108634317777528109958219, 110995501018962932565067, 113356684260397755171915, 113946980070756460823627, 115717867501832577778763, 118079050743267400385611, 120440233984702222992459, 122801417226137045599307, 125162600467571868206155, 127523783709006690813003, 129884966950441513419851, 141690883157615626454091, 144052066399050449060939, 146413249640485271667787, 151135616123354916881483, 152316207744072328184907, 155857982606224562095179, 157038574226941973398603, 160580349089094207308875, 161760940709811618612299, 165302715571963852522571, 166483307192681263825995, 179469815020572788163659, 180650406641290199467083, 184192181503442433377355, 226693479849269240300619, 231415846332138885514315, 236138212815008530728011, 240860579297878175941707, 255027678746487111582795, 259750045229356756796491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 35 (v := 19888671526270043211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 128 (v := 610184481884975694923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 107 (v := 1200480292243681346635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 16 (v := 2381071912961092650059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 146 (v := 2971367723319798301771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 181 (v := 3561663533678503953483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 91 (v := 4742255154395915256907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 105 (v := 5332550964754620908619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 154 (v := 5922846775113326560331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 190 (v := 7103438395830737863755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 34 (v := 9464621637265560470603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 32 (v := 10645213257982971774027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 1 (v := 11825804878700383077451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 107 (v := 13006396499417794380875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 64 (v := 14186988120135205684299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 76 (v := 15367579740852616987723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 45 (v := 16548171361570028291147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 90 (v := 28354087568744141325387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 178 (v := 29534679189461552628811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 83 (v := 30715270810178963932235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 139 (v := 33076454051613786539083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 32 (v := 35437637293048609145931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 118 (v := 37798820534483431752779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 86 (v := 38389116344842137404491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 182 (v := 40160003775918254359627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 72 (v := 40750299586276960011339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 148 (v := 42521187017353076966475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 140 (v := 43111482827711782618187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 59 (v := 44882370258787899573323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 8 (v := 47243553500222722180171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 95 (v := 49604736741657544787019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 184 (v := 51965919983092367393867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 101 (v := 54327103224527190000715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 50 (v := 66133019431701303034955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 72 (v := 68494202673136125641803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 157 (v := 70855385914570948248651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 183 (v := 73216569156005770855499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 147 (v := 75577752397440593462347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 78 (v := 76168048207799299114059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 190 (v := 77938935638875416069195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 172 (v := 78529231449234121720907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 16 (v := 80300118880310238676043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 35 (v := 80890414690668944327755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 151 (v := 82661302121745061282891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 139 (v := 85022485363179883889739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 24 (v := 87383668604614706496587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 142 (v := 89744851846049529103435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 179 (v := 92106035087484351710283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 0 (v := 103911951294658464744523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 1 (v := 106273134536093287351371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 13 (v := 108634317777528109958219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 156 (v := 110995501018962932565067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 87 (v := 113356684260397755171915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 88 (v := 113946980070756460823627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 43 (v := 115717867501832577778763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 101 (v := 118079050743267400385611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 122 (v := 120440233984702222992459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 47 (v := 122801417226137045599307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 73 (v := 125162600467571868206155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 19 (v := 127523783709006690813003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 85 (v := 129884966950441513419851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 16 (v := 141690883157615626454091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 134 (v := 144052066399050449060939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 68 (v := 146413249640485271667787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 105 (v := 151135616123354916881483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 20 (v := 152316207744072328184907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 130 (v := 155857982606224562095179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 128 (v := 157038574226941973398603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 118 (v := 160580349089094207308875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 177 (v := 161760940709811618612299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 98 (v := 165302715571963852522571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 40 (v := 166483307192681263825995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 9 (v := 179469815020572788163659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 70 (v := 180650406641290199467083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 41 (v := 184192181503442433377355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 29 (v := 226693479849269240300619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 73 (v := 231415846332138885514315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 6 (v := 236138212815008530728011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 71 (v := 240860579297878175941707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 36 (v := 255027678746487111582795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 170 (v := 259750045229356756796491) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 9), (8, 10), (11, 12)]), (120, [(11, 12)]), (240, [(3, 4), (7, 9), (8, 10), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (432, [(3, 4), (7, 9), (8, 10), (11, 12)]), (464, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1128, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1576, [(11, 12)]), (1608, [(5, 6), (11, 12)]), (1640, [(11, 12)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2512, [(3, 4), (5, 6), (7, 9), (8, 10), (11, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 19888671526270043211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19888671526270043211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19888671526270043211 keys moves eq walked)
end CedarLeaf5x15
namespace CedarLeaf5x16
def keys : List Nat := [22194514535483737163, 612490324894189388875, 1202786135252895040587, 2383377755970306344011, 2973673566329011995723, 3563969376687717647435, 7105744238839951557707, 7696040049198657209419, 8286335859557362861131, 9466927480274774164555, 10647519100992185467979, 11828110721709596771403, 13008702342427008074827, 16550477204579241985099, 17731068825296653288523, 28356393411753355019339, 29536985032470766322763, 30717576653188177626187, 31898168273905588929611, 35439943136057822839883, 37801126377492645446731, 38391422187851351098443, 40162309618927468053579, 40752605429286173705291, 44884676101797113267275, 45474971912155818918987, 47245859343231935874123, 49607042584666758480971, 54329409067536403694667, 66135325274710516728907, 68496508516145339335755, 73218874999014984549451, 75580058240449807156299, 76170354050808512808011, 77941241481884629763147, 78531537292243335414859, 82663607964754274976843, 83253903775112980628555, 85024791206189097583691, 87385974447623920190539, 92108340930493565404235, 103914257137667678438475, 106275440379102501045323, 110997806861972146259019, 113358990103406968865867, 113949285913765674517579, 115720173344841791472715, 116310469155200497124427, 120442539827711436686411, 122803723069146259293259, 125164906310581081900107, 129887272793450727113803, 141693189000624840148043, 144054372242059662754891, 151137921966364130575435, 152318513587081541878859, 160582654932103421002827, 161763246552820832306251, 179472120863582001857611, 180652712484299413161035, 226695785692278453994571, 236140518658017744421963, 255029984589496325276747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 139 (v := 22194514535483737163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 147 (v := 612490324894189388875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 148 (v := 1202786135252895040587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 76 (v := 2383377755970306344011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 154 (v := 2973673566329011995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 19 (v := 3563969376687717647435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 52 (v := 7105744238839951557707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 137 (v := 7696040049198657209419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 15 (v := 8286335859557362861131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 127 (v := 9466927480274774164555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 54 (v := 10647519100992185467979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 53 (v := 11828110721709596771403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 120 (v := 13008702342427008074827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 67 (v := 16550477204579241985099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 77 (v := 17731068825296653288523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 167 (v := 28356393411753355019339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 1 (v := 29536985032470766322763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 120 (v := 30717576653188177626187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 10 (v := 31898168273905588929611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 50 (v := 35439943136057822839883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 6 (v := 37801126377492645446731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 102 (v := 38391422187851351098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 36 (v := 40162309618927468053579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 78 (v := 40752605429286173705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 96 (v := 44884676101797113267275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 30 (v := 45474971912155818918987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 78 (v := 47245859343231935874123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 135 (v := 49607042584666758480971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 117 (v := 54329409067536403694667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 88 (v := 66135325274710516728907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 95 (v := 68496508516145339335755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 3 (v := 73218874999014984549451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 56 (v := 75580058240449807156299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 83 (v := 76170354050808512808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 12 (v := 77941241481884629763147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 173 (v := 78531537292243335414859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 163 (v := 82663607964754274976843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 53 (v := 83253903775112980628555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 1 (v := 85024791206189097583691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 30 (v := 87385974447623920190539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 181 (v := 92108340930493565404235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 37 (v := 103914257137667678438475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 5 (v := 106275440379102501045323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 158 (v := 110997806861972146259019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 124 (v := 113358990103406968865867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 93 (v := 113949285913765674517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 45 (v := 115720173344841791472715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 81 (v := 116310469155200497124427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 123 (v := 120442539827711436686411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 66 (v := 122803723069146259293259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 74 (v := 125164906310581081900107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 86 (v := 129887272793450727113803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 28 (v := 141693189000624840148043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 135 (v := 144054372242059662754891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 11 (v := 151137921966364130575435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 39 (v := 152318513587081541878859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 14 (v := 160582654932103421002827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 189 (v := 161763246552820832306251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 80 (v := 179472120863582001857611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 80 (v := 180652712484299413161035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 122 (v := 226695785692278453994571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 59 (v := 236140518658017744421963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 72 (v := 255029984589496325276747) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1096, [(5, 6)]), (1216, [(5, 6)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1472, [(5, 6)]), (1600, [(5, 6)]), (1608, [(5, 6)]), (1640, [(11, 12)]), (1728, [(5, 6)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (1984, [(5, 6)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 22194514535483737163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22194514535483737163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22194514535483737163 keys moves eq walked)
end CedarLeaf5x16
