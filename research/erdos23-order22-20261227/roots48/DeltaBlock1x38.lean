import Batch010
import Batch011
import Batch017
import Batch025
import Batch053
import Batch056
import Batch061
import Batch077
import Batch078
import Batch081
import Batch085
import Batch099
import Batch101
import Batch104
import Batch118
import Batch125
import Batch140
import Batch144
import Batch170
import Batch171
import Batch174
import Batch176
import Batch190
import Batch191
import Batch192
import Batch199
import Batch200
import Batch201
import Batch202
import Batch208
import Batch209
import Batch215
import Batch216
import Batch217
import Batch222
import Batch223
import Batch238
import Batch239
import Batch244
import Batch258
import Batch269
import Batch278
import Batch287
import Batch289
import Group00
import Group01
import Group02
import Group03
import Group06
import Group07
import Group08
import Group09
import Group11
import Group13
import Group15
import Group17
import Group18
import Group20
import Group21
import Group22
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x32
def keys : List Nat := [50728846920773469259, 9495461812660063896651, 18940194778399354324043, 28384927744138644751435, 37829660709877935178827, 47274393675617225606219, 75608592572835096888395, 85053325538574387315787, 94498058504313677743179, 103942791470052968170571, 113387524435792258597963, 122832257401531549025355, 151166456298749420307531, 188945388161706582017099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 151 (v := 50728846920773469259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 117 (v := 9495461812660063896651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 177 (v := 18940194778399354324043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 79 (v := 28384927744138644751435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 43 (v := 37829660709877935178827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 129 (v := 47274393675617225606219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 118 (v := 75608592572835096888395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 32 (v := 85053325538574387315787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 93 (v := 94498058504313677743179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 3 (v := 103942791470052968170571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 180 (v := 113387524435792258597963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 172 (v := 122832257401531549025355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 182 (v := 151166456298749420307531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 35 (v := 188945388161706582017099) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 50728846920773469259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50728846920773469259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50728846920773469259 keys moves eq walked)
end DeltaLeaf1x32
namespace DeltaLeaf1x33
def keys : List Nat := [51305307673076892747, 1231896928390488196171, 2412488549107899499595, 9496038273412367320139, 10676629894129778623563, 11857221514847189926987, 18940771239151657747531, 20121362859869069050955, 21301954480586480354379, 28385504204890948174923, 29566095825608359478347, 30746687446325770781771, 37830237170630238602315, 40191420412065061209163, 47274970136369529029707, 49636153377804351636555, 75609169033587400311883, 76789760654304811615307, 77970352275022222918731, 85053901999326690739275, 86234493620044102042699, 87415085240761513346123, 94498634965065981166667, 95679226585783392470091, 96859818206500803773515, 103943367930805271594059, 105123959551522682897483, 106304551172240094200907, 113388100896544562021451, 115749284137979384628299, 122832833862283852448843, 125194017103718675055691, 151167032759501723731019, 153528216000936546337867, 188945964622458885440587, 191307147863893708047435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 164 (v := 51305307673076892747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 165 (v := 1231896928390488196171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 6 (v := 2412488549107899499595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 127 (v := 9496038273412367320139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 147 (v := 10676629894129778623563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 70 (v := 11857221514847189926987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 182 (v := 18940771239151657747531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 20 (v := 20121362859869069050955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 24 (v := 21301954480586480354379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 87 (v := 28385504204890948174923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 63 (v := 29566095825608359478347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 50 (v := 30746687446325770781771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 55 (v := 37830237170630238602315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 19 (v := 40191420412065061209163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 139 (v := 47274970136369529029707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 59 (v := 49636153377804351636555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 131 (v := 75609169033587400311883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 46 (v := 76789760654304811615307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 147 (v := 77970352275022222918731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 41 (v := 85053901999326690739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 98 (v := 86234493620044102042699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 92 (v := 87415085240761513346123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 98 (v := 94498634965065981166667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 159 (v := 95679226585783392470091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 190 (v := 96859818206500803773515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 11 (v := 103943367930805271594059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 136 (v := 105123959551522682897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 34 (v := 106304551172240094200907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 188 (v := 113388100896544562021451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 71 (v := 115749284137979384628299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 178 (v := 122832833862283852448843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 83 (v := 125194017103718675055691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 3 (v := 151167032759501723731019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 105 (v := 153528216000936546337867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 47 (v := 188945964622458885440587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 39 (v := 191307147863893708047435) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (304, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)])]
theorem walked : RowMask.check 51305307673076892747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51305307673076892747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51305307673076892747 keys moves eq walked)
end DeltaLeaf1x33
namespace DeltaLeaf1x34
def keys : List Nat := [51881768425380316235, 2413065009860202923083, 9496614734164670743627, 11857797975599493350475, 18941347699903961171019, 21302530941338783777867, 28386080665643251598411, 30747263907078074205259, 37830813631382542025803, 40191996872817364632651, 47275546597121832453195, 49636729838556655060043, 75609745494339703735371, 77970928735774526342219, 85054478460078994162763, 87415661701513816769611, 94499211425818284590155, 96860394667253107197003, 103943944391557575017547, 106305127632992397624395, 113388677357296865444939, 115749860598731688051787, 122833410323036155872331, 125194593564470978479179, 151167609220254027154507, 188946541083211188864075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 170 (v := 51881768425380316235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 12 (v := 2413065009860202923083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 133 (v := 9496614734164670743627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 76 (v := 11857797975599493350475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 185 (v := 18941347699903961171019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 27 (v := 21302530941338783777867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 93 (v := 28386080665643251598411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 56 (v := 30747263907078074205259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 61 (v := 37830813631382542025803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 24 (v := 40191996872817364632651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 145 (v := 47275546597121832453195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 64 (v := 49636729838556655060043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 137 (v := 75609745494339703735371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 149 (v := 77970928735774526342219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 47 (v := 85054478460078994162763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 94 (v := 87415661701513816769611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 101 (v := 94499211425818284590155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 0 (v := 96860394667253107197003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 17 (v := 103943944391557575017547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 36 (v := 106305127632992397624395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 1 (v := 113388677357296865444939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 72 (v := 115749860598731688051787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 183 (v := 122833410323036155872331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 84 (v := 125194593564470978479179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 9 (v := 151167609220254027154507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 53 (v := 188946541083211188864075) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 51881768425380316235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 51881768425380316235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 51881768425380316235 keys moves eq walked)
end DeltaLeaf1x34
namespace DeltaLeaf1x35
def keys : List Nat := [52458229177683739723, 1233049849895095043147, 2413641470612506346571, 3594233091329917649995, 9497191194916974167115, 10677782815634385470539, 11858374436351796773963, 13038966057069208077387, 18941924160656264594507, 20122515781373675897931, 21303107402091087201355, 22483699022808498504779, 28386657126395555021899, 29567248747112966325323, 30747840367830377628747, 37831390092134845449291, 40192573333569668056139, 47276123057874135876683, 49637306299308958483531, 75610321955092007158859, 76790913575809418462283, 77971505196526829765707, 79152096817244241069131, 85055054920831297586251, 86235646541548708889675, 87416238162266120193099, 94499787886570588013643, 95680379507287999317067, 96860971128005410620491, 103944520852309878441035, 113389253818049168868427, 115750437059483991475275, 122833986783788459295819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 74 (v := 52458229177683739723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 75 (v := 1233049849895095043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 58 (v := 2413641470612506346571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 36 (v := 3594233091329917649995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 23 (v := 9497191194916974167115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 61 (v := 10677782815634385470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 11 (v := 11858374436351796773963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 40 (v := 13038966057069208077387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 84 (v := 18941924160656264594507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 27 (v := 20122515781373675897931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 66 (v := 21303107402091087201355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 91 (v := 22483699022808498504779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 32 (v := 28386657126395555021899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 53 (v := 29567248747112966325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 83 (v := 30747840367830377628747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 18 (v := 37831390092134845449291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 92 (v := 40192573333569668056139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 51 (v := 47276123057874135876683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 86 (v := 49637306299308958483531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 94 (v := 75610321955092007158859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 42 (v := 76790913575809418462283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 65 (v := 77971505196526829765707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 78 (v := 79152096817244241069131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 4 (v := 85055054920831297586251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 18 (v := 86235646541548708889675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 28 (v := 87416238162266120193099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 69 (v := 94499787886570588013643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 80 (v := 95680379507287999317067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 87 (v := 96860971128005410620491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 30 (v := 103944520852309878441035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 84 (v := 113389253818049168868427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 6 (v := 115750437059483991475275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 54 (v := 122833986783788459295819) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 52458229177683739723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 52458229177683739723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 52458229177683739723 keys moves eq walked)
end DeltaLeaf1x35
namespace DeltaLeaf1x36
def keys : List Nat := [55340532939200857163, 37834272395896362566731, 75613204258853524276299, 113392136121810685985867, 151171067984767847695435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 186 (v := 55340532939200857163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 75 (v := 37834272395896362566731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 153 (v := 75613204258853524276299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 11 (v := 113392136121810685985867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 22 (v := 151171067984767847695435) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55340532939200857163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55340532939200857163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55340532939200857163 keys moves eq walked)
end DeltaLeaf1x36
namespace DeltaLeaf1x37
def keys : List Nat := [56493454443807704139, 2417676695878630310987, 9501226420183098131531, 18945959385922388558923, 28390692351661678986315, 37835425317400969413707, 40196608558835792020555, 47280158283140259841099, 75614357180358131123275, 77975540421792953730123, 85059090146097421550667, 94503823111836711978059, 103948556077576002405451, 113393289043315292832843, 115754472284750115439691, 122838022009054583260235, 151172220906272454542411, 160616953872011744969803, 170061686837751035397195, 179506419803490325824587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 39 (v := 56493454443807704139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 29 (v := 2417676695878630310987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 151 (v := 9501226420183098131531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 5 (v := 18945959385922388558923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 110 (v := 28390692351661678986315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 103 (v := 37835425317400969413707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 33 (v := 40196608558835792020555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 162 (v := 47280158283140259841099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 178 (v := 75614357180358131123275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 157 (v := 77975540421792953730123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 59 (v := 85059090146097421550667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 108 (v := 94503823111836711978059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 28 (v := 103948556077576002405451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 24 (v := 113393289043315292832843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 75 (v := 115754472284750115439691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 1 (v := 122838022009054583260235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 67 (v := 151172220906272454542411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 46 (v := 160616953872011744969803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 76 (v := 170061686837751035397195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 1 (v := 179506419803490325824587) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(160, [(11, 12)]), (288, [(11, 12)]), (416, [(11, 12)]), (672, [(11, 12)]), (1184, [(11, 12)]), (1312, [(11, 12)]), (1440, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 56493454443807704139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 56493454443807704139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 56493454443807704139 keys moves eq walked)
end DeltaLeaf1x37
namespace DeltaLeaf1x38
def keys : List Nat := [59952218957628245067, 9504685184696918672459, 18949418150436209099851, 37838884081914789954635, 47283617047654080382027, 75617815944871951664203, 85062548910611242091595, 94507281876350532518987, 113396747807829113373771, 122841480773568403801163, 151175679670786275083339, 170065145602264855938123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 76 (v := 59952218957628245067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 181 (v := 9504685184696918672459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 31 (v := 18949418150436209099851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 123 (v := 37838884081914789954635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 179 (v := 47283617047654080382027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 8 (v := 75617815944871951664203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 73 (v := 85062548910611242091595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 121 (v := 94507281876350532518987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 33 (v := 113396747807829113373771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 8 (v := 122841480773568403801163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 101 (v := 151175679670786275083339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 99 (v := 170065145602264855938123) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 59952218957628245067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59952218957628245067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59952218957628245067 keys moves eq walked)
end DeltaLeaf1x38
