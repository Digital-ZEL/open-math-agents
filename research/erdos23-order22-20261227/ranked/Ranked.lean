import Front13B000
import Front13B001
import Front13B002
import Front13B003
import Front13B004
import Front13B005
import Front13B006
import Front13B007
import Front13B008
import Front13B009
import Front13B010
import Front13B011
import Front13B012
import Front13B013
import Front13B014
import Front13B015
import Front13B016
import Front13B017
import Front13B018
import Front13B019
import Front13B020
import Front13B021
import Front13B022
import Front13B023
import Front13B024
import Front13B025
import Front13B026
import Front13B027
import Front13B028
import Front13B029
import Front13B030
import Front13B031
import Front13B032
import Front13B033
import Front13B034
import Front13B035
import Front13B036
import Front13B037
import Front13B038
import Front13B039
import Front13B040
import Front13B041
import Front13B042
import Front13B043
import Front13B044
import Front13B045
import Front13B046
import Front13B047
import Front13B048
import Front13B049
import Front13B050
import Front13B051
import Front13B052
import Front13B053
import Front13B054
import Front13B055
import Front13B056
import Front13B057
import Front13B058
import Front13B059
import Front13B060
import Front13B061
import Front13B062
import Front13B063
import Front13B064
import Front13B065
import Front13B066
import Front13B067
import Front13B068
import Front13B069
import Front13B070
import Front13B071
import Front13B072
import Front13B073
import Front13B074
import Front13B075
import Front13B076
import Front13B077
import Front14B000
import Front14B001
import Front14B002
import Front14B003
import Front14B004
import Front14B005
import Front14B006
import Front14B007
import Front14B008
import Front14B009
import Front14B010
import Front14B011
import Front14B012
import Front14B013
import Front14B014
import Front14B015
import Front14B016
import Front14B017
import Front14B018
import Front14B019
import Front14B020
import Front14B021
import Front14B022
import Front14B023
import Front14B024
import Front14B025
import Front14B026
import Front14B027
import Front14B028
import Front14B029
import Front14B030
import Front14B031
import Front14B032
import Front14B033
import Front14B034
import Front14B035
import Front14B036
import Front14B037
import Front14B038
import Front14B039
import Front14B040
import Front14B041
import Front14B042
import Front14B043
import Front14B044
import Front14B045
import Front14B046
import Front14B047
import Front14B048
import Front14B049
import Front14B050
/-! The ranked depth-11 cases alone, without the prior union or final transfer. -/
namespace Ranked13
set_option maxHeartbeats 300000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def first := ((((((Front13B000.roots ++ Front13B001.roots) ++ (Front13B002.roots ++ Front13B003.roots)) ++ ((Front13B004.roots ++ Front13B005.roots) ++ (Front13B006.roots ++ (Front13B007.roots ++ Front13B008.roots)))) ++ (((Front13B009.roots ++ Front13B010.roots) ++ (Front13B011.roots ++ (Front13B012.roots ++ Front13B013.roots))) ++ ((Front13B014.roots ++ Front13B015.roots) ++ (Front13B016.roots ++ (Front13B017.roots ++ Front13B018.roots))))) ++ ((((Front13B019.roots ++ Front13B020.roots) ++ (Front13B021.roots ++ Front13B022.roots)) ++ ((Front13B023.roots ++ Front13B024.roots) ++ (Front13B025.roots ++ (Front13B026.roots ++ Front13B027.roots)))) ++ (((Front13B028.roots ++ Front13B029.roots) ++ (Front13B030.roots ++ (Front13B031.roots ++ Front13B032.roots))) ++ ((Front13B033.roots ++ Front13B034.roots) ++ (Front13B035.roots ++ (Front13B036.roots ++ Front13B037.roots)))))) ++ (((((Front13B038.roots ++ Front13B039.roots) ++ (Front13B040.roots ++ Front13B041.roots)) ++ ((Front13B042.roots ++ Front13B043.roots) ++ (Front13B044.roots ++ (Front13B045.roots ++ Front13B046.roots)))) ++ (((Front13B047.roots ++ Front13B048.roots) ++ (Front13B049.roots ++ (Front13B050.roots ++ Front13B051.roots))) ++ ((Front13B052.roots ++ Front13B053.roots) ++ (Front13B054.roots ++ (Front13B055.roots ++ Front13B056.roots))))) ++ ((((Front13B057.roots ++ Front13B058.roots) ++ (Front13B059.roots ++ Front13B060.roots)) ++ ((Front13B061.roots ++ Front13B062.roots) ++ (Front13B063.roots ++ (Front13B064.roots ++ Front13B065.roots)))) ++ (((Front13B066.roots ++ Front13B067.roots) ++ (Front13B068.roots ++ (Front13B069.roots ++ Front13B070.roots))) ++ ((Front13B071.roots ++ Front13B072.roots) ++ (Front13B073.roots ++ (Front13B074.roots ++ Front13B077.roots)))))))
theorem base : Good first :=
  (join (join (join (join (join (join Front13B000.exclude Front13B001.exclude) (join Front13B002.exclude Front13B003.exclude)) (join (join Front13B004.exclude Front13B005.exclude) (join Front13B006.exclude (join Front13B007.exclude Front13B008.exclude)))) (join (join (join Front13B009.exclude Front13B010.exclude) (join Front13B011.exclude (join Front13B012.exclude Front13B013.exclude))) (join (join Front13B014.exclude Front13B015.exclude) (join Front13B016.exclude (join Front13B017.exclude Front13B018.exclude))))) (join (join (join (join Front13B019.exclude Front13B020.exclude) (join Front13B021.exclude Front13B022.exclude)) (join (join Front13B023.exclude Front13B024.exclude) (join Front13B025.exclude (join Front13B026.exclude Front13B027.exclude)))) (join (join (join Front13B028.exclude Front13B029.exclude) (join Front13B030.exclude (join Front13B031.exclude Front13B032.exclude))) (join (join Front13B033.exclude Front13B034.exclude) (join Front13B035.exclude (join Front13B036.exclude Front13B037.exclude)))))) (join (join (join (join (join Front13B038.exclude Front13B039.exclude) (join Front13B040.exclude Front13B041.exclude)) (join (join Front13B042.exclude Front13B043.exclude) (join Front13B044.exclude (join Front13B045.exclude Front13B046.exclude)))) (join (join (join Front13B047.exclude Front13B048.exclude) (join Front13B049.exclude (join Front13B050.exclude Front13B051.exclude))) (join (join Front13B052.exclude Front13B053.exclude) (join Front13B054.exclude (join Front13B055.exclude Front13B056.exclude))))) (join (join (join (join Front13B057.exclude Front13B058.exclude) (join Front13B059.exclude Front13B060.exclude)) (join (join Front13B061.exclude Front13B062.exclude) (join Front13B063.exclude (join Front13B064.exclude Front13B065.exclude)))) (join (join (join Front13B066.exclude Front13B067.exclude) (join Front13B068.exclude (join Front13B069.exclude Front13B070.exclude))) (join (join Front13B071.exclude Front13B072.exclude) (join Front13B073.exclude (join Front13B074.exclude Front13B077.exclude)))))))
