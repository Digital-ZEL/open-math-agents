import Batch003
import Batch012
import Batch015
import Batch020
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch048
import Batch049
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch072
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch093
import Batch095
import Batch100
import Batch102
import Batch104
import Batch106
import Batch107
import Batch108
import Batch112
import Batch119
import Batch122
import Batch127
import Batch128
import Batch133
import Batch137
import Batch141
import Batch142
import Batch164
import Batch171
import Batch172
import Batch179
import Batch183
import Batch187
import Batch190
import Batch196
import Batch200
import Batch202
import Batch203
import Batch204
import Batch206
import Batch208
import Batch212
import Batch216
import Batch218
import Batch221
import Batch223
import Batch232
import Batch240
import Batch247
import Batch250
import Batch266
import Batch270
import Batch272
import Batch273
import Batch274
import Batch283
import Batch290
import Batch304
import Batch308
import Batch311
import Batch312
import Batch317
import Batch318
import Batch319
import Batch320
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x15
def keys : List Nat := [5765893129702409291, 2366949134564525016139, 4728132375999347622987, 9450498858868992836683, 11811682100303815443531, 14172865341738638050379, 18895231824608283264075, 21256415066043105870923, 23617598307477928477771, 28339964790347573691467, 33062331273217218905163, 37784697756086864118859, 40145880997521686725707, 42507064238956509332555, 47229430721826154546251, 75563629619044025828427, 80285996101913671042123, 85008362584783316255819, 94453095550522606683211, 99175462033392251896907, 103897828516261897110603, 113342561482001187537995, 118064927964870832751691, 122787294447740477965387, 151121493344958349247563, 155843859827827994461259, 170010959276436930102347, 174733325759306575316043, 188900425207915510957131, 193622791690785156170827, 226679357070872672666699, 231401723553742317880395, 245568823002351253521483, 250291189485220898735179, 264458288933829834376267, 269180655416699479589963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 83 (v := 5765893129702409291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 132 (v := 2366949134564525016139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 59 (v := 4728132375999347622987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 182 (v := 9450498858868992836683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 112 (v := 11811682100303815443531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 54 (v := 14172865341738638050379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 163 (v := 18895231824608283264075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 105 (v := 21256415066043105870923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 141 (v := 23617598307477928477771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 166 (v := 28339964790347573691467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 32 (v := 33062331273217218905163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 80 (v := 37784697756086864118859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 81 (v := 40145880997521686725707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 174 (v := 42507064238956509332555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 45 (v := 47229430721826154546251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 136 (v := 75563629619044025828427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 56 (v := 80285996101913671042123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 135 (v := 85008362584783316255819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 82 (v := 94453095550522606683211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 183 (v := 99175462033392251896907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 66 (v := 103897828516261897110603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 97 (v := 113342561482001187537995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 94 (v := 118064927964870832751691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 84 (v := 122787294447740477965387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 5 (v := 151121493344958349247563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 40 (v := 155843859827827994461259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 89 (v := 170010959276436930102347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 180 (v := 174733325759306575316043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 66 (v := 188900425207915510957131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 116 (v := 193622791690785156170827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 44 (v := 226679357070872672666699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 40 (v := 231401723553742317880395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 169 (v := 245568823002351253521483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 157 (v := 250291189485220898735179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 97 (v := 264458288933829834376267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 139 (v := 269180655416699479589963) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 5765893129702409291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5765893129702409291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5765893129702409291 keys moves eq walked)
end FjordLeaf4x15
namespace FjordLeaf4x16
def keys : List Nat := [6054123505854121035, 596349933864559772747, 1186645744223265424459, 2367237364940676727883, 3547828985658088031307, 4728420606375499334731, 5909012227092910638155, 7089603847810321941579, 8270195468527733245003, 9450787089245144548427, 10041082899603850200139, 10631378709962555851851, 11811970330679967155275, 12992561951397378458699, 14173153572114789762123, 15353745192832201065547, 16534336813549612368971, 18895520054984434975819, 20076111675701846279243, 21256703296419257582667, 22437294917136668886091, 23617886537854080189515, 24798478158571491492939, 25979069779288902796363, 27159661400006314099787, 28340253020723725403211, 29520844641441136706635, 30701436262158548010059, 31882027882875959313483, 33062619503593370616907, 34243211124310781920331, 35423802745028193223755, 37784985986463015830603, 38375281796821721482315, 40146169227897838437451, 42507352469332661044299, 44868535710767483651147, 47229718952202306257995, 47820014762561011909707, 49590902193637128864843, 75563917849420177540171, 76154213659778883191883, 76744509470137588843595, 80286284332289822753867, 81466875953007234057291, 85008650815159467967563, 85598946625518173619275, 86189242435876879270987, 94453383780898758394955, 95633975401616169698379, 99175750263768403608651, 100356341884485814912075, 103898116746638048822347, 105078708367355460125771, 113342849712377339249739, 113933145522736044901451, 118065216195246984463435, 122787582678116629677131, 123377878488475335328843, 151121781575334500959307, 152302373196051912262731, 155844148058204146173003, 157024739678921557476427, 170011247506813081814091, 171191839127530493117515, 174733613989682727027787, 175914205610400138331211, 188900713438291662668875, 193623079921161307882571, 226679645301248824378443, 227860236921966235681867, 231402011784118469592139, 232582603404835880895563, 245569111232727405233227, 246749702853444816536651, 250291477715597050446923, 251472069336314461750347, 264458577164205986088011, 269180943647075631301707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 112 (v := 6054123505854121035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 76 (v := 596349933864559772747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 8 (v := 1186645744223265424459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 161 (v := 2367237364940676727883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 22 (v := 3547828985658088031307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 87 (v := 4728420606375499334731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 6 (v := 5909012227092910638155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 131 (v := 7089603847810321941579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 118 (v := 8270195468527733245003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 6 (v := 9450787089245144548427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 62 (v := 10041082899603850200139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 85 (v := 10631378709962555851851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 128 (v := 11811970330679967155275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 27 (v := 12992561951397378458699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 65 (v := 14173153572114789762123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 7 (v := 15353745192832201065547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 120 (v := 16534336813549612368971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 191 (v := 18895520054984434975819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 129 (v := 20076111675701846279243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 131 (v := 21256703296419257582667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 127 (v := 22437294917136668886091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 167 (v := 23617886537854080189515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 176 (v := 24798478158571491492939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 98 (v := 25979069779288902796363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 126 (v := 27159661400006314099787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 179 (v := 28340253020723725403211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 92 (v := 29520844641441136706635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 112 (v := 30701436262158548010059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 153 (v := 31882027882875959313483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 35 (v := 33062619503593370616907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 160 (v := 34243211124310781920331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 164 (v := 35423802745028193223755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 107 (v := 37784985986463015830603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 40 (v := 38375281796821721482315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 101 (v := 40146169227897838437451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 6 (v := 42507352469332661044299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 103 (v := 44868535710767483651147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 59 (v := 47229718952202306257995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 28 (v := 47820014762561011909707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 130 (v := 49590902193637128864843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 161 (v := 75563917849420177540171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 62 (v := 76154213659778883191883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 106 (v := 76744509470137588843595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 80 (v := 80286284332289822753867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 175 (v := 81466875953007234057291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 143 (v := 85008650815159467967563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 102 (v := 85598946625518173619275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 177 (v := 86189242435876879270987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 100 (v := 94453383780898758394955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 27 (v := 95633975401616169698379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 6 (v := 99175750263768403608651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 144 (v := 100356341884485814912075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 72 (v := 103898116746638048822347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 82 (v := 105078708367355460125771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 113 (v := 113342849712377339249739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 86 (v := 113933145522736044901451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 107 (v := 118065216195246984463435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 90 (v := 122787582678116629677131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 34 (v := 123377878488475335328843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 33 (v := 151121781575334500959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 126 (v := 152302373196051912262731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 67 (v := 155844148058204146173003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 69 (v := 157024739678921557476427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 117 (v := 170011247506813081814091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 9 (v := 171191839127530493117515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 13 (v := 174733613989682727027787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 31 (v := 175914205610400138331211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 93 (v := 188900713438291662668875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 140 (v := 193623079921161307882571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 69 (v := 226679645301248824378443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 166 (v := 227860236921966235681867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 64 (v := 231402011784118469592139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 173 (v := 232582603404835880895563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 187 (v := 245569111232727405233227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 10 (v := 246749702853444816536651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 171 (v := 250291477715597050446923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 40 (v := 251472069336314461750347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 110 (v := 264458577164205986088011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 151 (v := 269180943647075631301707) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(2, 3), (4, 5), (7, 8), (9, 11), (10, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(2, 3), (4, 5), (7, 8), (9, 11), (10, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(2, 3), (4, 5), (7, 8), (9, 11), (10, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 6054123505854121035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6054123505854121035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6054123505854121035 keys moves eq walked)
end FjordLeaf4x16
namespace FjordLeaf4x17
def keys : List Nat := [6342353882005832779, 1186933974599417136203, 2367525595316828439627, 3548117216034239743051, 4728708836751651046475, 5909300457469062349899, 7089892078186473653323, 9451075319621296260171, 10631666940338707563595, 11812258561056118867019, 12992850181773530170443, 14173441802490941473867, 18895808285360586687563, 20076399906077997990987, 21256991526795409294411, 22437583147512820597835, 23618174768230231901259, 24798766388947643204683, 25979358009665054508107, 28340541251099877114955, 29521132871817288418379, 30701724492534699721803, 33062907733969522328651, 37785274216839167542347, 40146457458273990149195, 42507640699708812756043, 44868823941143635362891, 47230007182578457969739, 49591190424013280576587, 75564206079796329251915, 76744797700513740555339, 80286572562665974465611, 81467164183383385769035, 85008939045535619679307, 86189530666253030982731, 94453672011274910106699, 95634263631992321410123, 99176038494144555320395, 100356630114861966623819, 103898404977014200534091, 105078996597731611837515, 113343137942753490961483, 118065504425623136175179, 122787870908492781388875, 151122069805710652671051, 155844436288580297884747, 170011535737189233525835, 174733902220058878739531, 188901001668667814380619, 193623368151537459594315, 226679933531624976090187, 231402300014494621303883, 245569399463103556944971, 250291765945973202158667, 264458865394582137799755, 269181231877451783013451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 126 (v := 6342353882005832779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 22 (v := 1186933974599417136203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 175 (v := 2367525595316828439627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 36 (v := 3548117216034239743051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 100 (v := 4728708836751651046475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 16 (v := 5909300457469062349899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 144 (v := 7089892078186473653323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 16 (v := 9451075319621296260171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 93 (v := 10631666940338707563595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 138 (v := 11812258561056118867019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 35 (v := 12992850181773530170443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 70 (v := 14173441802490941473867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 13 (v := 18895808285360586687563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 140 (v := 20076399906077997990987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 143 (v := 21256991526795409294411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 136 (v := 22437583147512820597835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 177 (v := 23618174768230231901259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 183 (v := 24798766388947643204683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 106 (v := 25979358009665054508107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 188 (v := 28340541251099877114955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 97 (v := 29521132871817288418379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 120 (v := 30701724492534699721803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 36 (v := 33062907733969522328651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 121 (v := 37785274216839167542347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 112 (v := 40146457458273990149195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 18 (v := 42507640699708812756043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 112 (v := 44868823941143635362891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 68 (v := 47230007182578457969739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 136 (v := 49591190424013280576587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 173 (v := 75564206079796329251915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 115 (v := 76744797700513740555339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 90 (v := 80286572562665974465611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 180 (v := 81467164183383385769035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 147 (v := 85008939045535619679307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 180 (v := 86189530666253030982731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 110 (v := 94453672011274910106699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 34 (v := 95634263631992321410123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 12 (v := 99176038494144555320395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 147 (v := 100356630114861966623819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 75 (v := 103898404977014200534091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 85 (v := 105078996597731611837515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 120 (v := 113343137942753490961483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 112 (v := 118065504425623136175179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 95 (v := 122787870908492781388875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 47 (v := 151122069805710652671051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 79 (v := 155844436288580297884747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 131 (v := 170011535737189233525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 22 (v := 174733902220058878739531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 106 (v := 188901001668667814380619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 151 (v := 193623368151537459594315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 76 (v := 226679933531624976090187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 69 (v := 231402300014494621303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 1 (v := 245569399463103556944971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 173 (v := 250291765945973202158667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 115 (v := 264458865394582137799755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 153 (v := 269181231877451783013451) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (240, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 10), (5, 9), (8, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 6342353882005832779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6342353882005832779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6342353882005832779 keys moves eq walked)
end FjordLeaf4x17
