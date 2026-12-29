import Batch001
import Batch012
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch028
import Batch030
import Batch036
import Batch037
import Batch039
import Batch040
import Batch044
import Batch045
import Batch047
import Batch057
import Batch063
import Batch068
import Batch071
import Batch078
import Batch079
import Batch081
import Batch087
import Batch090
import Batch091
import Batch094
import Batch105
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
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
import Batch202
import Batch204
import Batch205
import Batch209
import Batch224
import Batch225
import Batch226
import Batch227
import Batch230
import Batch246
import Batch254
import Batch262
import Batch265
import Batch272
import Batch275
import Batch276
import Batch280
import Batch297
import Batch299
import Batch300
import Batch301
import Batch302
import Batch310
import Batch314
import Batch316
import Batch317
import Batch319
import Batch320
import Batch321
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x11
def keys : List Nat := [2017967098386482251, 592313777457092133963, 1182609587815797785675, 1772905398174503437387, 2363201208533209089099, 2953497018891914740811, 3543792829250620392523, 4134088639609326044235, 4724384449968031695947, 5314680260326737347659, 5904976070685442999371, 6495271881044148651083, 7085567691402854302795, 7675863501761559954507, 8266159312120265606219, 9446750932837676909643, 11807934174272499516491, 14169117415707322123339, 16530300657142144730187, 18891483898576967337035, 19481779708935672988747, 20072075519294378640459, 20662371329653084292171, 23613850381446612550731, 24204146191805318202443, 24794442002164023854155, 25384737812522729505867, 28336216864316257764427, 33058583347185902978123, 56670415761534129046603, 57260711571892834698315, 57851007382251540350027, 58441303192610246001739, 61392782244403774260299, 61983078054762479912011, 62573373865121185563723, 63163669675479891215435, 66115148727273419473995, 70837515210143064687691, 75559881693012709901387, 76740473313730121204811, 77921064934447532508235, 79101656555164943811659, 80282248175882355115083, 81462839796599766418507, 82643431417317177721931, 83824023038034589025355, 85004614658752000328779, 87365797900186822935627, 89726981141621645542475, 92088164383056468149323, 94449347624491290756171, 95629939245208702059595, 99171714107360935969867, 100352305728078347273291, 103894080590230581183563, 108616447073100226397259, 132228279487448452465739, 133408871108165863769163, 136950645970318097679435, 138131237591035508982859, 141673012453187742893131, 146395378936057388106827, 151117745418927033320523, 155840111901796678534219, 160562478384666323747915, 165284844867535968961611, 170007211350405614175307, 174729577833275259389003, 179451944316144904602699, 184174310799014549816395, 207786143213362775884875, 212508509696232421098571, 217230876179102066312267, 221953242661971711525963, 226675609144841356739659, 231397975627711001953355, 236120342110580647167051, 240842708593450292380747, 245565075076319937594443, 250287441559189582808139, 255009808042059228021835, 259732174524928873235531, 283344006939277099304011, 288066373422146744517707, 292788739905016389731403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 134 (v := 2017967098386482251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 22 (v := 592313777457092133963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 30 (v := 1182609587815797785675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 30 (v := 1772905398174503437387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 111 (v := 2363201208533209089099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 104 (v := 2953497018891914740811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 118 (v := 3543792829250620392523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 129 (v := 4134088639609326044235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 5 (v := 4724384449968031695947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 66 (v := 5314680260326737347659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 65 (v := 5904976070685442999371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 138 (v := 6495271881044148651083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 137 (v := 7085567691402854302795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 110 (v := 7675863501761559954507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 32 (v := 8266159312120265606219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 101 (v := 9446750932837676909643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 125 (v := 11807934174272499516491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 148 (v := 14169117415707322123339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 53 (v := 16530300657142144730187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 100 (v := 18891483898576967337035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 87 (v := 19481779708935672988747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 36 (v := 20072075519294378640459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 38 (v := 20662371329653084292171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 15 (v := 23613850381446612550731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 60 (v := 24204146191805318202443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 137 (v := 24794442002164023854155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 122 (v := 25384737812522729505867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 157 (v := 28336216864316257764427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 159 (v := 33058583347185902978123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 46 (v := 56670415761534129046603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 167 (v := 57260711571892834698315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 27 (v := 57851007382251540350027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 129 (v := 58441303192610246001739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 59 (v := 61392782244403774260299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 117 (v := 61983078054762479912011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 146 (v := 62573373865121185563723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 11 (v := 63163669675479891215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 20 (v := 66115148727273419473995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 34 (v := 70837515210143064687691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 52 (v := 75559881693012709901387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 2 (v := 76740473313730121204811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 135 (v := 77921064934447532508235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 188 (v := 79101656555164943811659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 70 (v := 80282248175882355115083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 118 (v := 81462839796599766418507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 21 (v := 82643431417317177721931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 67 (v := 83824023038034589025355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 13 (v := 85004614658752000328779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 141 (v := 87365797900186822935627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 3 (v := 89726981141621645542475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 148 (v := 92088164383056468149323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 131 (v := 94449347624491290756171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 178 (v := 95629939245208702059595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 110 (v := 99171714107360935969867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 125 (v := 100352305728078347273291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 171 (v := 103894080590230581183563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 97 (v := 108616447073100226397259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 107 (v := 132228279487448452465739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 67 (v := 133408871108165863769163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 125 (v := 136950645970318097679435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 27 (v := 138131237591035508982859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 94 (v := 141673012453187742893131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 178 (v := 146395378936057388106827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 67 (v := 151117745418927033320523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 169 (v := 155840111901796678534219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 67 (v := 160562478384666323747915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 2 (v := 165284844867535968961611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 29 (v := 170007211350405614175307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 130 (v := 174729577833275259389003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 185 (v := 179451944316144904602699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 14 (v := 184174310799014549816395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 148 (v := 207786143213362775884875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 109 (v := 212508509696232421098571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 78 (v := 217230876179102066312267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 99 (v := 221953242661971711525963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 157 (v := 226675609144841356739659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 184 (v := 231397975627711001953355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 16 (v := 236120342110580647167051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 37 (v := 240842708593450292380747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 30 (v := 245565075076319937594443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 132 (v := 250287441559189582808139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 136 (v := 255009808042059228021835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 155 (v := 259732174524928873235531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 58 (v := 283344006939277099304011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 131 (v := 288066373422146744517707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 191 (v := 292788739905016389731403) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(120, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2017967098386482251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2017967098386482251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2017967098386482251 keys moves eq walked)
end FjordLeaf7x11
namespace FjordLeaf7x12
def keys : List Nat := [2306197474538193995, 4724672680344183407691, 9447039163213828621387, 18891772128953119048779, 28336505094692409476171, 56670703991910280758347, 66115436957649571185739, 75560169923388861613131, 85004902889128152040523, 94449635854867442467915, 103894368820606732895307, 132228567717824604177483, 141673300683563894604875, 151118033649303185032267, 160562766615042475459659, 170007499580781765887051, 179452232546521056314443, 207786431443738927596619, 217231164409478218024011, 226675897375217508451403, 236120630340956798878795, 245565363306696089306187, 255010096272435379733579, 283344295169653251015755, 292789028135392541443147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 144 (v := 2306197474538193995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 13 (v := 4724672680344183407691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 110 (v := 9447039163213828621387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 105 (v := 18891772128953119048779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 166 (v := 28336505094692409476171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 50 (v := 56670703991910280758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 28 (v := 66115436957649571185739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 59 (v := 75560169923388861613131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 19 (v := 85004902889128152040523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 135 (v := 94449635854867442467915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 177 (v := 103894368820606732895307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 108 (v := 132228567717824604177483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 99 (v := 141673300683563894604875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 76 (v := 151118033649303185032267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 75 (v := 160562766615042475459659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 34 (v := 170007499580781765887051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 1 (v := 179452232546521056314443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 152 (v := 207786431443738927596619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 85 (v := 217231164409478218024011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 164 (v := 226675897375217508451403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 22 (v := 236120630340956798878795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 34 (v := 245565363306696089306187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 142 (v := 255010096272435379733579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 59 (v := 283344295169653251015755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 4 (v := 292789028135392541443147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (512, [(8, 9)]), (576, [(11, 12)]), (640, [(8, 9)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1536, [(8, 9)]), (1600, [(11, 12)]), (1664, [(8, 9)]), (1728, [(11, 12)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 2306197474538193995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2306197474538193995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2306197474538193995 keys moves eq walked)
end FjordLeaf7x12
