import Batch005
import Batch006
import Batch015
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch050
import Batch055
import Batch062
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch096
import Batch100
import Batch104
import Batch114
import Batch129
import Batch149
import Batch153
import Batch166
import Batch173
import Batch175
import Batch177
import Batch180
import Batch184
import Batch197
import Batch200
import Batch201
import Batch202
import Batch203
import Batch204
import Batch213
import Batch214
import Batch219
import Batch224
import Batch225
import Batch234
import Batch243
import Batch248
import Batch256
import Batch285
import Batch291
import Batch305
import Batch306
import Batch309
import Batch311
import Batch312
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x20
def keys : List Nat := [13263395023590196299, 1193855015741001499723, 3555038257175824106571, 9457996360762880623691, 10638587981480291927115, 12999771222915114533963, 18902729326502171051083, 20083320947219582354507, 22444504188654404961355, 28347462292241461478475, 29528053912958872781899, 31889237154393695388747, 37792195257980751905867, 56681661189459332760651, 75571127120937913615435, 76751718741655324918859, 79112901983090147525707, 94460593052416494470219, 95641184673133905773643, 98002367914568728380491, 113350058983895075325003, 132239524915373656179787, 151128990846852237034571, 160573723812591527461963, 226686854572766560453707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 123 (v := 13263395023590196299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 189 (v := 1193855015741001499723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 123 (v := 3555038257175824106571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 65 (v := 9457996360762880623691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 160 (v := 10638587981480291927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 70 (v := 12999771222915114533963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 112 (v := 18902729326502171051083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 47 (v := 20083320947219582354507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 181 (v := 22444504188654404961355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 158 (v := 28347462292241461478475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 136 (v := 29528053912958872781899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 167 (v := 31889237154393695388747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 67 (v := 37792195257980751905867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 62 (v := 56681661189459332760651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 97 (v := 75571127120937913615435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 34 (v := 76751718741655324918859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 32 (v := 79112901983090147525707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 84 (v := 94460593052416494470219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 72 (v := 95641184673133905773643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 15 (v := 98002367914568728380491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 152 (v := 113350058983895075325003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 173 (v := 132239524915373656179787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 23 (v := 151128990846852237034571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 57 (v := 160573723812591527461963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 188 (v := 226686854572766560453707) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(4, 5)]), (368, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (416, [(4, 5)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1056, [(4, 5)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1312, [(4, 5)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 13263395023590196299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13263395023590196299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13263395023590196299 keys moves eq walked)
end DeltaLeaf3x20
namespace DeltaLeaf3x21
def keys : List Nat := [13839855775893619787, 18903305787254474474571, 37792771718733055329355, 56682237650211636184139, 75571703581690217038923, 94461169513168797893707, 113350635444647378748491, 132240101376125959603275, 151129567307604540458059, 188908499170561702167627, 226687431033518863877195, 264466362896476025586763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 148 (v := 13839855775893619787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 120 (v := 18903305787254474474571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 86 (v := 37792771718733055329355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 65 (v := 56682237650211636184139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 114 (v := 75571703581690217038923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 91 (v := 94461169513168797893707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 170 (v := 113350635444647378748491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 175 (v := 132240101376125959603275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 43 (v := 151129567307604540458059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 52 (v := 188908499170561702167627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 13 (v := 226687431033518863877195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 128 (v := 264466362896476025586763) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13839855775893619787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13839855775893619787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13839855775893619787 keys moves eq walked)
end DeltaLeaf3x21
namespace DeltaLeaf3x22
def keys : List Nat := [14416316528197043275, 1195007937245608346699, 2375599557963019650123, 4736782799397842256971, 18903882248006777898059, 20084473868724189201483, 21265065489441600504907, 23626248730876423111755, 37793348179485358752843, 42515714662355003966539, 56682814110963939607627, 61405180593833584821323, 75572280042442520462411, 76752871663159931765835, 77933463283877343069259, 80294646525312165676107, 94461745973921101317195, 95642337594638512620619, 96822929215355923924043, 99184112456790746530891, 113351211905399682171979, 118073578388269327385675, 132240677836878263026763, 136963044319747908240459, 151130143768356843881547, 153491327009791666488395, 155852510251226489095243, 188909075631314005591115, 193631442114183650804811, 226688007494271167300683, 229049190735705989907531, 231410373977140812514379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 2 (v := 14416316528197043275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 22 (v := 1195007937245608346699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 64 (v := 2375599557963019650123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 156 (v := 4736782799397842256971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 145 (v := 18903882248006777898059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 55 (v := 20084473868724189201483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 135 (v := 21265065489441600504907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 121 (v := 23626248730876423111755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 130 (v := 37793348179485358752843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 42 (v := 42515714662355003966539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 73 (v := 56682814110963939607627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 171 (v := 61405180593833584821323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 151 (v := 75572280042442520462411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 49 (v := 76752871663159931765835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 142 (v := 77933463283877343069259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 105 (v := 80294646525312165676107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 109 (v := 94461745973921101317195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 77 (v := 95642337594638512620619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 112 (v := 96822929215355923924043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 96 (v := 99184112456790746530891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 5 (v := 113351211905399682171979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 46 (v := 118073578388269327385675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 176 (v := 132240677836878263026763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 166 (v := 136963044319747908240459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 88 (v := 151130143768356843881547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 71 (v := 153491327009791666488395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 27 (v := 155852510251226489095243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 94 (v := 188909075631314005591115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 71 (v := 193631442114183650804811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 46 (v := 226688007494271167300683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 145 (v := 229049190735705989907531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 186 (v := 231410373977140812514379) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (3168, [(4, 5), (11, 12)]), (3584, [(0, 9), (1, 7), (2, 12), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12), (11, 12)]), (3648, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8), (7, 8), (9, 12), (10, 12)])]
theorem walked : RowMask.check 14416316528197043275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14416316528197043275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14416316528197043275 keys moves eq walked)
end DeltaLeaf3x22
namespace DeltaLeaf3x23
def keys : List Nat := [15569238032803890251, 1196160858750215193675, 3557344100185037800523, 4737935720902449103947, 5918527341619860407371, 18905035169511384745035, 20085626790228796048459, 22446810031663618655307, 23627401652381029958731, 24807993273098441262155, 75573432963947127309387, 76754024584664538612811, 79115207826099361219659, 80295799446816772523083, 81476391067534183826507, 94462898895425708164171, 95643490516143119467595, 98004673757577942074443, 99185265378295353377867, 100365856999012764681291, 151131296689861450728523, 155853663172731095942219, 226689160415775774147659, 231411526898645419361355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 47 (v := 15569238032803890251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 41 (v := 1196160858750215193675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 145 (v := 3557344100185037800523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 4 (v := 4737935720902449103947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 122 (v := 5918527341619860407371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 168 (v := 18905035169511384745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 62 (v := 20085626790228796048459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 188 (v := 22446810031663618655307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 136 (v := 23627401652381029958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 44 (v := 24807993273098441262155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 186 (v := 75573432963947127309387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 60 (v := 76754024584664538612811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 36 (v := 79115207826099361219659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 136 (v := 80295799446816772523083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 51 (v := 81476391067534183826507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 126 (v := 94462898895425708164171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 82 (v := 95643490516143119467595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 18 (v := 98004673757577942074443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 107 (v := 99185265378295353377867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 167 (v := 100365856999012764681291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 132 (v := 151131296689861450728523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 66 (v := 155853663172731095942219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 78 (v := 226689160415775774147659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 21 (v := 231411526898645419361355) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(11, 12)]), (512, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (576, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (768, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (832, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1312, [(4, 5)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (1536, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1600, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1792, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1856, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (11, 12)]), (3648, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8), (7, 8), (9, 12), (10, 12)])]
theorem walked : RowMask.check 15569238032803890251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15569238032803890251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15569238032803890251 keys moves eq walked)
end DeltaLeaf3x23
