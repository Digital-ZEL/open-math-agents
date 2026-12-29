import Batch002
import Batch012
import Batch014
import Batch019
import Batch026
import Batch030
import Batch036
import Batch037
import Batch040
import Batch045
import Batch047
import Batch054
import Batch055
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch111
import Batch119
import Batch121
import Batch127
import Batch133
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch178
import Batch187
import Batch193
import Batch205
import Batch206
import Batch209
import Batch211
import Batch218
import Batch221
import Batch223
import Batch226
import Batch227
import Batch228
import Batch230
import Batch240
import Batch242
import Batch245
import Batch254
import Batch258
import Batch259
import Batch261
import Batch276
import Batch278
import Batch279
import Batch282
import Batch288
import Batch294
import Batch296
import Batch300
import Batch301
import Batch303
import Batch314
import Batch320
import Batch322
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x9
def keys : List Nat := [2596045225818358859, 592891855584524010571, 1183187665943229662283, 2363779286660640965707, 3544370907378052269131, 4724962528095463572555, 5315258338454169224267, 5905554148812874875979, 7086145769530286179403, 8266737390247697482827, 9447329010965108786251, 10627920631682520089675, 11808512252399931393099, 12989103873117342696523, 14169695493834753999947, 15350287114552165303371, 16530878735269576606795, 17711470355986987910219, 28336794942443689641035, 29517386563161100944459, 30697978183878512247883, 31878569804595923551307, 33059161425313334854731, 34239753046030746158155, 35420344666748157461579, 36600936287465568765003, 37781527908182980068427, 38371823718541685720139, 40142711149617802675275, 42503894391052625282123, 44865077632487447888971, 47226260873922270495819, 49587444115357093102667, 51948627356791915709515, 54309810598226738316363, 66115726805400851350603, 68476910046835673957451, 70838093288270496564299, 73199276529705319171147, 75560459771140141777995, 80282826254009786991691, 85005192736879432205387, 89727559219749077419083, 103894658668358013060171, 108617025151227658273867, 113339391634097303487563, 118061758116966948701259, 122784124599836593914955, 127506491082706239128651, 141673590531315174769739, 146395957014184819983435, 151118323497054465197131, 152298915117771876500555, 153479506738489287803979, 154660098359206699107403, 160563056462793755624523, 161743648083511166927947, 162924239704228578231371, 164104831324945989534795, 179452522394272336479307, 180633114014989747782731, 181813705635707159086155, 182994297256424570389579, 188897255360011626906699, 191258438601446449513547, 198341988325750917334091, 200703171567185739940939, 217231454257229498188875, 219592637498664320795723, 226676187222968788616267, 236120920188708079043659, 255010386120186659898443, 264455119085925950325835, 273899852051665240753227, 292789317983143821608011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 8 (v := 2596045225818358859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 35 (v := 592891855584524010571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 43 (v := 1183187665943229662283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 122 (v := 2363779286660640965707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 130 (v := 3544370907378052269131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 62 (v := 4724962528095463572555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 79 (v := 5315258338454169224267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 77 (v := 5905554148812874875979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 147 (v := 7086145769530286179403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 42 (v := 8266737390247697482827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 162 (v := 9447329010965108786251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 185 (v := 10627920631682520089675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 136 (v := 11808512252399931393099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 171 (v := 12989103873117342696523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 161 (v := 14169695493834753999947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 172 (v := 15350287114552165303371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 63 (v := 16530878735269576606795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 21 (v := 17711470355986987910219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 12 (v := 28336794942443689641035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 48 (v := 29517386563161100944459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 5 (v := 30697978183878512247883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 122 (v := 31878569804595923551307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 172 (v := 33059161425313334854731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 140 (v := 34239753046030746158155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 129 (v := 35420344666748157461579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 123 (v := 36600936287465568765003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 51 (v := 37781527908182980068427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 5 (v := 38371823718541685720139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 157 (v := 40142711149617802675275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 17 (v := 42503894391052625282123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 28 (v := 44865077632487447888971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 102 (v := 47226260873922270495819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 45 (v := 49587444115357093102667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 17 (v := 51948627356791915709515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 13 (v := 54309810598226738316363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 43 (v := 66115726805400851350603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 159 (v := 68476910046835673957451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 47 (v := 70838093288270496564299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 125 (v := 73199276529705319171147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 101 (v := 75560459771140141777995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 80 (v := 80282826254009786991691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 37 (v := 85005192736879432205387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 13 (v := 89727559219749077419083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 191 (v := 103894658668358013060171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 107 (v := 108617025151227658273867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 144 (v := 113339391634097303487563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 10 (v := 118061758116966948701259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 21 (v := 122784124599836593914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 129 (v := 127506491082706239128651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 110 (v := 141673590531315174769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 189 (v := 146395957014184819983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 132 (v := 151118323497054465197131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 83 (v := 152298915117771876500555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 41 (v := 153479506738489287803979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 4 (v := 154660098359206699107403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 126 (v := 160563056462793755624523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 131 (v := 161743648083511166927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 112 (v := 162924239704228578231371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 0 (v := 164104831324945989534795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 39 (v := 179452522394272336479307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 51 (v := 180633114014989747782731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 157 (v := 181813705635707159086155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 78 (v := 182994297256424570389579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 48 (v := 188897255360011626906699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 27 (v := 191258438601446449513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 2 (v := 198341988325750917334091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 18 (v := 200703171567185739940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 100 (v := 217231454257229498188875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 22 (v := 219592637498664320795723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 14 (v := 226676187222968788616267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 40 (v := 236120920188708079043659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 156 (v := 255010386120186659898443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 158 (v := 264455119085925950325835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 110 (v := 273899852051665240753227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 15 (v := 292789317983143821608011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2596045225818358859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2596045225818358859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2596045225818358859 keys moves eq walked)
end FjordLeaf3x9
namespace FjordLeaf3x10
def keys : List Nat := [2884275601970070603, 1183475896319381374027, 2364067517036792677451, 4725250758471615284299, 5905842379189026587723, 7086433999906437891147, 9447617241341260497995, 10628208862058671801419, 11808800482776083104843, 14169983724210905711691, 16531166965645728318539, 28337083172819841352779, 29517674793537252656203, 30698266414254663959627, 33059449655689486566475, 35420632897124309173323, 37781816138559131780171, 40142999379993954387019, 42504182621428776993867, 44865365862863599600715, 47226549104298422207563, 49587732345733244814411, 51948915587168067421259, 54310098828602890028107, 66116015035777003062347, 68477198277211825669195, 70838381518646648276043, 73199564760081470882891, 75560748001516293489739, 80283114484385938703435, 85005480967255583917131, 89727847450125229130827, 103894946898734164771915, 108617313381603809985611, 113339679864473455199307, 118062046347343100413003, 122784412830212745626699, 127506779313082390840395, 141673878761691326481483, 146396245244560971695179, 151118611727430616908875, 153479794968865439515723, 160563344693169907336267, 162924527934604729943115, 179452810624648488191051, 181813993866083310797899, 188897543590387778618443, 191258726831822601225291, 198342276556127069045835, 200703459797561891652683, 217231742487605649900619, 219592925729040472507467, 226676475453344940328011, 236121208419084230755403, 255010674350562811610187, 264455407316302102037579, 273900140282041392464971, 292789606213519973319755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 23 (v := 2884275601970070603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 58 (v := 1183475896319381374027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 135 (v := 2364067517036792677451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 75 (v := 4725250758471615284299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 90 (v := 5905842379189026587723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 159 (v := 7086433999906437891147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 176 (v := 9447617241341260497995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 4 (v := 10628208862058671801419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 148 (v := 11808800482776083104843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 169 (v := 14169983724210905711691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 68 (v := 16531166965645728318539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 25 (v := 28337083172819841352779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 56 (v := 29517674793537252656203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 15 (v := 30698266414254663959627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 180 (v := 33059449655689486566475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 133 (v := 35420632897124309173323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 62 (v := 37781816138559131780171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 165 (v := 40142999379993954387019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 26 (v := 42504182621428776993867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 33 (v := 44865365862863599600715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 112 (v := 47226549104298422207563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 53 (v := 49587732345733244814411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 24 (v := 51948915587168067421259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 17 (v := 54310098828602890028107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 51 (v := 66116015035777003062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 164 (v := 68477198277211825669195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 54 (v := 70838381518646648276043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 128 (v := 73199564760081470882891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 114 (v := 75560748001516293489739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 92 (v := 80283114484385938703435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 48 (v := 85005480967255583917131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 20 (v := 89727847450125229130827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 9 (v := 103894946898734164771915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 114 (v := 108617313381603809985611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 153 (v := 113339679864473455199307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 16 (v := 118062046347343100413003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 27 (v := 122784412830212745626699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 133 (v := 127506779313082390840395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 116 (v := 141673878761691326481483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 2 (v := 146396245244560971695179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 146 (v := 151118611727430616908875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 54 (v := 153479794968865439515723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 139 (v := 160563344693169907336267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 124 (v := 162924527934604729943115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 51 (v := 179452810624648488191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 167 (v := 181813993866083310797899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 58 (v := 188897543590387778618443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 35 (v := 191258726831822601225291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 11 (v := 198342276556127069045835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 26 (v := 200703459797561891652683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 107 (v := 217231742487605649900619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 27 (v := 219592925729040472507467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 26 (v := 226676475453344940328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 51 (v := 236121208419084230755403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 166 (v := 255010674350562811610187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 166 (v := 264455407316302102037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 116 (v := 273900140282041392464971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 21 (v := 292789606213519973319755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2884275601970070603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2884275601970070603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2884275601970070603 keys moves eq walked)
end FjordLeaf3x10
