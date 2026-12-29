import Batch011
import Batch013
import Batch017
import Batch025
import Batch028
import Batch044
import Batch046
import Batch053
import Batch056
import Batch061
import Batch062
import Batch069
import Batch070
import Batch099
import Batch101
import Batch104
import Batch105
import Batch109
import Batch118
import Batch119
import Batch125
import Batch135
import Batch140
import Batch144
import Batch147
import Batch158
import Batch159
import Batch216
import Batch217
import Batch220
import Batch223
import Batch227
import Batch239
import Batch241
import Batch258
import Batch259
import Batch278
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group21
import Group22
import Group23
import Group25
import Group26
import Group28
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x24
def keys : List Nat := [56782159673689146443, 647077970032394798155, 1237373780391100449867, 2417965401108511753291, 3008261211467217405003, 3598557021825923056715, 4779148642543334360139, 5369444452902040011851, 5959740263260745663563, 7140331883978156966987, 9501515125412979573835, 10682106746130390877259, 11862698366847802180683, 13043289987565213484107, 14223881608282624787531, 15404473229000036090955, 16585064849717447394379, 28390981056891560428619, 29571572677608971732043, 30752164298326383035467, 31932755919043794338891, 33113347539761205642315, 34293939160478616945739, 35474530781196028249163, 37835714022630850856011, 38426009832989556507723, 40196897264065673462859, 40787193074424379114571, 42558080505500496069707, 43148376315859201721419, 44919263746935318676555, 47280446988370141283403, 49641630229804963890251, 52002813471239786497099, 54363996712674609103947, 66169912919848722138187, 68531096161283544745035, 70892279402718367351883, 73253462644153189958731, 113393577748545174275147, 113983873558903879926859, 115754760989979996881995, 116345056800338702533707, 118115944231414819488843, 118706240041773525140555, 120477127472849642095691, 122838310714284464702539, 125199493955719287309387, 127560677197154109916235, 129921860438588932523083, 141727776645763045557323, 144088959887197868164171, 146450143128632690771019, 151172509611502335984715, 152353101232219747288139, 155894876094371981198411, 157075467715089392501835, 160617242577241626412107, 161797834197959037715531, 165339609060111271625803, 166520200680828682929227, 179506708508720207266891, 180687300129437618570315, 184229074991589852480587, 185409666612307263784011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 76 (v := 56782159673689146443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 7 (v := 647077970032394798155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 77 (v := 1237373780391100449867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 60 (v := 2417965401108511753291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 78 (v := 3008261211467217405003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 38 (v := 3598557021825923056715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 1 (v := 4779148642543334360139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 10 (v := 5369444452902040011851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 58 (v := 5959740263260745663563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 21 (v := 7140331883978156966987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 25 (v := 9501515125412979573835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 63 (v := 10682106746130390877259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 13 (v := 11862698366847802180683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 42 (v := 13043289987565213484107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 70 (v := 14223881608282624787531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 88 (v := 15404473229000036090955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 17 (v := 16585064849717447394379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 34 (v := 28390981056891560428619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 55 (v := 29571572677608971732043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 85 (v := 30752164298326383035467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 5 (v := 31932755919043794338891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 22 (v := 33113347539761205642315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 33 (v := 34293939160478616945739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 50 (v := 35474530781196028249163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 20 (v := 37835714022630850856011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 37 (v := 38426009832989556507723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 93 (v := 40196897264065673462859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 4 (v := 40787193074424379114571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 58 (v := 42558080505500496069707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 65 (v := 43148376315859201721419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 9 (v := 44919263746935318676555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 53 (v := 47280446988370141283403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 87 (v := 49641630229804963890251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 9 (v := 52002813471239786497099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 22 (v := 54363996712674609103947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 2 (v := 66169912919848722138187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 13 (v := 68531096161283544745035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 24 (v := 70892279402718367351883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 35 (v := 73253462644153189958731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 86 (v := 113393577748545174275147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 92 (v := 113983873558903879926859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 7 (v := 115754760989979996881995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 8 (v := 116345056800338702533707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 35 (v := 118115944231414819488843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 38 (v := 118706240041773525140555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 43 (v := 120477127472849642095691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 56 (v := 122838310714284464702539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 63 (v := 125199493955719287309387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 67 (v := 127560677197154109916235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 70 (v := 129921860438588932523083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 84 (v := 141727776645763045557323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 87 (v := 144088959887197868164171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 90 (v := 146450143128632690771019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 53 (v := 151172509611502335984715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 93 (v := 152353101232219747288139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 4 (v := 155894876094371981198411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 34 (v := 157075467715089392501835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 10 (v := 160617242577241626412107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 24 (v := 161797834197959037715531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 65 (v := 165339609060111271625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 73 (v := 166520200680828682929227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 17 (v := 179506708508720207266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 25 (v := 180687300129437618570315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 42 (v := 184229074991589852480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 45 (v := 185409666612307263784011) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 9), (8, 10), (11, 12)]), (120, [(11, 12)]), (240, [(3, 4), (7, 9), (8, 10), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1056, [(9, 10)]), (1064, [(9, 10)]), (1088, [(9, 10)]), (1096, [(9, 10)]), (1120, [(9, 10)]), (1128, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1640, [(11, 12)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)])]
theorem walked : RowMask.check 56782159673689146443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 56782159673689146443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 56782159673689146443 keys moves eq walked)
end CedarLeaf5x24
namespace CedarLeaf5x25
def keys : List Nat := [59088002682902840395, 649383813041608492107, 1239679623400314143819, 2420271244117725447243, 3010567054476431098955, 3600862864835136750667, 7142637726987370660939, 7732933537346076312651, 8323229347704781964363, 9503820968422193267787, 10684412589139604571211, 11865004209857015874635, 13045595830574427178059, 16587370692726661088331, 17767962313444072391755, 28393286899900774122571, 29573878520618185425995, 30754470141335596729419, 31935061762053008032843, 35476836624205241943115, 37838019865640064549963, 38428315675998770201675, 40199203107074887156811, 40789498917433592808523, 44921569589944532370507, 45511865400303238022219, 47282752831379354977355, 49643936072814177584203, 54366302555683822797899, 66172218762857935832139, 68533402004292758438987, 113395883591554387969099, 113986179401913093620811, 115757066832989210575947, 116347362643347916227659, 120479433315858855789643, 122840616557293678396491, 125201799798728501003339, 141730082488772259251275, 151174815454511549678667, 152355407075228960982091, 160619548420250840106059, 161800140040968251409483, 179509014351729420960843, 180689605972446832264267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 75 (v := 59088002682902840395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 17 (v := 649383813041608492107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 188 (v := 1239679623400314143819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 39 (v := 2420271244117725447243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 175 (v := 3010567054476431098955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 112 (v := 3600862864835136750667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 75 (v := 7142637726987370660939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 149 (v := 7732933537346076312651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 71 (v := 8323229347704781964363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 180 (v := 9503820968422193267787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 163 (v := 10684412589139604571211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 90 (v := 11865004209857015874635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 171 (v := 13045595830574427178059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 154 (v := 16587370692726661088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 98 (v := 17767962313444072391755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 131 (v := 28393286899900774122571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 77 (v := 29573878520618185425995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 68 (v := 30754470141335596729419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 45 (v := 31935061762053008032843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 91 (v := 35476836624205241943115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 122 (v := 37838019865640064549963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 138 (v := 38428315675998770201675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 34 (v := 40199203107074887156811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 91 (v := 40789498917433592808523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 6 (v := 44921569589944532370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 35 (v := 45511865400303238022219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 178 (v := 47282752831379354977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 72 (v := 49643936072814177584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 160 (v := 54366302555683822797899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 46 (v := 66172218762857935832139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 150 (v := 68533402004292758438987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 32 (v := 113395883591554387969099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 109 (v := 113986179401913093620811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 76 (v := 115757066832989210575947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 82 (v := 116347362643347916227659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 130 (v := 120479433315858855789643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 7 (v := 122840616557293678396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 86 (v := 125201799798728501003339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 106 (v := 141730082488772259251275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 100 (v := 151174815454511549678667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 90 (v := 152355407075228960982091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 73 (v := 160619548420250840106059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 22 (v := 161800140040968251409483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 16 (v := 179509014351729420960843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 94 (v := 180689605972446832264267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (576, [(5, 6)]), (584, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1056, [(9, 10)]), (1064, [(9, 10)]), (1088, [(9, 10)]), (1096, [(9, 10)]), (1120, [(9, 10)]), (1128, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1600, [(5, 6)]), (1608, [(5, 6)]), (1728, [(5, 6)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)])]
theorem walked : RowMask.check 59088002682902840395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 59088002682902840395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 59088002682902840395 keys moves eq walked)
end CedarLeaf5x25
