import Batch010
import Batch017
import Batch024
import Batch035
import Batch039
import Batch053
import Batch056
import Batch061
import Batch066
import Batch067
import Batch077
import Batch080
import Batch084
import Batch089
import Batch091
import Batch099
import Batch101
import Batch107
import Batch108
import Batch117
import Batch131
import Batch140
import Batch170
import Batch174
import Batch176
import Batch182
import Batch184
import Batch189
import Batch190
import Batch191
import Batch192
import Batch215
import Batch220
import Batch222
import Batch238
import Batch244
import Batch249
import Batch269
import Batch271
import Batch273
import Batch286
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
namespace EmberLeaf4x43
def keys : List Nat := [42090804023189242955, 1222682424740600546379, 2403274045458011849803, 4764457286892834456651, 9486823769762479670347, 10667415390479890973771, 11848007011197302277195, 14209190252632124884043, 18931556735501770097739, 20112148356219181401163, 21292739976936592704587, 23653923218371415311435, 28376289701241060525131, 33098656184110705738827, 37821022666980350952523, 42543389149849996166219, 47265755632719641379915, 75599954529937512662091, 76780546150654923965515, 77961137771372335268939, 80322321012807157875787, 85044687495676803089483, 86225279116394214392907, 87405870737111625696331, 113378886392894674371659, 118101252875764319585355, 122823619358633964799051, 151157818255851836081227, 153519001497286658688075, 155880184738721481294923, 170047284187330416936011, 172408467428765239542859, 174769650670200062149707, 188936750118808997790795, 193659116601678643004491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 25 (v := 42090804023189242955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 123 (v := 1222682424740600546379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 130 (v := 2403274045458011849803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 84 (v := 4764457286892834456651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 44 (v := 9486823769762479670347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 129 (v := 10667415390479890973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 25 (v := 11848007011197302277195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 32 (v := 14209190252632124884043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 70 (v := 18931556735501770097739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 181 (v := 20112148356219181401163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 169 (v := 21292739976936592704587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 177 (v := 23653923218371415311435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 16 (v := 28376289701241060525131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 58 (v := 33098656184110705738827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 134 (v := 37821022666980350952523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 7 (v := 42543389149849996166219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 77 (v := 47265755632719641379915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 27 (v := 75599954529937512662091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 14 (v := 76780546150654923965515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 108 (v := 77961137771372335268939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 121 (v := 80322321012807157875787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 187 (v := 85044687495676803089483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 86 (v := 86225279116394214392907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 76 (v := 87405870737111625696331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 108 (v := 113378886392894674371659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 5 (v := 118101252875764319585355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 146 (v := 122823619358633964799051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 65 (v := 151157818255851836081227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 72 (v := 153519001497286658688075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 91 (v := 155880184738721481294923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 41 (v := 170047284187330416936011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 112 (v := 172408467428765239542859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 156 (v := 174769650670200062149707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 135 (v := 188936750118808997790795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 159 (v := 193659116601678643004491) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 42090804023189242955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42090804023189242955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42090804023189242955 keys moves eq walked)
end EmberLeaf4x43
namespace EmberLeaf4x44
def keys : List Nat := [42379034399340954699, 632674844758046606411, 1222970655116752258123, 1813266465475457909835, 2403562275834163561547, 2993858086192869213259, 3584153896551574864971, 4764745517268986168395, 5945337137986397471819, 7125928758703808775243, 8306520379421220078667, 9487112000138631382091, 10077407810497337033803, 10667703620856042685515, 11257999431214748337227, 11848295241573453988939, 12438591051932159640651, 13028886862290865292363, 14209478483008276595787, 15390070103725687899211, 16570661724443099202635, 17751253345160510506059, 18931844965877921809483, 20112436586595333112907, 21293028207312744416331, 22473619828030155719755, 23654211448747567023179, 24834803069464978326603, 26015394690182389630027, 27195986310899800933451, 28376577931617212236875, 29557169552334623540299, 30737761173052034843723, 31918352793769446147147, 33098944414486857450571, 34279536035204268753995, 35460127655921680057419, 36640719276639091360843, 37821310897356502664267, 38411606707715208315979, 42543677380226147877963, 47266043863095793091659, 47856339673454498743371, 75600242760313664373835, 76190538570672370025547, 76780834381031075677259, 77961426001748486980683, 78551721812107192632395, 79142017622465898284107, 80322609243183309587531, 81503200863900720890955, 82683792484618132194379, 83864384105335543497803, 85044975726052954801227, 85635271536411660452939, 86225567346770366104651, 87406158967487777408075, 87996454777846483059787, 88586750588205188711499, 113379174623270826083403, 113969470433629531735115, 118101541106140471297099, 122823907589010116510795, 123414203399368822162507, 151158106486227987792971, 153519289727662810399819, 155880472969097633006667, 158241656210532455613515, 170047572417706568647755, 172408755659141391254603, 188937038349185149502539, 193659404832054794716235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 64 (v := 42379034399340954699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 5 (v := 632674844758046606411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 68 (v := 1222970655116752258123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 87 (v := 1813266465475457909835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 50 (v := 2403562275834163561547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 76 (v := 2993858086192869213259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 31 (v := 3584153896551574864971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 93 (v := 4764745517268986168395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 54 (v := 5945337137986397471819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 17 (v := 7125928758703808775243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 67 (v := 8306520379421220078667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 17 (v := 9487112000138631382091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 36 (v := 10077407810497337033803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 58 (v := 10667703620856042685515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 68 (v := 11257999431214748337227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 6 (v := 11848295241573453988939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 18 (v := 12438591051932159640651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 37 (v := 13028886862290865292363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 68 (v := 14209478483008276595787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 85 (v := 15390070103725687899211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 15 (v := 16570661724443099202635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 35 (v := 17751253345160510506059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 81 (v := 18931844965877921809483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 24 (v := 20112436586595333112907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 62 (v := 21293028207312744416331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 89 (v := 22473619828030155719755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 29 (v := 23654211448747567023179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 52 (v := 24834803069464978326603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 80 (v := 26015394690182389630027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 94 (v := 27195986310899800933451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 28 (v := 28376577931617212236875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 51 (v := 29557169552334623540299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 80 (v := 30737761173052034843723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 3 (v := 31918352793769446147147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 20 (v := 33098944414486857450571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 31 (v := 34279536035204268753995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 48 (v := 35460127655921680057419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 58 (v := 36640719276639091360843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 13 (v := 37821310897356502664267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 35 (v := 38411606707715208315979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 54 (v := 42543677380226147877963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 46 (v := 47266043863095793091659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 57 (v := 47856339673454498743371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 89 (v := 75600242760313664373835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 4 (v := 76190538570672370025547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 37 (v := 76780834381031075677259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 62 (v := 77961426001748486980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 69 (v := 78551721812107192632395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 75 (v := 79142017622465898284107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 27 (v := 80322609243183309587531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 55 (v := 81503200863900720890955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 72 (v := 82683792484618132194379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 80 (v := 83864384105335543497803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 2 (v := 85044975726052954801227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 10 (v := 85635271536411660452939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 16 (v := 86225567346770366104651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 27 (v := 87406158967487777408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 30 (v := 87996454777846483059787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 32 (v := 88586750588205188711499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 79 (v := 113379174623270826083403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 91 (v := 113969470433629531735115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 32 (v := 118101541106140471297099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 53 (v := 122823907589010116510795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 60 (v := 123414203399368822162507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 50 (v := 151158106486227987792971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 31 (v := 153519289727662810399819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 2 (v := 155880472969097633006667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 58 (v := 158241656210532455613515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 18 (v := 170047572417706568647755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 48 (v := 172408755659141391254603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 85 (v := 188937038349185149502539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 43 (v := 193659404832054794716235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (184, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 8), (7, 10), (8, 11), (9, 12), (10, 11)]), (1080, [(11, 12)]), (1176, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 42379034399340954699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42379034399340954699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42379034399340954699 keys moves eq walked)
end EmberLeaf4x44
namespace EmberLeaf4x45
def keys : List Nat := [43243725527796089931, 1223835346245207393355, 4765610208397441303627, 5946201829114852607051, 9487976691267086517323, 10668568311984497820747, 14210343174136731731019, 15390934794854143034443, 18932709657006376944715, 20113301277723788248139, 23655076139876022158411, 24835667760593433461835, 28377442622745667372107, 29558034243463078675531, 33099809105615312585803, 34280400726332723889227, 37822175588484957799499, 42544542071354603013195, 47266908554224248226891, 75601107451442119509067, 76781699072159530812491, 80323473934311764722763, 81504065555029176026187, 85045840417181409936459, 86226432037898821239883, 113380039314399281218635, 118102405797268926432331, 122824772280138571646027, 151158971177356442928203, 155881337660226088141899, 170048437108835023782987, 174770803591704668996683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 37 (v := 43243725527796089931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 129 (v := 1223835346245207393355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 93 (v := 4765610208397441303627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 98 (v := 5946201829114852607051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 56 (v := 9487976691267086517323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 135 (v := 10668568311984497820747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 37 (v := 14210343174136731731019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 119 (v := 15390934794854143034443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 82 (v := 18932709657006376944715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 187 (v := 20113301277723788248139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 184 (v := 23655076139876022158411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 105 (v := 24835667760593433461835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 26 (v := 28377442622745667372107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 54 (v := 29558034243463078675531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 62 (v := 33099809105615312585803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 38 (v := 34280400726332723889227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 144 (v := 37822175588484957799499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 14 (v := 42544542071354603013195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 86 (v := 47266908554224248226891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 39 (v := 75601107451442119509067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 20 (v := 76781699072159530812491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 130 (v := 80323473934311764722763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 135 (v := 81504065555029176026187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 6 (v := 85045840417181409936459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 92 (v := 86226432037898821239883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 116 (v := 113380039314399281218635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 9 (v := 118102405797268926432331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 152 (v := 122824772280138571646027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 77 (v := 151158971177356442928203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 100 (v := 155881337660226088141899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 53 (v := 170048437108835023782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 163 (v := 174770803591704668996683) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (48, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1184, [(4, 5)]), (1200, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(4, 5)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (3, 5), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 43243725527796089931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43243725527796089931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43243725527796089931 keys moves eq walked)
end EmberLeaf4x45
