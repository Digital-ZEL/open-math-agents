import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch062
import Batch068
import Batch072
import Batch079
import Batch082
import Batch092
import Batch095
import Batch100
import Batch102
import Batch104
import Batch108
import Batch111
import Batch112
import Batch122
import Batch133
import Batch137
import Batch142
import Batch147
import Batch148
import Batch152
import Batch155
import Batch156
import Batch159
import Batch161
import Batch164
import Batch172
import Batch187
import Batch190
import Batch196
import Batch206
import Batch208
import Batch231
import Batch242
import Batch251
import Batch255
import Batch266
import Batch270
import Batch274
import Batch276
import Batch282
import Batch283
import Batch288
import Batch292
import Batch294
import Batch298
import Batch299
import Batch300
import Batch303
import Batch304
import Batch314
import Batch317
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x8
def keys : List Nat := [4056900354946663499, 1184648521072357966923, 2365240141789769270347, 3545831762507180573771, 7087606624659414484043, 8268198245376825787467, 9448789866094237090891, 10629381486811648394315, 11809973107529059697739, 12990564728246471001163, 16532339590398704911435, 28338255797572817945675, 29518847418290229249099, 30699439039007640552523, 31880030659725051855947, 35421805521877285766219, 37782988763312108373067, 40144172004746930979915, 44866538487616576193611, 47227721729051398800459, 49588904970486221407307, 54311271453355866621003, 66117187660529979655243, 68478370901964802262091, 73200737384834447475787, 75561920626269270082635, 76742512246986681386059, 85006653592008560510027, 86187245212725971813451, 103896119523487141364811, 105076711144204552668235, 151119784352183593501771, 160564517317922883929163, 179453983249401464783947, 188898716215140755211339, 198343449180880045638731, 217232915112358626493515, 226677648078097916920907, 236122381043837207348299, 255011846975315788203083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 158 (v := 4056900354946663499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 135 (v := 1184648521072357966923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 66 (v := 2365240141789769270347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 177 (v := 3545831762507180573771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 79 (v := 7087606624659414484043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 85 (v := 8268198245376825787467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 102 (v := 9448789866094237090891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 47 (v := 10629381486811648394315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 64 (v := 11809973107529059697739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 10 (v := 12990564728246471001163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 101 (v := 16532339590398704911435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 122 (v := 28338255797572817945675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 85 (v := 29518847418290229249099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 84 (v := 30699439039007640552523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 146 (v := 31880030659725051855947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 157 (v := 35421805521877285766219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 167 (v := 37782988763312108373067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 41 (v := 40144172004746930979915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 72 (v := 44866538487616576193611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 2 (v := 47227721729051398800459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 108 (v := 49588904970486221407307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 39 (v := 54311271453355866621003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 94 (v := 66117187660529979655243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 4 (v := 68478370901964802262091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 149 (v := 73200737384834447475787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 35 (v := 75561920626269270082635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 66 (v := 76742512246986681386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 102 (v := 85006653592008560510027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 167 (v := 86187245212725971813451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 49 (v := 103896119523487141364811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 79 (v := 105076711144204552668235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 82 (v := 151119784352183593501771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 62 (v := 160564517317922883929163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 146 (v := 179453983249401464783947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 155 (v := 188898716215140755211339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 90 (v := 198343449180880045638731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 148 (v := 217232915112358626493515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 138 (v := 226677648078097916920907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 105 (v := 236122381043837207348299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 14 (v := 255011846975315788203083) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (80, [(5, 6)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 4056900354946663499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4056900354946663499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4056900354946663499 keys moves eq walked)
end DeltaLeaf7x8
namespace DeltaLeaf7x9
def keys : List Nat := [4633361107250086987, 9449366326846540514379, 18894099292585830941771, 37783565224064411796555, 75562497087021573506123, 151120360812935896925259, 170009826744414477780043, 188899292675893058634827, 226678224538850220344395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 11 (v := 4633361107250086987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 132 (v := 9449366326846540514379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 94 (v := 18894099292585830941771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 15 (v := 37783565224064411796555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 72 (v := 75562497087021573506123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 126 (v := 151120360812935896925259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 21 (v := 170009826744414477780043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 3 (v := 188899292675893058634827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 175 (v := 226678224538850220344395) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1152, [(11, 12)]), (1280, [(7, 8), (11, 12)]), (1408, [(11, 12)]), (2816, [(7, 8), (11, 12)]), (3328, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4633361107250086987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4633361107250086987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4633361107250086987 keys moves eq walked)
end DeltaLeaf7x9
namespace DeltaLeaf7x10
def keys : List Nat := [5209821859553510475, 1185801442576964813899, 2366393063294376117323, 7088759546164021331019, 9449942787598843937867, 10630534408316255241291, 11811126029033666544715, 16533492511903311758411, 18894675753338134365259, 20075267374055545668683, 21255858994772956972107, 25978225477642602185803, 28339408719077424792651, 30700591960512247399499, 35422958443381892613195, 37784141684816715220043, 40145324926251537826891, 44867691409121183040587, 47228874650556005647435, 49590057891990828254283, 54312424374860473467979, 56673607616295296074827, 59034790857730118681675, 63757157340599763895371, 66118340582034586502219, 68479523823469409109067, 73201890306339054322763, 75563073547773876929611, 76743665168491288233035, 85007806513513167357003, 94452539479252457784395, 103897272444991748211787, 151120937273688200348747, 153482120515123022955595, 158204486997992668169291, 170010403205166781203531, 172371586446601603810379, 177093952929471249024075, 188899869136645362058315, 191261052378080184665163, 195983418860949829878859, 207789335068123942913099, 210150518309558765519947, 214872884792428410733643, 226678800999602523767883, 245568266931081104622667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 66 (v := 5209821859553510475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 188 (v := 1185801442576964813899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 115 (v := 2366393063294376117323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 120 (v := 7088759546164021331019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 165 (v := 9449942787598843937867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 75 (v := 10630534408316255241291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 96 (v := 11811126029033666544715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 112 (v := 16533492511903311758411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 147 (v := 18894675753338134365259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 123 (v := 20075267374055545668683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 90 (v := 21255858994772956972107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 89 (v := 25978225477642602185803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 152 (v := 28339408719077424792651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 103 (v := 30700591960512247399499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 161 (v := 35422958443381892613195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 65 (v := 37784141684816715220043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 71 (v := 40145324926251537826891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 97 (v := 44867691409121183040587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 31 (v := 47228874650556005647435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 123 (v := 49590057891990828254283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 43 (v := 54312424374860473467979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 130 (v := 56673607616295296074827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 12 (v := 59034790857730118681675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 64 (v := 63757157340599763895371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 103 (v := 66118340582034586502219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 8 (v := 68479523823469409109067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 152 (v := 73201890306339054322763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 121 (v := 75563073547773876929611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 101 (v := 76743665168491288233035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 125 (v := 85007806513513167357003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 72 (v := 94452539479252457784395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 61 (v := 103897272444991748211787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 180 (v := 151120937273688200348747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 136 (v := 153482120515123022955595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 115 (v := 158204486997992668169291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 73 (v := 170010403205166781203531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 191 (v := 172371586446601603810379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 132 (v := 177093952929471249024075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 51 (v := 188899869136645362058315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 84 (v := 191261052378080184665163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 116 (v := 195983418860949829878859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 35 (v := 207789335068123942913099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 43 (v := 210150518309558765519947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 1 (v := 214872884792428410733643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 31 (v := 226678800999602523767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 161 (v := 245568266931081104622667) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(5, 6)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(5, 6)]), (208, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(5, 6)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(5, 6)]), (464, [(11, 12)]), (496, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (832, [(5, 6)]), (960, [(5, 6)]), (1168, [(11, 12)]), (1296, [(7, 8), (11, 12)]), (1424, [(11, 12)]), (2112, [(5, 6)]), (2368, [(5, 6)]), (2624, [(5, 6)]), (2880, [(5, 6)])]
theorem walked : RowMask.check 5209821859553510475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5209821859553510475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5209821859553510475 keys moves eq walked)
end DeltaLeaf7x10
