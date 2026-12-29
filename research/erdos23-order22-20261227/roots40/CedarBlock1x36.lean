import Batch009
import Batch017
import Batch024
import Batch034
import Batch035
import Batch039
import Batch043
import Batch052
import Batch053
import Batch056
import Batch061
import Batch076
import Batch077
import Batch084
import Batch117
import Batch121
import Batch124
import Batch130
import Batch134
import Batch140
import Batch144
import Batch150
import Batch152
import Batch237
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch268
import Batch271
import Batch286
import Batch288
import Batch289
import Batch291
import Batch292
import Batch295
import Batch296
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x34
def keys : List Nat := [37498237277182559307, 1218089857994593862731, 2398681478712005166155, 4759864720146827773003, 7121047961581650379851, 18926964168755763414091, 21288147410190586020939, 37816430100234344268875, 40177613341669166875723, 42538796583103989482571, 44899979824538812089419, 56705896031712925123659, 59067079273147747730507, 151153225689105829397579, 153514408930540652004427, 155875592171975474611275, 158236775413410297218123, 170042691620584410252363, 172403874862019232859211, 188932157552062991107147, 191293340793497813713995, 193654524034932636320843, 196015707276367458927691, 207821623483541571961931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 51 (v := 37498237277182559307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 54 (v := 1218089857994593862731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 34 (v := 2398681478712005166155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 143 (v := 4759864720146827773003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 145 (v := 7121047961581650379851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 134 (v := 18926964168755763414091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 128 (v := 21288147410190586020939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 9 (v := 37816430100234344268875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 142 (v := 40177613341669166875723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 130 (v := 42538796583103989482571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 149 (v := 44899979824538812089419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 60 (v := 56705896031712925123659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 152 (v := 59067079273147747730507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 96 (v := 151153225689105829397579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 26 (v := 153514408930540652004427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 48 (v := 155875592171975474611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 81 (v := 158236775413410297218123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 109 (v := 170042691620584410252363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 88 (v := 172403874862019232859211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 17 (v := 188932157552062991107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 188 (v := 191293340793497813713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 133 (v := 193654524034932636320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 165 (v := 196015707276367458927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 110 (v := 207821623483541571961931) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (128, [(6, 7)]), (144, [(11, 12)]), (160, [(6, 7)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (640, [(6, 7)]), (656, [(11, 12)]), (672, [(6, 7)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2208, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2720, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2848, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (10, 11), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37498237277182559307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37498237277182559307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37498237277182559307 keys moves eq walked)
end CedarLeaf1x34
namespace CedarLeaf1x35
def keys : List Nat := [39227619534092829771, 4761594102403738043467, 9483960585273383257163, 18928693551012673684555, 37818159482491254539339, 56707625413969835394123, 151154955071362739668043, 160599688037102030095435, 170044421002841320522827, 188933886934319901377611, 207823352865798482232395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 131 (v := 39227619534092829771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 21 (v := 4761594102403738043467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 166 (v := 9483960585273383257163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 2 (v := 18928693551012673684555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 68 (v := 37818159482491254539339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 82 (v := 56707625413969835394123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 173 (v := 151154955071362739668043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 141 (v := 160599688037102030095435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 167 (v := 170044421002841320522827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 72 (v := 188933886934319901377611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 129 (v := 207823352865798482232395) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(6, 7), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (640, [(6, 7), (11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(6, 7), (11, 12)]), (960, [(11, 12)]), (2432, [(6, 7), (11, 12)]), (2688, [(6, 7), (11, 12)]), (2944, [(6, 7), (11, 12)])]
theorem walked : RowMask.check 39227619534092829771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39227619534092829771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39227619534092829771 keys moves eq walked)
end CedarLeaf1x35
namespace CedarLeaf1x36
def keys : List Nat := [39804080286396253259, 1220395701003807556683, 2400987321721218860107, 4762170563156041466955, 5942762183873452770379, 7123353804590864073803, 9484537046025686680651, 10665128666743097984075, 11845720287460509287499, 18929270011764977108043, 21290453253199799714891, 37818735943243557962827, 38999327563960969266251, 40179919184678380569675, 42541102426113203176523, 44902285667548025783371, 47263468908982848390219, 49624652150417670997067, 56708201874722138817611, 59069385116156961424459, 151155531532115043091531, 153516714773549865698379, 160600264497854333518923, 162961447739289156125771, 170044997463593623946315, 172406180705028446553163, 188934463395072204801099, 191295646636507027407947, 198379196360811495228491, 200740379602246317835339, 207823929326550785655883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 163 (v := 39804080286396253259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 104 (v := 1220395701003807556683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 100 (v := 2400987321721218860107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 52 (v := 4762170563156041466955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 84 (v := 5942762183873452770379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 189 (v := 7123353804590864073803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 1 (v := 9484537046025686680651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 116 (v := 10665128666743097984075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 1 (v := 11845720287460509287499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 26 (v := 18929270011764977108043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 151 (v := 21290453253199799714891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 95 (v := 37818735943243557962827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 15 (v := 38999327563960969266251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 168 (v := 40179919184678380569675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 179 (v := 42541102426113203176523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 173 (v := 44902285667548025783371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 59 (v := 47263468908982848390219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 30 (v := 49624652150417670997067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 93 (v := 56708201874722138817611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 156 (v := 59069385116156961424459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 13 (v := 151155531532115043091531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 63 (v := 153516714773549865698379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 165 (v := 160600264497854333518923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 141 (v := 162961447739289156125771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 191 (v := 170044997463593623946315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 105 (v := 172406180705028446553163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 99 (v := 188934463395072204801099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 18 (v := 191295646636507027407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 99 (v := 198379196360811495228491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 103 (v := 200740379602246317835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 140 (v := 207823929326550785655883) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (416, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (656, [(6, 7), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (928, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2464, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2848, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (10, 11), (11, 12)]), (2944, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)]), (2976, [(0, 1), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39804080286396253259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39804080286396253259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39804080286396253259 keys moves eq walked)
end CedarLeaf1x36
