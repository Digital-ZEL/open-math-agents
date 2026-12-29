import Batch004
import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch042
import Batch049
import Batch050
import Batch059
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch113
import Batch114
import Batch120
import Batch128
import Batch132
import Batch165
import Batch166
import Batch172
import Batch173
import Batch179
import Batch180
import Batch184
import Batch188
import Batch197
import Batch200
import Batch203
import Batch204
import Batch213
import Batch216
import Batch218
import Batch219
import Batch220
import Batch233
import Batch243
import Batch247
import Batch255
import Batch256
import Batch260
import Batch284
import Batch291
import Batch305
import Batch311
import Batch314
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x15
def keys : List Nat := [10377730055060522059, 2371560971489883128907, 4732744212924705735755, 9455110695794350949451, 18899843661533641376843, 21261026902968463983691, 23622210144403286590539, 37789309593012222231627, 42511676075881867445323, 75568241455969383941195, 80290607938839029154891, 85012974421708674368587, 94457707387447964795979, 99180073870317610009675, 113347173318926545650763, 118069539801796190864459, 151126105181883707360331, 155848471664753352574027, 160570838147622997787723, 188905037044840869069899, 193627403527710514283595, 226683968907798030779467, 231406335390667675993163, 236128701873537321206859, 264462900770755192489035, 269185267253624837702731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 161 (v := 10377730055060522059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 116 (v := 2371560971489883128907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 16 (v := 4732744212924705735755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 126 (v := 9455110695794350949451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 10 (v := 18899843661533641376843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 50 (v := 21261026902968463983691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 61 (v := 23622210144403286590539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 122 (v := 37789309593012222231627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 115 (v := 42511676075881867445323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 162 (v := 75568241455969383941195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 180 (v := 80290607938839029154891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 6 (v := 85012974421708674368587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 12 (v := 94457707387447964795979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 61 (v := 99180073870317610009675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 57 (v := 113347173318926545650763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 172 (v := 118069539801796190864459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 68 (v := 151126105181883707360331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 147 (v := 155848471664753352574027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 123 (v := 160570838147622997787723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 102 (v := 188905037044840869069899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 18 (v := 193627403527710514283595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 63 (v := 226683968907798030779467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 128 (v := 231406335390667675993163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 128 (v := 236128701873537321206859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 34 (v := 264462900770755192489035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 181 (v := 269185267253624837702731) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10377730055060522059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10377730055060522059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10377730055060522059 keys moves eq walked)
end CedarLeaf2x15
namespace CedarLeaf2x16
def keys : List Nat := [10954190807363945547, 1191545811524775248971, 2372137432242186552395, 3552729052959597855819, 4733320673677009159243, 5913912294394420462667, 7094503915111831766091, 9455687156546654372939, 11816870397981476979787, 18900420122285944800331, 20081011743003356103755, 21261603363720767407179, 22442194984438178710603, 23622786605155590014027, 24803378225873001317451, 37789886053764525655115, 38970477674481936958539, 42512252536634170868811, 43692844157351582172235, 75568817916721687364683, 76749409537439098668107, 80291184399591332578379, 81471776020308743881803, 85013550882460977792075, 94458283848200268219467, 95638875468917679522891, 99180650331069913433163, 100361241951787324736587, 113347749779678849074251, 114528341400396260377675, 118070116262548494287947, 119250707883265905591371, 151126681642636010783819, 155849048125505655997515, 160571414608375301211211, 188905613505593172493387, 193627979988462817707083, 226684545368550334202955, 231406911851419979416651, 236129278334289624630347, 264463477231507495912523, 269185843714377141126219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 14 (v := 10954190807363945547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 145 (v := 1191545811524775248971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 159 (v := 2372137432242186552395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 105 (v := 3552729052959597855819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 54 (v := 4733320673677009159243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 71 (v := 5913912294394420462667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 45 (v := 7094503915111831766091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 162 (v := 9455687156546654372939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 41 (v := 11816870397981476979787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 42 (v := 18900420122285944800331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 22 (v := 20081011743003356103755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 83 (v := 21261603363720767407179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 172 (v := 22442194984438178710603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 85 (v := 23622786605155590014027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 24 (v := 24803378225873001317451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 162 (v := 37789886053764525655115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 83 (v := 38970477674481936958539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 149 (v := 42512252536634170868811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 40 (v := 43692844157351582172235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 6 (v := 75568817916721687364683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 191 (v := 76749409537439098668107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 19 (v := 80291184399591332578379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 17 (v := 81471776020308743881803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 15 (v := 85013550882460977792075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 31 (v := 94458283848200268219467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 57 (v := 95638875468917679522891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 75 (v := 99180650331069913433163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 160 (v := 100361241951787324736587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 81 (v := 113347749779678849074251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 136 (v := 114528341400396260377675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 187 (v := 118070116262548494287947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 88 (v := 119250707883265905591371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 110 (v := 151126681642636010783819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 184 (v := 155849048125505655997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 156 (v := 160571414608375301211211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 138 (v := 188905613505593172493387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 49 (v := 193627979988462817707083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 97 (v := 226684545368550334202955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 158 (v := 231406911851419979416651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 137 (v := 236129278334289624630347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 54 (v := 264463477231507495912523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 0 (v := 269185843714377141126219) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (352, [(0, 8), (3, 9), (4, 12), (5, 11), (6, 7), (9, 11), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (3264, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10954190807363945547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10954190807363945547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10954190807363945547 keys moves eq walked)
end CedarLeaf2x16
namespace CedarLeaf2x17
def keys : List Nat := [11530651559667369035, 4733897134429312582731, 9456263617298957796427, 18900996583038248223819, 37790462514516829078603, 42512828997386474292299, 75569394377473990788171, 80291760860343636001867, 85014127343213281215563, 94458860308952571642955, 113348326240431152497739, 118070692723300797711435, 151127258103388314207307, 160571991069127604634699, 188906189966345475916875, 226685121829302637626443, 236129854795041928053835, 264464053692259799336011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 39 (v := 11530651559667369035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 75 (v := 4733897134429312582731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 182 (v := 9456263617298957796427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 58 (v := 18900996583038248223819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 183 (v := 37790462514516829078603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 165 (v := 42512828997386474292299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 25 (v := 75569394377473990788171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 36 (v := 80291760860343636001867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 22 (v := 85014127343213281215563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 44 (v := 94458860308952571642955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 96 (v := 113348326240431152497739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 6 (v := 118070692723300797711435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 133 (v := 151127258103388314207307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 175 (v := 160571991069127604634699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 154 (v := 188906189966345475916875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 116 (v := 226685121829302637626443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 144 (v := 236129854795041928053835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 65 (v := 264464053692259799336011) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 11530651559667369035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11530651559667369035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11530651559667369035 keys moves eq walked)
end CedarLeaf2x17
namespace CedarLeaf2x18
def keys : List Nat := [12107112311970792523, 1192698733029382095947, 2373290353746793399371, 4734473595181616006219, 5915065215899027309643, 7095656836616438613067, 9456840078051261219915, 11818023319486083826763, 18901573043790551647307, 20082164664507962950731, 21262756285225374254155, 37791038975269132502091, 38971630595986543805515, 42513405458138777715787, 43693997078856189019211, 75569970838226294211659, 76750562458943705515083, 80292337321095939425355, 81472928941813350728779, 85014703803965584639051, 94459436769704875066443, 95640028390422286369867, 113348902701183455921227, 114529494321900867224651, 118071269184053101134923, 151127834564140617630795, 153489017805575440237643, 160572567529879908058187, 162933750771314730665035, 188906766427097779340363, 226685698290054941049931, 236130431255794231477323, 264464630153012102759499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 74 (v := 12107112311970792523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 166 (v := 1192698733029382095947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 180 (v := 2373290353746793399371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 99 (v := 4734473595181616006219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 88 (v := 5915065215899027309643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 63 (v := 7095656836616438613067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 21 (v := 9456840078051261219915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 59 (v := 11818023319486083826763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 82 (v := 18901573043790551647307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 35 (v := 20082164664507962950731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 96 (v := 21262756285225374254155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 24 (v := 37791038975269132502091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 91 (v := 38971630595986543805515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 187 (v := 42513405458138777715787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 46 (v := 43693997078856189019211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 55 (v := 75569970838226294211659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 16 (v := 76750562458943705515083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 57 (v := 80292337321095939425355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 32 (v := 81472928941813350728779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 31 (v := 85014703803965584639051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 62 (v := 94459436769704875066443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 65 (v := 95640028390422286369867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 121 (v := 113348902701183455921227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 141 (v := 114529494321900867224651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 19 (v := 118071269184053101134923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 168 (v := 151127834564140617630795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 34 (v := 153489017805575440237643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 13 (v := 160572567529879908058187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 18 (v := 162933750771314730665035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 187 (v := 188906766427097779340363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 146 (v := 226685698290054941049931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 153 (v := 236130431255794231477323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 89 (v := 264464630153012102759499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1616, [(0, 6), (4, 11), (5, 12), (7, 8)])]
theorem walked : RowMask.check 12107112311970792523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12107112311970792523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12107112311970792523 keys moves eq walked)
end CedarLeaf2x18
