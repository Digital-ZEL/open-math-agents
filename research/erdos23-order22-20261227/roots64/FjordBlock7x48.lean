import Batch009
import Batch012
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch034
import Batch036
import Batch039
import Batch043
import Batch044
import Batch052
import Batch060
import Batch065
import Batch069
import Batch076
import Batch078
import Batch081
import Batch089
import Batch090
import Batch091
import Batch098
import Batch107
import Batch150
import Batch151
import Batch154
import Batch155
import Batch157
import Batch161
import Batch169
import Batch173
import Batch176
import Batch182
import Batch185
import Batch189
import Batch192
import Batch194
import Batch195
import Batch198
import Batch204
import Batch207
import Batch210
import Batch225
import Batch227
import Batch228
import Batch237
import Batch239
import Batch243
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch269
import Batch273
import Batch277
import Batch280
import Batch298
import Batch299
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x47
def keys : List Nat := [37470303365047026763, 1218061924082458330187, 2398653544799869633611, 4759836786234692240459, 7121020027669514847307, 9482203269104337454155, 11843386510539160061003, 14204569751973982667851, 16565752993408805274699, 18926936234843627881547, 23649302717713273095243, 28371669200582918308939, 33094035683452563522635, 56705868097800789591115, 61428234580670434804811, 66150601063540080018507, 70872967546409725232203, 75595334029279370445899, 76775925649996781749323, 77956517270714193052747, 80317700512149015659595, 82678883753583838266443, 85040066995018660873291, 87401250236453483480139, 89762433477888306086987, 92123616719323128693835, 94484799960757951300683, 99207166443627596514379, 103929532926497241728075, 108651899409366886941771, 132263731823715113010251, 136986098306584758223947, 141708464789454403437643, 146430831272324048651339, 151153197755193693865035, 153514380996628516471883, 155875564238063339078731, 158236747479498161685579, 160597930720932984292427, 162959113962367806899275, 165320297203802629506123, 167681480445237452112971, 170042663686672274719819, 174765030169541919933515, 179487396652411565147211, 184209763135281210360907, 207821595549629436429387, 212543962032499081643083, 217266328515368726856779, 221988694998238372070475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 23 (v := 37470303365047026763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 27 (v := 1218061924082458330187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 6 (v := 2398653544799869633611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 117 (v := 4759836786234692240459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 125 (v := 7121020027669514847307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 86 (v := 9482203269104337454155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 138 (v := 11843386510539160061003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 160 (v := 14204569751973982667851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 106 (v := 16565752993408805274699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 111 (v := 18926936234843627881547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 96 (v := 23649302717713273095243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 96 (v := 28371669200582918308939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 19 (v := 33094035683452563522635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 52 (v := 56705868097800789591115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 60 (v := 61428234580670434804811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 169 (v := 66150601063540080018507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 24 (v := 70872967546409725232203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 81 (v := 75595334029279370445899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 142 (v := 76775925649996781749323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 44 (v := 77956517270714193052747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 17 (v := 80317700512149015659595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 184 (v := 82678883753583838266443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 100 (v := 85040066995018660873291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 52 (v := 87401250236453483480139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 18 (v := 89762433477888306086987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 3 (v := 92123616719323128693835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 126 (v := 94484799960757951300683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 18 (v := 99207166443627596514379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 115 (v := 103929532926497241728075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 72 (v := 108651899409366886941771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 7 (v := 132263731823715113010251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 179 (v := 136986098306584758223947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 61 (v := 141708464789454403437643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 92 (v := 146430831272324048651339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 68 (v := 151153197755193693865035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 190 (v := 153514380996628516471883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 22 (v := 155875564238063339078731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 61 (v := 158236747479498161685579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 67 (v := 160597930720932984292427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 100 (v := 162959113962367806899275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 126 (v := 165320297203802629506123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 167 (v := 167681480445237452112971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 86 (v := 170042663686672274719819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 109 (v := 174765030169541919933515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 94 (v := 179487396652411565147211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 57 (v := 184209763135281210360907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 102 (v := 207821595549629436429387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 140 (v := 212543962032499081643083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 154 (v := 217266328515368726856779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 109 (v := 221988694998238372070475) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(11, 12)]), (336, [(11, 12)]), (512, [(8, 9)]), (528, [(11, 12)]), (576, [(8, 9)]), (592, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (784, [(11, 12)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1536, [(8, 9)]), (1552, [(11, 12)]), (1600, [(8, 9)]), (1616, [(11, 12)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1808, [(11, 12)]), (1872, [(11, 12)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)])]
theorem walked : RowMask.check 37470303365047026763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37470303365047026763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37470303365047026763 keys moves eq walked)
end FjordLeaf7x47
namespace FjordLeaf7x48
def keys : List Nat := [37614418553122882635, 627910228911828534347, 1808501849629239837771, 2398797659987945489483, 2989093470346651141195, 4169685091064062444619, 4759980901422768096331, 5350276711781473748043, 6530868332498885051467, 7121164142857590703179, 7711459953216296354891, 9482347384292413310027, 11843530625727235916875, 14204713867162058523723, 16565897108596881130571, 18927080350031703737419, 19517376160390409389131, 20697967781107820692555, 23649446832901348951115, 24239742643260054602827, 25420334263977465906251, 28371813315770994164811, 33094179798640639378507, 56706012212988865446987, 57296308023347571098699, 58476899644064982402123, 61428378695858510660683, 62018674506217216312395, 63199266126934627615819, 66150745178728155874379, 70873111661597801088075, 75595478144467446301771, 77956661385902268908619, 80317844627337091515467, 82679027868771914122315, 85040211110206736729163, 87401394351641559336011, 89762577593076381942859, 92123760834511204549707, 94484944075946027156555, 99207310558815672370251, 103929677041685317583947, 108652043524554962797643, 132263875938903188866123, 136986242421772834079819, 141708608904642479293515, 146430975387512124507211, 151743637680740475372619, 154104820922175297979467, 156466004163610120586315, 158827187405044943193163, 170633103612219056227403, 175355470095088701441099, 208412035475176217936971, 213134401958045863150667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 52 (v := 37614418553122882635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 182 (v := 627910228911828534347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 54 (v := 1808501849629239837771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 35 (v := 2398797659987945489483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 163 (v := 2989093470346651141195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 141 (v := 4169685091064062444619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 144 (v := 4759980901422768096331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 125 (v := 5350276711781473748043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 155 (v := 6530868332498885051467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 146 (v := 7121164142857590703179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 143 (v := 7711459953216296354891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 109 (v := 9482347384292413310027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 155 (v := 11843530625727235916875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 176 (v := 14204713867162058523723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 114 (v := 16565897108596881130571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 135 (v := 18927080350031703737419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 150 (v := 19517376160390409389131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 46 (v := 20697967781107820692555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 117 (v := 23649446832901348951115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 75 (v := 24239742643260054602827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 126 (v := 25420334263977465906251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 114 (v := 28371813315770994164811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 27 (v := 33094179798640639378507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 61 (v := 56706012212988865446987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 4 (v := 57296308023347571098699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 136 (v := 58476899644064982402123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 67 (v := 61428378695858510660683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 128 (v := 62018674506217216312395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 15 (v := 63199266126934627615819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 175 (v := 66150745178728155874379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 28 (v := 70873111661597801088075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 97 (v := 75595478144467446301771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 51 (v := 77956661385902268908619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 32 (v := 80317844627337091515467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 189 (v := 82679027868771914122315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 109 (v := 85040211110206736729163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 53 (v := 87401394351641559336011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 23 (v := 89762577593076381942859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 5 (v := 92123760834511204549707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 133 (v := 94484944075946027156555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 25 (v := 99207310558815672370251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 120 (v := 103929677041685317583947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 75 (v := 108652043524554962797643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 9 (v := 132263875938903188866123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 181 (v := 136986242421772834079819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 64 (v := 141708608904642479293515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 95 (v := 146430975387512124507211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 178 (v := 151743637680740475372619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 146 (v := 154104820922175297979467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 171 (v := 156466004163610120586315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 129 (v := 158827187405044943193163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 131 (v := 170633103612219056227403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 177 (v := 175355470095088701441099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 170 (v := 208412035475176217936971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 158 (v := 213134401958045863150667) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2), (3, 4), (10, 11)]), (12, [(11, 12)]), (16, [(1, 2), (3, 4), (10, 11)]), (20, [(1, 2), (3, 4), (10, 11)]), (28, [(11, 12)]), (36, [(1, 2), (3, 4), (10, 11)]), (44, [(11, 12)]), (48, [(1, 2), (3, 4), (10, 11)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(1, 2), (3, 4), (10, 11)]), (76, [(11, 12)]), (80, [(1, 2), (3, 4), (10, 11)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(1, 2), (3, 4), (10, 11)]), (108, [(11, 12)]), (112, [(1, 2), (3, 4), (10, 11)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (272, [(1, 2), (3, 4), (10, 11)]), (336, [(1, 2), (3, 4), (10, 11)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (784, [(1, 2), (3, 4), (10, 11)]), (848, [(1, 2), (3, 4), (10, 11)]), (1028, [(1, 2), (3, 4), (10, 11)]), (1040, [(1, 2), (3, 4), (10, 11)]), (1044, [(1, 2), (3, 4), (10, 11)]), (1060, [(1, 2), (3, 4), (10, 11)]), (1072, [(1, 2), (3, 4), (10, 11)]), (1076, [(11, 12)]), (1092, [(1, 2), (3, 4), (10, 11)]), (1104, [(1, 2), (3, 4), (10, 11)]), (1108, [(11, 12)]), (1124, [(1, 2), (3, 4), (10, 11)]), (1136, [(1, 2), (3, 4), (10, 11)]), (1140, [(11, 12)]), (1296, [(1, 2), (3, 4), (10, 11)]), (1360, [(1, 2), (3, 4), (10, 11)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1808, [(1, 2), (3, 4), (10, 11)]), (1872, [(1, 2), (3, 4), (10, 11)]), (2048, [(1, 2), (3, 4), (10, 11)]), (2080, [(1, 2), (3, 4), (10, 11)]), (2112, [(1, 2), (3, 4), (10, 11)]), (2144, [(1, 2), (3, 4), (10, 11)]), (2176, [(1, 2), (3, 4), (10, 11)]), (2208, [(1, 2), (3, 4), (10, 11)]), (2240, [(1, 2), (3, 4), (10, 11)]), (2272, [(1, 2), (3, 4), (10, 11)]), (2304, [(1, 2), (3, 4), (10, 11)]), (2368, [(1, 2), (3, 4), (10, 11)]), (2432, [(1, 2), (3, 4), (10, 11)]), (2496, [(1, 2), (3, 4), (10, 11)]), (2560, [(8, 9)]), (2568, [(8, 9)]), (2624, [(8, 9)]), (2632, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (2816, [(1, 2), (3, 4), (10, 11)]), (2880, [(1, 2), (3, 4), (10, 11)]), (2944, [(1, 2), (3, 4), (10, 11)]), (3008, [(1, 2), (3, 4), (10, 11)])]
theorem walked : RowMask.check 37614418553122882635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37614418553122882635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37614418553122882635 keys moves eq walked)
end FjordLeaf7x48