def masks := first ++ (Front13B075.roots ++ Front13B076.roots)
theorem reject : Good masks := join base (join Front13B075.exclude Front13B076.exclude)
def ranked : List Nat := [6757641422440523, 1128117259274315, 2257299536353355, 2258399047981131, 3378801396550027, 20276096092149835, 20277195603777611, 20277197751261259, 29275605199554635, 29275605208008779, 2252351733831755, 2254003136182347, 2254003140376651, 2255100580010059, 18577907886655563, 2256216118073419, 2256217196009547, 2258416219265099, 6756503264696395, 1128117187975243, 1144593761044619, 2254000992880715, 2254003149867083, 1136933694675019, 2252935908100171, 2256200150352971, 2256198938204235, 2256200016140363, 2256202172209227, 2256206458591307, 2256206467176523, 2256206483953739, 3387597489572235, 11261206698527115, 1132533492287563, 2254007577942091, 2252351868049483, 5067110083070091, 572306548721803, 1145693272086603, 2254001068444043, 29273949485471819, 2252356016216139, 2252356020410443, 2252360315377739, 2252910071191627, 2253450159134795, 2254005287852107, 2254024615200843, 2254024623654987, 20266482869012555, 20266749156989003, 20268398495729739, 20268399502366795, 20268401658435659, 28148048504887371, 2273792269289547, 2273798711740491, 1132499141138507, 11261199240988747, 11259275024341067, 11260102892066891, 2271593246033995, 6755950274872395, 2252092949464139, 585499609729099, 11259283614271563, 1141294151829579, 1141295225571403, 1145692265449547, 2256200024528971, 2256202172012619, 2254024623790155, 11261206698661963, 15764806326032459, 1132499141003659, 1136899335067723, 1145142973072459, 10151242181445707, 1128118400129099, 6755951361202251, 10133651073927307, 2252351800940619, 11259550975989835, 2256200083245131, 2256206525696075, 1144595364742219, 1128101094627403, 2254007477278795, 19140849250146379, 2253999986247755, 1691599788640331, 1135832027170891, 20268399569471563, 2252351792547915, 1136897321670731, 2256206466979915, 1135797675886987, 1136899334936651, 1127001583913355, 19145798138992715, 11259549902248011, 11259550980184139, 11260100735998027, 11261200247625803, 11261202403694667, 1128101086042187, 2252901548361803, 3378251640674379, 1144042926708811, 1126467991832651, 567907423684683, 563509377173579, 1128135445776459, 2252901489645643, 2254001001273419, 2254003148757067, 11259551047288907, 11260100803102795, 11261200314730571, 563501321978955, 1128118265911371, 18577899831460939, 1128101094430795, 1128103241914443, 1128100079405131, 19141434443630667, 5067101493135499, 1132498058807371, 1132499132549195, 2254001059989579, 1136897187453003, 563510455699595, 1127003747326027, 28147773626976331, 1128649835219019, 19141400092481611, 9588292228024395, 1131399629510731, 1136897187514763, 1132501288486987, 5630601210235275, 1127001574410315, 27305556310034507, 581092973283403, 10133375117494347, 27307755333290059, 581093508023371, 1128103242111051, 3378801396684875, 1136896105318475, 21392649068021835, 563500787238987, 1127003730483275, 9570701120505995, 3378801388095563, 1126451826989131, 281750393619531, 1127001582999627, 299342579663947, 5630635561519179, 3378250558539851, 563087942288459, 563087950414923, 23644448881707083, 5630050372225099, 5630601201780811, 1136897179060299, 563501860984907, 18577899300915275, 1126450811963467, 18296148905198667, 1126451818600523, 1126451885705291, 283958545811531, 1127001641519179, 282026896983115, 282026884274251, 1127001582803019, 27303357286778955, 563500791433291, 282034400462923, 290546488738891, 563500858542155, 281612956927051, 281614028407883, 282026345268299, 282025881831499, 27303348696844363, 18296158032037963, 18296012537889867, 281759522555979, 563501932283979, 9288958777296971, 9288950187362379, 140875466310731, 4644475095778379, 2392675282125899, 9148074721051723]
theorem exact_list : masks = ranked := by rfl
theorem complete : ranked.length = 199 ∧ ranked.Nodup ∧ Good ranked := by
  exact ⟨by decide +kernel, by decide +kernel, exact_list ▸ reject⟩
