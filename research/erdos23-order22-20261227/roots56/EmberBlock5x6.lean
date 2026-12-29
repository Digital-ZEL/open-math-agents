import Batch002
import Batch012
import Batch014
import Batch020
import Batch025
import Batch026
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch061
import Batch068
import Batch072
import Batch078
import Batch082
import Batch085
import Batch092
import Batch095
import Batch102
import Batch108
import Batch111
import Batch119
import Batch120
import Batch122
import Batch125
import Batch133
import Batch136
import Batch141
import Batch142
import Batch144
import Batch147
import Batch148
import Batch150
import Batch151
import Batch152
import Batch155
import Batch156
import Batch158
import Batch161
import Batch163
import Batch164
import Batch174
import Batch185
import Batch187
import Batch191
import Batch194
import Batch196
import Batch201
import Batch205
import Batch206
import Batch208
import Batch210
import Batch231
import Batch240
import Batch255
import Batch258
import Batch265
import Batch276
import Batch282
import Batch287
import Batch294
import Batch295
import Batch298
import Batch300
import Batch303
import Batch314
import Batch317
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x5
def keys : List Nat := [3477623755511989323, 2364660865190334596171, 7087027348059979809867, 9448210589494802416715, 11809393830929625023563, 28337676520973383271499, 30698859762408205878347, 37782409486712673698891, 40143592728147496305739, 47227142452451964126283, 49588325693886786733131, 66116608383930544981067, 68477791625365367587915, 75561341349669835408459, 77922524591104658015307, 85006074315409125835851, 87367257556843948442699, 103895540246887706690635, 106256723488322529297483, 151119205075584158827595, 160563938041323449254987, 179453403972802030109771, 188898136938541320537163, 198342869904280610964555, 217232335835759191819339, 226677068801498482246731, 236121801767237772674123, 255011267698716353528907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 101 (v := 3477623755511989323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 21 (v := 2364660865190334596171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 36 (v := 7087027348059979809867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 52 (v := 9448210589494802416715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 22 (v := 11809393830929625023563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 79 (v := 28337676520973383271499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 54 (v := 30698859762408205878347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 122 (v := 37782409486712673698891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 12 (v := 40143592728147496305739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 158 (v := 47227142452451964126283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 83 (v := 49588325693886786733131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 70 (v := 66116608383930544981067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 179 (v := 68477791625365367587915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 180 (v := 75561341349669835408459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 170 (v := 77922524591104658015307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 78 (v := 85006074315409125835851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 154 (v := 87367257556843948442699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 29 (v := 103895540246887706690635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 166 (v := 106256723488322529297483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 27 (v := 151119205075584158827595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 12 (v := 160563938041323449254987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 103 (v := 179453403972802030109771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 115 (v := 188898136938541320537163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 55 (v := 198342869904280610964555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 124 (v := 217232335835759191819339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 92 (v := 226677068801498482246731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 81 (v := 236121801767237772674123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 186 (v := 255011267698716353528907) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (352, [(11, 12)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (608, [(11, 12)]), (704, [(5, 6)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (864, [(11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1088, [(5, 6)]), (1120, [(11, 12)]), (1216, [(5, 6)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(11, 12)]), (1472, [(5, 6)]), (1504, [(11, 12)]), (2304, [(3, 4), (7, 8)]), (2816, [(3, 4), (7, 8)]), (3328, [(3, 4), (7, 8)])]
theorem walked : RowMask.check 3477623755511989323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3477623755511989323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3477623755511989323 keys moves eq walked)
end EmberLeaf5x5
namespace EmberLeaf5x6
def keys : List Nat := [3765854131663701067, 594061664490369352779, 1184357474849075004491, 2364949095566486307915, 2955244905925191959627, 3545540716283897611339, 7087315578436131521611, 8267907199153542825035, 9448498819870954128459, 10629090440588365431883, 11809682061305776735307, 12990273682023188038731, 16532048544175421949003, 18893231785610244555851, 19483527595968950207563, 21254415027045067162699, 21844710837403772814411, 25976781509914712376395, 28337964751349534983243, 30699147992784357590091, 35421514475654002803787, 37782697717088825410635, 38372993527447531062347, 38963289337806236714059, 40143880958523648017483, 40734176768882353669195, 41324472579241059320907, 44866247441393293231179, 47227430682828115838027, 48408022303545527141451, 49588613924262938444875, 50769205544980349748299, 54310980407132583658571, 56672163648567406265419, 57262459458926111917131, 59033346890002228872267, 59623642700360934523979, 63755713372871874085963, 66116896614306696692811, 68478079855741519299659, 73200446338611164513355, 75561629580045987120203, 77922812821480809727051, 82645179304350454940747, 85006362545785277547595, 87367545787220100154443, 92089912270089745368139, 94451095511524567974987, 96812278752959390581835, 101534645235829035795531, 103895828477263858402379, 106257011718698681009227, 110979378201568326222923, 151119493305960310539339, 152300084926677721842763, 160564226271699600966731, 161744817892417012270155, 170008959237438891394123, 179453692203178181821515, 188898425168917472248907, 190079016789634883552331, 198343158134656762676299, 199523749755374173979723, 207787891100396053103691, 217232624066135343531083, 226677357031874633958475, 236122089997613924385867, 245566822963353214813259, 255011555929092505240651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 123 (v := 3765854131663701067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 57 (v := 594061664490369352779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 106 (v := 1184357474849075004491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 42 (v := 2364949095566486307915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 123 (v := 2955244905925191959627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 151 (v := 3545540716283897611339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 55 (v := 7087315578436131521611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 62 (v := 8267907199153542825035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 73 (v := 9448498819870954128459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 31 (v := 10629090440588365431883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 43 (v := 11809682061305776735307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 187 (v := 12990273682023188038731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 92 (v := 16532048544175421949003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 29 (v := 18893231785610244555851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 94 (v := 19483527595968950207563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 34 (v := 21254415027045067162699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 49 (v := 21844710837403772814411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 47 (v := 25976781509914712376395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 99 (v := 28337964751349534983243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 70 (v := 30699147992784357590091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 151 (v := 35421514475654002803787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 138 (v := 37782697717088825410635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 22 (v := 38372993527447531062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 12 (v := 38963289337806236714059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 27 (v := 40143880958523648017483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 62 (v := 40734176768882353669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 116 (v := 41324472579241059320907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 58 (v := 44866247441393293231179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 174 (v := 47227430682828115838027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 64 (v := 48408022303545527141451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 97 (v := 49588613924262938444875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 90 (v := 50769205544980349748299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 33 (v := 54310980407132583658571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 94 (v := 56672163648567406265419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 173 (v := 57262459458926111917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 191 (v := 59033346890002228872267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 166 (v := 59623642700360934523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 52 (v := 63755713372871874085963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 83 (v := 66116896614306696692811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 189 (v := 68478079855741519299659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 143 (v := 73200446338611164513355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 6 (v := 75561629580045987120203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 176 (v := 77922812821480809727051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 39 (v := 82645179304350454940747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 88 (v := 85006362545785277547595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 157 (v := 87367545787220100154443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 155 (v := 92089912270089745368139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 11 (v := 94451095511524567974987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 25 (v := 96812278752959390581835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 38 (v := 101534645235829035795531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 38 (v := 103895828477263858402379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 167 (v := 106257011718698681009227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 149 (v := 110979378201568326222923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 49 (v := 151119493305960310539339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 97 (v := 152300084926677721842763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 33 (v := 160564226271699600966731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 142 (v := 161744817892417012270155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 149 (v := 170008959237438891394123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 123 (v := 179453692203178181821515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 131 (v := 188898425168917472248907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 115 (v := 190079016789634883552331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 71 (v := 198343158134656762676299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 148 (v := 199523749755374173979723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 4 (v := 207787891100396053103691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 137 (v := 217232624066135343531083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 109 (v := 226677357031874633958475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 91 (v := 236122089997613924385867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 100 (v := 245566822963353214813259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 3 (v := 255011555929092505240651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 11), (8, 12), (9, 11), (10, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8), (11, 12)]), (320, [(5, 6)]), (328, [(5, 6)]), (360, [(11, 12)]), (448, [(5, 6)]), (536, [(11, 12)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (592, [(5, 6)]), (600, [(11, 12)]), (616, [(11, 12)]), (624, [(3, 4), (7, 8), (11, 12)]), (632, [(11, 12)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8), (11, 12)]), (832, [(5, 6)]), (840, [(5, 6)]), (872, [(11, 12)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)])]
theorem walked : RowMask.check 3765854131663701067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3765854131663701067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3765854131663701067 keys moves eq walked)
end EmberLeaf5x6
