import Batch008
import Batch017
import Batch023
import Batch028
import Batch034
import Batch039
import Batch052
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch098
import Batch101
import Batch103
import Batch105
import Batch106
import Batch107
import Batch108
import Batch116
import Batch121
import Batch124
import Batch126
import Batch130
import Batch132
import Batch139
import Batch141
import Batch143
import Batch144
import Batch146
import Batch157
import Batch158
import Batch159
import Batch161
import Batch169
import Batch181
import Batch189
import Batch194
import Batch207
import Batch210
import Batch236
import Batch243
import Batch249
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x40
def keys : List Nat := [32301787268442522699, 9477034753007732950091, 28366500684486313804875, 37811233650225604232267, 47255966615964894659659, 66145432547443475514443, 75590165513182765941835, 85034898478922056369227, 103924364410400637224011, 151148029239097089360971, 226705892965011412780107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 126 (v := 32301787268442522699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 54 (v := 9477034753007732950091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 66 (v := 28366500684486313804875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 137 (v := 37811233650225604232267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 161 (v := 47255966615964894659659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 148 (v := 66145432547443475514443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 13 (v := 75590165513182765941835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 72 (v := 85034898478922056369227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 88 (v := 103924364410400637224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 175 (v := 151148029239097089360971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 64 (v := 226705892965011412780107) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)])]
theorem walked : RowMask.check 32301787268442522699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32301787268442522699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32301787268442522699 keys moves eq walked)
end EmberLeaf7x40
namespace EmberLeaf7x41
def keys : List Nat := [32878248020745946187, 1213469868738157249611, 2394061489455568553035, 4755244730890391159883, 9477611213760036373579, 10658202834477447677003, 11838794455194858980427, 14199977696629681587275, 28367077145238617228363, 29547668765956028531787, 30728260386673439835211, 33089443628108262442059, 37811810110977907655755, 38992401731695318959179, 40172993352412730262603, 42534176593847552869451, 47256543076717198083147, 48437134697434609386571, 49617726318152020689995, 51978909559586843296843, 66146009008195778937931, 67326600628913190241355, 68507192249630601544779, 70868375491065424151627, 75590741973935069365323, 80313108456804714579019, 85035474939674359792715, 89757841422544005006411, 103924940871152940647499, 108647307354022585861195, 151148605699849392784459, 153509788941284215391307, 155870972182719037998155, 226706469425763716203595, 231428835908633361417291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 132 (v := 32878248020745946187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 12 (v := 1213469868738157249611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 171 (v := 2394061489455568553035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 86 (v := 4755244730890391159883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 57 (v := 9477611213760036373579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 83 (v := 10658202834477447677003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 118 (v := 11838794455194858980427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 139 (v := 14199977696629681587275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 69 (v := 28367077145238617228363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 20 (v := 29547668765956028531787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 160 (v := 30728260386673439835211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 190 (v := 33089443628108262442059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 143 (v := 37811810110977907655755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 2 (v := 38992401731695318959179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 104 (v := 40172993352412730262603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 80 (v := 42534176593847552869451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 163 (v := 47256543076717198083147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 131 (v := 48437134697434609386571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 178 (v := 49617726318152020689995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 41 (v := 51978909559586843296843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 149 (v := 66146009008195778937931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 104 (v := 67326600628913190241355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 115 (v := 68507192249630601544779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 6 (v := 70868375491065424151627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 18 (v := 75590741973935069365323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 181 (v := 80313108456804714579019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 74 (v := 85035474939674359792715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 0 (v := 89757841422544005006411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 90 (v := 103924940871152940647499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 54 (v := 108647307354022585861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 181 (v := 151148605699849392784459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 178 (v := 153509788941284215391307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 4 (v := 155870972182719037998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 68 (v := 226706469425763716203595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 121 (v := 231428835908633361417291) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (608, [(4, 5), (11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(11, 12)]), (864, [(7, 8)]), (880, [(11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2144, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 32878248020745946187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32878248020745946187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32878248020745946187 keys moves eq walked)
end EmberLeaf7x41
namespace EmberLeaf7x42
def keys : List Nat := [34031169525352793163, 1214622790242764096587, 3575806031677586703435, 4756397652394998006859, 5936989273112409310283, 9478764135264643220555, 10659355755982054523979, 13020538997416877130827, 14201130618134288434251, 15381722238851699737675, 28368230066743224075339, 29548821687460635378763, 31910004928895457985611, 33090596549612869289035, 34271188170330280592459, 37812963032482514502731, 38993554653199925806155, 41354737894634748413003, 42535329515352159716427, 43715921136069571019851, 47257695998221804930123, 48438287618939216233547, 50799470860374038840395, 51980062481091450143819, 53160654101808861447243, 66147161929700385784907, 67327753550417797088331, 70869528412570030998603, 75591894895439676212299, 80314261378309321425995, 85036627861178966639691, 89758994344048611853387, 103926093792657547494475, 108648460275527192708171, 151149758621353999631435, 155872125104223644845131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 141 (v := 34031169525352793163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 13 (v := 1214622790242764096587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 58 (v := 3575806031677586703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 94 (v := 4756397652394998006859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 28 (v := 5936989273112409310283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 65 (v := 9478764135264643220555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 84 (v := 10659355755982054523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 142 (v := 13020538997416877130827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 145 (v := 14201130618134288434251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 97 (v := 15381722238851699737675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 76 (v := 28368230066743224075339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 21 (v := 29548821687460635378763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 21 (v := 31910004928895457985611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 4 (v := 33090596549612869289035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 19 (v := 34271188170330280592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 152 (v := 37812963032482514502731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 3 (v := 38993554653199925806155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 9 (v := 41354737894634748413003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 88 (v := 42535329515352159716427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 104 (v := 43715921136069571019851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 169 (v := 47257695998221804930123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 132 (v := 48438287618939216233547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 116 (v := 50799470860374038840395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 46 (v := 51980062481091450143819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 143 (v := 53160654101808861447243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 154 (v := 66147161929700385784907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 105 (v := 67327753550417797088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 11 (v := 70869528412570030998603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 26 (v := 75591894895439676212299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 188 (v := 80314261378309321425995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 80 (v := 85036627861178966639691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 5 (v := 89758994344048611853387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 96 (v := 103926093792657547494475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 59 (v := 108648460275527192708171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 189 (v := 151149758621353999631435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 11 (v := 155872125104223644845131) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5)]), (480, [(4, 5)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (3072, [(0, 11), (1, 4), (2, 5), (3, 9), (4, 7), (5, 8), (6, 12), (7, 10), (8, 11), (9, 10), (10, 11)]), (3136, [(0, 11), (1, 4), (2, 5), (3, 9), (4, 7), (5, 8), (6, 12), (7, 10), (8, 11), (9, 10), (10, 11)])]
theorem walked : RowMask.check 34031169525352793163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34031169525352793163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34031169525352793163 keys moves eq walked)
end EmberLeaf7x42
