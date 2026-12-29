import Batch010
import Batch011
import Batch013
import Batch017
import Batch025
import Batch028
import Batch035
import Batch039
import Batch044
import Batch046
import Batch053
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch070
import Batch077
import Batch089
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch117
import Batch118
import Batch119
import Batch125
import Batch131
import Batch135
import Batch140
import Batch144
import Batch146
import Batch147
import Batch150
import Batch158
import Batch159
import Batch161
import Batch162
import Batch170
import Batch171
import Batch182
import Batch189
import Batch190
import Batch194
import Batch199
import Batch204
import Batch207
import Batch208
import Batch210
import Batch215
import Batch216
import Batch220
import Batch222
import Batch223
import Batch224
import Batch225
import Batch227
import Batch228
import Batch238
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch269
import Batch277
import Batch278
import Batch279
import Batch280
import Batch286
import Batch287
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x60
def keys : List Nat := [41506934900066911307, 9486239900639357338699, 18930972866378647766091, 37820438797857228620875, 75599370660814390330443, 85044103626553680757835, 94488836592292971185227, 113378302523771552040011, 151157234386728713749579, 170046700318207294604363, 188936166249685875459147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 8 (v := 41506934900066911307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 30 (v := 9486239900639357338699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 54 (v := 18930972866378647766091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 118 (v := 37820438797857228620875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 11 (v := 75599370660814390330443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 174 (v := 85044103626553680757835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 4 (v := 94488836592292971185227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 96 (v := 113378302523771552040011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 49 (v := 151157234386728713749579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 26 (v := 170046700318207294604363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 120 (v := 188936166249685875459147) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (2816, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 41506934900066911307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41506934900066911307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41506934900066911307 keys moves eq walked)
end FjordLeaf6x60
namespace FjordLeaf6x61
def keys : List Nat := [43812777909280605259, 4766179260778925818955, 9488545743648571032651, 14210912226518216246347, 18933278709387861460043, 23655645192257506673739, 28378011675127151887435, 37822744640866442314827, 42545111123736087528523, 47267477606605732742219, 56712210572345023169611, 66156943538084313597003, 75601676503823604024395, 80324042986693249238091, 85046409469562894451787, 89768775952432539665483, 94491142435302184879179, 99213508918171830092875, 103935875401041475306571, 113380608366780765733963, 118102974849650410947659, 122825341332520056161355, 132270074298259346588747, 141714807263998637016139, 151159540229737927443531, 170049006161216508298315, 188938472092695089153099, 207827938024173670007883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 42 (v := 43812777909280605259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 96 (v := 4766179260778925818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 58 (v := 9488545743648571032651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 39 (v := 14210912226518216246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 87 (v := 18933278709387861460043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 186 (v := 23655645192257506673739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 28 (v := 28378011675127151887435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 147 (v := 37822744640866442314827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 16 (v := 42545111123736087528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 87 (v := 47267477606605732742219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 109 (v := 56712210572345023169611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 15 (v := 66156943538084313597003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 44 (v := 75601676503823604024395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 133 (v := 80324042986693249238091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 7 (v := 85046409469562894451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 51 (v := 89768775952432539665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 31 (v := 94491142435302184879179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 61 (v := 99213508918171830092875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 174 (v := 103935875401041475306571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 119 (v := 113380608366780765733963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 11 (v := 118102974849650410947659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 153 (v := 122825341332520056161355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 28 (v := 132270074298259346588747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 86 (v := 141714807263998637016139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 82 (v := 151159540229737927443531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 58 (v := 170049006161216508298315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 147 (v := 188938472092695089153099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 155 (v := 207827938024173670007883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(7, 8), (11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 43812777909280605259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43812777909280605259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43812777909280605259 keys moves eq walked)
end FjordLeaf6x61
namespace FjordLeaf6x62
def keys : List Nat := [50730306936921687115, 9495463272676212114507, 28384929204154792969291, 37829662169894083396683, 47274395135633373824075, 75608594032851245106251, 85053326998590535533643, 103942792930069116388427, 113387525895808406815819, 122832258861547697243211, 151166457758765568525387, 188945389621722730234955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 158 (v := 50730306936921687115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 122 (v := 9495463272676212114507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 82 (v := 28384929204154792969291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 49 (v := 37829662169894083396683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 134 (v := 47274395135633373824075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 125 (v := 75608594032851245106251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 36 (v := 85053326998590535533643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 6 (v := 103942792930069116388427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 186 (v := 113387525895808406815819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 176 (v := 122832258861547697243211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 189 (v := 151166457758765568525387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 41 (v := 188945389621722730234955) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (896, [(11, 12)]), (1280, [(7, 8)]), (1792, [(7, 8)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 50730306936921687115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50730306936921687115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50730306936921687115 keys moves eq walked)
end FjordLeaf6x62
namespace FjordLeaf6x63
def keys : List Nat := [53036149946135381067, 4775402632815780594763, 9497769115685425808459, 14220135598555071022155, 28387235047164006663243, 33109601530033651876939, 37831968012903297090635, 42554334495772942304331, 47276700978642587518027, 51999067461512232731723, 66166166910121168372811, 75610899875860458800203, 80333266358730104013899, 85055632841599749227595, 89777999324469394441291, 103945098773078330082379, 108667465255947975296075, 113389831738817620509771, 118112198221687265723467, 122834564704556910937163, 127556931187426556150859, 141724030636035491791947, 151168763601774782219339, 188947695464731943928907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 179 (v := 53036149946135381067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 161 (v := 4775402632815780594763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 137 (v := 9497769115685425808459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 70 (v := 14220135598555071022155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 96 (v := 28387235047164006663243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 74 (v := 33109601530033651876939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 68 (v := 37831968012903297090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 68 (v := 42554334495772942304331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 149 (v := 47276700978642587518027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 97 (v := 51999067461512232731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 32 (v := 66166166910121168372811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 146 (v := 75610899875860458800203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 178 (v := 80333266358730104013899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 50 (v := 85055632841599749227595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 62 (v := 89777999324469394441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 20 (v := 103945098773078330082379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 104 (v := 108667465255947975296075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 7 (v := 113389831738817620509771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 39 (v := 118112198221687265723467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 185 (v := 122834564704556910937163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 65 (v := 127556931187426556150859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 95 (v := 141724030636035491791947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 15 (v := 151168763601774782219339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 58 (v := 188947695464731943928907) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (960, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 53036149946135381067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53036149946135381067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53036149946135381067 keys moves eq walked)
end FjordLeaf6x63
namespace FjordLeaf6x64
def keys : List Nat := [55341992955349075019, 37834273855912510784587, 75613205718869672494155, 113392137581826834203723, 151171069444783995913291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 3 (v := 55341992955349075019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 80 (v := 37834273855912510784587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 160 (v := 75613205718869672494155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 16 (v := 113392137581826834203723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 31 (v := 151171069444783995913291) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55341992955349075019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55341992955349075019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55341992955349075019 keys moves eq walked)
end FjordLeaf6x64
namespace FjordLeaf6x65
def keys : List Nat := [55630223331500786763, 645926033690206438475, 1236221844048912090187, 2416813464766323393611, 3597405085483734697035, 4777996706201146000459, 5958588326918557303883, 7139179947635968607307, 8319771568353379910731, 9500363189070791214155, 10680954809788202517579, 11861546430505613821003, 13042138051223025124427, 14222729671940436427851, 15403321292657847731275, 16583912913375259034699, 17764504534092670338123, 28389829120549372068939, 29570420741266783372363, 30751012361984194675787, 31931603982701605979211, 33112195603419017282635, 34292787224136428586059, 35473378844853839889483, 36653970465571251192907, 37834562086288662496331, 38424857896647368148043, 40195745327723485103179, 42556928569158307710027, 44918111810593130316875, 47279295052027952923723, 49640478293462775530571, 52001661534897598137419, 54362844776332420744267, 66168760983506533778507, 68529944224941356385355, 70891127466376178992203, 73252310707811001599051, 75613493949245824205899, 76203789759604529857611, 80335860432115469419595, 85058226914985114633291, 89780593397854759846987, 103947692846463695488075, 108670059329333340701771, 113392425812202985915467, 113982721622561691567179, 118114792295072631129163, 122837158777942276342859, 127559525260811921556555, 141726624709420857197643, 146448991192290502411339, 151171357675160147625035, 152351949295877558928459, 153532540916594970231883, 154713132537312381535307, 155893724158029792838731, 157074315778747204142155, 158254907399464615445579, 159435499020182026749003, 160616090640899438052427, 161796682261616849355851, 162977273882334260659275, 164157865503051671962699, 165338457123769083266123, 166519048744486494569547, 167699640365203905872971, 168880231985921317176395, 179505556572378018907211, 180686148193095430210635, 181866739813812841514059, 183047331434530252817483, 184227923055247664120907, 185408514675965075424331, 186589106296682486727755, 187769697917399898031179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 30 (v := 55630223331500786763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 13 (v := 645926033690206438475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 176 (v := 1236221844048912090187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 22 (v := 2416813464766323393611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 108 (v := 3597405085483734697035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 169 (v := 4777996706201146000459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 115 (v := 5958588326918557303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 64 (v := 7139179947635968607307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 68 (v := 8319771568353379910731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 146 (v := 9500363189070791214155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 158 (v := 10680954809788202517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 84 (v := 11861546430505613821003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 167 (v := 13042138051223025124427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 77 (v := 14222729671940436427851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 129 (v := 15403321292657847731275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 152 (v := 16583912913375259034699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 95 (v := 17764504534092670338123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 105 (v := 28389829120549372068939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 73 (v := 29570420741266783372363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 64 (v := 30751012361984194675787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 42 (v := 31931603982701605979211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 81 (v := 33112195603419017282635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 43 (v := 34292787224136428586059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 90 (v := 35473378844853839889483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 165 (v := 36653970465571251192907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 97 (v := 37834562086288662496331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 137 (v := 38424857896647368148043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 32 (v := 40195745327723485103179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 76 (v := 42556928569158307710027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 5 (v := 44918111810593130316875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 158 (v := 47279295052027952923723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 71 (v := 49640478293462775530571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 103 (v := 52001661534897598137419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 159 (v := 54362844776332420744267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 40 (v := 66168760983506533778507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 149 (v := 68529944224941356385355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 56 (v := 70891127466376178992203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 22 (v := 73252310707811001599051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 173 (v := 75613493949245824205899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 105 (v := 76203789759604529857611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 185 (v := 80335860432115469419595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 57 (v := 85058226914985114633291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 67 (v := 89780593397854759846987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 27 (v := 103947692846463695488075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 109 (v := 108670059329333340701771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 23 (v := 113392425812202985915467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 108 (v := 113982721622561691567179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 45 (v := 118114792295072631129163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 0 (v := 122837158777942276342859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 70 (v := 127559525260811921556555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 101 (v := 141726624709420857197643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 121 (v := 146448991192290502411339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 58 (v := 151171357675160147625035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 86 (v := 152351949295877558928459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 115 (v := 153532540916594970231883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 109 (v := 154713132537312381535307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 137 (v := 155893724158029792838731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 166 (v := 157074315778747204142155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 110 (v := 158254907399464615445579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 45 (v := 159435499020182026749003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 41 (v := 160616090640899438052427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 18 (v := 161796682261616849355851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 161 (v := 162977273882334260659275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 35 (v := 164157865503051671962699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 176 (v := 165338457123769083266123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 54 (v := 166519048744486494569547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 184 (v := 167699640365203905872971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 30 (v := 168880231985921317176395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 191 (v := 179505556572378018907211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 93 (v := 180686148193095430210635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 56 (v := 181866739813812841514059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 104 (v := 183047331434530252817483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 78 (v := 184227923055247664120907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 100 (v := 185408514675965075424331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 151 (v := 186589106296682486727755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 168 (v := 187769697917399898031179) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1096, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)])]
theorem walked : RowMask.check 55630223331500786763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55630223331500786763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55630223331500786763 keys moves eq walked)
end FjordLeaf6x65
