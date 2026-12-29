import Batch007
import Batch008
import Batch009
import Batch017
import Batch023
import Batch024
import Batch033
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch065
import Batch069
import Batch075
import Batch076
import Batch084
import Batch089
import Batch093
import Batch097
import Batch098
import Batch103
import Batch115
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch149
import Batch150
import Batch152
import Batch154
import Batch155
import Batch168
import Batch169
import Batch181
import Batch214
import Batch219
import Batch236
import Batch237
import Batch244
import Batch248
import Batch249
import Batch252
import Batch257
import Batch260
import Batch262
import Batch267
import Batch268
import Batch271
import Batch273
import Batch274
import Batch277
import Batch286
import Batch288
import Batch291
import Batch292
import Batch298
import Batch299
import Batch307
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf6x30
def keys : List Nat := [21920437211501102155, 2383103678646323709003, 4744286920081146315851, 7105470161515968922699, 9466653402950791529547, 11827836644385614136395, 18911386368690081956939, 21272569610124904563787, 23633752851559727170635, 28356119334429372384331, 30717302575864194991179, 37800852300168662811723, 40162035541603485418571, 42523218783038308025419, 44884402024473130632267, 56690318231647243666507, 59051501473082066273355, 75579784163125824521291, 80302150645995469734987, 113358716026082986230859, 151137647889040147940427, 160582380854779438367819, 170027113820518728795211, 179471846786258019222603, 226695511614954471359563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 128 (v := 21920437211501102155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 65 (v := 2383103678646323709003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 172 (v := 4744286920081146315851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 41 (v := 7105470161515968922699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 116 (v := 9466653402950791529547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 42 (v := 11827836644385614136395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 113 (v := 18911386368690081956939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 26 (v := 21272569610124904563787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 9 (v := 23633752851559727170635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 158 (v := 28356119334429372384331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 113 (v := 30717302575864194991179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 188 (v := 37800852300168662811723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 27 (v := 40162035541603485418571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 11 (v := 42523218783038308025419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 89 (v := 44884402024473130632267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 135 (v := 56690318231647243666507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 104 (v := 59051501473082066273355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 45 (v := 75579784163125824521291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 93 (v := 80302150645995469734987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 121 (v := 113358716026082986230859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 0 (v := 151137647889040147940427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 3 (v := 160582380854779438367819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 167 (v := 170027113820518728795211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 71 (v := 179471846786258019222603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 111 (v := 226695511614954471359563) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (832, [(0, 6), (4, 12), (5, 11), (10, 12)]), (864, [(11, 12)]), (1600, [(0, 6), (1, 3), (2, 12), (3, 11), (4, 11), (5, 12), (6, 9), (7, 10), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 21920437211501102155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21920437211501102155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21920437211501102155 keys moves eq walked)
end CedarLeaf6x30
namespace CedarLeaf6x31
def keys : List Nat := [27685044734535337035, 18917150976213116191819, 37806616907691697046603, 56696082839170277901387, 75585548770648858756171, 113364480633606020465739, 151143412496563182175307, 226701276222477505594443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 70 (v := 27685044734535337035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 46 (v := 18917150976213116191819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 93 (v := 37806616907691697046603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 190 (v := 56696082839170277901387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 157 (v := 75585548770648858756171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 166 (v := 113364480633606020465739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 121 (v := 151143412496563182175307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 18 (v := 226701276222477505594443) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27685044734535337035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27685044734535337035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27685044734535337035 keys moves eq walked)
end CedarLeaf6x31
namespace CedarLeaf6x32
def keys : List Nat := [28837966239142184011, 2390021207673964790859, 4751204449108787397707, 9473570931978432611403, 14195937414848077825099, 18918303897717723038795, 21279487139152545645643, 23640670380587368252491, 28363036863457013466187, 37807769829196303893579, 40168953070631126500427, 42530136312065949107275, 56697235760674884748363, 61419602243544529962059, 75586701692153465603147, 80309068175023110816843, 113365633555110627312715, 118088000037980272526411, 151144565418067789022283, 155866931900937434235979, 160589298383807079449675, 165311664866676724663371, 226702429143982112441419, 231424795626851757655115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 91 (v := 28837966239142184011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 152 (v := 2390021207673964790859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 63 (v := 4751204449108787397707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 22 (v := 9473570931978432611403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 131 (v := 14195937414848077825099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 66 (v := 18918303897717723038795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 91 (v := 21279487139152545645643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 74 (v := 23640670380587368252491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 38 (v := 28363036863457013466187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 109 (v := 37807769829196303893579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 88 (v := 40168953070631126500427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 67 (v := 42530136312065949107275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 15 (v := 56697235760674884748363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 45 (v := 61419602243544529962059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 173 (v := 75586701692153465603147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 161 (v := 80309068175023110816843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 169 (v := 113365633555110627312715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 133 (v := 118088000037980272526411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 141 (v := 151144565418067789022283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 191 (v := 155866931900937434235979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 34 (v := 160589298383807079449675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 117 (v := 165311664866676724663371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 34 (v := 226702429143982112441419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 118 (v := 231424795626851757655115) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (800, [(0, 8), (1, 11), (2, 12), (3, 4), (4, 11), (5, 10), (6, 9), (7, 10), (9, 12), (10, 11), (11, 12)]), (864, [(11, 12)])]
theorem walked : RowMask.check 28837966239142184011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28837966239142184011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28837966239142184011 keys moves eq walked)
end CedarLeaf6x32
namespace CedarLeaf6x33
def keys : List Nat := [29990887743749030987, 4752357370613394244683, 9474723853483039458379, 18919456819222329885771, 28364189784961620313163, 37808922750700910740555, 56698388682179491595339, 75587854613658072450123, 80310221096527717663819, 113366786476615234159691, 151145718339572395869259, 160590451305311686296651, 226703582065486719288395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 105 (v := 29990887743749030987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 73 (v := 4752357370613394244683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 33 (v := 9474723853483039458379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 80 (v := 18919456819222329885771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 48 (v := 28364189784961620313163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 120 (v := 37808922750700910740555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 25 (v := 56698388682179491595339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 184 (v := 75587854613658072450123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 171 (v := 80310221096527717663819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 172 (v := 113366786476615234159691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 154 (v := 151145718339572395869259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 45 (v := 160590451305311686296651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 43 (v := 226703582065486719288395) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 29990887743749030987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29990887743749030987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29990887743749030987 keys moves eq walked)
end CedarLeaf6x33
namespace CedarLeaf6x34
def keys : List Nat := [31143809248355877963, 2392327050683178484811, 4753510292118001091659, 7114693533552823698507, 9475876774987646305355, 11837060016422468912203, 18920609740726936732747, 21281792982161759339595, 28365342706466227160139, 37810075672205517587531, 40171258913640340194379, 56699541603684098442315, 75589007535162679297099, 113367939398119841006667, 151146871261077002716235, 160591604226816293143627, 226704734986991326135371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 115 (v := 31143809248355877963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 167 (v := 2392327050683178484811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 82 (v := 4753510292118001091659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 104 (v := 7114693533552823698507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 43 (v := 9475876774987646305355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 115 (v := 11837060016422468912203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 89 (v := 18920609740726936732747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 102 (v := 21281792982161759339595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 57 (v := 28365342706466227160139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 127 (v := 37810075672205517587531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 100 (v := 40171258913640340194379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 34 (v := 56699541603684098442315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 2 (v := 75589007535162679297099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 175 (v := 113367939398119841006667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 164 (v := 151146871261077002716235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 55 (v := 160591604226816293143627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 53 (v := 226704734986991326135371) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (416, [(0, 8), (1, 10), (2, 12), (3, 10), (5, 11), (6, 7), (7, 11), (9, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (800, [(0, 8), (1, 11), (2, 12), (3, 4), (4, 11), (5, 10), (6, 9), (7, 10), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (864, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 31143809248355877963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 31143809248355877963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 31143809248355877963 keys moves eq walked)
end CedarLeaf6x34
namespace CedarLeaf6x35
def keys : List Nat := [36908416771390112843, 151152635868600036951115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 187 (v := 36908416771390112843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 40 (v := 151152635868600036951115) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36908416771390112843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36908416771390112843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36908416771390112843 keys moves eq walked)
end CedarLeaf6x35
namespace CedarLeaf6x36
def keys : List Nat := [37484877523693536331, 1218076498241104839755, 2398668118958516143179, 4759851360393338750027, 7121034601828161356875, 9482217843262983963723, 11843401084697806570571, 14204584326132629177419, 16565767567567451784267, 18926950809002274391115, 21288134050437096997963, 23649317291871919604811, 26010500533306742211659, 28371683774741564818507, 37816416740480855245899, 40177599981915677852747, 42538783223350500459595, 44899966464785323066443, 56705882671959436100683, 59067065913394258707531, 61428249154829081314379, 63789432396263903921227, 151153212329352340374603, 153514395570787162981451, 155875578812221985588299, 158236762053656808195147, 160597945295091630801995, 162959128536526453408843, 165320311777961276015691, 170042678260830921229387, 172403861502265743836235, 174765044743700566443083, 177126227985135389049931, 188932144192309502084171, 191293327433744324691019, 193654510675179147297867, 196015693916613969904715, 207821610123788082938955, 210182793365222905545803, 212543976606657728152651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 41 (v := 37484877523693536331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 44 (v := 1218076498241104839755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 24 (v := 2398668118958516143179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 134 (v := 4759851360393338750027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 136 (v := 7121034601828161356875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 100 (v := 9482217843262983963723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 146 (v := 11843401084697806570571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 173 (v := 14204584326132629177419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 112 (v := 16565767567567451784267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 126 (v := 18926950809002274391115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 122 (v := 21288134050437096997963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 110 (v := 23649317291871919604811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 52 (v := 26010500533306742211659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 107 (v := 28371683774741564818507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 0 (v := 37816416740480855245899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 134 (v := 40177599981915677852747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 123 (v := 42538783223350500459595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 142 (v := 44899966464785323066443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 58 (v := 56705882671959436100683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 151 (v := 59067065913394258707531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 65 (v := 61428249154829081314379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 116 (v := 63789432396263903921227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 86 (v := 151153212329352340374603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 16 (v := 153514395570787162981451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 39 (v := 155875578812221985588299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 72 (v := 158236762053656808195147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 79 (v := 160597945295091630801995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 106 (v := 162959128536526453408843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 139 (v := 165320311777961276015691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 101 (v := 170042678260830921229387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 82 (v := 172403861502265743836235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 123 (v := 174765044743700566443083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 164 (v := 177126227985135389049931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 8 (v := 188932144192309502084171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 181 (v := 191293327433744324691019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 126 (v := 193654510675179147297867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 159 (v := 196015693916613969904715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 108 (v := 207821610123788082938955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 54 (v := 210182793365222905545803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 145 (v := 212543976606657728152651) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (416, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 12), (4, 10), (5, 9), (10, 11), (11, 12)]), (2432, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 12), (5, 9), (6, 8), (7, 9), (8, 11), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2912, [(0, 12), (1, 8), (2, 11), (3, 5), (4, 6), (5, 9), (6, 10), (7, 10), (8, 12), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 37484877523693536331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37484877523693536331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37484877523693536331 keys moves eq walked)
end CedarLeaf6x36
