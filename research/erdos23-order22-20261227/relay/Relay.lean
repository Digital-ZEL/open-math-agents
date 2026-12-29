import LaurelCheck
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
/-! Distinct prefix exclusions at both orders and conditional transfer to the exact hypothesis. -/
namespace Relay13Masks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = Joint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((((((Front13B000.roots ++ Front13B001.roots) ++ (Front13B002.roots ++ Front13B003.roots)) ++ ((Front13B004.roots ++ Front13B005.roots) ++ (Front13B006.roots ++ (Front13B007.roots ++ Front13B008.roots)))) ++ (((Front13B009.roots ++ Front13B010.roots) ++ (Front13B011.roots ++ (Front13B012.roots ++ Front13B013.roots))) ++ ((Front13B014.roots ++ Front13B015.roots) ++ (Front13B016.roots ++ (Front13B017.roots ++ Front13B018.roots))))) ++ ((((Front13B019.roots ++ Front13B020.roots) ++ (Front13B021.roots ++ Front13B022.roots)) ++ ((Front13B023.roots ++ Front13B024.roots) ++ (Front13B025.roots ++ (Front13B026.roots ++ Front13B027.roots)))) ++ (((Front13B028.roots ++ Front13B029.roots) ++ (Front13B030.roots ++ (Front13B031.roots ++ Front13B032.roots))) ++ ((Front13B033.roots ++ Front13B034.roots) ++ (Front13B035.roots ++ (Front13B036.roots ++ Front13B037.roots)))))) ++ (((((Front13B038.roots ++ Front13B039.roots) ++ (Front13B040.roots ++ Front13B041.roots)) ++ ((Front13B042.roots ++ Front13B043.roots) ++ (Front13B044.roots ++ (Front13B045.roots ++ Front13B046.roots)))) ++ (((Front13B047.roots ++ Front13B048.roots) ++ (Front13B049.roots ++ (Front13B050.roots ++ Front13B051.roots))) ++ ((Front13B052.roots ++ Front13B053.roots) ++ (Front13B054.roots ++ (Front13B055.roots ++ Front13B056.roots))))) ++ ((((Front13B057.roots ++ Front13B058.roots) ++ (Front13B059.roots ++ Front13B060.roots)) ++ ((Front13B061.roots ++ Front13B062.roots) ++ (Front13B063.roots ++ (Front13B064.roots ++ Front13B065.roots)))) ++ (((Front13B066.roots ++ Front13B067.roots) ++ (Front13B068.roots ++ (Front13B069.roots ++ Front13B070.roots))) ++ ((Front13B071.roots ++ Front13B072.roots) ++ (Front13B073.roots ++ (Front13B074.roots ++ Front13B077.roots)))))))
theorem reject : Good masks :=
  (join (join (join (join (join (join Front13B000.exclude Front13B001.exclude) (join Front13B002.exclude Front13B003.exclude)) (join (join Front13B004.exclude Front13B005.exclude) (join Front13B006.exclude (join Front13B007.exclude Front13B008.exclude)))) (join (join (join Front13B009.exclude Front13B010.exclude) (join Front13B011.exclude (join Front13B012.exclude Front13B013.exclude))) (join (join Front13B014.exclude Front13B015.exclude) (join Front13B016.exclude (join Front13B017.exclude Front13B018.exclude))))) (join (join (join (join Front13B019.exclude Front13B020.exclude) (join Front13B021.exclude Front13B022.exclude)) (join (join Front13B023.exclude Front13B024.exclude) (join Front13B025.exclude (join Front13B026.exclude Front13B027.exclude)))) (join (join (join Front13B028.exclude Front13B029.exclude) (join Front13B030.exclude (join Front13B031.exclude Front13B032.exclude))) (join (join Front13B033.exclude Front13B034.exclude) (join Front13B035.exclude (join Front13B036.exclude Front13B037.exclude)))))) (join (join (join (join (join Front13B038.exclude Front13B039.exclude) (join Front13B040.exclude Front13B041.exclude)) (join (join Front13B042.exclude Front13B043.exclude) (join Front13B044.exclude (join Front13B045.exclude Front13B046.exclude)))) (join (join (join Front13B047.exclude Front13B048.exclude) (join Front13B049.exclude (join Front13B050.exclude Front13B051.exclude))) (join (join Front13B052.exclude Front13B053.exclude) (join Front13B054.exclude (join Front13B055.exclude Front13B056.exclude))))) (join (join (join (join Front13B057.exclude Front13B058.exclude) (join Front13B059.exclude Front13B060.exclude)) (join (join Front13B061.exclude Front13B062.exclude) (join Front13B063.exclude (join Front13B064.exclude Front13B065.exclude)))) (join (join (join Front13B066.exclude Front13B067.exclude) (join Front13B068.exclude (join Front13B069.exclude Front13B070.exclude))) (join (join Front13B071.exclude Front13B072.exclude) (join Front13B073.exclude (join Front13B074.exclude Front13B077.exclude)))))))
