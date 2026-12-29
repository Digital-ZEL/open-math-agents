import Batch008
import Batch012
import Batch016
import Batch023
import Batch043
import Batch052
import Batch056
import Batch060
import Batch069
import Batch076
import Batch078
import Batch084
import Batch093
import Batch098
import Batch103
import Batch109
import Batch116
import Batch119
import Batch120
import Batch124
import Batch134
import Batch139
import Batch141
import Batch143
import Batch147
import Batch149
import Batch150
import Batch152
import Batch155
import Batch157
import Batch159
import Batch162
import Batch168
import Batch176
import Batch185
import Batch189
import Batch192
import Batch194
import Batch198
import Batch201
import Batch205
import Batch207
import Batch209
import Batch210
import Batch236
import Batch241
import Batch243
import Batch252
import Batch257
import Batch259
import Batch260
import Batch263
import Batch268
import Batch308
import Batch309
import Batch313
import Batch315
import Batch316
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x25
def keys : List Nat := [26536053847648928843, 2387719295282471535691, 7110085778152116749387, 9471269019586939356235, 11832452261021761963083, 16554818743891407176779, 18916001985326229783627, 21277185226761052390475, 25999551709630697604171, 28360734951065520211019, 30721918192500342817867, 37805467916804810638411, 40166651158239633245259, 44889017641109278458955, 47250200882544101065803, 49611384123978923672651, 54333750606848568886347, 56694933848283391493195, 59056117089718214100043, 63778483572587859313739, 66139666814022681920587, 68500850055457504527435, 75584399779761972347979, 77945583021196794954827, 82667949504066440168523, 85029132745501262775371, 87390315986936085382219, 92112682469805730595915, 94473865711240553202763, 96835048952675375809611, 101557415435545021023307, 103918598676979843630155, 106279781918414666237003, 151142263505676295767115, 170031729437154876621899, 226700127231590619186251, 245589593163069200041035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 56 (v := 26536053847648928843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 133 (v := 2387719295282471535691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 83 (v := 7110085778152116749387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 7 (v := 9471269019586939356235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 93 (v := 11832452261021761963083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 80 (v := 16554818743891407176779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 34 (v := 18916001985326229783627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 78 (v := 21277185226761052390475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 31 (v := 25999551709630697604171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 24 (v := 28360734951065520211019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 146 (v := 30721918192500342817867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 84 (v := 37805467916804810638411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 74 (v := 40166651158239633245259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 111 (v := 44889017641109278458955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 128 (v := 47250200882544101065803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 161 (v := 49611384123978923672651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 127 (v := 54333750606848568886347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 181 (v := 56694933848283391493195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 125 (v := 59056117089718214100043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 105 (v := 63778483572587859313739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 114 (v := 66139666814022681920587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 106 (v := 68500850055457504527435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 143 (v := 75584399779761972347979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 23 (v := 77945583021196794954827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 168 (v := 82667949504066440168523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 48 (v := 85029132745501262775371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 36 (v := 87390315986936085382219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 184 (v := 92112682469805730595915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 79 (v := 94473865711240553202763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 139 (v := 96835048952675375809611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 81 (v := 101557415435545021023307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 64 (v := 103918598676979843630155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 8 (v := 106279781918414666237003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 108 (v := 151142263505676295767115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 75 (v := 170031729437154876621899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 6 (v := 226700127231590619186251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 169 (v := 245589593163069200041035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (832, [(5, 6)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 26536053847648928843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26536053847648928843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26536053847648928843 keys moves eq walked)
end EmberLeaf5x25
namespace EmberLeaf5x26
def keys : List Nat := [27977205728407487563, 618273016087113139275, 1208568826445818790987, 2389160447163230094411, 7111526930032875308107, 9472710171467697914955, 10653301792185109218379, 11833893412902520521803, 16556259895772165735499, 18917443137206988342347, 19507738947565693994059, 21278626378641810949195, 26000992861511456162891, 28362176102946278769739, 30723359344381101376587, 35445725827250746590283, 37806909068685569197131, 38397204879044274848843, 38987500689402980500555, 40168092310120391803979, 44890458792990037017675, 47251642034424859624523, 48432233655142270927947, 49612825275859682231371, 54335191758729327445067, 56696375000164150051915, 57286670810522855703627, 59057558241598972658763, 63779924724468617872459, 66141107965903440479307, 68502291207338263086155, 73224657690207908299851, 75585840931642730906699, 77947024173077553513547, 82669390655947198727243, 85030573897382021334091, 87391757138816843940939, 92114123621686489154635, 94475306863121311761483, 96836490104556134368331, 101558856587425779582027, 103920039828860602188875, 106281223070295424795723, 111003589553165070009419, 151143704657557054325835, 152324296278274465629259, 153504887898991876932683, 158227254381861522146379, 160588437623296344753227, 161769029244013756056651, 162949620864731167360075, 167671987347600812573771, 226701568383471377744971, 229062751624906200351819, 233785118107775845565515, 236146301349210668172363, 238507484590645490779211, 243229851073515135992907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 77 (v := 27977205728407487563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 167 (v := 618273016087113139275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 183 (v := 1208568826445818790987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 138 (v := 2389160447163230094411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 87 (v := 7111526930032875308107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 11 (v := 9472710171467697914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 77 (v := 10653301792185109218379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 96 (v := 11833893412902520521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 83 (v := 16556259895772165735499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 53 (v := 18917443137206988342347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 142 (v := 19507738947565693994059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 82 (v := 21278626378641810949195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 34 (v := 26000992861511456162891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 28 (v := 28362176102946278769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 148 (v := 30723359344381101376587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 57 (v := 35445725827250746590283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 99 (v := 37806909068685569197131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 113 (v := 38397204879044274848843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 178 (v := 38987500689402980500555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 78 (v := 40168092310120391803979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 114 (v := 44890458792990037017675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 130 (v := 47251642034424859624523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 125 (v := 48432233655142270927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 162 (v := 49612825275859682231371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 128 (v := 54335191758729327445067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 3 (v := 56696375000164150051915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 189 (v := 57286670810522855703627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 128 (v := 59057558241598972658763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 108 (v := 63779924724468617872459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 117 (v := 66141107965903440479307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 107 (v := 68502291207338263086155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 6 (v := 73224657690207908299851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 162 (v := 75585840931642730906699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 26 (v := 77947024173077553513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 170 (v := 82669390655947198727243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 52 (v := 85030573897382021334091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 38 (v := 87391757138816843940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 186 (v := 92114123621686489154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 91 (v := 94475306863121311761483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 141 (v := 96836490104556134368331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 82 (v := 101558856587425779582027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 68 (v := 103920039828860602188875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 9 (v := 106281223070295424795723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 160 (v := 111003589553165070009419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 127 (v := 151143704657557054325835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 56 (v := 152324296278274465629259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 162 (v := 153504887898991876932683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 43 (v := 158227254381861522146379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 23 (v := 160588437623296344753227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 1 (v := 161769029244013756056651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 80 (v := 162949620864731167360075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 157 (v := 167671987347600812573771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 23 (v := 226701568383471377744971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 163 (v := 229062751624906200351819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 91 (v := 233785118107775845565515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 67 (v := 236146301349210668172363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 155 (v := 238507484590645490779211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 117 (v := 243229851073515135992907) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8), (11, 12)]), (296, [(11, 12)]), (320, [(5, 6)]), (328, [(11, 12)]), (360, [(11, 12)]), (448, [(5, 6)]), (536, [(11, 12)]), (552, [(11, 12)]), (560, [(3, 4), (7, 8), (11, 12)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (592, [(5, 6)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (688, [(3, 4), (7, 8), (11, 12)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8), (11, 12)]), (808, [(11, 12)]), (832, [(5, 6)]), (840, [(11, 12)]), (872, [(11, 12)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (2096, [(3, 4), (7, 8), (11, 12)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2160, [(3, 4), (7, 8), (11, 12)]), (2224, [(3, 4), (7, 8), (11, 12)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2288, [(3, 4), (7, 8), (11, 12)]), (3136, [(5, 6)]), (3264, [(5, 6)])]
theorem walked : RowMask.check 27977205728407487563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27977205728407487563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27977205728407487563 keys moves eq walked)
end EmberLeaf5x26
