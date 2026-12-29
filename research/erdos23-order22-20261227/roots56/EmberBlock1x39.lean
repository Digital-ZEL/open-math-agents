import Batch010
import Batch011
import Batch013
import Batch017
import Batch024
import Batch028
import Batch035
import Batch039
import Batch046
import Batch053
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch070
import Batch077
import Batch080
import Batch081
import Batch084
import Batch086
import Batch089
import Batch090
import Batch091
import Batch093
import Batch099
import Batch101
import Batch105
import Batch107
import Batch117
import Batch118
import Batch124
import Batch131
import Batch140
import Batch144
import Batch170
import Batch174
import Batch182
import Batch184
import Batch189
import Batch191
import Batch215
import Batch220
import Batch238
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch253
import Batch258
import Batch259
import Batch261
import Batch262
import Batch263
import Batch264
import Batch269
import Batch271
import Batch273
import Batch286
import Batch289
import Batch291
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group25
import Group27
import Group28
import Group29
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x36
def keys : List Nat := [42091927724072830027, 1222683548441484133451, 2403275169158895436875, 4764458410593718043723, 9486824893463363257419, 10667416514180774560843, 11848008134898185864267, 14209191376333008471115, 18931557859202653684811, 20112149479920064988235, 21292741100637476291659, 23653924342072298898507, 28376290824941944112203, 33098657307811589325899, 37821023790681234539595, 40182207032116057146443, 42543390273550879753291, 47265756756420524966987, 49626939997855347573835, 75599955653638396249163, 76780547274355807552587, 80322322136508041462859, 85044688619377686676555, 86225280240095097979979, 113378887516595557958731, 118101253999465203172427, 151157819379552719668299, 153519002620987542275147, 155880185862422364881995, 170047285311031300523083, 172408468552466123129931, 174769651793900945736779, 188936751242509881377867, 191297934483944703984715, 193659117725379526591563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 26 (v := 42091927724072830027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 124 (v := 1222683548441484133451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 131 (v := 2403275169158895436875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 85 (v := 4764458410593718043723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 45 (v := 9486824893463363257419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 130 (v := 10667416514180774560843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 26 (v := 11848008134898185864267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 33 (v := 14209191376333008471115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 71 (v := 18931557859202653684811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 182 (v := 20112149479920064988235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 170 (v := 21292741100637476291659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 178 (v := 23653924342072298898507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 17 (v := 28376290824941944112203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 59 (v := 33098657307811589325899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 135 (v := 37821023790681234539595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 180 (v := 40182207032116057146443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 8 (v := 42543390273550879753291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 78 (v := 47265756756420524966987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 39 (v := 49626939997855347573835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 28 (v := 75599955653638396249163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 15 (v := 76780547274355807552587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 122 (v := 80322322136508041462859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 188 (v := 85044688619377686676555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 87 (v := 86225280240095097979979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 109 (v := 113378887516595557958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 6 (v := 118101253999465203172427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 66 (v := 151157819379552719668299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 73 (v := 153519002620987542275147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 92 (v := 155880185862422364881995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 42 (v := 170047285311031300523083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 113 (v := 172408468552466123129931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 157 (v := 174769651793900945736779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 136 (v := 188936751242509881377867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 25 (v := 191297934483944703984715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 160 (v := 193659117725379526591563) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1664, [(0, 2), (1, 10), (2, 7), (3, 9), (4, 7), (5, 6), (6, 12), (7, 11), (9, 10)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2400, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 42091927724072830027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42091927724072830027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42091927724072830027 keys moves eq walked)
end EmberLeaf1x36
namespace EmberLeaf1x37
def keys : List Nat := [42380158100224541771, 632675968458930193483, 1222971778817635845195, 2403563399535047148619, 2993859209893752800331, 3584155020252458452043, 4764746640969869755467, 5945338261687281058891, 7125929882404692362315, 8306521503122103665739, 9487113123839514969163, 10077408934198220620875, 10667704744556926272587, 11848296365274337576011, 12438592175633043227723, 13028887985991748879435, 14209479606709160182859, 15390071227426571486283, 16570662848143982789707, 17751254468861394093131, 18931846089578805396555, 20112437710296216699979, 21293029331013628003403, 22473620951731039306827, 23654212572448450610251, 24834804193165861913675, 26015395813883273217099, 27195987434600684520523, 28376579055318095823947, 29557170676035507127371, 30737762296752918430795, 31918353917470329734219, 33098945538187741037643, 34279537158905152341067, 35460128779622563644491, 36640720400339974947915, 37821312021057386251339, 38411607831416091903051, 40182495262492208858187, 40772791072850914509899, 42543678503927031465035, 44904861745361854071883, 47266044986796676678731, 47856340797155382330443, 49627228228231499285579, 50217524038590204937291, 75600243884014547960907, 76190539694373253612619, 76780835504731959264331, 80322610366884193174603, 81503201987601604478027, 85044976849753838388299, 86225568470471249691723, 113379175746971709670475, 118101542229841354884171, 151158107609928871380043, 153519290851363693986891, 155880474092798516593739, 158241657334233339200587, 170047573541407452234827, 172408756782842274841675, 188937039472886033089611, 191298222714320855696459, 193659405955755678303307, 196020589197190500910155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 65 (v := 42380158100224541771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 6 (v := 632675968458930193483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 69 (v := 1222971778817635845195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 51 (v := 2403563399535047148619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 77 (v := 2993859209893752800331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 32 (v := 3584155020252458452043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 94 (v := 4764746640969869755467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 55 (v := 5945338261687281058891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 18 (v := 7125929882404692362315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 68 (v := 8306521503122103665739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 18 (v := 9487113123839514969163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 37 (v := 10077408934198220620875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 59 (v := 10667704744556926272587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 7 (v := 11848296365274337576011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 19 (v := 12438592175633043227723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 38 (v := 13028887985991748879435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 69 (v := 14209479606709160182859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 86 (v := 15390071227426571486283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 16 (v := 16570662848143982789707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 36 (v := 17751254468861394093131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 82 (v := 18931846089578805396555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 25 (v := 20112437710296216699979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 63 (v := 21293029331013628003403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 90 (v := 22473620951731039306827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 30 (v := 23654212572448450610251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 53 (v := 24834804193165861913675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 81 (v := 26015395813883273217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 95 (v := 27195987434600684520523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 29 (v := 28376579055318095823947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 52 (v := 29557170676035507127371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 81 (v := 30737762296752918430795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 4 (v := 31918353917470329734219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 21 (v := 33098945538187741037643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 32 (v := 34279537158905152341067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 49 (v := 35460128779622563644491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 59 (v := 36640720400339974947915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 14 (v := 37821312021057386251339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 36 (v := 38411607831416091903051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 90 (v := 40182495262492208858187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 3 (v := 40772791072850914509899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 55 (v := 42543678503927031465035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 8 (v := 44904861745361854071883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 47 (v := 47266044986796676678731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 58 (v := 47856340797155382330443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 84 (v := 49627228228231499285579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 89 (v := 50217524038590204937291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 90 (v := 75600243884014547960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 5 (v := 76190539694373253612619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 38 (v := 76780835504731959264331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 28 (v := 80322610366884193174603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 56 (v := 81503201987601604478027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 3 (v := 85044976849753838388299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 17 (v := 86225568470471249691723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 80 (v := 113379175746971709670475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 33 (v := 118101542229841354884171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 51 (v := 151158107609928871380043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 32 (v := 153519290851363693986891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 3 (v := 155880474092798516593739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 59 (v := 158241657334233339200587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 19 (v := 170047573541407452234827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 49 (v := 172408756782842274841675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 86 (v := 188937039472886033089611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 12 (v := 191298222714320855696459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 44 (v := 193659405955755678303307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 58 (v := 196020589197190500910155) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(2, 3), (7, 8), (9, 11), (10, 12)]), (56, [(11, 12)]), (152, [(2, 3), (7, 8), (9, 11), (10, 12)]), (184, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(2, 3), (7, 8), (9, 11), (10, 12)]), (1160, [(0, 10), (1, 11), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 12), (8, 10), (9, 11), (11, 12)]), (1176, [(2, 3), (7, 8), (9, 11), (10, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(0, 10), (1, 8), (2, 12), (3, 12), (4, 5), (5, 11), (6, 9), (7, 12), (8, 10), (9, 10), (10, 11)]), (1664, [(0, 2), (1, 10), (2, 7), (3, 9), (4, 7), (5, 6), (6, 12), (7, 11), (9, 10)]), (1672, [(0, 2), (1, 10), (2, 7), (3, 9), (4, 7), (5, 6), (6, 12), (7, 11), (9, 10)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 42380158100224541771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42380158100224541771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42380158100224541771 keys moves eq walked)
end EmberLeaf1x37
namespace EmberLeaf1x38
def keys : List Nat := [55350525027051570251, 37834282387984213279819, 151171077976855698408523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 16 (v := 55350525027051570251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 86 (v := 37834282387984213279819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 44 (v := 151171077976855698408523) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := [(1024, [(4, 5), (9, 10)]), (1536, [(0, 9), (1, 2), (2, 8), (3, 11), (5, 12), (6, 10), (7, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 55350525027051570251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55350525027051570251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55350525027051570251 keys moves eq walked)
end EmberLeaf1x38
namespace EmberLeaf1x39
def keys : List Nat := [55638755403203281995, 645934565761908933707, 1236230376120614585419, 3597413617555437192267, 4778005238272848495691, 5958596858990259799115, 8319780100425082405963, 9500371721142493709387, 10680963341859905012811, 13042146583294727619659, 14222738204012138923083, 15403329824729550226507, 17764513066164372833355, 18945104686881784136779, 20125696307599195440203, 22486879549034018047051, 23667471169751429350475, 24848062790468840653899, 27209246031903663260747, 28389837652621074564171, 29570429273338485867595, 31931612514773308474443, 37834570618360364991563, 42556937101230010205259, 47279303584099655418955, 76794094102034938004555, 81516460584904583218251, 86238827067774228431947, 151171366207231850120267, 152351957827949261423691, 154713141069384084030539, 155893732690101495333963, 157074324310818906637387, 159435507552253729244235, 160616099172971140547659, 161796690793688551851083, 164157874035123374457931, 165338465655840785761355, 166519057276558197064779, 168880240517993019671627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 32 (v := 55638755403203281995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 15 (v := 645934565761908933707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 178 (v := 1236230376120614585419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 110 (v := 3597413617555437192267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 171 (v := 4778005238272848495691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 117 (v := 5958596858990259799115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 70 (v := 8319780100425082405963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 148 (v := 9500371721142493709387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 160 (v := 10680963341859905012811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 169 (v := 13042146583294727619659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 79 (v := 14222738204012138923083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 131 (v := 15403329824729550226507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 97 (v := 17764513066164372833355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 191 (v := 18945104686881784136779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 25 (v := 20125696307599195440203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 49 (v := 22486879549034018047051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 34 (v := 23667471169751429350475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 114 (v := 24848062790468840653899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 160 (v := 27209246031903663260747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 107 (v := 28389837652621074564171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 75 (v := 29570429273338485867595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 43 (v := 31931612514773308474443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 98 (v := 37834570618360364991563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 77 (v := 42556937101230010205259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 159 (v := 47279303584099655418955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 57 (v := 76794094102034938004555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 148 (v := 81516460584904583218251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 109 (v := 86238827067774228431947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 60 (v := 151171366207231850120267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 88 (v := 152351957827949261423691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 110 (v := 154713141069384084030539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 139 (v := 155893732690101495333963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 168 (v := 157074324310818906637387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 46 (v := 159435507552253729244235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 43 (v := 160616099172971140547659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 20 (v := 161796690793688551851083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 36 (v := 164157874035123374457931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 178 (v := 165338465655840785761355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 56 (v := 166519057276558197064779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 31 (v := 168880240517993019671627) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (96, [(4, 5), (9, 10)]), (136, [(11, 12)]), (152, [(11, 12)]), (160, [(4, 5), (9, 10)]), (168, [(11, 12)]), (184, [(11, 12)]), (224, [(4, 5), (9, 10)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (416, [(4, 5), (9, 10)]), (448, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (464, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (480, [(4, 5), (9, 10)]), (496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (520, [(0, 9), (1, 8), (2, 11), (3, 11), (5, 12), (6, 10), (7, 11), (8, 9), (10, 12), (11, 12)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (608, [(4, 5), (9, 10)]), (648, [(11, 12)]), (672, [(4, 5), (9, 10)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1160, [(11, 12)]), (1176, [(11, 12)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1536, [(0, 9), (1, 2), (2, 8), (3, 11), (5, 12), (6, 10), (7, 9), (9, 11), (10, 12), (11, 12)]), (1544, [(0, 3), (1, 8), (2, 11), (3, 12), (4, 12), (5, 6), (6, 9), (7, 10), (9, 11), (10, 12)]), (1600, [(0, 2), (1, 9), (2, 10), (3, 6), (4, 10), (5, 7), (6, 12), (7, 8), (8, 11), (10, 12), (11, 12)]), (1664, [(0, 2), (1, 9), (2, 10), (3, 7), (4, 10), (5, 6), (6, 12), (7, 8), (8, 11), (10, 11)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2080, [(4, 5), (9, 10)]), (2144, [(4, 5), (9, 10)]), (2208, [(4, 5), (9, 10)]), (2272, [(4, 5), (9, 10)]), (2304, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2320, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2336, [(4, 5), (9, 10)]), (2352, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(4, 5), (9, 10)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2432, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2448, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2464, [(4, 5), (9, 10)]), (2480, [(0, 8), (1, 3), (2, 9), (3, 10), (4, 10), (5, 12), (6, 11), (7, 8), (8, 9), (9, 10), (10, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2512, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 55638755403203281995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55638755403203281995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55638755403203281995 keys moves eq walked)
end EmberLeaf1x39
