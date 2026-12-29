import Batch007
import Batch008
import Batch012
import Batch016
import Batch023
import Batch025
import Batch028
import Batch033
import Batch034
import Batch036
import Batch038
import Batch043
import Batch044
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch075
import Batch084
import Batch089
import Batch097
import Batch101
import Batch103
import Batch105
import Batch106
import Batch108
import Batch109
import Batch116
import Batch119
import Batch124
import Batch125
import Batch130
import Batch131
import Batch134
import Batch135
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch152
import Batch154
import Batch157
import Batch159
import Batch160
import Batch162
import Batch168
import Batch171
import Batch181
import Batch183
import Batch189
import Batch193
import Batch198
import Batch203
import Batch207
import Batch210
import Batch214
import Batch216
import Batch219
import Batch220
import Batch222
import Batch224
import Batch225
import Batch227
import Batch228
import Batch236
import Batch241
import Batch248
import Batch257
import Batch258
import Batch267
import Batch268
import Batch273
import Batch277
import Batch278
import Batch307
import Batch312
import Batch315
import Batch318
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x45
def keys : List Nat := [22195499697902224459, 612491310056607876171, 1202787120415313527883, 2383378741132724831307, 2973674551491430483019, 3563970361850136134731, 4744561982567547438155, 5334857792926253089867, 5925153603284958741579, 7105745224002370045003, 7696041034361075696715, 8286336844719781348427, 9466928465437192651851, 10647520086154603955275, 11828111706872015258699, 13008703327589426562123, 14189294948306837865547, 15369886569024249168971, 16550478189741660472395, 17731069810459071775819, 28356394396915773506635, 29536986017633184810059, 30717577638350596113483, 31898169259068007416907, 33078760879785418720331, 34259352500502830023755, 35439944121220241327179, 36620535741937652630603, 37801127362655063934027, 38391423173013769585739, 40162310604089886540875, 40752606414448592192587, 42523493845524709147723, 43113789655883414799435, 44884677086959531754571, 45474972897318237406283, 47245860328394354361419, 49607043569829176968267, 51968226811263999575115, 54329410052698822181963, 66135326259872935216203, 68496509501307757823051, 70857692742742580429899, 73218875984177403036747, 75580059225612225643595, 76170355035970931295307, 80302425708481870857291, 80892721518840576509003, 85024792191351516070987, 89747158674221161284683, 103914258122830096925771, 108636624605699742139467, 113358991088569387353163, 113949286898928093004875, 118081357571439032566859, 118671653381797738218571, 122803724054308677780555, 127526090537178322994251, 141693189985787258635339, 146415556468656903849035, 151137922951526549062731, 152318514572243960366155, 160582655917265839490123, 161763247537983250793547, 179472121848744420344907, 180652713469461831648331, 226695786677440872481867, 236140519643180162909259, 255029985574658743764043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 140 (v := 22195499697902224459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 148 (v := 612491310056607876171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 149 (v := 1202787120415313527883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 77 (v := 2383378741132724831307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 155 (v := 2973674551491430483019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 20 (v := 3563970361850136134731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 181 (v := 4744561982567547438155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 118 (v := 5334857792926253089867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 189 (v := 5925153603284958741579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 53 (v := 7105745224002370045003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 138 (v := 7696041034361075696715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 16 (v := 8286336844719781348427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 128 (v := 9466928465437192651851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 55 (v := 10647520086154603955275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 54 (v := 11828111706872015258699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 121 (v := 13008703327589426562123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 96 (v := 14189294948306837865547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 89 (v := 15369886569024249168971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 68 (v := 16550478189741660472395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 78 (v := 17731069810459071775819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 168 (v := 28356394396915773506635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 2 (v := 29536986017633184810059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 121 (v := 30717577638350596113483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 11 (v := 31898169259068007416907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 162 (v := 33078760879785418720331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 13 (v := 34259352500502830023755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 51 (v := 35439944121220241327179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 150 (v := 36620535741937652630603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 7 (v := 37801127362655063934027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 103 (v := 38391423173013769585739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 37 (v := 40162310604089886540875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 79 (v := 40752606414448592192587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 17 (v := 42523493845524709147723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 150 (v := 43113789655883414799435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 97 (v := 44884677086959531754571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 31 (v := 45474972897318237406283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 79 (v := 47245860328394354361419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 136 (v := 49607043569829176968267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 14 (v := 51968226811263999575115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 118 (v := 54329410052698822181963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 89 (v := 66135326259872935216203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 96 (v := 68496509501307757823051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 176 (v := 70857692742742580429899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 4 (v := 73218875984177403036747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 57 (v := 75580059225612225643595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 84 (v := 76170355035970931295307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 101 (v := 80302425708481870857291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 39 (v := 80892721518840576509003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 2 (v := 85024792191351516070987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 162 (v := 89747158674221161284683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 38 (v := 103914258122830096925771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 32 (v := 108636624605699742139467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 125 (v := 113358991088569387353163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 94 (v := 113949286898928093004875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 113 (v := 118081357571439032566859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 74 (v := 118671653381797738218571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 67 (v := 122803724054308677780555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 27 (v := 127526090537178322994251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 29 (v := 141693189985787258635339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 76 (v := 146415556468656903849035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 12 (v := 151137922951526549062731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 40 (v := 152318514572243960366155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 15 (v := 160582655917265839490123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 190 (v := 161763247537983250793547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 81 (v := 179472121848744420344907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 81 (v := 180652713469461831648331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 123 (v := 226695786677440872481867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 60 (v := 236140519643180162909259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 73 (v := 255029985574658743764043) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 22195499697902224459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22195499697902224459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22195499697902224459 keys moves eq walked)
end FjordLeaf6x45
namespace FjordLeaf6x46
def keys : List Nat := [23060190826357359691, 9467793156565647787083, 18912526122304938214475, 37801992053783519069259, 47246725019522809496651, 56691457985262099924043, 75580923916740680778827, 85025656882479971206219, 94470389848219261633611, 113359855779697842488395, 151138787642655004197963, 170028253574133585052747, 226696651368569327617099, 245586117300047908471883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 157 (v := 23060190826357359691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 143 (v := 9467793156565647787083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 136 (v := 18912526122304938214475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 22 (v := 37801992053783519069259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 93 (v := 47246725019522809496651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 145 (v := 56691457985262099924043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 73 (v := 75580923916740680778827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 15 (v := 85025656882479971206219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 27 (v := 94470389848219261633611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 132 (v := 113359855779697842488395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 26 (v := 151138787642655004197963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 186 (v := 170028253574133585052747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 137 (v := 226696651368569327617099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 129 (v := 245586117300047908471883) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 23060190826357359691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23060190826357359691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23060190826357359691 keys moves eq walked)
end FjordLeaf6x46
namespace FjordLeaf6x47
def keys : List Nat := [24213112330964206667, 2385396353765786813515, 4746579595200609420363, 9468946078070254634059, 11830129319505077240907, 14191312560939899847755, 18913679043809545061451, 21274862285244367668299, 23636045526679190275147, 28358412009548835488843, 33080778492418480702539, 37803144975288125916235, 40164328216722948523083, 42525511458157771129931, 47247877941027416343627, 49609061182462238950475, 51970244423897061557323, 56692610906766706771019, 59053794148201529377867, 61414977389636351984715, 66137343872505997198411, 70859710355375642412107, 75582076838245287625803, 80304443321114932839499, 85026809803984578053195, 89749176286854223266891, 94471542769723868480587, 99193909252593513694283, 103916275735463158907979, 108638642218332804121675, 113361008701202449335371, 118083375184072094549067, 122805741666941739762763, 127528108149811384976459, 132250474632681030190155, 136972841115550675403851, 141695207598420320617547, 146417574081289965831243, 151139940564159611044939, 155862307047029256258635, 170029406495638191899723, 174751772978507837113419, 226697804290073934464075, 231420170772943579677771, 245587270221552515318859, 250309636704422160532555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 9 (v := 24213112330964206667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 104 (v := 2385396353765786813515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 12 (v := 4746579595200609420363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 173 (v := 9468946078070254634059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 75 (v := 11830129319505077240907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 108 (v := 14191312560939899847755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 179 (v := 18913679043809545061451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 52 (v := 21274862285244367668299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 33 (v := 23636045526679190275147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 191 (v := 28358412009548835488843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 171 (v := 33080778492418480702539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 51 (v := 37803144975288125916235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 55 (v := 40164328216722948523083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 33 (v := 42525511458157771129931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 111 (v := 47247877941027416343627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 151 (v := 49609061182462238950475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 20 (v := 51970244423897061557323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 158 (v := 56692610906766706771019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 112 (v := 59053794148201529377867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 15 (v := 61414977389636351984715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 98 (v := 66137343872505997198411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 181 (v := 70859710355375642412107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 109 (v := 75582076838245287625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 119 (v := 80304443321114932839499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 34 (v := 85026809803984578053195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 168 (v := 89749176286854223266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 51 (v := 94471542769723868480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 162 (v := 99193909252593513694283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 50 (v := 103916275735463158907979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 37 (v := 108638642218332804121675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 148 (v := 113361008701202449335371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 118 (v := 118083375184072094549067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 72 (v := 122805741666941739762763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 28 (v := 127528108149811384976459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 179 (v := 132250474632681030190155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 168 (v := 136972841115550675403851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 31 (v := 141695207598420320617547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 77 (v := 146417574081289965831243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 68 (v := 151139940564159611044939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 164 (v := 155862307047029256258635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 35 (v := 170029406495638191899723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 91 (v := 174751772978507837113419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 168 (v := 226697804290073934464075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 96 (v := 231420170772943579677771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 147 (v := 245587270221552515318859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 14 (v := 250309636704422160532555) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 24213112330964206667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24213112330964206667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24213112330964206667 keys moves eq walked)
end FjordLeaf6x47
