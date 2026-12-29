import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch072
import Batch073
import Batch082
import Batch083
import Batch087
import Batch092
import Batch112
import Batch113
import Batch122
import Batch127
import Batch128
import Batch133
import Batch148
import Batch152
import Batch153
import Batch155
import Batch164
import Batch165
import Batch172
import Batch179
import Batch183
import Batch212
import Batch218
import Batch232
import Batch242
import Batch247
import Batch266
import Batch267
import Batch271
import Batch273
import Batch283
import Batch288
import Batch290
import Batch298
import Batch299
import Batch304
import Batch311
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf6x13
def keys : List Nat := [5779536147005244491, 2366962777581827851339, 4728146019016650458187, 18895245467625586099275, 21256428709060408706123, 23617611950495231312971, 37784711399104166954059, 40145894640538989560907, 42507077881973812167755, 56674177330582747808843, 59035360572017570415691, 61396543813452393022539, 75563643262061328663627, 80286009744930973877323, 113342575125018490373195, 118064941607888135586891, 151121506987975652082763, 155843873470845297296459, 170010972919454232937547, 174733339402323878151243, 188900438850932813792331, 193622805333802459006027, 207789904782411394647115, 212512271265281039860811, 226679370713889975501899, 231401737196759620715595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 97 (v := 5779536147005244491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 146 (v := 2366962777581827851339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 73 (v := 4728146019016650458187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 176 (v := 18895245467625586099275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 118 (v := 21256428709060408706123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 154 (v := 23617611950495231312971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 92 (v := 37784711399104166954059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 88 (v := 40145894640538989560907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 185 (v := 42507077881973812167755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 139 (v := 56674177330582747808843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 16 (v := 59035360572017570415691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 112 (v := 61396543813452393022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 147 (v := 75563643262061328663627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 67 (v := 80286009744930973877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 109 (v := 113342575125018490373195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 104 (v := 118064941607888135586891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 18 (v := 151121506987975652082763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 53 (v := 155843873470845297296459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 102 (v := 170010972919454232937547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 0 (v := 174733339402323878151243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 78 (v := 188900438850932813792331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 127 (v := 193622805333802459006027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 44 (v := 207789904782411394647115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 127 (v := 212512271265281039860811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 55 (v := 226679370713889975501899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 51 (v := 231401737196759620715595) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)]), (864, [(11, 12)]), (3584, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)]), (3648, [(0, 7), (1, 10), (2, 9), (3, 11), (4, 10), (5, 9), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)])]
theorem walked : RowMask.check 5779536147005244491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5779536147005244491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5779536147005244491 keys moves eq walked)
end CedarLeaf6x13
namespace CedarLeaf6x14
def keys : List Nat := [6355996899308667979, 1186947617616719971403, 2367539238334131274827, 3548130859051542578251, 4728722479768953881675, 5909314100486365185099, 7089905721203776488523, 18895821928377889522763, 21257005169812712129611, 23618188411247534736459, 25979371652682357343307, 37785287859856470377547, 40146471101291292984395, 42507654342726115591243, 44868837584160938198091, 56674753791335051232331, 59035937032769873839179, 61397120274204696446027, 63758303515639519052875, 75564219722813632087115, 76744811343531043390539, 80286586205683277300811, 81467177826400688604235, 113343151585770793796683, 118065518068640439010379, 151122083448727955506251, 155844449931597600719947, 170011549380206536361035, 174733915863076181574731, 188901015311685117215819, 193623381794554762429515, 207790481243163698070603, 212512847726033343284299, 226679947174642278925387, 231402313657511924139083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 138 (v := 6355996899308667979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 32 (v := 1186947617616719971403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 181 (v := 2367539238334131274827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 45 (v := 3548130859051542578251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 112 (v := 4728722479768953881675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 25 (v := 5909314100486365185099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 150 (v := 7089905721203776488523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 25 (v := 18895821928377889522763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 149 (v := 21257005169812712129611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 188 (v := 23618188411247534736459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 111 (v := 25979371652682357343307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 130 (v := 37785287859856470377547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 116 (v := 40146471101291292984395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 27 (v := 42507654342726115591243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 116 (v := 44868837584160938198091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 152 (v := 56674753791335051232331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 23 (v := 59035937032769873839179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 122 (v := 61397120274204696446027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 69 (v := 63758303515639519052875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 181 (v := 75564219722813632087115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 122 (v := 76744811343531043390539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 98 (v := 80286586205683277300811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 187 (v := 81467177826400688604235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 129 (v := 113343151585770793796683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 121 (v := 118065518068640439010379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 59 (v := 151122083448727955506251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 91 (v := 155844449931597600719947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 143 (v := 170011549380206536361035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 33 (v := 174733915863076181574731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 114 (v := 188901015311685117215819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 159 (v := 193623381794554762429515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 56 (v := 207790481243163698070603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 136 (v := 212512847726033343284299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 84 (v := 226679947174642278925387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 77 (v := 231402313657511924139083) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 11), (11, 12)])]
theorem walked : RowMask.check 6355996899308667979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6355996899308667979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6355996899308667979 keys moves eq walked)
end CedarLeaf6x14
namespace CedarLeaf6x15
def keys : List Nat := [6932457651612091467, 18896398389130192946251, 37785864320608773801035, 56675330252087354655819, 75564796183565935510603, 113343728046523097220171, 151122659909480258929739, 170012125840958839784523, 188901591772437420639307, 207791057703916001494091, 226680523635394582348875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 171 (v := 6932457651612091467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 57 (v := 18896398389130192946251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 159 (v := 37785864320608773801035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 164 (v := 56675330252087354655819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 15 (v := 75564796183565935510603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 151 (v := 113343728046523097220171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 92 (v := 151122659909480258929739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 175 (v := 170012125840958839784523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 143 (v := 188901591772437420639307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 68 (v := 207791057703916001494091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 110 (v := 226680523635394582348875) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3584, [(0, 7), (3, 11), (4, 10), (5, 9), (9, 12), (10, 11)])]
theorem walked : RowMask.check 6932457651612091467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6932457651612091467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6932457651612091467 keys moves eq walked)
end CedarLeaf6x15
namespace CedarLeaf6x16
def keys : List Nat := [7508918403915514955, 1188100539121326818379, 2368692159838738121803, 18896974849882496369739, 21258158091317318976587, 37786440781361077224523, 40147624022795899831371, 56675906712839658079307, 59037089954274480686155, 75565372644318238934091, 76745964265035650237515, 113344304507275400643659, 151123236370232562353227, 153484419611667384960075, 170012702301711143208011, 172373885543145965814859, 188902168233189724062795, 191263351474624546669643, 207791634164668304917579, 210152817406103127524427, 226681100096146885772363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 3 (v := 7508918403915514955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 54 (v := 1188100539121326818379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 11 (v := 2368692159838738121803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 80 (v := 18896974849882496369739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 170 (v := 21258158091317318976587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 180 (v := 37786440781361077224523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 130 (v := 40147624022795899831371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 175 (v := 56675906712839658079307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 31 (v := 59037089954274480686155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 37 (v := 75565372644318238934091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 135 (v := 76745964265035650237515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 164 (v := 113344304507275400643659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 115 (v := 151123236370232562353227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 163 (v := 153484419611667384960075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 6 (v := 170012702301711143208011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 24 (v := 172373885543145965814859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 164 (v := 188902168233189724062795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 100 (v := 191263351474624546669643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 78 (v := 207791634164668304917579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 50 (v := 210152817406103127524427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 132 (v := 226681100096146885772363) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3584, [(0, 7), (3, 11), (4, 10), (5, 9), (9, 12), (10, 11)])]
theorem walked : RowMask.check 7508918403915514955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7508918403915514955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7508918403915514955 keys moves eq walked)
end CedarLeaf6x16
namespace CedarLeaf6x17
def keys : List Nat := [8085379156218938443, 2369268620591041545291, 18897551310634799793227, 21258734552069622400075, 37787017242113380648011, 40148200483548203254859, 56676483173591961502795, 59037666415026784109643, 75565949105070542357579, 113344880968027704067147, 151123812830984865776715, 170013278762463446631499, 188902744693942027486283, 207792210625420608341067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 27 (v := 8085379156218938443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 35 (v := 2369268620591041545291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 103 (v := 18897551310634799793227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 0 (v := 21258734552069622400075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 5 (v := 37787017242113380648011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 141 (v := 40148200483548203254859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 184 (v := 56676483173591961502795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 38 (v := 59037666415026784109643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 54 (v := 75565949105070542357579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 177 (v := 113344880968027704067147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 137 (v := 151123812830984865776715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 28 (v := 170013278762463446631499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 181 (v := 188902744693942027486283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 87 (v := 207792210625420608341067) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3072, [(0, 7), (3, 11), (4, 10), (5, 9), (10, 12)]), (3584, [(0, 7), (3, 11), (4, 10), (5, 9), (10, 12)])]
theorem walked : RowMask.check 8085379156218938443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8085379156218938443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8085379156218938443 keys moves eq walked)
end CedarLeaf6x17
namespace CedarLeaf6x18
def keys : List Nat := [8661839908522361931, 1189253460625933665355, 2369845081343344968779, 3550436702060756272203, 18898127771387103216715, 21259311012821925823563, 40148776944300506678347, 59038242875779087533131, 76747117186540257084491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 50 (v := 8661839908522361931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 70 (v := 1189253460625933665355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 51 (v := 2369845081343344968779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 63 (v := 3550436702060756272203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 125 (v := 18898127771387103216715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 13 (v := 21259311012821925823563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 153 (v := 40148776944300506678347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 46 (v := 59038242875779087533131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 144 (v := 76747117186540257084491) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 9), (5, 8), (6, 8), (7, 8), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (512, [(0, 7), (3, 11), (4, 10), (5, 9)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (768, [(0, 7), (3, 11), (4, 10), (5, 9)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1024, [(0, 7), (3, 11), (4, 10), (5, 9)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1536, [(0, 7), (3, 11), (4, 10), (5, 9)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 7), (3, 11), (4, 10), (5, 9)]), (2304, [(0, 7), (3, 11), (4, 10), (5, 9)]), (2560, [(0, 7), (3, 11), (4, 10), (5, 9)]), (2816, [(0, 7), (3, 11), (4, 10), (5, 9)]), (3072, [(0, 7), (3, 11), (4, 10), (5, 9)]), (3584, [(0, 7), (3, 11), (4, 10), (5, 9)])]
theorem walked : RowMask.check 8661839908522361931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8661839908522361931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8661839908522361931 keys moves eq walked)
end CedarLeaf6x18
