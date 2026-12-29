import Batch007
import Batch008
import Batch016
import Batch023
import Batch028
import Batch034
import Batch039
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch075
import Batch076
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch097
import Batch098
import Batch101
import Batch106
import Batch108
import Batch116
import Batch120
import Batch124
import Batch125
import Batch130
import Batch132
import Batch139
import Batch141
import Batch143
import Batch144
import Batch146
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch157
import Batch158
import Batch160
import Batch161
import Batch168
import Batch181
import Batch189
import Batch193
import Batch198
import Batch203
import Batch207
import Batch210
import Batch236
import Batch243
import Batch248
import Batch268
import Batch271
import Batch273
import Batch307
import Batch312
import Batch318
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x34
def keys : List Nat := [23078415231587746891, 9467811380970878174283, 18912544346710168601675, 37802010278188749456459, 47246743243928039883851, 56691476209667330311243, 75580942141145911166027, 85025675106885201593419, 94470408072624492020811, 151138805867060234585163, 170028271798538815439947, 226696669592974558004299, 245586135524453138859083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 173 (v := 23078415231587746891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 152 (v := 9467811380970878174283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 152 (v := 18912544346710168601675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 32 (v := 37802010278188749456459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 99 (v := 47246743243928039883851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 150 (v := 56691476209667330311243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 87 (v := 75580942141145911166027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 22 (v := 85025675106885201593419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 34 (v := 94470408072624492020811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 42 (v := 151138805867060234585163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 10 (v := 170028271798538815439947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 151 (v := 226696669592974558004299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 136 (v := 245586135524453138859083) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 23078415231587746891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23078415231587746891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23078415231587746891 keys moves eq walked)
end EmberLeaf7x34
namespace EmberLeaf7x35
def keys : List Nat := [23654875983891170379, 1204246496701302473803, 2384838117418713777227, 4746021358853536384075, 9468387841723181597771, 10648979462440592901195, 11829571083158004204619, 14190754324592826811467, 18913120807462472025163, 20093712428179883328587, 21274304048897294632011, 23635487290332117238859, 28357853773201762452555, 33080220256071407666251, 37802586738941052879947, 38983178359658464183371, 40163769980375875486795, 42524953221810698093643, 47247319704680343307339, 48427911325397754610763, 49608502946115165914187, 51969686187549988521035, 56692052670419633734731, 57872644291137045038155, 59053235911854456341579, 61414419153289278948427, 66136785636158924162123, 70859152119028569375819, 75581518601898214589515, 80303885084767859803211, 85026251567637505016907, 89748618050507150230603, 94470984533376795444299, 99193351016246440657995, 103915717499116085871691, 108638083981985731085387, 151139382327812538008651, 153500565569247360615499, 155861748810682183222347, 170028848259291118863435, 172390031500725941470283, 174751214742160764077131, 226697246053726861427787, 231419612536596506641483, 245586711985205442282571, 250309078468075087496267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 0 (v := 23654875983891170379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 167 (v := 1204246496701302473803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 95 (v := 2384838117418713777227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 6 (v := 4746021358853536384075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 166 (v := 9468387841723181597771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 69 (v := 10648979462440592901195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 68 (v := 11829571083158004204619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 105 (v := 14190754324592826811467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 171 (v := 18913120807462472025163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 108 (v := 20093712428179883328587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 45 (v := 21274304048897294632011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 27 (v := 23635487290332117238859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 184 (v := 28357853773201762452555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 169 (v := 33080220256071407666251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 46 (v := 37802586738941052879947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 169 (v := 38983178359658464183371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 50 (v := 40163769980375875486795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 30 (v := 42524953221810698093643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 105 (v := 47247319704680343307339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 119 (v := 48427911325397754610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 145 (v := 49608502946115165914187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 18 (v := 51969686187549988521035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 156 (v := 56692052670419633734731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 88 (v := 57872644291137045038155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 110 (v := 59053235911854456341579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 14 (v := 61414419153289278948427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 95 (v := 66136785636158924162123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 180 (v := 70859152119028569375819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 104 (v := 75581518601898214589515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 116 (v := 80303885084767859803211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 29 (v := 85026251567637505016907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 166 (v := 89748618050507150230603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 46 (v := 94470984533376795444299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 158 (v := 99193351016246440657995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 45 (v := 103915717499116085871691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 36 (v := 108638083981985731085387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 61 (v := 151139382327812538008651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 157 (v := 153500565569247360615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 159 (v := 155861748810682183222347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 28 (v := 170028848259291118863435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 65 (v := 172390031500725941470283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 86 (v := 174751214742160764077131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 163 (v := 226697246053726861427787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 93 (v := 231419612536596506641483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 142 (v := 245586711985205442282571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 10 (v := 250309078468075087496267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (608, [(4, 5), (11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (864, [(4, 5), (11, 12)]), (880, [(11, 12)]), (912, [(11, 12)]), (928, [(4, 5), (11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 23654875983891170379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23654875983891170379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23654875983891170379 keys moves eq walked)
end EmberLeaf7x35
namespace EmberLeaf7x36
def keys : List Nat := [24807797488498017355, 1205399418205909320779, 3566582659640731927627, 4747174280358143231051, 5927765901075554534475, 9469540763227788444747, 10650132383945199748171, 13011315625380022355019, 14191907246097433658443, 15372498866814844961867, 18914273728967078872139, 20094865349684490175563, 22456048591119312782411, 23636640211836724085835, 24817231832554135389259, 28359006694706369299531, 29539598315423780602955, 33081373177576014513227, 34261964798293425816651, 37803739660445659726923, 38984331281163071030347, 41345514522597893637195, 42526106143315304940619, 43706697764032716244043, 47248472626184950154315, 48429064246902361457739, 50790247488337184064587, 51970839109054595368011, 53151430729772006671435, 56693205591924240581707, 57873797212641651885131, 60234980454076474491979, 61415572074793885795403, 62596163695511297098827, 66137938557663531009099, 67318530178380942312523, 70860305040533176222795, 72040896661250587526219, 75582671523402821436491, 80305038006272466650187, 85027404489142111863883, 89749770972011757077579, 94472137454881402291275, 99194503937751047504971, 103916870420620692718667, 108639236903490337932363, 151140535249317144855627, 155862901732186790069323, 170030001180795725710411, 174752367663665370924107, 226698398975231468274763, 231420765458101113488459, 245587864906710049129547, 250310231389579694343243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 28 (v := 24807797488498017355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 175 (v := 1205399418205909320779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 41 (v := 3566582659640731927627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 30 (v := 4747174280358143231051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 12 (v := 5927765901075554534475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 184 (v := 9469540763227788444747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 73 (v := 10650132383945199748171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 135 (v := 13011315625380022355019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 114 (v := 14191907246097433658443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 93 (v := 15372498866814844961867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 6 (v := 18914273728967078872139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 113 (v := 20094865349684490175563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 24 (v := 22456048591119312782411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 49 (v := 23636640211836724085835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 73 (v := 24817231832554135389259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 10 (v := 28359006694706369299531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 12 (v := 29539598315423780602955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 173 (v := 33081373177576014513227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 17 (v := 34261964798293425816651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 66 (v := 37803739660445659726923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 173 (v := 38984331281163071030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 188 (v := 41345514522597893637195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 47 (v := 42526106143315304940619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 92 (v := 43706697764032716244043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 116 (v := 47248472626184950154315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 121 (v := 48429064246902361457739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 112 (v := 50790247488337184064587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 24 (v := 51970839109054595368011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 139 (v := 53151430729772006671435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 168 (v := 56693205591924240581707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 91 (v := 57873797212641651885131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 7 (v := 60234980454076474491979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 24 (v := 61415572074793885795403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 183 (v := 62596163695511297098827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 103 (v := 66137938557663531009099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 100 (v := 67318530178380942312523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 183 (v := 70860305040533176222795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 78 (v := 72040896661250587526219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 123 (v := 75582671523402821436491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 132 (v := 80305038006272466650187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 38 (v := 85027404489142111863883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 171 (v := 89749770972011757077579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 60 (v := 94472137454881402291275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 169 (v := 99194503937751047504971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 54 (v := 103916870420620692718667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 39 (v := 108639236903490337932363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 84 (v := 151140535249317144855627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 179 (v := 155862901732186790069323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 51 (v := 170030001180795725710411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 105 (v := 174752367663665370924107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 179 (v := 226698398975231468274763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 106 (v := 231420765458101113488459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 153 (v := 245587864906710049129547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 19 (v := 250310231389579694343243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (752, [(11, 12)]), (800, [(4, 5)]), (864, [(4, 5)]), (880, [(11, 12)]), (928, [(4, 5)]), (944, [(11, 12)]), (992, [(4, 5)])]
theorem walked : RowMask.check 24807797488498017355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24807797488498017355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24807797488498017355 keys moves eq walked)
end EmberLeaf7x36
