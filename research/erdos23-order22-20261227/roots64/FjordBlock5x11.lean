import Batch002
import Batch012
import Batch014
import Batch019
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch040
import Batch041
import Batch044
import Batch045
import Batch048
import Batch057
import Batch063
import Batch068
import Batch071
import Batch079
import Batch081
import Batch085
import Batch087
import Batch090
import Batch092
import Batch093
import Batch095
import Batch102
import Batch105
import Batch108
import Batch111
import Batch119
import Batch120
import Batch121
import Batch125
import Batch127
import Batch131
import Batch132
import Batch133
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch148
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch178
import Batch187
import Batch193
import Batch195
import Batch202
import Batch206
import Batch209
import Batch230
import Batch242
import Batch254
import Batch259
import Batch265
import Batch270
import Batch276
import Batch278
import Batch282
import Batch288
import Batch294
import Batch296
import Batch297
import Batch299
import Batch300
import Batch301
import Batch303
import Batch314
import Batch317
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x10
def keys : List Nat := [2902288901001479243, 1183493909618412782667, 2364085530335824086091, 4725268771770646692939, 5905860392488057996363, 7086452013205469299787, 9447635254640291906635, 11808818496075114513483, 14170001737509937120331, 16531184978944759727179, 18892368220379582334027, 20072959841096993637451, 21253551461814404940875, 23614734703249227547723, 25975917944684050154571, 28337101186118872761419, 30698284427553695368267, 33059467668988517975115, 35420650910423340581963, 37781834151858163188811, 38962425772575574492235, 40143017393292985795659, 42504200634727808402507, 44865383876162631009355, 47226567117597453616203, 49587750359032276223051, 51948933600467098829899, 54310116841901921436747, 56671300083336744043595, 57851891704054155347019, 59032483324771566650443, 61393666566206389257291, 63754849807641211864139, 66116033049076034470987, 68477216290510857077835, 70838399531945679684683, 73199582773380502291531, 75560766014815324898379, 80283132497684970112075, 85005498980554615325771, 89727865463424260539467, 94450231946293905753163, 99172598429163550966859, 103894964912033196180555, 108617331394902841394251, 151118629740729648317515, 153479812982164470924363, 160563362706468938744907, 162924545947903761351755, 170008095672208229172299, 172369278913643051779147, 179452828637947519599691, 181814011879382342206539, 188897561603686810027083, 191258744845121632633931, 198342294569426100454475, 200703477810860923061323, 207787027535165390881867, 210148210776600213488715, 217231760500904681309259, 219592943742339503916107, 226676493466643971736651, 236121226432383262164043, 245565959398122552591435, 255010692363861843018827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 45 (v := 2902288901001479243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 80 (v := 1183493909618412782667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 157 (v := 2364085530335824086091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 97 (v := 4725268771770646692939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 112 (v := 5905860392488057996363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 181 (v := 7086452013205469299787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 2 (v := 9447635254640291906635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 166 (v := 11808818496075114513483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 173 (v := 14170001737509937120331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 70 (v := 16531184978944759727179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 168 (v := 18892368220379582334027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 60 (v := 20072959841096993637451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 185 (v := 21253551461814404940875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 36 (v := 23614734703249227547723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 39 (v := 25975917944684050154571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 38 (v := 28337101186118872761419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 26 (v := 30698284427553695368267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 182 (v := 33059467668988517975115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 134 (v := 35420650910423340581963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 81 (v := 37781834151858163188811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 4 (v := 38962425772575574492235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 176 (v := 40143017393292985795659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 45 (v := 42504200634727808402507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 40 (v := 44865383876162631009355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 125 (v := 47226567117597453616203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 61 (v := 49587750359032276223051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 28 (v := 51948933600467098829899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 18 (v := 54310116841901921436747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 73 (v := 56671300083336744043595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 35 (v := 57851891704054155347019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 180 (v := 59032483324771566650443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 70 (v := 61393666566206389257291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 48 (v := 63754849807641211864139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 54 (v := 66116033049076034470987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 167 (v := 68477216290510857077835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 56 (v := 70838399531945679684683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 129 (v := 73199582773380502291531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 135 (v := 75560766014815324898379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 113 (v := 80283132497684970112075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 54 (v := 85005498980554615325771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 22 (v := 89727865463424260539467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 170 (v := 94450231946293905753163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 121 (v := 99172598429163550966859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 11 (v := 103894964912033196180555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 116 (v := 108617331394902841394251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 168 (v := 151118629740729648317515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 76 (v := 153479812982164470924363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 157 (v := 160563362706468938744907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 142 (v := 162924545947903761351755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 97 (v := 170008095672208229172299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 149 (v := 172369278913643051779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 64 (v := 179452828637947519599691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 177 (v := 181814011879382342206539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 77 (v := 188897561603686810027083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 46 (v := 191258744845121632633931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 24 (v := 198342294569426100454475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 34 (v := 200703477810860923061323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 175 (v := 207787027535165390881867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 34 (v := 210148210776600213488715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 110 (v := 217231760500904681309259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 29 (v := 219592943742339503916107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 47 (v := 226676493466643971736651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 57 (v := 236121226432383262164043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 68 (v := 245565959398122552591435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 168 (v := 255010692363861843018827) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 2902288901001479243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2902288901001479243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2902288901001479243 keys moves eq walked)
end FjordLeaf5x10
namespace FjordLeaf5x11
def keys : List Nat := [3190519277153190987, 593486329635858842699, 1183782139994564494411, 2364373760711975797835, 2954669571070681449547, 3544965381429387101259, 4725557002146798404683, 5315852812505504056395, 5906148622864209708107, 7086740243581621011531, 7677036053940326663243, 8267331864299032314955, 9447923485016443618379, 11809106726451266225227, 14170289967886088832075, 16531473209320911438923, 18892656450755734045771, 20073248071473145349195, 21253839692190556652619, 22434431312907967956043, 23615022933625379259467, 24795614554342790562891, 25976206175060201866315, 27156797795777613169739, 28337389416495024473163, 30698572657929847080011, 33059755899364669686859, 35420939140799492293707, 37782122382234314900555, 38372418192593020552267, 38962714002951726203979, 40143305623669137507403, 40733601434027843159115, 41323897244386548810827, 42504488865103960114251, 43094784675462665765963, 43685080485821371417675, 44865672106538782721099, 45455967916897488372811, 46046263727256194024523, 47226855347973605327947, 49588038589408427934795, 51949221830843250541643, 54310405072278073148491, 56671588313712895755339, 57852179934430307058763, 59032771555147718362187, 60213363175865129665611, 61393954796582540969035, 62574546417299952272459, 63755138038017363575883, 64935729658734774879307, 66116321279452186182731, 68477504520887008789579, 70838687762321831396427, 73199871003756654003275, 75561054245191476610123, 80283420728061121823819, 85005787210930767037515, 89728153693800412251211, 94450520176670057464907, 99172886659539702678603, 103895253142409347892299, 108617619625278993105995, 151118917971105800029259, 153480101212540622636107, 160563650936845090456651, 162924834178279913063499, 170008383902584380884043, 172369567144019203490891, 179453116868323671311435, 181814300109758493918283, 188897849834062961738827, 191259033075497784345675, 198342582799802252166219, 200703766041237074773067, 207787315765541542593611, 210148499006976365200459, 217232048731280833021003, 219593231972715655627851, 226676781697020123448395, 236121514662759413875787, 245566247628498704303179, 255010980594237994730571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 64 (v := 3190519277153190987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 47 (v := 593486329635858842699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 96 (v := 1183782139994564494411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 176 (v := 2364373760711975797835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 116 (v := 2954669571070681449547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 141 (v := 3544965381429387101259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 111 (v := 4725557002146798404683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 88 (v := 5315852812505504056395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 126 (v := 5906148622864209708107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 5 (v := 7086740243581621011531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 122 (v := 7677036053940326663243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 53 (v := 8267331864299032314955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 19 (v := 9447923485016443618379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 184 (v := 11809106726451266225227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 183 (v := 14170289967886088832075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 81 (v := 16531473209320911438923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 178 (v := 18892656450755734045771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 66 (v := 20073248071473145349195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 191 (v := 21253839692190556652619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 98 (v := 22434431312907967956043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 44 (v := 23615022933625379259467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 143 (v := 24795614554342790562891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 43 (v := 25976206175060201866315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 113 (v := 27156797795777613169739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 53 (v := 28337389416495024473163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 37 (v := 30698572657929847080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 189 (v := 33059755899364669686859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 142 (v := 35420939140799492293707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 95 (v := 37782122382234314900555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 15 (v := 38372418192593020552267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 11 (v := 38962714002951726203979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 189 (v := 40143305623669137507403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 58 (v := 40733601434027843159115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 115 (v := 41323897244386548810827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 57 (v := 42504488865103960114251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 128 (v := 43094784675462665765963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 2 (v := 43685080485821371417675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 52 (v := 44865672106538782721099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 24 (v := 45455967916897488372811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 55 (v := 46046263727256194024523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 137 (v := 47226855347973605327947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 72 (v := 49588038589408427934795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 34 (v := 51949221830843250541643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 26 (v := 54310405072278073148491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 77 (v := 56671588313712895755339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 38 (v := 57852179934430307058763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 182 (v := 59032771555147718362187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 179 (v := 60213363175865129665611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 73 (v := 61393954796582540969035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 152 (v := 62574546417299952272459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 49 (v := 63755138038017363575883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 130 (v := 64935729658734774879307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 63 (v := 66116321279452186182731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 174 (v := 68477504520887008789579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 62 (v := 70838687762321831396427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 136 (v := 73199871003756654003275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 151 (v := 75561054245191476610123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 126 (v := 80283420728061121823819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 63 (v := 85005787210930767037515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 28 (v := 89728153693800412251211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 177 (v := 94450520176670057464907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 128 (v := 99172886659539702678603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 19 (v := 103895253142409347892299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 122 (v := 108617619625278993105995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 183 (v := 151118917971105800029259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 93 (v := 153480101212540622636107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 172 (v := 160563650936845090456651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 160 (v := 162924834178279913063499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 106 (v := 170008383902584380884043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 154 (v := 172369567144019203490891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 77 (v := 179453116868323671311435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 188 (v := 181814300109758493918283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 89 (v := 188897849834062961738827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 59 (v := 191259033075497784345675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 34 (v := 198342582799802252166219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 45 (v := 200703766041237074773067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 179 (v := 207787315765541542593611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 36 (v := 210148499006976365200459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 117 (v := 217232048731280833021003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 36 (v := 219593231972715655627851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 63 (v := 226676781697020123448395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 66 (v := 236121514662759413875787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 75 (v := 245566247628498704303179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 176 (v := 255010980594237994730571) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (56, [(11, 12)]), (88, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (120, [(11, 12)]), (536, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (632, [(11, 12)])]
theorem walked : RowMask.check 3190519277153190987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3190519277153190987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3190519277153190987 keys moves eq walked)
end FjordLeaf5x11
