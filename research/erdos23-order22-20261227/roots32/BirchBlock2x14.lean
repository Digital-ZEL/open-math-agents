import Batch003
import Batch020
import Batch021
import Batch031
import Batch041
import Batch072
import Batch073
import Batch082
import Batch087
import Batch092
import Batch164
import Batch165
import Batch175
import Batch179
import Batch185
import Batch196
import Batch201
import Batch202
import Batch203
import Batch205
import Batch232
import Batch242
import Batch247
import Batch266
import Batch267
import Batch271
import Batch272
import Batch273
import Batch304
import Batch309
import Batch311
import Batch317
import Batch318
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x11
def keys : List Nat := [5769968193599112267, 2366953209628421719115, 4728136451063244325963, 18895235899672179967051, 21256419141107002573899, 23617602382541825180747, 75563633694107922531403, 77924816935542745138251, 80286000176977567745099, 94453099625586503386187, 96814282867021325993035, 99175466108456148599883, 151121497420022245950539, 155843863902891891164235, 170010963351500826805323, 174733329834370472019019, 226679361145936569369675, 231401727628806214583371, 245568827077415150224459, 250291193560284795438155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 90 (v := 5769968193599112267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 139 (v := 2366953209628421719115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 66 (v := 4728136451063244325963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 169 (v := 18895235899672179967051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 111 (v := 21256419141107002573899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 148 (v := 23617602382541825180747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 142 (v := 75563633694107922531403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 23 (v := 77924816935542745138251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 62 (v := 80286000176977567745099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 88 (v := 94453099625586503386187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 46 (v := 96814282867021325993035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 189 (v := 99175466108456148599883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 11 (v := 151121497420022245950539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 46 (v := 155843863902891891164235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 95 (v := 170010963351500826805323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 186 (v := 174733329834370472019019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 50 (v := 226679361145936569369675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 46 (v := 231401727628806214583371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 175 (v := 245568827077415150224459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 163 (v := 250291193560284795438155) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2880, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)]), (3840, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)]), (3904, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 5769968193599112267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5769968193599112267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5769968193599112267 keys moves eq walked)
end BirchLeaf2x11
namespace BirchLeaf2x12
def keys : List Nat := [6346428945902535755, 2367529670380725142603, 4728712911815547749451, 7089896153250370356299, 18895812360424483390539, 21256995601859305997387, 23618178843294128604235, 25979362084728951211083, 75564210154860225954891, 77925393396295048561739, 80286576637729871168587, 82647759879164693775435, 94453676086338806809675, 96814859327773629416523, 99176042569208452023371, 101537225810643274630219, 151122073880774549374027, 155844440363644194587723, 170011539812253130228811, 174733906295122775442507, 226679937606688872793163, 231402304089558518006859, 245569403538167453647947, 250291770021037098861643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 132 (v := 6346428945902535755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 178 (v := 2367529670380725142603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 106 (v := 4728712911815547749451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 147 (v := 7089896153250370356299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 19 (v := 18895812360424483390539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 146 (v := 21256995601859305997387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 183 (v := 23618178843294128604235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 109 (v := 25979362084728951211083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 177 (v := 75564210154860225954891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 34 (v := 77925393396295048561739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 94 (v := 80286576637729871168587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 73 (v := 82647759879164693775435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 114 (v := 94453676086338806809675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 55 (v := 96814859327773629416523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 16 (v := 99176042569208452023371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 53 (v := 101537225810643274630219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 53 (v := 151122073880774549374027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 85 (v := 155844440363644194587723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 137 (v := 170011539812253130228811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 28 (v := 174733906295122775442507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 80 (v := 226679937606688872793163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 73 (v := 231402304089558518006859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 5 (v := 245569403538167453647947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 177 (v := 250291770021037098861643) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (9, 10)]), (80, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (112, [(11, 12)]), (272, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (304, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (9, 10)]), (336, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (368, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1600, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1792, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1856, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (2560, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (2624, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (2816, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (2880, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)]), (3840, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)]), (3904, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)])]
theorem walked : RowMask.check 6346428945902535755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6346428945902535755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6346428945902535755 keys moves eq walked)
end BirchLeaf2x12
namespace BirchLeaf2x13
def keys : List Nat := [6922889698205959243, 18896388821176786814027, 75564786615612529378379, 94454252547091110233163, 151122650341526852797515, 170012116273005433652299, 226680514067441176216651, 245569979998919757071435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 157 (v := 6922889698205959243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 44 (v := 18896388821176786814027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 5 (v := 75564786615612529378379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 130 (v := 94454252547091110233163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 78 (v := 151122650341526852797515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 162 (v := 170012116273005433652299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 100 (v := 226680514067441176216651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 19 (v := 245569979998919757071435) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)]), (3840, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6922889698205959243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6922889698205959243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6922889698205959243 keys moves eq walked)
end BirchLeaf2x13
namespace BirchLeaf2x14
def keys : List Nat := [7499350450509382731, 2368682591885331989579, 18896965281929090237515, 21258148523363912844363, 75565363076364832801867, 77926546317799655408715, 94454829007843413656651, 96816012249278236263499, 151123226802279156221003, 153484410043713978827851, 170012692733757737075787, 172373875975192559682635, 226681090528193479640139, 229042273769628302246987, 245570556459672060494923, 247931739701106883101771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 188 (v := 7499350450509382731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 4 (v := 2368682591885331989579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 74 (v := 18896965281929090237515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 164 (v := 21258148523363912844363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 30 (v := 75565363076364832801867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 40 (v := 77926546317799655408715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 147 (v := 94454829007843413656651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 61 (v := 96816012249278236263499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 108 (v := 151123226802279156221003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 156 (v := 153484410043713978827851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 0 (v := 170012692733757737075787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 18 (v := 172373875975192559682635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 125 (v := 226681090528193479640139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 100 (v := 229042273769628302246987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 36 (v := 245570556459672060494923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 49 (v := 247931739701106883101771) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(11, 12)]), (272, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1536, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1792, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1856, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (3, 11), (4, 9), (5, 10), (10, 12)]), (3840, [(0, 7), (3, 11), (4, 9), (5, 10), (10, 12)])]
theorem walked : RowMask.check 7499350450509382731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7499350450509382731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7499350450509382731 keys moves eq walked)
end BirchLeaf2x14