end Ranked13
namespace Ranked14
set_option maxHeartbeats 300000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((((Front14B000.roots ++ (Front14B001.roots ++ Front14B002.roots)) ++ (Front14B003.roots ++ (Front14B004.roots ++ Front14B005.roots))) ++ ((Front14B006.roots ++ (Front14B007.roots ++ Front14B008.roots)) ++ (Front14B009.roots ++ (Front14B010.roots ++ Front14B011.roots)))) ++ (((Front14B012.roots ++ (Front14B013.roots ++ Front14B014.roots)) ++ (Front14B015.roots ++ (Front14B016.roots ++ Front14B017.roots))) ++ ((Front14B018.roots ++ (Front14B019.roots ++ Front14B020.roots)) ++ ((Front14B021.roots ++ Front14B022.roots) ++ (Front14B023.roots ++ Front14B024.roots))))) ++ ((((Front14B025.roots ++ (Front14B026.roots ++ Front14B027.roots)) ++ (Front14B028.roots ++ (Front14B029.roots ++ Front14B030.roots))) ++ ((Front14B031.roots ++ (Front14B032.roots ++ Front14B033.roots)) ++ ((Front14B034.roots ++ Front14B035.roots) ++ (Front14B036.roots ++ Front14B037.roots)))) ++ (((Front14B038.roots ++ (Front14B039.roots ++ Front14B040.roots)) ++ (Front14B041.roots ++ (Front14B042.roots ++ Front14B043.roots))) ++ ((Front14B044.roots ++ (Front14B045.roots ++ Front14B046.roots)) ++ ((Front14B047.roots ++ Front14B048.roots) ++ (Front14B049.roots ++ Front14B050.roots))))))
theorem reject : Good masks :=
  (join (join (join (join (join Front14B000.exclude (join Front14B001.exclude Front14B002.exclude)) (join Front14B003.exclude (join Front14B004.exclude Front14B005.exclude))) (join (join Front14B006.exclude (join Front14B007.exclude Front14B008.exclude)) (join Front14B009.exclude (join Front14B010.exclude Front14B011.exclude)))) (join (join (join Front14B012.exclude (join Front14B013.exclude Front14B014.exclude)) (join Front14B015.exclude (join Front14B016.exclude Front14B017.exclude))) (join (join Front14B018.exclude (join Front14B019.exclude Front14B020.exclude)) (join (join Front14B021.exclude Front14B022.exclude) (join Front14B023.exclude Front14B024.exclude))))) (join (join (join (join Front14B025.exclude (join Front14B026.exclude Front14B027.exclude)) (join Front14B028.exclude (join Front14B029.exclude Front14B030.exclude))) (join (join Front14B031.exclude (join Front14B032.exclude Front14B033.exclude)) (join (join Front14B034.exclude Front14B035.exclude) (join Front14B036.exclude Front14B037.exclude)))) (join (join (join Front14B038.exclude (join Front14B039.exclude Front14B040.exclude)) (join Front14B041.exclude (join Front14B042.exclude Front14B043.exclude))) (join (join Front14B044.exclude (join Front14B045.exclude Front14B046.exclude)) (join (join Front14B047.exclude Front14B048.exclude) (join Front14B049.exclude Front14B050.exclude))))))
