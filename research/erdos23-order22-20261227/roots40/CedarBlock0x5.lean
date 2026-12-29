import Batch001
import Batch012
import Batch013
import Batch014
import Batch019
import Batch025
import Batch026
import Batch029
import Batch040
import Batch047
import Batch054
import Batch057
import Batch061
import Batch071
import Batch078
import Batch079
import Batch081
import Batch085
import Batch094
import Batch100
import Batch101
import Batch104
import Batch110
import Batch118
import Batch119
import Batch126
import Batch135
import Batch136
import Batch141
import Batch211
import Batch216
import Batch217
import Batch220
import Batch221
import Batch223
import Batch229
import Batch230
import Batch240
import Batch246
import Batch253
import Batch254
import Batch258
import Batch264
import Batch265
import Batch269
import Batch275
import Batch278
import Batch281
import Batch287
import Batch289
import Batch290
import Batch293
import Batch295
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x3
def keys : List Nat := [1163215410041914443, 2362346456844864521291, 4723529698279687128139, 9445896181149332341835, 18890629146888622769227, 28335362112627913196619, 37780095078367203624011, 42502461561236848837707, 47224828044106494051403, 113337958804281527043147, 118060325287151172256843, 122782691770020817470539, 151116890667238688752715, 155839257150108333966411, 160561623632977979180107, 170006356598717269607499, 179451089564456560034891, 188895822530195850462283, 193618189013065495675979, 198340555495935140889675, 264453686256110173881419, 269176052738979819095115, 273898419221849464308811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 20 (v := 1163215410041914443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 16 (v := 2362346456844864521291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 89 (v := 4723529698279687128139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 6 (v := 9445896181149332341835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 15 (v := 18890629146888622769227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 75 (v := 28335362112627913196619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 93 (v := 37780095078367203624011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 113 (v := 42502461561236848837707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 186 (v := 47224828044106494051403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 50 (v := 113337958804281527043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 148 (v := 118060325287151172256843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 171 (v := 122782691770020817470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 147 (v := 151116890667238688752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 63 (v := 155839257150108333966411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 166 (v := 160561623632977979180107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 137 (v := 170006356598717269607499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 105 (v := 179451089564456560034891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 96 (v := 188895822530195850462283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 176 (v := 193618189013065495675979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 90 (v := 198340555495935140889675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 71 (v := 264453686256110173881419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 82 (v := 269176052738979819095115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 69 (v := 273898419221849464308811) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1163215410041914443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1163215410041914443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1163215410041914443 keys moves eq walked)
end CedarLeaf0x3
namespace CedarLeaf0x4
def keys : List Nat := [1451445786193626187, 591747256144899277899, 1182043066503604929611, 2362634687221016233035, 2952930497579721884747, 3543226307938427536459, 4723817928655838839883, 7085001170090661446731, 9446184411525484053579, 10036480221884189705291, 10626776032242895357003, 11807367652960306660427, 12987959273677717963851, 18890917377264774480971, 20071508997982185784395, 21252100618699597087819, 22432692239417008391243, 28335650343004064908363, 29516241963721476211787, 30696833584438887515211, 31877425205156298818635, 37780383308743355335755, 38370679119102060987467, 38960974929460766639179, 42502749791613000549451, 47225116274482645763147, 47815412084841351414859, 48405707895200057066571, 113338247034657678754891, 113928542845016384406603, 114518838655375090058315, 118060613517527323968587, 122782980000396969182283, 123373275810755674833995, 123963571621114380485707, 151117178897614840464459, 152297770518332251767883, 155839545380484485678155, 160561911863354130891851, 161742503484071542195275, 170006644829093421319243, 171187236449810832622667, 179451377794832711746635, 180631969415550123050059, 188896110760572002174027, 190076702381289413477451, 193618477243441647387723, 198340843726311292601419, 199521435347028703904843, 264453974486486325593163, 265634566107203736896587, 269176340969355970806859, 273898707452225616020555, 275079299072943027323979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 60 (v := 1451445786193626187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 11 (v := 591747256144899277899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 154 (v := 1182043066503604929611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 54 (v := 2362634687221016233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 97 (v := 2952930497579721884747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 58 (v := 3543226307938427536459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 127 (v := 4723817928655838839883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 83 (v := 7085001170090661446731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 40 (v := 9446184411525484053579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 43 (v := 10036480221884189705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 142 (v := 10626776032242895357003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 77 (v := 11807367652960306660427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 153 (v := 12987959273677717963851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 45 (v := 18890917377264774480971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 190 (v := 20071508997982185784395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 121 (v := 21252100618699597087819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 87 (v := 22432692239417008391243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 105 (v := 28335650343004064908363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 15 (v := 29516241963721476211787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 154 (v := 30696833584438887515211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 109 (v := 31877425205156298818635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 126 (v := 37780383308743355335755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 176 (v := 38370679119102060987467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 161 (v := 38960974929460766639179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 141 (v := 42502749791613000549451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 21 (v := 47225116274482645763147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 19 (v := 47815412084841351414859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 48 (v := 48405707895200057066571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 69 (v := 113338247034657678754891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 66 (v := 113928542845016384406603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 112 (v := 114518838655375090058315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 163 (v := 118060613517527323968587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 181 (v := 122782980000396969182283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 31 (v := 123373275810755674833995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 41 (v := 123963571621114380485707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 187 (v := 151117178897614840464459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 56 (v := 152297770518332251767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 101 (v := 155839545380484485678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 8 (v := 160561911863354130891851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 116 (v := 161742503484071542195275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 167 (v := 170006644829093421319243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 164 (v := 171187236449810832622667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 135 (v := 179451377794832711746635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 42 (v := 180631969415550123050059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 129 (v := 188896110760572002174027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 102 (v := 190076702381289413477451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 12 (v := 193618477243441647387723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 117 (v := 198340843726311292601419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 141 (v := 199521435347028703904843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 89 (v := 264453974486486325593163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 7 (v := 265634566107203736896587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 94 (v := 269176340969355970806859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 79 (v := 273898707452225616020555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 189 (v := 275079299072943027323979) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1040, [(9, 10)]), (1048, [(11, 12)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1160, [(9, 10)]), (1168, [(9, 10)]), (1176, [(11, 12)]), (1216, [(9, 10)]), (1560, [(11, 12)]), (1688, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3088, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3216, [(9, 10)]), (3264, [(9, 10)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1451445786193626187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1451445786193626187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1451445786193626187 keys moves eq walked)
end CedarLeaf0x4
namespace CedarLeaf0x5
def keys : List Nat := [1739676162345337931, 1182331296879756641355, 2362922917597167944779, 3543514538314579248203, 4724106159031990551627, 7085289400466813158475, 9446472641901635765323, 10627064262619047068747, 11807655883336458372171, 18891205607640926192715, 20071797228358337496139, 21252388849075748799563, 28335938573380216620107, 29516530194097627923531, 30697121814815039226955, 37780671539119507047499, 38961263159836918350923, 42503038021989152261195, 47225404504858797474891, 48405996125576208778315, 113338535265033830466635, 114519126885751241770059, 118060901747903475680331, 122783268230773120894027, 123963859851490532197451, 151117467127990992176203, 155839833610860637389899, 160562200093730282603595, 170006933059469573030987, 179451666025208863458379, 188896398990948153885771, 193618765473817799099467, 198341131956687444313163, 264454262716862477304907, 269176629199732122518603, 273898995682601767732299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 106 (v := 1739676162345337931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 4 (v := 1182331296879756641355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 90 (v := 2362922917597167944779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 95 (v := 3543514538314579248203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 170 (v := 4724106159031990551627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 117 (v := 7085289400466813158475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 78 (v := 9446472641901635765323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 164 (v := 10627064262619047068747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 106 (v := 11807655883336458372171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 80 (v := 18891205607640926192715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 22 (v := 20071797228358337496139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 146 (v := 21252388849075748799563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 137 (v := 28335938573380216620107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 31 (v := 29516530194097627923531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 175 (v := 30697121814815039226955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 165 (v := 37780671539119507047499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 176 (v := 38961263159836918350923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 177 (v := 42503038021989152261195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 47 (v := 47225404504858797474891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 52 (v := 48405996125576208778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 95 (v := 113338535265033830466635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 117 (v := 114519126885751241770059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 185 (v := 118060901747903475680331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 0 (v := 122783268230773120894027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 42 (v := 123963859851490532197451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 40 (v := 151117467127990992176203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 143 (v := 155839833610860637389899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 45 (v := 160562200093730282603595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 9 (v := 170006933059469573030987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 166 (v := 179451666025208863458379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 165 (v := 188896398990948153885771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 45 (v := 193618765473817799099467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 141 (v := 198341131956687444313163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 110 (v := 264454262716862477304907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 110 (v := 269176629199732122518603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 89 (v := 273898995682601767732299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3776, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1739676162345337931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1739676162345337931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1739676162345337931 keys moves eq walked)
end CedarLeaf0x5
