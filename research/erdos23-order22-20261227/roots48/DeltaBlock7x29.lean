import Batch007
import Batch008
import Batch012
import Batch016
import Batch023
import Batch028
import Batch034
import Batch043
import Batch046
import Batch051
import Batch052
import Batch056
import Batch060
import Batch062
import Batch065
import Batch069
import Batch070
import Batch075
import Batch076
import Batch084
import Batch089
import Batch093
import Batch097
import Batch098
import Batch101
import Batch103
import Batch105
import Batch109
import Batch116
import Batch119
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch147
import Batch149
import Batch152
import Batch154
import Batch155
import Batch157
import Batch159
import Batch168
import Batch173
import Batch189
import Batch191
import Batch198
import Batch207
import Batch208
import Batch236
import Batch248
import Batch268
import Batch273
import Batch307
import Batch308
import Batch309
import Batch315
import Batch318
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x26
def keys : List Nat := [22215414052504503371, 612511224411210155083, 1202807034769915806795, 2383398655487327110219, 3563990276204738413643, 7105765138356972323915, 8286356759074383627339, 9466948379791794930763, 10647540000509206234187, 11828131621226617537611, 13008723241944028841035, 16550498104096262751307, 17731089724813674054731, 28356414311270375785547, 29537005931987787088971, 30717597552705198392395, 31898189173422609695819, 35439964035574843606091, 37801147277009666212939, 38391443087368371864651, 40162330518444488819787, 44884697001314134033483, 47245880242748956640331, 49607063484183779247179, 54329429967053424460875, 66135346174227537495115, 68496529415662360101963, 75580079139966827922507, 76760670760684239225931, 85024812105706118349899, 86205403726423529653323, 103914278037184699204683, 105094869657902110508107, 226695806591795474760779, 227876398212512886064203, 236140539557534765188171, 237321131178252176491595, 255030005489013346042955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 144 (v := 22215414052504503371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 152 (v := 612511224411210155083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 153 (v := 1202807034769915806795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 81 (v := 2383398655487327110219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 24 (v := 3563990276204738413643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 56 (v := 7105765138356972323915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 19 (v := 8286356759074383627339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 132 (v := 9466948379791794930763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 58 (v := 10647540000509206234187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 58 (v := 11828131621226617537611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 124 (v := 13008723241944028841035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 71 (v := 16550498104096262751307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 79 (v := 17731089724813674054731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 172 (v := 28356414311270375785547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 4 (v := 29537005931987787088971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 125 (v := 30717597552705198392395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 13 (v := 31898189173422609695819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 54 (v := 35439964035574843606091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 11 (v := 37801147277009666212939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 106 (v := 38391443087368371864651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 41 (v := 40162330518444488819787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 100 (v := 44884697001314134033483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 83 (v := 47245880242748956640331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 140 (v := 49607063484183779247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 121 (v := 54329429967053424460875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 92 (v := 66135346174227537495115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 99 (v := 68496529415662360101963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 61 (v := 75580079139966827922507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 113 (v := 76760670760684239225931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 5 (v := 85024812105706118349899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 51 (v := 86205403726423529653323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 41 (v := 103914278037184699204683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 113 (v := 105094869657902110508107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 126 (v := 226695806591795474760779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 9 (v := 227876398212512886064203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 63 (v := 236140539557534765188171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 111 (v := 237321131178252176491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 76 (v := 255030005489013346042955) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 10), (8, 11), (9, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (616, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 10), (8, 11), (9, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2048, [(10, 11)]), (2064, [(10, 11)]), (2176, [(10, 11)]), (2192, [(10, 11)]), (2304, [(10, 11)]), (2320, [(10, 11)]), (2432, [(10, 11)]), (2448, [(10, 11)]), (3328, [(7, 8)]), (3344, [(7, 8)])]
theorem walked : RowMask.check 22215414052504503371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22215414052504503371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22215414052504503371 keys moves eq walked)
end DeltaLeaf7x26
namespace DeltaLeaf7x27
def keys : List Nat := [23080105180959638603, 9467813070920250065995, 18912546036659540493387, 37802011968138121348171, 56691477899616702202955, 75580943831095283057739, 85025676796834573485131, 94470409762573863912523, 151138807557009606476875, 170028273488488187331659, 226696671282923929896011, 245586137214402510750795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 175 (v := 23080105180959638603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 153 (v := 9467813070920250065995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 154 (v := 18912546036659540493387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 34 (v := 37802011968138121348171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 152 (v := 56691477899616702202955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 89 (v := 75580943831095283057739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 23 (v := 85025676796834573485131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 36 (v := 94470409762573863912523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 44 (v := 151138807557009606476875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 12 (v := 170028273488488187331659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 153 (v := 226696671282923929896011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 138 (v := 245586137214402510750795) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 23080105180959638603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23080105180959638603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23080105180959638603 keys moves eq walked)
end DeltaLeaf7x27
namespace DeltaLeaf7x28
def keys : List Nat := [24233026685566485579, 2385416268120389092427, 4746599509555211699275, 9468965992424856912971, 11830149233859679519819, 14191332475294502126667, 18913698958164147340363, 21274882199598969947211, 23636065441033792554059, 28358431923903437767755, 37803164889642728195147, 40164348131077550801995, 42525531372512373408843, 56692630821121309049931, 59053814062556131656779, 61414997303990954263627, 75582096752599889904715, 85026829718339180332107, 94471562684078470759499, 103916295649817761186891, 151139960478514213323851, 155862326961383858537547, 170029426409992794178635, 174751792892862439392331, 226697824204428536742987, 245587290135907117597771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 18 (v := 24233026685566485579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 113 (v := 2385416268120389092427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 21 (v := 4746599509555211699275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 178 (v := 9468965992424856912971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 80 (v := 11830149233859679519819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 113 (v := 14191332475294502126667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 188 (v := 18913698958164147340363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 61 (v := 21274882199598969947211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 42 (v := 23636065441033792554059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 4 (v := 28358431923903437767755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 59 (v := 37803164889642728195147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 63 (v := 40164348131077550801995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 41 (v := 42525531372512373408843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 164 (v := 56692630821121309049931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 118 (v := 59053814062556131656779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 21 (v := 61414997303990954263627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 117 (v := 75582096752599889904715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 37 (v := 85026829718339180332107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 56 (v := 94471562684078470759499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 53 (v := 103916295649817761186891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 77 (v := 151139960478514213323851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 173 (v := 155862326961383858537547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 44 (v := 170029426409992794178635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 100 (v := 174751792892862439392331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 176 (v := 226697824204428536742987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 152 (v := 245587290135907117597771) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (672, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (704, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 24233026685566485579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24233026685566485579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24233026685566485579 keys moves eq walked)
end DeltaLeaf7x28
namespace DeltaLeaf7x29
def keys : List Nat := [26538869694780179531, 2387722111129602786379, 7110088593999248000075, 9471271835434070606923, 11832455076868893213771, 16554821559738538427467, 18916004801173361034315, 21277188042608183641163, 25999554525477828854859, 28360737766912651461707, 30721921008347474068555, 37805470732651941889099, 40166653974086764495947, 44889020456956409709643, 56694936664130522743883, 59056119905565345350731, 63778486388434990564427, 75584402595609103598667, 85029135561348394026059, 94473868527087684453451, 103918601492826974880843, 151142266321523427017803, 170031732253002007872587, 226700130047437750436939, 245589595978916331291723]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 58 (v := 26538869694780179531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 135 (v := 2387722111129602786379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 85 (v := 7110088593999248000075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 8 (v := 9471271835434070606923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 94 (v := 11832455076868893213771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 81 (v := 16554821559738538427467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 36 (v := 18916004801173361034315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 80 (v := 21277188042608183641163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 33 (v := 25999554525477828854859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 25 (v := 28360737766912651461707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 147 (v := 30721921008347474068555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 86 (v := 37805470732651941889099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 76 (v := 40166653974086764495947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 113 (v := 44889020456956409709643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 183 (v := 56694936664130522743883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 127 (v := 59056119905565345350731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 107 (v := 63778486388434990564427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 145 (v := 75584402595609103598667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 49 (v := 85029135561348394026059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 81 (v := 94473868527087684453451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 65 (v := 103918601492826974880843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 110 (v := 151142266321523427017803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 77 (v := 170031732253002007872587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 8 (v := 226700130047437750436939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 171 (v := 245589595978916331291723) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (640, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (672, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (704, [(5, 6)]), (736, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (832, [(5, 6)]), (896, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (928, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (960, [(5, 6)])]
theorem walked : RowMask.check 26538869694780179531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26538869694780179531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26538869694780179531 keys moves eq walked)
end DeltaLeaf7x29
