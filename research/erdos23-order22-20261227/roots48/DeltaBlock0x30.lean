import Batch005
import Batch006
import Batch007
import Batch008
import Batch009
import Batch016
import Batch017
import Batch022
import Batch024
import Batch027
import Batch032
import Batch033
import Batch034
import Batch038
import Batch042
import Batch043
import Batch045
import Batch051
import Batch052
import Batch060
import Batch065
import Batch069
import Batch074
import Batch075
import Batch076
import Batch080
import Batch083
import Batch084
import Batch085
import Batch088
import Batch089
import Batch091
import Batch092
import Batch093
import Batch097
import Batch098
import Batch103
import Batch114
import Batch116
import Batch129
import Batch130
import Batch139
import Batch146
import Batch166
import Batch167
import Batch168
import Batch169
import Batch173
import Batch180
import Batch181
import Batch182
import Batch184
import Batch197
import Batch198
import Batch200
import Batch203
import Batch204
import Batch213
import Batch214
import Batch215
import Batch219
import Batch234
import Batch235
import Batch236
import Batch237
import Batch240
import Batch243
import Batch244
import Batch245
import Batch248
import Batch249
import Batch250
import Batch251
import Batch252
import Batch253
import Batch256
import Batch257
import Batch260
import Batch262
import Batch263
import Batch267
import Batch268
import Batch271
import Batch273
import Batch274
import Batch277
import Batch279
import Batch285
import Batch291
import Batch295
import Batch297
import Batch306
import Batch307
import Batch308
import Batch311
import Batch312
import Batch318
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x23
def keys : List Nat := [14129220848078750795, 1194720841565490054219, 2375312462282901357643, 3555904083000312661067, 4736495703717723964491, 5917087324435135267915, 7097678945152546571339, 8278270565869957874763, 18903595152326659605579, 20084186773044070909003, 21264778393761482212427, 22445370014478893515851, 23625961635196304819275, 24806553255913716122699, 25987144876631127426123, 37793061083805240460363, 42515427566674885674059, 75571992946762402169931, 76752584567479813473355, 80294359429632047383627, 81474951050349458687051, 94461458878240983024715, 95642050498958394328139, 99183825361110628238411, 100364416981828039541835, 113350924809719563879499, 118073291292589209093195, 151129856672676725589067, 152310448293394136892491, 153491039914111548195915, 154671631534828959499339, 155852223155546370802763, 157032814776263782106187, 158213406396981193409611, 159393998017698604713035, 188908788535633887298635, 193631155018503532512331, 226687720398591049008203, 227868312019308460311627, 231410086881460694221899, 264466652261548210717771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 177 (v := 14129220848078750795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 6 (v := 1194720841565490054219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 47 (v := 2375312462282901357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 129 (v := 3555904083000312661067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 140 (v := 4736495703717723964491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 107 (v := 5917087324435135267915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 107 (v := 7097678945152546571339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 162 (v := 8278270565869957874763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 137 (v := 18903595152326659605579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 50 (v := 20084186773044070909003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 128 (v := 21264778393761482212427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 183 (v := 22445370014478893515851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 115 (v := 23625961635196304819275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 40 (v := 24806553255913716122699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 167 (v := 25987144876631127426123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 114 (v := 37793061083805240460363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 28 (v := 42515427566674885674059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 135 (v := 75571992946762402169931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 41 (v := 76752584567479813473355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 90 (v := 80294359429632047383627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 46 (v := 81474951050349458687051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 103 (v := 94461458878240983024715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 73 (v := 95642050498958394328139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 92 (v := 99183825361110628238411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 165 (v := 100364416981828039541835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 186 (v := 113350924809719563879499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 38 (v := 118073291292589209093195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 72 (v := 151129856672676725589067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 178 (v := 152310448293394136892491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 55 (v := 153491039914111548195915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 48 (v := 154671631534828959499339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 11 (v := 155852223155546370802763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 104 (v := 157032814776263782106187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 168 (v := 158213406396981193409611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 6 (v := 159393998017698604713035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 80 (v := 188908788535633887298635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 60 (v := 193631155018503532512331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 33 (v := 226687720398591049008203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 185 (v := 227868312019308460311627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 173 (v := 231410086881460694221899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 141 (v := 264466652261548210717771) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(368, [(3, 4), (6, 7), (10, 12), (11, 12)]), (3152, [(0, 7), (3, 11), (5, 10), (6, 8), (9, 12), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 14129220848078750795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14129220848078750795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14129220848078750795 keys moves eq walked)
end DeltaLeaf0x23
namespace DeltaLeaf0x24
def keys : List Nat := [14993911976533886027, 2376177153411356492875, 4737360394846179099723, 18904459843455114740811, 21265643084889937347659, 23626826326324759954507, 37793925774933695595595, 42516292257803340809291, 75572857637890857305163, 80295224120760502518859, 94462323569369438159947, 99184690052239083373643, 113351789500848019014731, 118074155983717664228427, 151130721363805180724299, 155853087846674825937995, 188909653226762342433867, 193632019709631987647563, 226688585089719504143435, 231410951572589149357131, 264467516952676665853003, 269189883435546311066699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 22 (v := 14993911976533886027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 84 (v := 2376177153411356492875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 173 (v := 4737360394846179099723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 153 (v := 18904459843455114740811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 143 (v := 21265643084889937347659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 125 (v := 23626826326324759954507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 147 (v := 37793925774933695595595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 55 (v := 42516292257803340809291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 167 (v := 75572857637890857305163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 119 (v := 80295224120760502518859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 116 (v := 94462323569369438159947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 100 (v := 99184690052239083373643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 18 (v := 113351789500848019014731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 57 (v := 118074155983717664228427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 108 (v := 151130721363805180724299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 44 (v := 155853087846674825937995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 110 (v := 188909653226762342433867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 83 (v := 193632019709631987647563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 62 (v := 226688585089719504143435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 7 (v := 231410951572589149357131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 158 (v := 264467516952676665853003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 16 (v := 269189883435546311066699) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)])]
theorem walked : RowMask.check 14993911976533886027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14993911976533886027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14993911976533886027 keys moves eq walked)
end DeltaLeaf0x24
namespace DeltaLeaf0x25
def keys : List Nat := [18452676490354426955, 75576316402404677846091, 151134180128319001265227, 226692043854233324684363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 128 (v := 18452676490354426955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 55 (v := 75576316402404677846091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 7 (v := 151134180128319001265227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 132 (v := 226692043854233324684363) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18452676490354426955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18452676490354426955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18452676490354426955 keys moves eq walked)
end DeltaLeaf0x25
namespace DeltaLeaf0x26
def keys : List Nat := [20758519499568120907, 4743125002369213334603, 9465491485238858548299, 18910224450978148975691, 28354957416717439403083, 75578622245413891540043, 80300988728283536753739, 94468088176892472394827, 151136485971328214959179, 160581218937067505386571, 170025951902806795813963, 179470684868546086241355, 226694349697242538378315, 245583815628721119233099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 75 (v := 20758519499568120907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 126 (v := 4743125002369213334603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 67 (v := 9465491485238858548299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 72 (v := 18910224450978148975691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 120 (v := 28354957416717439403083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 184 (v := 75578622245413891540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 48 (v := 80300988728283536753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 183 (v := 94468088176892472394827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 141 (v := 151136485971328214959179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 148 (v := 160581218937067505386571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 127 (v := 170025951902806795813963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 36 (v := 179470684868546086241355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 60 (v := 226694349697242538378315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 97 (v := 245583815628721119233099) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 20758519499568120907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20758519499568120907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20758519499568120907 keys moves eq walked)
end DeltaLeaf0x26
namespace DeltaLeaf0x27
def keys : List Nat := [23064362508781814859, 18912530293987362669643, 75580928088423105233995, 94470394019901686088779, 151138791814337428653131, 170028257745816009507915, 226696655540251752072267, 245586121471730332927051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 162 (v := 23064362508781814859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 141 (v := 18912530293987362669643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 76 (v := 75580928088423105233995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 32 (v := 94470394019901686088779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 31 (v := 151138791814337428653131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 191 (v := 170028257745816009507915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 140 (v := 226696655540251752072267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 134 (v := 245586121471730332927051) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23064362508781814859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23064362508781814859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23064362508781814859 keys moves eq walked)
end DeltaLeaf0x27
namespace DeltaLeaf0x28
def keys : List Nat := [25370205517995508811, 4747736688387640722507, 18914836136996576363595, 75583233931432318927947, 80305600414301964141643, 94472699862910899782731, 151141097657346642347083, 170030563588825223201867, 226698961383260965766219, 245588427314739546621003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 39 (v := 25370205517995508811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 39 (v := 4747736688387640722507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 17 (v := 18914836136996576363595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 130 (v := 75583233931432318927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 139 (v := 80305600414301964141643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 69 (v := 94472699862910899782731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 93 (v := 151141097657346642347083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 60 (v := 170030563588825223201867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 186 (v := 226698961383260965766219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 161 (v := 245588427314739546621003) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 25370205517995508811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25370205517995508811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25370205517995508811 keys moves eq walked)
end DeltaLeaf0x28
namespace DeltaLeaf0x29
def keys : List Nat := [36899420564063978571, 75594763146478387397707, 151152626872392710816843]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 177 (v := 36899420564063978571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 62 (v := 75594763146478387397707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 30 (v := 151152626872392710816843) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36899420564063978571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36899420564063978571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36899420564063978571 keys moves eq walked)
end DeltaLeaf0x29
namespace DeltaLeaf0x30
def keys : List Nat := [37475881316367402059, 1218067502033778705483, 2398659122751190008907, 4759842364186012615755, 7121025605620835222603, 9482208847055657829451, 11843392088490480436299, 14204575329925303043147, 16565758571360125649995, 18926941812794948256843, 21288125054229770863691, 23649308295664593470539, 26010491537099416077387, 28371674778534238684235, 30732858019969061291083, 37816407744273529111627, 42538774227143174325323, 47261140710012819539019, 51983507192882464752715, 75595339607230690821195, 76775931227948102124619, 80317706090100336034891, 94484805538709271675979, 99207172021578916889675, 113374271470187852530763, 118096637953057497744459, 151153203333145014240331, 153514386574579836847179, 155875569816014659454027, 158236753057449482060875, 160597936298884304667723, 162959119540319127274571, 165320302781753949881419, 167681486023188772488267, 170042669264623595095115, 172403852506058417701963, 174765035747493240308811, 177126218988928062915659, 179487402230362885522507, 181848585471797708129355, 188932135196102175949899, 193654501678971821163595, 198376868161841466377291, 203099234644711111590987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 31 (v := 37475881316367402059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 35 (v := 1218067502033778705483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 14 (v := 2398659122751190008907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 125 (v := 4759842364186012615755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 130 (v := 7121025605620835222603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 93 (v := 9482208847055657829451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 142 (v := 11843392088490480436299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 165 (v := 14204575329925303043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 108 (v := 16565758571360125649995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 117 (v := 18926941812794948256843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 116 (v := 21288125054229770863691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 102 (v := 23649308295664593470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 47 (v := 26010491537099416077387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 101 (v := 28371674778534238684235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 180 (v := 30732858019969061291083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 183 (v := 37816407744273529111627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 114 (v := 42538774227143174325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 190 (v := 47261140710012819539019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 60 (v := 51983507192882464752715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 89 (v := 75595339607230690821195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 150 (v := 76775931227948102124619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 25 (v := 80317706090100336034891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 132 (v := 94484805538709271675979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 24 (v := 99207172021578916889675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 16 (v := 113374271470187852530763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 156 (v := 118096637953057497744459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 76 (v := 151153203333145014240331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 6 (v := 153514386574579836847179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 30 (v := 155875569816014659454027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 66 (v := 158236753057449482060875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 73 (v := 160597936298884304667723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 103 (v := 162959119540319127274571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 131 (v := 165320302781753949881419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 168 (v := 167681486023188772488267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 92 (v := 170042669264623595095115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 76 (v := 172403852506058417701963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 115 (v := 174765035747493240308811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 159 (v := 177126218988928062915659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 99 (v := 179487402230362885522507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 35 (v := 181848585471797708129355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 191 (v := 188932135196102175949899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 117 (v := 193654501678971821163595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 45 (v := 198376868161841466377291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 34 (v := 203099234644711111590987) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 37475881316367402059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37475881316367402059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37475881316367402059 keys moves eq walked)
end DeltaLeaf0x30
