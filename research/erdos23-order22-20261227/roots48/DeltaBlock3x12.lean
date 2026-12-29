import Batch003
import Batch014
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch038
import Batch072
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch112
import Batch127
import Batch148
import Batch153
import Batch164
import Batch165
import Batch172
import Batch175
import Batch177
import Batch179
import Batch183
import Batch196
import Batch200
import Batch201
import Batch202
import Batch203
import Batch204
import Batch212
import Batch218
import Batch224
import Batch225
import Batch231
import Batch232
import Batch242
import Batch247
import Batch266
import Batch270
import Batch271
import Batch272
import Batch273
import Batch283
import Batch290
import Batch298
import Batch299
import Batch304
import Batch309
import Batch311
import Batch317
import Batch318
import Batch319
import Batch323
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x9
def keys : List Nat := [5192944491342267467, 1185784565208753570891, 2366376185926164874315, 4727559427360987481163, 18894658875969923122251, 20075250496687334425675, 21255842117404745729099, 23617025358839568335947, 37784124807448503977035, 42506491290318149190731, 56673590738927084831819, 61395957221796730045515, 75563056670405665686603, 76743648291123076990027, 77924239911840488293451, 80285423153275310900299, 94452522601884246541387, 95633114222601657844811, 96813705843319069148235, 99174889084753891755083, 113341988533362827396171, 118064355016232472609867, 132231454464841408250955, 136953820947711053464651, 151120920396319989105739, 153482103637754811712587, 155843286879189634319435, 170010386327798569960523, 172371569569233392567371, 174732752810668215174219, 188899852259277150815307, 193622218742146796029003, 207789318190755731670091, 212511684673625376883787, 226678784122234312524875, 229039967363669135131723, 231401150605103957738571, 245568250053712893379659, 247929433295147715986507, 250290616536582538593355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 56 (v := 5192944491342267467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 179 (v := 1185784565208753570891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 105 (v := 2366376185926164874315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 35 (v := 4727559427360987481163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 137 (v := 18894658875969923122251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 117 (v := 20075250496687334425675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 80 (v := 21255842117404745729099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 121 (v := 23617025358839568335947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 56 (v := 37784124807448503977035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 154 (v := 42506491290318149190731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 125 (v := 56673590738927084831819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 101 (v := 61395957221796730045515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 112 (v := 75563056670405665686603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 94 (v := 76743648291123076990027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 7 (v := 77924239911840488293451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 35 (v := 80285423153275310900299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 69 (v := 94452522601884246541387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 24 (v := 95633114222601657844811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 40 (v := 96813705843319069148235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 174 (v := 99174889084753891755083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 83 (v := 113341988533362827396171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 84 (v := 118064355016232472609867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 130 (v := 132231454464841408250955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 138 (v := 136953820947711053464651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 170 (v := 151120920396319989105739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 126 (v := 153482103637754811712587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 16 (v := 155843286879189634319435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 63 (v := 170010386327798569960523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 181 (v := 172371569569233392567371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 160 (v := 174732752810668215174219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 42 (v := 188899852259277150815307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 96 (v := 193622218742146796029003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 31 (v := 207789318190755731670091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 117 (v := 212511684673625376883787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 22 (v := 226678784122234312524875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 89 (v := 229039967363669135131723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 22 (v := 231401150605103957738571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 158 (v := 245568250053712893379659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 44 (v := 247929433295147715986507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 150 (v := 250290616536582538593355) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)]), (3168, [(4, 5), (11, 12)]), (3424, [(4, 5), (11, 12)]), (3584, [(0, 9), (1, 7), (2, 12), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12), (11, 12)]), (3648, [(0, 9), (1, 7), (2, 12), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12), (11, 12)]), (3840, [(0, 9), (1, 7), (2, 12), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12), (11, 12)]), (3904, [(0, 9), (1, 7), (2, 12), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 5192944491342267467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5192944491342267467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5192944491342267467 keys moves eq walked)
end DeltaLeaf3x9
namespace DeltaLeaf3x10
def keys : List Nat := [6345865995949114443, 1186937486713360417867, 3548120728148183024715, 4728712348865594328139, 5909303969583005631563, 18895811797474529969227, 20076403418191941272651, 22437586659626763879499, 23618178280344175182923, 24798769901061586486347, 75564209591910272533579, 76744801212627683837003, 79105984454062506443851, 80286576074779917747275, 81467167695497329050699, 94453675523388853388363, 95634267144106264691787, 97995450385541087298635, 99176042006258498602059, 100356633626975909905483, 151122073317824595952715, 155844439800694241166411, 170011539249303176807499, 174733905732172822021195, 226679937043738919371851, 231402303526608564585547, 245569402975217500226635, 250291769458087145440331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 131 (v := 6345865995949114443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 27 (v := 1186937486713360417867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 41 (v := 3548120728148183024715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 105 (v := 4728712348865594328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 21 (v := 5909303969583005631563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 18 (v := 18895811797474529969227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 145 (v := 20076403418191941272651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 141 (v := 22437586659626763879499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 182 (v := 23618178280344175182923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 188 (v := 24798769901061586486347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 176 (v := 75564209591910272533579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 118 (v := 76744801212627683837003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 16 (v := 79105984454062506443851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 93 (v := 80286576074779917747275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 183 (v := 81467167695497329050699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 113 (v := 94453675523388853388363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 37 (v := 95634267144106264691787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 12 (v := 97995450385541087298635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 15 (v := 99176042006258498602059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 150 (v := 100356633626975909905483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 52 (v := 151122073317824595952715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 84 (v := 155844439800694241166411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 136 (v := 170011539249303176807499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 27 (v := 174733905732172822021195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 79 (v := 226679937043738919371851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 72 (v := 231402303526608564585547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 4 (v := 245569402975217500226635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 176 (v := 250291769458087145440331) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(11, 12)]), (512, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (576, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (768, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (832, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1312, [(4, 5)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (1536, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1600, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1792, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1856, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2880, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (11, 12)]), (3840, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (11, 12)]), (3904, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (11, 12)])]
theorem walked : RowMask.check 6345865995949114443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6345865995949114443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6345865995949114443 keys moves eq walked)
end DeltaLeaf3x10
namespace DeltaLeaf3x11
def keys : List Nat := [6922326748252537931, 18896388258226833392715, 37785854189705414247499, 56675320121183995102283, 75564786052662575957067, 94454251984141156811851, 113343717915619737666635, 132233183847098318521419, 151122649778576899376203, 170012115710055480230987, 188901581641534061085771, 207791047573012641940555, 226680513504491222795339, 245569979435969803650123, 264459445367448384504907, 283348911298926965359691]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 155 (v := 6922326748252537931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 42 (v := 18896388258226833392715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 145 (v := 37785854189705414247499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 161 (v := 56675320121183995102283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 3 (v := 75564786052662575957067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 128 (v := 94454251984141156811851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 138 (v := 113343717915619737666635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 144 (v := 132233183847098318521419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 76 (v := 151122649778576899376203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 160 (v := 170012115710055480230987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 129 (v := 188901581641534061085771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 65 (v := 207791047573012641940555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 98 (v := 226680513504491222795339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 17 (v := 245569979435969803650123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 131 (v := 264459445367448384504907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 92 (v := 283348911298926965359691) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6922326748252537931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6922326748252537931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6922326748252537931 keys moves eq walked)
end DeltaLeaf3x11
namespace DeltaLeaf3x12
def keys : List Nat := [7498787500555961419, 1188090408217967264843, 2368682028935378568267, 18896964718979136816203, 20077556339696548119627, 21258147960413959423051, 37786430650457717670987, 56675896581936298525771, 75565362513414879380555, 76745954134132290683979, 77926545754849701987403, 94454828444893460235339, 95635420065610871538763, 96816011686328282842187, 113344294376372041090123, 132233760307850621944907, 151123226239329202799691, 153484409480764025406539, 170012692170807783654475, 172373875412242606261323, 188902158102286364509259, 207791624033764945364043, 226681089965243526218827, 229042273206678348825675, 245570555896722107073611, 247931739138156929680459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 187 (v := 7498787500555961419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 47 (v := 1188090408217967264843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 3 (v := 2368682028935378568267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 73 (v := 18896964718979136816203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 161 (v := 20077556339696548119627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 163 (v := 21258147960413959423051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 173 (v := 37786430650457717670987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 172 (v := 56675896581936298525771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 29 (v := 75565362513414879380555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 128 (v := 76745954134132290683979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 39 (v := 77926545754849701987403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 146 (v := 94454828444893460235339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 43 (v := 95635420065610871538763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 60 (v := 96816011686328282842187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 157 (v := 113344294376372041090123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 149 (v := 132233760307850621944907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 107 (v := 151123226239329202799691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 155 (v := 153484409480764025406539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 191 (v := 170012692170807783654475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 17 (v := 172373875412242606261323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 157 (v := 188902158102286364509259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 76 (v := 207791624033764945364043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 124 (v := 226681089965243526218827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 99 (v := 229042273206678348825675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 35 (v := 245570555896722107073611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 48 (v := 247931739138156929680459) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1072, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3584, [(0, 9), (1, 7), (2, 12), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12), (11, 12)]), (3840, [(0, 7), (3, 11), (4, 9), (5, 10), (7, 8), (9, 12), (10, 12)])]
theorem walked : RowMask.check 7498787500555961419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7498787500555961419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7498787500555961419 keys moves eq walked)
end DeltaLeaf3x12