end Relay13Masks

namespace Relay14Masks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := (((((Front14B000.roots ++ (Front14B001.roots ++ Front14B002.roots)) ++ (Front14B003.roots ++ (Front14B004.roots ++ Front14B005.roots))) ++ ((Front14B006.roots ++ (Front14B007.roots ++ Front14B008.roots)) ++ (Front14B009.roots ++ (Front14B010.roots ++ Front14B011.roots)))) ++ (((Front14B012.roots ++ (Front14B013.roots ++ Front14B014.roots)) ++ (Front14B015.roots ++ (Front14B016.roots ++ Front14B017.roots))) ++ ((Front14B018.roots ++ (Front14B019.roots ++ Front14B020.roots)) ++ ((Front14B021.roots ++ Front14B022.roots) ++ (Front14B023.roots ++ Front14B024.roots))))) ++ ((((Front14B025.roots ++ (Front14B026.roots ++ Front14B027.roots)) ++ (Front14B028.roots ++ (Front14B029.roots ++ Front14B030.roots))) ++ ((Front14B031.roots ++ (Front14B032.roots ++ Front14B033.roots)) ++ ((Front14B034.roots ++ Front14B035.roots) ++ (Front14B036.roots ++ Front14B037.roots)))) ++ (((Front14B038.roots ++ (Front14B039.roots ++ Front14B040.roots)) ++ (Front14B041.roots ++ (Front14B042.roots ++ Front14B043.roots))) ++ ((Front14B044.roots ++ (Front14B045.roots ++ Front14B046.roots)) ++ ((Front14B047.roots ++ Front14B048.roots) ++ (Front14B049.roots ++ Front14B050.roots))))))
theorem reject : Good masks :=
  (join (join (join (join (join Front14B000.exclude (join Front14B001.exclude Front14B002.exclude)) (join Front14B003.exclude (join Front14B004.exclude Front14B005.exclude))) (join (join Front14B006.exclude (join Front14B007.exclude Front14B008.exclude)) (join Front14B009.exclude (join Front14B010.exclude Front14B011.exclude)))) (join (join (join Front14B012.exclude (join Front14B013.exclude Front14B014.exclude)) (join Front14B015.exclude (join Front14B016.exclude Front14B017.exclude))) (join (join Front14B018.exclude (join Front14B019.exclude Front14B020.exclude)) (join (join Front14B021.exclude Front14B022.exclude) (join Front14B023.exclude Front14B024.exclude))))) (join (join (join (join Front14B025.exclude (join Front14B026.exclude Front14B027.exclude)) (join Front14B028.exclude (join Front14B029.exclude Front14B030.exclude))) (join (join Front14B031.exclude (join Front14B032.exclude Front14B033.exclude)) (join (join Front14B034.exclude Front14B035.exclude) (join Front14B036.exclude Front14B037.exclude)))) (join (join (join Front14B038.exclude (join Front14B039.exclude Front14B040.exclude)) (join Front14B041.exclude (join Front14B042.exclude Front14B043.exclude))) (join (join Front14B044.exclude (join Front14B045.exclude Front14B046.exclude)) (join (join Front14B047.exclude Front14B048.exclude) (join Front14B049.exclude Front14B050.exclude))))))
end Relay14Masks

/- Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace Relay13Union
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := JuniperUnion.masks ++ Relay13Masks.masks
def excluded := masks.map Joint.unpack
def pick (x : Nat) : Bool := (if x < 2254003148757067 then (if x < 1128118400129099 then (if x < 572306548721803 then (if x < 299342579663947 then (if x < 282026345268299 then (if x < 281750393619531 then (if x < 281612956927051 then decide (x = 140875466310731) else (if x < 281614028407883 then decide (x = 281612956927051) else decide (x = 281614028407883))) else (if x < 281759522555979 then decide (x = 281750393619531) else (if x < 282025881831499 then decide (x = 281759522555979) else decide (x = 282025881831499)))) else (if x < 282034400462923 then (if x < 282026884274251 then decide (x = 282026345268299) else (if x < 282026896983115 then decide (x = 282026884274251) else decide (x = 282026896983115))) else (if x < 283958545811531 then decide (x = 282034400462923) else (if x < 290546488738891 then decide (x = 283958545811531) else decide (x = 290546488738891))))) else (if x < 563501321978955 then (if x < 563500787238987 then (if x < 563087942288459 then decide (x = 299342579663947) else (if x < 563087950414923 then decide (x = 563087942288459) else decide (x = 563087950414923))) else (if x < 563500791433291 then decide (x = 563500787238987) else (if x < 563500858542155 then decide (x = 563500791433291) else decide (x = 563500858542155)))) else (if x < 563509377173579 then (if x < 563501860984907 then decide (x = 563501321978955) else (if x < 563501932283979 then decide (x = 563501860984907) else decide (x = 563501932283979))) else (if x < 563510455699595 then decide (x = 563509377173579) else (if x < 567907423684683 then decide (x = 563510455699595) else decide (x = 567907423684683)))))) else (if x < 1127001583913355 then (if x < 1126451826989131 then (if x < 585499609729099 then (if x < 581092973283403 then decide (x = 572306548721803) else (if x < 581093508023371 then decide (x = 581092973283403) else decide (x = 581093508023371))) else (if x < 1126450811963467 then decide (x = 585499609729099) else (if x < 1126451818600523 then decide (x = 1126450811963467) else decide (x = 1126451818600523)))) else (if x < 1127001574410315 then (if x < 1126451885705291 then decide (x = 1126451826989131) else (if x < 1126467991832651 then decide (x = 1126451885705291) else decide (x = 1126467991832651))) else (if x < 1127001582803019 then decide (x = 1127001574410315) else (if x < 1127001582999627 then decide (x = 1127001582803019) else decide (x = 1127001582999627))))) else (if x < 1128101094430795 then (if x < 1127003747326027 then (if x < 1127001641519179 then decide (x = 1127001583913355) else (if x < 1127003730483275 then decide (x = 1127001641519179) else decide (x = 1127003730483275))) else (if x < 1128100079405131 then decide (x = 1127003747326027) else (if x < 1128101086042187 then decide (x = 1128100079405131) else decide (x = 1128101086042187)))) else (if x < 1128103242111051 then (if x < 1128101094627403 then decide (x = 1128101094430795) else (if x < 1128103241914443 then decide (x = 1128101094627403) else decide (x = 1128103241914443))) else (if x < 1128117259274315 then (if x < 1128117187975243 then decide (x = 1128103242111051) else decide (x = 1128117187975243)) else (if x < 1128118265911371 then decide (x = 1128117259274315) else decide (x = 1128118265911371))))))) else (if x < 1144595364742219 then (if x < 1136896105318475 then (if x < 1132499141003659 then (if x < 1131399629510731 then (if x < 1128135445776459 then decide (x = 1128118400129099) else (if x < 1128649835219019 then decide (x = 1128135445776459) else decide (x = 1128649835219019))) else (if x < 1132498058807371 then decide (x = 1131399629510731) else (if x < 1132499132549195 then decide (x = 1132498058807371) else decide (x = 1132499132549195)))) else (if x < 1132533492287563 then (if x < 1132499141138507 then decide (x = 1132499141003659) else (if x < 1132501288486987 then decide (x = 1132499141138507) else decide (x = 1132501288486987))) else (if x < 1135797675886987 then decide (x = 1132533492287563) else (if x < 1135832027170891 then decide (x = 1135797675886987) else decide (x = 1135832027170891))))) else (if x < 1136899335067723 then (if x < 1136897187514763 then (if x < 1136897179060299 then decide (x = 1136896105318475) else (if x < 1136897187453003 then decide (x = 1136897179060299) else decide (x = 1136897187453003))) else (if x < 1136897321670731 then decide (x = 1136897187514763) else (if x < 1136899334936651 then decide (x = 1136897321670731) else decide (x = 1136899334936651)))) else (if x < 1141295225571403 then (if x < 1136933694675019 then decide (x = 1136899335067723) else (if x < 1141294151829579 then decide (x = 1136933694675019) else decide (x = 1141294151829579))) else (if x < 1144042926708811 then decide (x = 1141295225571403) else (if x < 1144593761044619 then decide (x = 1144042926708811) else decide (x = 1144593761044619)))))) else (if x < 2252360315377739 then (if x < 2252351733831755 then (if x < 1145693272086603 then (if x < 1145142973072459 then decide (x = 1144595364742219) else (if x < 1145692265449547 then decide (x = 1145142973072459) else decide (x = 1145692265449547))) else (if x < 1691599788640331 then decide (x = 1145693272086603) else (if x < 2252092949464139 then decide (x = 1691599788640331) else decide (x = 2252092949464139)))) else (if x < 2252351868049483 then (if x < 2252351792547915 then decide (x = 2252351733831755) else (if x < 2252351800940619 then decide (x = 2252351792547915) else decide (x = 2252351800940619))) else (if x < 2252356016216139 then decide (x = 2252351868049483) else (if x < 2252356020410443 then decide (x = 2252356016216139) else decide (x = 2252356020410443))))) else (if x < 2253999986247755 then (if x < 2252910071191627 then (if x < 2252901489645643 then decide (x = 2252360315377739) else (if x < 2252901548361803 then decide (x = 2252901489645643) else decide (x = 2252901548361803))) else (if x < 2252935908100171 then decide (x = 2252910071191627) else (if x < 2253450159134795 then decide (x = 2252935908100171) else decide (x = 2253450159134795)))) else (if x < 2254001059989579 then (if x < 2254000992880715 then decide (x = 2253999986247755) else (if x < 2254001001273419 then decide (x = 2254000992880715) else decide (x = 2254001001273419))) else (if x < 2254003136182347 then (if x < 2254001068444043 then decide (x = 2254001059989579) else decide (x = 2254001068444043)) else (if x < 2254003140376651 then decide (x = 2254003136182347) else decide (x = 2254003140376651)))))))) else (if x < 9588292228024395 then (if x < 2258399047981131 then (if x < 2256200083245131 then (if x < 2254024623654987 then (if x < 2254007477278795 then (if x < 2254003149867083 then decide (x = 2254003148757067) else (if x < 2254005287852107 then decide (x = 2254003149867083) else decide (x = 2254005287852107))) else (if x < 2254007577942091 then decide (x = 2254007477278795) else (if x < 2254024615200843 then decide (x = 2254007577942091) else decide (x = 2254024615200843)))) else (if x < 2256198938204235 then (if x < 2254024623790155 then decide (x = 2254024623654987) else (if x < 2255100580010059 then decide (x = 2254024623790155) else decide (x = 2255100580010059))) else (if x < 2256200016140363 then decide (x = 2256198938204235) else (if x < 2256200024528971 then decide (x = 2256200016140363) else decide (x = 2256200024528971))))) else (if x < 2256206467176523 then (if x < 2256202172209227 then (if x < 2256200150352971 then decide (x = 2256200083245131) else (if x < 2256202172012619 then decide (x = 2256200150352971) else decide (x = 2256202172012619))) else (if x < 2256206458591307 then decide (x = 2256202172209227) else (if x < 2256206466979915 then decide (x = 2256206458591307) else decide (x = 2256206466979915)))) else (if x < 2256216118073419 then (if x < 2256206483953739 then decide (x = 2256206467176523) else (if x < 2256206525696075 then decide (x = 2256206483953739) else decide (x = 2256206525696075))) else (if x < 2256217196009547 then decide (x = 2256216118073419) else (if x < 2257299536353355 then decide (x = 2256217196009547) else decide (x = 2257299536353355)))))) else (if x < 5067101493135499 then (if x < 3378251640674379 then (if x < 2273792269289547 then (if x < 2258416219265099 then decide (x = 2258399047981131) else (if x < 2271593246033995 then decide (x = 2258416219265099) else decide (x = 2271593246033995))) else (if x < 2273798711740491 then decide (x = 2273792269289547) else (if x < 3378250558539851 then decide (x = 2273798711740491) else decide (x = 3378250558539851)))) else (if x < 3378801396684875 then (if x < 3378801388095563 then decide (x = 3378251640674379) else (if x < 3378801396550027 then decide (x = 3378801388095563) else decide (x = 3378801396550027))) else (if x < 3387597489572235 then decide (x = 3378801396684875) else (if x < 4644475095778379 then decide (x = 3387597489572235) else decide (x = 4644475095778379))))) else (if x < 6755950274872395 then (if x < 5630601201780811 then (if x < 5067110083070091 then decide (x = 5067101493135499) else (if x < 5630050372225099 then decide (x = 5067110083070091) else decide (x = 5630050372225099))) else (if x < 5630601210235275 then decide (x = 5630601201780811) else (if x < 5630635561519179 then decide (x = 5630601210235275) else decide (x = 5630635561519179)))) else (if x < 6757641422440523 then (if x < 6755951361202251 then decide (x = 6755950274872395) else (if x < 6756503264696395 then decide (x = 6755951361202251) else decide (x = 6756503264696395))) else (if x < 9288958777296971 then (if x < 9288950187362379 then decide (x = 6757641422440523) else decide (x = 9288950187362379)) else (if x < 9570701120505995 then decide (x = 9288958777296971) else decide (x = 9570701120505995))))))) else (if x < 18577907886655563 then (if x < 11260102892066891 then (if x < 11259549902248011 then (if x < 10151242181445707 then (if x < 10133375117494347 then decide (x = 9588292228024395) else (if x < 10133651073927307 then decide (x = 10133375117494347) else decide (x = 10133651073927307))) else (if x < 11259275024341067 then decide (x = 10151242181445707) else (if x < 11259283614271563 then decide (x = 11259275024341067) else decide (x = 11259283614271563)))) else (if x < 11259551047288907 then (if x < 11259550975989835 then decide (x = 11259549902248011) else (if x < 11259550980184139 then decide (x = 11259550975989835) else decide (x = 11259550980184139))) else (if x < 11260100735998027 then decide (x = 11259551047288907) else (if x < 11260100803102795 then decide (x = 11260100735998027) else decide (x = 11260100803102795))))) else (if x < 11261206698661963 then (if x < 11261200314730571 then (if x < 11261199240988747 then decide (x = 11260102892066891) else (if x < 11261200247625803 then decide (x = 11261199240988747) else decide (x = 11261200247625803))) else (if x < 11261202403694667 then decide (x = 11261200314730571) else (if x < 11261206698527115 then decide (x = 11261202403694667) else decide (x = 11261206698527115)))) else (if x < 18296148905198667 then (if x < 15764806326032459 then decide (x = 11261206698661963) else (if x < 18296012537889867 then decide (x = 15764806326032459) else decide (x = 18296012537889867))) else (if x < 18577899300915275 then (if x < 18296158032037963 then decide (x = 18296148905198667) else decide (x = 18296158032037963)) else (if x < 18577899831460939 then decide (x = 18577899300915275) else decide (x = 18577899831460939)))))) else (if x < 20277195603777611 then (if x < 20266749156989003 then (if x < 19141434443630667 then (if x < 19140849250146379 then decide (x = 18577907886655563) else (if x < 19141400092481611 then decide (x = 19140849250146379) else decide (x = 19141400092481611))) else (if x < 19145798138992715 then decide (x = 19141434443630667) else (if x < 20266482869012555 then decide (x = 19145798138992715) else decide (x = 20266482869012555)))) else (if x < 20268399569471563 then (if x < 20268398495729739 then decide (x = 20266749156989003) else (if x < 20268399502366795 then decide (x = 20268398495729739) else decide (x = 20268399502366795))) else (if x < 20268401658435659 then decide (x = 20268399569471563) else (if x < 20276096092149835 then decide (x = 20268401658435659) else decide (x = 20276096092149835))))) else (if x < 27305556310034507 then (if x < 23644448881707083 then (if x < 20277197751261259 then decide (x = 20277195603777611) else (if x < 21392649068021835 then decide (x = 20277197751261259) else decide (x = 21392649068021835))) else (if x < 27303348696844363 then decide (x = 23644448881707083) else (if x < 27303357286778955 then decide (x = 27303348696844363) else decide (x = 27303357286778955)))) else (if x < 28148048504887371 then (if x < 27307755333290059 then decide (x = 27305556310034507) else (if x < 28147773626976331 then decide (x = 27307755333290059) else decide (x = 28147773626976331))) else (if x < 29275605199554635 then (if x < 29273949485471819 then decide (x = 28148048504887371) else decide (x = 29273949485471819)) else (if x < 29275605208008779 then decide (x = 29275605199554635) else decide (x = 29275605208008779)))))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map Joint.unpack JuniperUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : JuniperUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : Relay13Masks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    Relay13Masks.masks.length = 197 ∧ excluded.length = 4692 ∧ excluded.Nodup ∧
    (∀ P ∈ excluded, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = P) := by
  refine ⟨by decide +kernel, by rw [excluded,List.length_map]; decide +kernel,?_,?_⟩
  · exact Joint.distinct unique (by decide +kernel)
  · intro P mem
    obtain ⟨v,h,rfl⟩ := List.mem_map.mp mem
    rcases List.mem_append.mp h with old|fresh
    · exact JuniperUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact Relay13Masks.reject v fresh
end Relay13Union

/- Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace Relay14Union
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := LaurelUnion.masks ++ Relay14Masks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 4508006297641355 then (if x < 2256202172074123 then (if x < 1136899351908491 then (if x < 1128101086627979 then (if x < 1126450740660299 then (if x < 564051621054603 then (if x < 563501865240715 then decide (x = 140875468440651) else decide (x = 563501865240715)) else (if x < 581643807099019 then decide (x = 564051621054603) else decide (x = 581643807099019))) else (if x < 1126451819186315 then (if x < 1126450744854603 then decide (x = 1126450740660299) else decide (x = 1126450744854603)) else (if x < 1127001574475915 then decide (x = 1126451819186315) else decide (x = 1127001574475915)))) else (if x < 1128124716812363 then (if x < 1128107528489035 then (if x < 1128103258886283 then decide (x = 1128101086627979) else decide (x = 1128103258886283)) else (if x < 1128107536943179 then decide (x = 1128107528489035) else decide (x = 1128107536943179))) else (if x < 1128151547713611 then (if x < 1128141888227403 then decide (x = 1128124716812363) else decide (x = 1128141888227403)) else (if x < 1131399620987019 then decide (x = 1128151547713611) else decide (x = 1131399620987019))))) else (if x < 2253999919138891 then (if x < 2252075232724043 then (if x < 1145693339191371 then (if x < 1136920809834571 then decide (x = 1136899351908491) else decide (x = 1136920809834571)) else (if x < 1148991807031435 then decide (x = 1145693339191371) else decide (x = 1148991807031435))) else (if x < 2252901481251915 then (if x < 2252075769594955 then decide (x = 2252075232724043) else decide (x = 2252075769594955)) else (if x < 2252903628802187 then decide (x = 2252901481251915) else decide (x = 2252903628802187)))) else (if x < 2254007443917195 then (if x < 2254003165728907 then (if x < 2254003148818571 then decide (x = 2253999919138891) else decide (x = 2254003148818571)) else (if x < 2254003283036299 then decide (x = 2254003165728907) else decide (x = 2254003283036299))) else (if x < 2254007569553483 then (if x < 2254007494117451 then decide (x = 2254007443917195) else decide (x = 2254007494117451)) else (if x < 2254020328687755 then decide (x = 2254007569553483) else decide (x = 2254020328687755)))))) else (if x < 4505800806565963 then (if x < 2270493667362955 then (if x < 2256215115630667 then (if x < 2256206518288779 then (if x < 2256206518288459 then decide (x = 2256202172074123) else decide (x = 2256206518288459)) else (if x < 2256215057040459 then decide (x = 2256206518288779) else decide (x = 2256215057040459))) else (if x < 2264998265096331 then (if x < 2256240843694475 then decide (x = 2256215115630667) else decide (x = 2256240843694475)) else (if x < 2265002611310667 then decide (x = 2264998265096331) else decide (x = 2265002611310667)))) else (if x < 4504150461154379 then (if x < 4503737607423051 then (if x < 2273794358118539 then decide (x = 2270493667362955) else decide (x = 2273794358118539)) else (if x < 4503875046376523 then decide (x = 4503737607423051) else decide (x = 4503875046376523))) else (if x < 4504701295528075 then (if x < 4504701294938187 then decide (x = 4504150461154379) else decide (x = 4504701294938187)) else (if x < 4504701303392651 then decide (x = 4504701295528075) else decide (x = 4504701303392651))))) else (if x < 4505807258519627 then (if x < 4505807249016907 then (if x < 4505800815020427 then (if x < 4505800807155851 then decide (x = 4505800806565963) else decide (x = 4505800807155851)) else (if x < 4505800815544459 then decide (x = 4505800815020427) else decide (x = 4505800815544459))) else (if x < 4505807257409611 then (if x < 4505807249606795 then decide (x = 4505807249016907) else decide (x = 4505807249606795)) else (if x < 4505807257471371 then decide (x = 4505807257409611) else decide (x = 4505807257471371)))) else (if x < 4508006280726603 then (if x < 4507999838800011 then (if x < 4505807274385803 then decide (x = 4505807258519627) else decide (x = 4505807274385803)) else (if x < 4508006272272459 then decide (x = 4507999838800011) else decide (x = 4508006272272459))) else (if x < 4508006280857995 then (if x < 4508006280726923 then decide (x = 4508006280726603) else decide (x = 4508006280726923)) else (if x < 4508006281250955 then decide (x = 4508006280857995) else decide (x = 4508006281250955))))))) else (if x < 4529990062377035 then (if x < 4512404377503819 then (if x < 4508014921910347 then (if x < 4508006331195787 then (if x < 4508006331058251 then (if x < 4508006330992715 then decide (x = 4508006297641355) else decide (x = 4508006330992715)) else (if x < 4508006331058571 then decide (x = 4508006331058251) else decide (x = 4508006331058571))) else (if x < 4508014870792587 then (if x < 4508006331457931 then decide (x = 4508006331195787) else decide (x = 4508006331457931)) else (if x < 4508014921124235 then decide (x = 4508014870792587) else decide (x = 4508014921124235)))) else (if x < 4512397876332619 then (if x < 4508014988035147 then (if x < 4508014921916811 then decide (x = 4508014921910347) else decide (x = 4508014921916811)) else (if x < 4508019165628555 then decide (x = 4508014988035147) else decide (x = 4508019165628555))) else (if x < 4512404318783563 then (if x < 4512397884787083 then decide (x = 4512397876332619) else decide (x = 4512397884787083)) else (if x < 4512404327238027 then decide (x = 4512404318783563) else decide (x = 4512404327238027))))) else (if x < 4512430080198731 then (if x < 4512412967503947 then (if x < 4512404377569675 then (if x < 4512404377569355 then decide (x = 4512404377503819) else decide (x = 4512404377569355)) else (if x < 4512412967438411 then decide (x = 4512404377569675) else decide (x = 4512412967438411))) else (if x < 4512413034744203 then (if x < 4512412967504267 then decide (x = 4512412967503947) else decide (x = 4512412967504267)) else (if x < 4512413035530315 then decide (x = 4512413034744203) else decide (x = 4512413035530315)))) else (if x < 4512430081181771 then (if x < 4512430080264267 then (if x < 4512430080202827 then decide (x = 4512430080198731) else decide (x = 4512430080202827)) else (if x < 4512430080399435 then decide (x = 4512430080264267) else decide (x = 4512430080399435))) else (if x < 4512430081312843 then (if x < 4512430081185867 then decide (x = 4512430081181771) else decide (x = 4512430081185867)) else (if x < 4525598466902411 then decide (x = 4512430081312843) else decide (x = 4525598466902411)))))) else (if x < 13515205552382347 then (if x < 10151793015261323 then (if x < 6757602776189067 then (if x < 4530005153482827 then (if x < 4529996504827979 then decide (x = 4529990062377035) else decide (x = 4529996504827979)) else (if x < 5072049294936203 then decide (x = 4530005153482827) else decide (x = 5072049294936203))) else (if x < 6757607071287691 then (if x < 6757607062706251 then decide (x = 6757602776189067) else decide (x = 6757607062706251)) else (if x < 6757619956058251 then decide (x = 6757607071287691) else decide (x = 6757619956058251)))) else (if x < 11272201866051659 then (if x < 11261202395170955 then (if x < 11260102883543179 then decide (x = 10151793015261323) else decide (x = 11260102883543179)) else (if x < 11261202403559563 then decide (x = 11261202395170955) else decide (x = 11261202403559563))) else (if x < 13513006504347787 then (if x < 13511900550269067 then decide (x = 11272201866051659) else decide (x = 13511900550269067)) else (if x < 13513006529126795 then decide (x = 13513006504347787) else decide (x = 13513006529126795))))) else (if x < 20268401658300491 then (if x < 13532791337715787 then (if x < 13515214242711627 then (if x < 13515214242710603 then decide (x = 13515205552382347) else decide (x = 13515214242710603)) else (if x < 13521796154329163 then decide (x = 13515214242711627) else decide (x = 13521796154329163))) else (if x < 19141400083957899 then (if x < 13532797713057867 then decide (x = 13532791337715787) else decide (x = 13532797713057867)) else (if x < 20268398428620875 then decide (x = 19141400083957899) else decide (x = 20268398428620875)))) else (if x < 22522404790732939 then (if x < 22519099805010059 then (if x < 20268418838169739 then decide (x = 20268401658300491) else decide (x = 20268418838169739)) else (if x < 22520199325026443 then decide (x = 22519099805010059) else decide (x = 22520199325026443))) else (if x < 28148048504883275 then (if x < 22522439141492811 then decide (x = 22522404790732939) else decide (x = 22522439141492811)) else (if x < 31527398570788939 then decide (x = 28148048504883275) else (if x < 31529604036495435 then decide (x = 31527398570788939) else decide (x = 31529604036495435)))))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack LaurelUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : LaurelUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : Relay14Masks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    Relay14Masks.masks.length = 129 ∧ large.length = 1881 ∧ large.Nodup ∧
    (∀ P ∈ large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = P) := by
  refine ⟨by decide +kernel, by rw [large,List.length_map]; decide +kernel,?_,?_⟩
  · have b : masks.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    apply List.Nodup.map_on _ unique
    intro x hx y hy
    exact DirectJoint.inject (of_decide_eq_true (List.all_eq_true.mp b x hx))
      (of_decide_eq_true (List.all_eq_true.mp b y hy))
  · intro P mem
    obtain ⟨v,h,rfl⟩ := List.mem_map.mp mem
    rcases List.mem_append.mp h with old|fresh
    · exact LaurelUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact Relay14Masks.reject v fresh
end Relay14Union

namespace Relay13Coverage
set_option maxHeartbeats 200000000
set_option maxRecDepth 120000
def covered := Relay13Union.excluded ++ FjordRoots.roots.map LiveBranch.unpack

theorem valid : ∀ P ∈ covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
    PrefixTree.slice H 11 = P → TwoTrees.Row13 H := by
  intro P mem H peak eq
  rcases List.mem_append.mp mem with old|fresh
  · exact (Relay13Union.exclusions.2.2.2 P old ⟨H,peak,eq⟩).elim
  exact Fjord22.valid P (List.mem_append.mpr (Or.inr fresh)) H peak eq

theorem coverage :
    covered.length = 4756 ∧ covered.Nodup ∧
    (∀ P ∈ covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) := by
  refine ⟨?_,?_,valid⟩
  · rw [covered,List.length_append,List.length_map,Relay13Union.exclusions.2.1,FjordRoots.size.1]
  · have bound : FjordRoots.roots.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    have eq : FjordRoots.roots.map LiveBranch.unpack = FjordRoots.roots.map Joint.unpack :=
      List.map_congr_left fun x hx => PrefixUnion.same x (of_decide_eq_true (List.all_eq_true.mp bound x hx))
    rw [covered,eq,Relay13Union.excluded,← List.map_append]
    refine Joint.distinct (xs := Relay13Union.masks ++ FjordRoots.roots) ?_ (by decide +kernel)
    apply List.nodup_append.mpr
    refine ⟨Relay13Union.unique,FjordRoots.size.2,?_⟩
    have sep : Relay13Union.masks.all (fun m => !(FjordRoots.roots.contains m)) = true := by decide +kernel
    intro x hx y hy h
    subst y
    have n := List.all_eq_true.mp sep x hx
    simp at n
    exact n hy
end Relay13Coverage

/- Count distinct decoded prefixes and discharge both families together. -/
namespace Relay14Coverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    Relay13Coverage.covered.length = 4756 ∧ Relay13Coverage.covered.Nodup ∧
    Relay14Union.large.length = 1881 ∧ Relay14Union.large.Nodup ∧
    (∀ P ∈ Relay13Coverage.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ Relay14Union.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := Relay14Union.exclusions
  exact ⟨Relay13Coverage.coverage.1,Relay13Coverage.coverage.2.1,l,n,Relay13Coverage.valid,e⟩
end Relay14Coverage

/- Combine the enlarged order-13 and order-14 prefix lists. -/
namespace Relay22
open Relay13Coverage
open BranchCut TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
theorem eight (leftPick : DuoWalk.Selector 13) (s : Adaptive.Hints 13)
    (small : DuoWalk.Ready leftPick covered 0 8 36 54 11 s Finish64.hit) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover leftPick 0 rfl 11 (by decide) s _ Finish64.sound covered valid small _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem seven (rightPick : DuoWalk.Selector 14) (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (large : DuoWalk.Ready rightPick Relay14Union.large 0 7 36 56 11 t (packed14 right)) : Band28.Outside 7 Core14.Listed := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 14 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 14 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover rightPick 0 rfl 11 (by decide) t _ (sound14 right) Relay14Union.large (fun P m H h e => (Relay14Union.exclusions.2.2.2 P m ⟨H,h,e⟩).elim) large _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem remaining (s : Adaptive.Hints 13)
    (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (small : PoolWalk.Ready covered 0 8 36 54 11 s Finish64.hit) (large : PoolWalk.Ready Relay14Union.large 0 7 36 56 11 t (packed14 right)) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨leftPick,ls⟩ := (PoolWalk.equivalent _ _ _ _ _ _ _ _).mp small
  obtain ⟨rightPick,rs⟩ := (PoolWalk.equivalent _ _ _ _ _ _ _ _).mp large
  apply Peak.remaining FinalSix30.six (Band28.seven (seven rightPick t right rs))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight leftPick s ls G T c (by omega) out I A arr screen


end Relay22

/- An alternative final statement with independent representative tables. -/
namespace Relay14Rows
open PrefixTree PoolLeaves PoolTable
theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Finset (Edges 13)) (right : Finset (Edges 14))
    (cover13 : Represents (frontier Relay13Coverage.covered 0 8 36 54 11 s) left)
    (cover14 : Represents (frontier Relay14Union.large 0 7 36 56 11 t) right)
    (small : Solved 8 Finish64.hit left) (large : Local14 right) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨rows,ok⟩ := (PoolTable.lookup right).mp large
  exact Relay22.remaining s t rows
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover13 small)
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover14 ok)
end Relay14Rows

/- Four explicit checks. An extra representative is harmless if its
certificate is valid. No external enumeration is used as a Lean premise. -/
namespace Relay14Check
open PrefixTree ProofLeaves WalkLeaves TwoBooleans
theorem checked (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Finset (Edges 13)) (right : Finset (Edges 14))
    (map13 : Edges 13 → PoolLinks.Link 13) (map14 : Edges 14 → PoolLinks.Link 14)
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (row : Edges 14 → Option Core14.Row)
    (links13 : PoolLinks.check Relay13Coverage.covered 0 8 36 54 11 s left map13 = true)
    (links14 : PoolLinks.check Relay14Union.large 0 7 36 56 11 t right map14 = true)
    (proof13 : every left (fun F => accept Finish64.hit 8 F (u F)) = true)
    (proof14 : every right (fun F => accept (packed14 (fun _ => row F)) 7 F (v F)) = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Relay14Rows.remaining s t left right
  · exact (PoolLinks.complete _ _ _ _ _ _ _ _).mpr ⟨map13,links13⟩
  · exact (PoolLinks.complete _ _ _ _ _ _ _ _).mpr ⟨map14,links14⟩
  · exact fun F h => ⟨u F,(every_iff _ _).mp proof13 F h⟩
  · exact fun F h => ⟨v F,row F,(every_iff _ _).mp proof14 F h⟩
end Relay14Check
