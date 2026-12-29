import Batch008
import Batch009
import Batch023
import Batch034
import Batch043
import Batch052
import Batch060
import Batch065
import Batch069
import Batch098
import Batch103
import Batch107
import Batch109
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch139
import Batch140
import Batch143
import Batch146
import Batch147
import Batch157
import Batch159
import Batch161
import Batch169
import Batch181
import Batch182
import Batch189
import Batch194
import Batch207
import Batch210
import Batch214
import Batch215
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch236
import Batch237
import Batch249
import Batch257
import Batch277
import Batch286
import Batch295
import Batch300
import Batch308
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x44
def keys : List Nat := [33436695474051515467, 2394619936908874122315, 4755803178343696729163, 9478169661213341942859, 11839352902648164549707, 14200536144082987156555, 28367635592691922797643, 30728818834126745404491, 33090002075561568011339, 37812368558431213225035, 40173551799866035831883, 42534735041300858438731, 47257101524170503652427, 49618284765605326259275, 51979468007040148866123, 66146567455649084507211, 68507750697083907114059, 70868933938518729720907, 75591300421388374934603, 80313666904258020148299, 85036033387127665361995, 89758399869997310575691, 103925499318606246216779, 108647865801475891430475, 113370232284345536644171, 118092598767215181857867, 122814965250084827071563, 127537331732954472285259, 141704431181563407926347, 146426797664433053140043, 151149164147302698353739, 155871530630172343567435, 226707027873217021772875, 231429394356086666986571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 135 (v := 33436695474051515467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 174 (v := 2394619936908874122315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 89 (v := 4755803178343696729163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 60 (v := 9478169661213341942859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 121 (v := 11839352902648164549707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 142 (v := 14200536144082987156555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 72 (v := 28367635592691922797643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 163 (v := 30728818834126745404491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 1 (v := 33090002075561568011339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 146 (v := 37812368558431213225035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 107 (v := 40173551799866035831883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 83 (v := 42534735041300858438731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 166 (v := 47257101524170503652427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 181 (v := 49618284765605326259275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 44 (v := 51979468007040148866123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 152 (v := 66146567455649084507211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 118 (v := 68507750697083907114059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 9 (v := 70868933938518729720907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 21 (v := 75591300421388374934603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 184 (v := 80313666904258020148299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 77 (v := 85036033387127665361995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 3 (v := 89758399869997310575691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 93 (v := 103925499318606246216779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 57 (v := 108647865801475891430475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 184 (v := 113370232284345536644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 136 (v := 118092598767215181857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 87 (v := 122814965250084827071563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 34 (v := 127537331732954472285259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 49 (v := 141704431181563407926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 87 (v := 146426797664433053140043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 184 (v := 151149164147302698353739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 7 (v := 155871530630172343567435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 71 (v := 226707027873217021772875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 124 (v := 231429394356086666986571) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 33436695474051515467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33436695474051515467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33436695474051515467 keys moves eq walked)
end FjordLeaf3x44
namespace FjordLeaf3x45
def keys : List Nat := [34589616978658362443, 4756956099848303576139, 9479322582717948789835, 14201689065587594003531, 28368788514196529644619, 33091154997066174858315, 37813521479935820072011, 42535887962805465285707, 47258254445675110499403, 51980620928544755713099, 66147720377153691354187, 70870086860023336567883, 75592453342892981781579, 80314819825762626995275, 85037186308632272208971, 89759552791501917422667, 103926652240110853063755, 108649018722980498277451, 113371385205850143491147, 118093751688719788704843, 122816118171589433918539, 127538484654459079132235, 141705584103068014773323, 151150317068807305200715, 226708180794721628619851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 146 (v := 34589616978658362443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 99 (v := 4756956099848303576139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 69 (v := 9479322582717948789835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 149 (v := 14201689065587594003531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 80 (v := 28368788514196529644619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 8 (v := 33091154997066174858315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 156 (v := 37813521479935820072011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 92 (v := 42535887962805465285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 173 (v := 47258254445675110499403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 50 (v := 51980620928544755713099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 158 (v := 66147720377153691354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 15 (v := 70870086860023336567883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 31 (v := 75592453342892981781579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 1 (v := 80314819825762626995275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 84 (v := 85037186308632272208971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 9 (v := 89759552791501917422667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 100 (v := 103926652240110853063755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 63 (v := 108649018722980498277451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 189 (v := 113371385205850143491147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 141 (v := 118093751688719788704843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 91 (v := 122816118171589433918539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 38 (v := 127538484654459079132235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 53 (v := 141705584103068014773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 2 (v := 151150317068807305200715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 79 (v := 226708180794721628619851) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 34589616978658362443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34589616978658362443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34589616978658362443 keys moves eq walked)
end FjordLeaf3x45
namespace FjordLeaf3x46
def keys : List Nat := [35742538483265209419, 2396925779918087816267, 4758109021352910423115, 7119292262787733029963, 9480475504222555636811, 11841658745657378243659, 14202841987092200850507, 16564025228527023457355, 28369941435701136491595, 30731124677135959098443, 33092307918570781705291, 35453491160005604312139, 37814674401440426918987, 40175857642875249525835, 42537040884310072132683, 44898224125744894739531, 47259407367179717346379, 49620590608614539953227, 51981773850049362560075, 54342957091484185166923, 66148873298658298201163, 68510056540093120808011, 70871239781527943414859, 75593606264397588628555, 80315972747267233842251, 85038339230136879055947, 89760705713006524269643, 103927805161615459910731, 108650171644485105124427, 113372538127354750338123, 118094904610224395551819, 122817271093094040765515, 127539637575963685979211, 141706737024572621620299, 151151469990311912047691, 226709333716226235466827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 154 (v := 35742538483265209419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 184 (v := 2396925779918087816267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 104 (v := 4758109021352910423115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 112 (v := 7119292262787733029963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 74 (v := 9480475504222555636811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 128 (v := 11841658745657378243659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 153 (v := 14202841987092200850507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 98 (v := 16564025228527023457355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 85 (v := 28369941435701136491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 170 (v := 30731124677135959098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 12 (v := 33092307918570781705291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 64 (v := 35453491160005604312139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 163 (v := 37814674401440426918987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 116 (v := 40175857642875249525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 97 (v := 42537040884310072132683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 129 (v := 44898224125744894739531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 178 (v := 47259407367179717346379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 187 (v := 49620590608614539953227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 54 (v := 51981773850049362560075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 135 (v := 54342957091484185166923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 163 (v := 66148873298658298201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 123 (v := 68510056540093120808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 19 (v := 70871239781527943414859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 39 (v := 75593606264397588628555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 6 (v := 80315972747267233842251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 89 (v := 85038339230136879055947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 13 (v := 89760705713006524269643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 105 (v := 103927805161615459910731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 67 (v := 108650171644485105124427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 1 (v := 113372538127354750338123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 143 (v := 118094904610224395551819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 94 (v := 122817271093094040765515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 40 (v := 127539637575963685979211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 56 (v := 141706737024572621620299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 9 (v := 151151469990311912047691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 86 (v := 226709333716226235466827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 35742538483265209419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35742538483265209419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35742538483265209419 keys moves eq walked)
end FjordLeaf3x46
namespace FjordLeaf3x47
def keys : List Nat := [36895459987872056395, 75594759185902195475531, 151152622911816518894667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 170 (v := 36895459987872056395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 55 (v := 75594759185902195475531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 23 (v := 151152622911816518894667) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36895459987872056395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36895459987872056395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36895459987872056395 keys moves eq walked)
end FjordLeaf3x47
namespace FjordLeaf3x48
def keys : List Nat := [39201302997085750347, 4761567785866730964043, 9483934268736376177739, 28373400200214957032523, 37818133165954247459915, 47262866131693537887307, 66152332063172118742091, 75597065028911409169483, 80319431511781054383179, 85041797994650699596875, 103931263926129280451659, 113375996891868570879051, 122820729857607861306443, 141710195789086442161227, 151154928754825732588619, 160599661720565023016011, 179489127652043603870795, 188933860617782894298187, 198378593583522184725579, 217268059515000765580363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 105 (v := 39201302997085750347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 189 (v := 4761567785866730964043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 143 (v := 9483934268736376177739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 144 (v := 28373400200214957032523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 44 (v := 37818133165954247459915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 27 (v := 47262866131693537887307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 184 (v := 66152332063172118742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 139 (v := 75597065028911409169483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 67 (v := 80319431511781054383179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 135 (v := 85041797994650699596875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 141 (v := 103931263926129280451659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 52 (v := 113375996891868570879051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 121 (v := 122820729857607861306443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 72 (v := 141710195789086442161227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 148 (v := 151154928754825732588619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 119 (v := 160599661720565023016011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 137 (v := 179489127652043603870795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 49 (v := 188933860617782894298187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 70 (v := 198378593583522184725579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 166 (v := 217268059515000765580363) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)])]
theorem walked : RowMask.check 39201302997085750347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39201302997085750347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39201302997085750347 keys moves eq walked)
end FjordLeaf3x48