def ranked : List Nat := [4512413034744203, 22520199325026443, 13513006504347787, 10151793015261323, 4508006280726603, 13515214242710603, 13515214242711627, 4525598466902411, 13513006529126795, 4508019165628555, 22522439141492811, 4505807257409611, 4505807258519627, 4530005153482827, 31529604036495435, 4505807249606795, 4508014921916811, 13532791337715787, 2256215057040459, 4512397884787083, 4512404377569675, 22522404790732939, 2254003283036299, 4512412967504267, 6757619956058251, 1128151547713611, 4505800807155851, 31527398570788939, 11260102883543179, 4512404327238027, 4512430080198731, 4512430080264267, 4512430081181771, 4512430081312843, 5072049294936203, 20268401658300491, 4529990062377035, 13515205552382347, 1148991807031435, 4508006280857995, 13532797713057867, 22519099805010059, 4504701294938187, 2264998265096331, 11272201866051659, 2254007569553483, 4503737607423051, 4504150461154379, 4508014988035147, 20268418838169739, 2256240843694475, 20268398428620875, 4512430080202827, 4512430080399435, 4512430081185867, 4505800815544459, 4507999838800011, 4508006281250955, 4508006331457931, 1136920809834571, 13521796154329163, 2254003165728907, 4508006331195787, 2256206518288779, 11261202395170955, 4529996504827979, 4504701303392651, 13511900550269067, 4505800815020427, 4508006331058571, 4505807274385803, 28148048504883275, 4512404377569355, 4512413035530315, 6757607062706251, 4508014870792587, 2252903628802187, 2256215115630667, 4508014921124235, 4512404377503819, 1145693339191371, 2265002611310667, 4508006331058251, 6757607071287691, 2273794358118539, 2256206518288459, 4508006297641355, 4505807257471371, 4505800806565963, 4508006330992715, 2254007494117451, 1136899351908491, 4503875046376523, 2253999919138891, 19141400083957899, 4508006280726923, 2270493667362955, 4512397876332619, 4512412967438411, 4512412967503947, 2254003148818571, 4512404318783563, 1128103258886283, 1128141888227403, 4504701295528075, 4508014921910347, 2252901481251915, 2254007443917195, 6757602776189067, 1128124716812363, 2256202172074123, 2254020328687755, 1128101086627979, 4505807249016907, 4508006272272459, 1126451819186315, 1126450740660299, 1128107528489035, 11261202403559563, 1128107536943179, 2252075232724043, 2252075769594955, 1131399620987019, 581643807099019, 1127001574475915, 563501865240715, 564051621054603, 1126450744854603, 140875468440651]
theorem exact_list : masks = ranked := by rfl
theorem complete : ranked.length = 129 ∧ ranked.Nodup ∧ Good ranked := by
  exact ⟨by decide +kernel, by decide +kernel, exact_list ▸ reject⟩
end Ranked14
namespace RankedCases
theorem verified :
    (Ranked13.ranked.length = 199 ∧ Ranked13.ranked.Nodup ∧ Ranked13.Good Ranked13.ranked) ∧
    (Ranked14.ranked.length = 129 ∧ Ranked14.ranked.Nodup ∧ Ranked14.Good Ranked14.ranked) :=
  ⟨Ranked13.complete, Ranked14.complete⟩
end RankedCases
