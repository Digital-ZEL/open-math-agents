import Batch009
import Batch010
import Batch013
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch035
import Batch036
import Batch039
import Batch043
import Batch044
import Batch046
import Batch053
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch070
import Batch077
import Batch080
import Batch084
import Batch089
import Batch098
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch117
import Batch119
import Batch124
import Batch125
import Batch130
import Batch131
import Batch134
import Batch135
import Batch140
import Batch144
import Batch146
import Batch147
import Batch150
import Batch152
import Batch154
import Batch158
import Batch159
import Batch161
import Batch162
import Batch169
import Batch170
import Batch171
import Batch173
import Batch174
import Batch182
import Batch183
import Batch184
import Batch189
import Batch191
import Batch194
import Batch199
import Batch200
import Batch204
import Batch207
import Batch208
import Batch210
import Batch215
import Batch216
import Batch219
import Batch220
import Batch222
import Batch224
import Batch225
import Batch227
import Batch228
import Batch238
import Batch244
import Batch249
import Batch257
import Batch260
import Batch269
import Batch271
import Batch273
import Batch277
import Batch279
import Batch286
import Batch289
import Batch291
import Batch295
import Batch296
import Batch298
import Batch299
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x34
def keys : List Nat := [40065360806843286603, 630361171165548938315, 1220656981524254590027, 1810952791882960241739, 2401248602241665893451, 2991544412600371545163, 3581840222959077196875, 4762431843676488500299, 5352727654035194152011, 5943023464393899803723, 6533319274752605455435, 7123615085111311107147, 7713910895470016758859, 8304206705828722410571, 9484798326546133713995, 10665389947263545017419, 11845981567980956320843, 13026573188698367624267, 14207164809415778927691, 15387756430133190231115, 16568348050850601534539, 17748939671568012837963, 28374264258024714568779, 29554855878742125872203, 30735447499459537175627, 31916039120176948479051, 33096630740894359782475, 34277222361611771085899, 35457813982329182389323, 36638405603046593692747, 37818997223764004996171, 38409293034122710647883, 40180180465198827603019, 40770476275557533254731, 42541363706633650209867, 43131659516992355861579, 44902546948068472816715, 45492842758427178468427, 47263730189503295423563, 49624913430938118030411, 51986096672372940637259, 54347279913807763244107, 66153196120981876278347, 68514379362416698885195, 70875562603851521492043, 73236745845286344098891, 75597929086721166705739, 76188224897079872357451, 76778520707438578009163, 77368816517797283660875, 80320295569590811919435, 80910591379949517571147, 81500887190308223222859, 82091183000666928874571, 85042662052460457133131, 86223253673177868436555, 89765028535330102346827, 90945620156047513650251, 103932127983939037987915, 105112719604656449291339, 108654494466808683201611, 109835086087526094505035, 113376860949678328415307, 113967156760037034067019, 118099227432547973629003, 118689523242906679280715, 122821593915417618842699, 127543960398287264056395, 141711059846896199697483, 146433426329765844911179, 151155792812635490124875, 153516976054070312731723, 160600525778374780552267, 162961709019809603159115, 179489991709853361407051, 181851174951288184013899, 188934724675592651834443, 191295907917027474441291, 198379457641331942261835, 200740640882766764868683, 217268923572810523116619, 219630106814245345723467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 164 (v := 40065360806843286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 2 (v := 630361171165548938315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 105 (v := 1220656981524254590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 63 (v := 1810952791882960241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 101 (v := 2401248602241665893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 172 (v := 2991544412600371545163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 86 (v := 3581840222959077196875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 53 (v := 4762431843676488500299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 133 (v := 5352727654035194152011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 85 (v := 5943023464393899803723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 160 (v := 6533319274752605455435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 190 (v := 7123615085111311107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 147 (v := 7713910895470016758859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 56 (v := 8304206705828722410571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 2 (v := 9484798326546133713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 117 (v := 10665389947263545017419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 2 (v := 11845981567980956320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 156 (v := 13026573188698367624267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 20 (v := 14207164809415778927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 115 (v := 15387756430133190231115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 129 (v := 16568348050850601534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 92 (v := 17748939671568012837963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 184 (v := 28374264258024714568779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 46 (v := 29554855878742125872203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 14 (v := 30735447499459537175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 35 (v := 31916039120176948479051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 49 (v := 33096630740894359782475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 35 (v := 34277222361611771085899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 80 (v := 35457813982329182389323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 162 (v := 36638405603046593692747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 96 (v := 37818997223764004996171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 129 (v := 38409293034122710647883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 169 (v := 40180180465198827603019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 89 (v := 40770476275557533254731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 180 (v := 42541363706633650209867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 158 (v := 43131659516992355861579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 174 (v := 44902546948068472816715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 34 (v := 45492842758427178468427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 60 (v := 47263730189503295423563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 31 (v := 49624913430938118030411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 75 (v := 51986096672372940637259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 147 (v := 54347279913807763244107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 6 (v := 66153196120981876278347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 136 (v := 68514379362416698885195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 41 (v := 70875562603851521492043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 19 (v := 73236745845286344098891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 172 (v := 75597929086721166705739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 100 (v := 76188224897079872357451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 191 (v := 76778520707438578009163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 72 (v := 77368816517797283660875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 96 (v := 80320295569590811919435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 44 (v := 80910591379949517571147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 124 (v := 81500887190308223222859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 157 (v := 82091183000666928874571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 155 (v := 85042662052460457133131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 76 (v := 86223253673177868436555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 42 (v := 89765028535330102346827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 116 (v := 90945620156047513650251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 152 (v := 103932127983939037987915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 126 (v := 105112719604656449291339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 91 (v := 108654494466808683201611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 144 (v := 109835086087526094505035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 78 (v := 113376860949678328415307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 102 (v := 113967156760037034067019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 187 (v := 118099227432547973629003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 78 (v := 118689523242906679280715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 133 (v := 122821593915417618842699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 54 (v := 127543960398287264056395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 80 (v := 141711059846896199697483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 108 (v := 146433426329765844911179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 14 (v := 151155792812635490124875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 64 (v := 153516976054070312731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 166 (v := 160600525778374780552267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 142 (v := 162961709019809603159115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 171 (v := 179489991709853361407051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 53 (v := 181851174951288184013899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 100 (v := 188934724675592651834443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 19 (v := 191295907917027474441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 100 (v := 198379457641331942261835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 104 (v := 200740640882766764868683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 178 (v := 217268923572810523116619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 48 (v := 219630106814245345723467) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)])]
theorem walked : RowMask.check 40065360806843286603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40065360806843286603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40065360806843286603 keys moves eq walked)
end FjordLeaf1x34
namespace FjordLeaf1x35
def keys : List Nat := [42082973439905268811, 1222674594157316572235, 2403266214874727875659, 4764449456309550482507, 9486815939179195696203, 10667407559896606999627, 11847999180614018303051, 14209182422048840909899, 18931548904918486123595, 20112140525635897427019, 21292732146353308730443, 23653915387788131337291, 28376281870657776550987, 33098648353527421764683, 37821014836397066978379, 40182198077831889585227, 42543381319266712192075, 47265747802136357405771, 49626931043571180012619, 51988114285006002619467, 56710480767875647833163, 59071664009310470440011, 61432847250745293046859, 66155213733614938260555, 70877580216484583474251, 75599946699354228687947, 76780538320071639991371, 80322313182223873901643, 85044679665093519115339, 86225271285810930418763, 89767046147963164329035, 94489412630832809542731, 95670004251550220846155, 99211779113702454756427, 103934145596572099970123, 108656512079441745183819, 113378878562311390397515, 118101245045181035611211, 122823611528050680824907, 127545978010920326038603, 132268344493789971252299, 136990710976659616465995, 141713077459529261679691, 146435443942398906893387, 151157810425268552107083, 153518993666703374713931, 155880176908138197320779, 170047276356747132961867, 172408459598181955568715, 174769642839616778175563, 188936742288225713816651, 191297925529660536423499, 193659108771095359030347, 207826208219704294671435, 210187391461139117278283, 212548574702573939885131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 23 (v := 42082973439905268811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 121 (v := 1222674594157316572235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 128 (v := 2403266214874727875659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 82 (v := 4764449456309550482507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 42 (v := 9486815939179195696203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 127 (v := 10667407559896606999627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 23 (v := 11847999180614018303051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 30 (v := 14209182422048840909899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 68 (v := 18931548904918486123595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 179 (v := 20112140525635897427019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 167 (v := 21292732146353308730443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 175 (v := 23653915387788131337291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 14 (v := 28376281870657776550987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 56 (v := 33098648353527421764683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 132 (v := 37821014836397066978379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 178 (v := 40182198077831889585227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 5 (v := 42543381319266712192075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 75 (v := 47265747802136357405771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 37 (v := 49626931043571180012619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 78 (v := 51988114285006002619467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 103 (v := 56710480767875647833163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 157 (v := 59071664009310470440011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 86 (v := 61432847250745293046859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 11 (v := 66155213733614938260555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 45 (v := 70877580216484583474251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 25 (v := 75599946699354228687947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 12 (v := 76780538320071639991371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 119 (v := 80322313182223873901643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 185 (v := 85044679665093519115339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 84 (v := 86225271285810930418763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 48 (v := 89767046147963164329035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 15 (v := 94489412630832809542731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 136 (v := 95670004251550220846155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 53 (v := 99211779113702454756427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 165 (v := 103934145596572099970123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 95 (v := 108656512079441745183819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 106 (v := 113378878562311390397515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 3 (v := 118101245045181035611211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 144 (v := 122823611528050680824907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 56 (v := 127545978010920326038603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 24 (v := 132268344493789971252299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 191 (v := 136990710976659616465995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 84 (v := 141713077459529261679691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 112 (v := 146435443942398906893387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 63 (v := 151157810425268552107083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 70 (v := 153518993666703374713931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 89 (v := 155880176908138197320779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 39 (v := 170047276356747132961867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 110 (v := 172408459598181955568715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 154 (v := 174769642839616778175563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 133 (v := 188936742288225713816651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 23 (v := 191297925529660536423499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 157 (v := 193659108771095359030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 149 (v := 207826208219704294671435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 56 (v := 210187391461139117278283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 151 (v := 212548574702573939885131) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (864, [(4, 5), (9, 10), (11, 12)]), (928, [(4, 5), (9, 10), (11, 12)]), (992, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1232, [(11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2400, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)]), (2912, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 42082973439905268811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42082973439905268811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42082973439905268811 keys moves eq walked)
end FjordLeaf1x35
