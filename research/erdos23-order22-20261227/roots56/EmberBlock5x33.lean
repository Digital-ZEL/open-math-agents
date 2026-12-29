import Batch008
import Batch009
import Batch023
import Batch024
import Batch034
import Batch043
import Batch052
import Batch060
import Batch065
import Batch069
import Batch098
import Batch103
import Batch107
import Batch109
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch139
import Batch140
import Batch143
import Batch146
import Batch147
import Batch157
import Batch159
import Batch161
import Batch162
import Batch169
import Batch176
import Batch181
import Batch182
import Batch185
import Batch189
import Batch192
import Batch194
import Batch195
import Batch207
import Batch209
import Batch210
import Batch236
import Batch237
import Batch249
import Batch257
import Batch277
import Batch286
import Batch295
import Batch300
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x29
def keys : List Nat := [32300661370683163723, 9477033627109973591115, 28366499558588554445899, 37811232524327844873291, 47255965490067135300683, 66145431421545716155467, 75590164387285006582859, 85034897353024297010251, 103924363284502877865035, 151148028113199330001995, 226705891839113653421131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 125 (v := 32300661370683163723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 53 (v := 9477033627109973591115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 65 (v := 28366499558588554445899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 136 (v := 37811232524327844873291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 160 (v := 47255965490067135300683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 147 (v := 66145431421545716155467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 12 (v := 75590164387285006582859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 71 (v := 85034897353024297010251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 87 (v := 103924363284502877865035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 174 (v := 151148028113199330001995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 63 (v := 226705891839113653421131) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(256, [(3, 4), (7, 8)]), (768, [(3, 4), (7, 8)]), (1280, [(3, 4), (7, 8)])]
theorem walked : RowMask.check 32300661370683163723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32300661370683163723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32300661370683163723 keys moves eq walked)
end EmberLeaf5x29
namespace EmberLeaf5x30
def keys : List Nat := [33453582875290010699, 2394636824310112617547, 4755820065744935224395, 9478186548614580438091, 11839369790049403044939, 14200553031484225651787, 28367652480093161292875, 30728835721527983899723, 33090018962962806506571, 37812385445832451720267, 40173568687267274327115, 42534751928702096933963, 47257118411571742147659, 49618301653006564754507, 51979484894441387361355, 66146584343050323002443, 68507767584485145609291, 70868950825919968216139, 75591317308789613429835, 77952500550224436036683, 80313683791659258643531, 85036050274528903857227, 87397233515963726464075, 89758416757398549070923, 103925516206007484712011, 106286699447442307318859, 108647882688877129925707, 151149181034703936848971, 155871547517573582062667, 226707044760618260268107, 231429411243487905481803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 137 (v := 33453582875290010699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 176 (v := 2394636824310112617547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 91 (v := 4755820065744935224395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 62 (v := 9478186548614580438091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 122 (v := 11839369790049403044939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 143 (v := 14200553031484225651787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 73 (v := 28367652480093161292875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 164 (v := 30728835721527983899723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 2 (v := 33090018962962806506571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 148 (v := 37812385445832451720267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 109 (v := 40173568687267274327115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 85 (v := 42534751928702096933963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 167 (v := 47257118411571742147659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 182 (v := 49618301653006564754507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 45 (v := 51979484894441387361355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 153 (v := 66146584343050323002443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 119 (v := 68507767584485145609291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 10 (v := 70868950825919968216139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 23 (v := 75591317308789613429835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 36 (v := 77952500550224436036683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 186 (v := 80313683791659258643531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 78 (v := 85036050274528903857227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 46 (v := 87397233515963726464075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 4 (v := 89758416757398549070923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 94 (v := 103925516206007484712011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 13 (v := 106286699447442307318859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 58 (v := 108647882688877129925707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 185 (v := 151149181034703936848971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 8 (v := 155871547517573582062667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 72 (v := 226707044760618260268107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 125 (v := 231429411243487905481803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(3, 4), (7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(3, 4), (7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(3, 4), (7, 8)]), (1376, [(11, 12)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 33453582875290010699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33453582875290010699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33453582875290010699 keys moves eq walked)
end EmberLeaf5x30
namespace EmberLeaf5x31
def keys : List Nat := [35759425884503704651, 2396942667319326311499, 7119309150188971525195, 9480492391623794132043, 11841675633058616738891, 16564042115928261952587, 28369958323102374986827, 30731141564537197593675, 35453508047406842807371, 37814691288841665414219, 40175874530276488021067, 44898241013146133234763, 47259424254580955841611, 49620607496015778448459, 54342973978885423662155, 66148890186059536696395, 68510073427494359303243, 73232439910364004516939, 75593623151798827123787, 77954806393233649730635, 82677172876103294944331, 85038356117538117551179, 87399539358972940158027, 92121905841842585371723, 103927822049016698405963, 106289005290451521012811, 111011371773321166226507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 155 (v := 35759425884503704651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 185 (v := 2396942667319326311499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 113 (v := 7119309150188971525195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 75 (v := 9480492391623794132043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 129 (v := 11841675633058616738891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 99 (v := 16564042115928261952587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 86 (v := 28369958323102374986827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 171 (v := 30731141564537197593675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 65 (v := 35453508047406842807371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 164 (v := 37814691288841665414219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 117 (v := 40175874530276488021067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 130 (v := 44898241013146133234763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 179 (v := 47259424254580955841611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 188 (v := 49620607496015778448459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 136 (v := 54342973978885423662155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 164 (v := 66148890186059536696395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 124 (v := 68510073427494359303243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 9 (v := 73232439910364004516939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 40 (v := 75593623151798827123787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 39 (v := 77954806393233649730635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 180 (v := 82677172876103294944331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 90 (v := 85038356117538117551179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 48 (v := 87399539358972940158027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 1 (v := 92121905841842585371723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 106 (v := 103927822049016698405963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 15 (v := 106289005290451521012811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 162 (v := 111011371773321166226507) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (352, [(3, 4), (7, 8)]), (448, [(5, 6)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (864, [(3, 4), (7, 8)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(3, 4), (7, 8)]), (1472, [(5, 6)]), (2048, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 12), (9, 11), (10, 11), (11, 12)]), (3072, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 12), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 35759425884503704651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35759425884503704651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35759425884503704651 keys moves eq walked)
end EmberLeaf5x31
namespace EmberLeaf5x32
def keys : List Nat := [36912347389110551627, 75594776073303433970763, 151152639799217757389899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 191 (v := 36912347389110551627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 68 (v := 75594776073303433970763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 44 (v := 151152639799217757389899) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36912347389110551627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36912347389110551627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36912347389110551627 keys moves eq walked)
end EmberLeaf5x32
namespace EmberLeaf5x33
def keys : List Nat := [38065268893717398603, 2399248510328540005451, 4760431751763362612299, 9482798234633007825995, 28372264166111588680779, 37816997131850879108171, 47261730097590169535563, 66151196029068750390347, 75595928994808040817739, 77957112236242863424587, 80318295477677686031435, 85040661960547331245131, 103930127892025912099915, 151153792720722364236875, 155876159203592009450571, 160598525686461654664267, 179487991617940235519051, 188932724583679525946443, 198377457549418816373835, 217266923480897397228619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 76 (v := 38065268893717398603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 58 (v := 2399248510328540005451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 164 (v := 4760431751763362612299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 122 (v := 9482798234633007825995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 127 (v := 28372264166111588680779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 25 (v := 37816997131850879108171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 17 (v := 47261730097590169535563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 179 (v := 66151196029068750390347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 117 (v := 75595928994808040817739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 69 (v := 77957112236242863424587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 50 (v := 80318295477677686031435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 120 (v := 85040661960547331245131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 129 (v := 103930127892025912099915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 120 (v := 151153792720722364236875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 68 (v := 155876159203592009450571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 98 (v := 160598525686461654664267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 120 (v := 179487991617940235519051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 33 (v := 188932724583679525946443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 62 (v := 198377457549418816373835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 161 (v := 217266923480897397228619) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(11, 12)]), (320, [(5, 6), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (576, [(5, 6), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(11, 12)]), (832, [(5, 6), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(5, 6), (11, 12)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(11, 12)]), (1344, [(5, 6), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)]), (2240, [(5, 6), (11, 12)]), (2304, [(3, 4), (7, 8)]), (2368, [(5, 6), (11, 12)]), (2496, [(5, 6), (11, 12)]), (2624, [(5, 6), (11, 12)]), (2752, [(5, 6), (11, 12)]), (2816, [(3, 4), (7, 8)]), (2880, [(5, 6), (11, 12)]), (3008, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 38065268893717398603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38065268893717398603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38065268893717398603 keys moves eq walked)
end EmberLeaf5x33
