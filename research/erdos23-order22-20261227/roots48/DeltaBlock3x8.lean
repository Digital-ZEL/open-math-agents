import Batch002
import Batch003
import Batch014
import Batch026
import Batch030
import Batch031
import Batch037
import Batch045
import Batch048
import Batch055
import Batch062
import Batch072
import Batch079
import Batch085
import Batch087
import Batch090
import Batch093
import Batch095
import Batch100
import Batch104
import Batch111
import Batch112
import Batch127
import Batch148
import Batch153
import Batch164
import Batch172
import Batch177
import Batch178
import Batch179
import Batch183
import Batch186
import Batch196
import Batch200
import Batch202
import Batch204
import Batch205
import Batch212
import Batch218
import Batch224
import Batch231
import Batch255
import Batch265
import Batch266
import Batch276
import Batch282
import Batch298
import Batch303
import Batch308
import Batch309
import Batch317
import Batch319
import Batch323
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x6
def keys : List Nat := [4040022986735420491, 1184631643704146723915, 3545814885138969330763, 4726406505856380634187, 5906998126573791937611, 9448772988726025847883, 10629364609443437151307, 12990547850878259758155, 18893505954465316275275, 20074097575182727578699, 22435280816617550185547, 28338238920204606702667, 29518830540922018006091, 31880013782356840612939, 37782971885943897130059, 42505338368813542343755, 56672437817422477984843, 75561903748901058839627, 76742495369618470143051, 79103678611053292749899, 80284270231770704053323, 81464861852488115356747, 94451369680379639694411, 95631961301097050997835, 97993144542531873604683, 113340835611858220549195, 118063202094727865762891, 132230301543336801403979, 151119767474815382258763, 160564500440554672686155, 170009233406293963113547, 179453966372033253540939, 226677631200729705677899, 245567097132208286532683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 137 (v := 4040022986735420491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 119 (v := 1184631643704146723915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 163 (v := 3545814885138969330763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 165 (v := 4726406505856380634187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 145 (v := 5906998126573791937611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 85 (v := 9448772988726025847883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 39 (v := 10629364609443437151307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 3 (v := 12990547850878259758155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 36 (v := 18893505954465316275275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 75 (v := 20074097575182727578699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 103 (v := 22435280816617550185547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 110 (v := 28338238920204606702667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 80 (v := 29518830540922018006091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 143 (v := 31880013782356840612939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 149 (v := 37782971885943897130059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 99 (v := 42505338368813542343755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 99 (v := 56672437817422477984843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 18 (v := 75561903748901058839627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 52 (v := 76742495369618470143051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 4 (v := 79103678611053292749899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 173 (v := 80284270231770704053323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 137 (v := 81464861852488115356747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 18 (v := 94451369680379639694411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 7 (v := 95631961301097050997835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 7 (v := 97993144542531873604683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 21 (v := 113340835611858220549195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 56 (v := 118063202094727865762891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 122 (v := 132230301543336801403979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 63 (v := 151119767474815382258763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 45 (v := 160564500440554672686155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 156 (v := 170009233406293963113547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 134 (v := 179453966372033253540939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 121 (v := 226677631200729705677899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 107 (v := 245567097132208286532683) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1312, [(4, 5)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3840, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 4040022986735420491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4040022986735420491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4040022986735420491 keys moves eq walked)
end DeltaLeaf3x6
namespace DeltaLeaf3x7
def keys : List Nat := [4616483739038843979, 18894082415217619698763, 37783548346696200553547, 56673014278174781408331, 75562480209653362263115, 94451946141131943117899, 113341412072610523972683, 132230878004089104827467, 151120343935567685682251, 170009809867046266537035, 188899275798524847391819, 207788741730003428246603, 226678207661482009101387, 245567673592960589956171, 264457139524439170810955, 283346605455917751665739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 181 (v := 4616483739038843979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 73 (v := 18894082415217619698763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 187 (v := 37783548346696200553547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 108 (v := 56673014278174781408331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 54 (v := 75562480209653362263115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 35 (v := 94451946141131943117899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 47 (v := 113341412072610523972683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 124 (v := 132230878004089104827467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 105 (v := 151120343935567685682251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 0 (v := 170009809867046266537035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 175 (v := 188899275798524847391819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 16 (v := 207788741730003428246603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 157 (v := 226678207661482009101387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 124 (v := 245567673592960589956171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 56 (v := 264457139524439170810955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 74 (v := 283346605455917751665739) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4616483739038843979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4616483739038843979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4616483739038843979 keys moves eq walked)
end DeltaLeaf3x7
namespace DeltaLeaf3x8
def keys : List Nat := [4904714115190555723, 1185496334832601859147, 3546679576267424465995, 4727271196984835769419, 5907862817702247072843, 8269046059137069679691, 18894370645593771410507, 20074962266311182713931, 22436145507746005320779, 23616737128463416624203, 24797328749180827927627, 27158511990615650534475, 37783836577072352265291, 42506203059941997478987, 56673302508550933120075, 61395668991420578333771, 75562768440029513974859, 76743360060746925278283, 79104543302181747885131, 80285134922899159188555, 81465726543616570491979, 83826909785051393098827, 94452234371508094829643, 95632825992225506133067, 97994009233660328739915, 99174600854377740043339, 100355192475095151346763, 102716375716529973953611, 113341700302986675684427, 132231166234465256539211, 226678495891858160813131, 227859087512575572116555, 230220270754010394723403, 245567961823336741667915, 246748553444054152971339, 249109736685488975578187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 26 (v := 4904714115190555723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 150 (v := 1185496334832601859147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 190 (v := 3546679576267424465995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 7 (v := 4727271196984835769419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 175 (v := 5907862817702247072843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 98 (v := 8269046059137069679691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 109 (v := 18894370645593771410507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 95 (v := 20074962266311182713931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 116 (v := 22436145507746005320779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 96 (v := 23616737128463416624203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 164 (v := 24797328749180827927627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 118 (v := 27158511990615650534475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 28 (v := 37783836577072352265291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 127 (v := 42506203059941997478987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 116 (v := 56673302508550933120075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 92 (v := 61395668991420578333771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 86 (v := 75562768440029513974859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 76 (v := 76743360060746925278283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 10 (v := 79104543302181747885131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 11 (v := 80285134922899159188555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 160 (v := 81465726543616570491979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 74 (v := 83826909785051393098827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 51 (v := 94452234371508094829643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 15 (v := 95632825992225506133067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 9 (v := 97994009233660328739915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 159 (v := 99174600854377740043339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 138 (v := 100355192475095151346763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 92 (v := 102716375716529973953611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 65 (v := 113341700302986675684427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 125 (v := 132231166234465256539211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 189 (v := 226678495891858160813131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 155 (v := 227859087512575572116555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 182 (v := 230220270754010394723403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 140 (v := 245567961823336741667915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 5 (v := 246748553444054152971339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 55 (v := 249109736685488975578187) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1312, [(4, 5)]), (1376, [(4, 5)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 9), (9, 10), (10, 12)]), (1856, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 9), (9, 10), (10, 12)]), (2048, [(10, 11)]), (2064, [(10, 11)]), (2080, [(10, 11)]), (2096, [(10, 11)]), (2112, [(10, 11)]), (2128, [(10, 11)]), (2144, [(10, 11)]), (2160, [(10, 11)]), (2304, [(10, 11)]), (2320, [(10, 11)]), (2336, [(10, 11)]), (2352, [(10, 11)]), (2368, [(10, 11)]), (2384, [(10, 11)]), (2400, [(10, 11)]), (2416, [(10, 11)]), (2560, [(10, 11)]), (2624, [(10, 11)]), (2816, [(10, 11)]), (2880, [(10, 11)]), (3104, [(4, 5)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3168, [(4, 5)]), (3184, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3360, [(4, 5)]), (3392, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3408, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 10), (9, 11), (10, 12)]), (3424, [(4, 5)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3840, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3904, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4904714115190555723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4904714115190555723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4904714115190555723 keys moves eq walked)
end DeltaLeaf3x8
