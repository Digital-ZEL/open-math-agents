import Batch003
import Batch004
import Batch015
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch049
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch088
import Batch090
import Batch091
import Batch092
import Batch096
import Batch100
import Batch102
import Batch106
import Batch107
import Batch112
import Batch120
import Batch122
import Batch125
import Batch128
import Batch132
import Batch133
import Batch137
import Batch141
import Batch142
import Batch145
import Batch146
import Batch148
import Batch151
import Batch152
import Batch153
import Batch154
import Batch156
import Batch158
import Batch159
import Batch160
import Batch161
import Batch164
import Batch165
import Batch179
import Batch187
import Batch193
import Batch196
import Batch203
import Batch206
import Batch209
import Batch232
import Batch242
import Batch247
import Batch266
import Batch267
import Batch271
import Batch273
import Batch283
import Batch288
import Batch290
import Batch298
import Batch299
import Batch304
import Batch311
import Batch318
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x13
def keys : List Nat := [6361053414788465739, 1186952674132199769163, 3548135915567022376011, 4728727536284433679435, 5909319157001844982859, 9451094019154078893131, 10631685639871490196555, 12992868881306312803403, 14173460502023724106827, 15354052122741135410251, 18895826984893369320523, 20076418605610780623947, 22437601847045603230795, 23618193467763014534219, 24798785088480425837643, 28340559950632659747915, 29521151571350071051339, 33062926433502304961611, 34243518054219716265035, 37785292916371950175307, 38965884537089361478731, 41327067778524184085579, 42507659399241595389003, 43688251019959006692427, 47230025882111240602699, 48410617502828651906123, 51952392364980885816395, 53132983985698297119819, 56674758847850531030091, 57855350468567942333515, 61397125330720176243787, 62577716951437587547211, 66119491813589821457483, 67300083434307232760907, 70841858296459466671179, 72022449917176877974603, 75564224779329111884875, 80286591262198757098571, 85008957745068402312267, 89731324227938047525963, 94453690710807692739659, 99176057193677337953355, 103898423676546983167051, 108620790159416628380747, 151122088505243435304011, 155844454988113080517707, 170011554436722016158795, 174733920919591661372491, 188901020368200597013579, 193623386851070242227275, 207790486299679177868363, 212512852782548823082059, 226679952231157758723147, 231402318714027403936843, 245569418162636339577931, 250291784645505984791627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 139 (v := 6361053414788465739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 33 (v := 1186952674132199769163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 46 (v := 3548135915567022376011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 113 (v := 4728727536284433679435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 26 (v := 5909319157001844982859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 25 (v := 9451094019154078893131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 102 (v := 10631685639871490196555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 43 (v := 12992868881306312803403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 78 (v := 14173460502023724106827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 18 (v := 15354052122741135410251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 26 (v := 18895826984893369320523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 149 (v := 20076418605610780623947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 144 (v := 22437601847045603230795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 189 (v := 23618193467763014534219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 191 (v := 24798785088480425837643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 5 (v := 28340559950632659747915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 105 (v := 29521151571350071051339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 43 (v := 33062926433502304961611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 167 (v := 34243518054219716265035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 131 (v := 37785292916371950175307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 44 (v := 38965884537089361478731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 130 (v := 41327067778524184085579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 28 (v := 42507659399241595389003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 21 (v := 43688251019959006692427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 77 (v := 47230025882111240602699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 76 (v := 48410617502828651906123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 78 (v := 51952392364980885816395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 126 (v := 53132983985698297119819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 153 (v := 56674758847850531030091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 49 (v := 57855350468567942333515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 123 (v := 61397125330720176243787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 161 (v := 62577716951437587547211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 119 (v := 66119491813589821457483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 79 (v := 67300083434307232760907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 93 (v := 70841858296459466671179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 71 (v := 72022449917176877974603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 182 (v := 75564224779329111884875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 99 (v := 80286591262198757098571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 151 (v := 85008957745068402312267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 64 (v := 89731324227938047525963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 115 (v := 94453690710807692739659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 17 (v := 99176057193677337953355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 78 (v := 103898423676546983167051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 149 (v := 108620790159416628380747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 60 (v := 151122088505243435304011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 92 (v := 155844454988113080517707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 144 (v := 170011554436722016158795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 34 (v := 174733920919591661372491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 115 (v := 188901020368200597013579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 160 (v := 193623386851070242227275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 57 (v := 207790486299679177868363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 137 (v := 212512852782548823082059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 85 (v := 226679952231157758723147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 78 (v := 231402318714027403936843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 6 (v := 245569418162636339577931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 178 (v := 250291784645505984791627) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(11, 12)]), (672, [(4, 5)]), (688, [(11, 12)]), (736, [(4, 5)]), (752, [(11, 12)]), (800, [(4, 5)]), (816, [(7, 8), (11, 12)]), (864, [(4, 5)]), (880, [(11, 12)]), (928, [(4, 5)]), (944, [(11, 12)]), (992, [(4, 5)]), (1008, [(11, 12)])]
theorem walked : RowMask.check 6361053414788465739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6361053414788465739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6361053414788465739 keys moves eq walked)
end EmberLeaf7x13
namespace EmberLeaf7x14
def keys : List Nat := [6937514167091889227, 4729303997036737102923, 9451670479906382316619, 14174036962776027530315, 18896403445645672744011, 23618769928515317957707, 28341136411384963171403, 37785869377124253598795, 42508235859993898812491, 47230602342863544026187, 56675335308602834453579, 66120068274342124880971, 75564801240081415308363, 80287167722951060522059, 85009534205820705735755, 94454267171559996163147, 103899000137299286590539, 151122664965995738727499, 170012130897474319582283, 188901596828952900437067, 207791062760431481291851, 226680528691910062146635, 245569994623388643001419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 172 (v := 6937514167091889227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 130 (v := 4729303997036737102923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 41 (v := 9451670479906382316619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 87 (v := 14174036962776027530315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 58 (v := 18896403445645672744011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 9 (v := 23618769928515317957707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 20 (v := 28341136411384963171403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 160 (v := 37785869377124253598795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 43 (v := 42508235859993898812491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 92 (v := 47230602342863544026187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 165 (v := 56675335308602834453579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 127 (v := 66120068274342124880971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 16 (v := 75564801240081415308363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 111 (v := 80287167722951060522059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 158 (v := 85009534205820705735755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 134 (v := 94454267171559996163147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 84 (v := 103899000137299286590539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 93 (v := 151122664965995738727499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 176 (v := 170012130897474319582283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 144 (v := 188901596828952900437067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 69 (v := 207791062760431481291851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 111 (v := 226680528691910062146635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 23 (v := 245569994623388643001419) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (704, [(11, 12)]), (832, [(7, 8), (11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1344, [(7, 8), (11, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 6937514167091889227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6937514167091889227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6937514167091889227 keys moves eq walked)
end EmberLeaf7x14
namespace EmberLeaf7x15
def keys : List Nat := [7513974919395312715, 1188105595636806616139, 2368697216354217919563, 4729880457789040526411, 5910472078506451829835, 7091063699223863133259, 9452246940658685740107, 10632838561376097043531, 11813430182093508346955, 14174613423528330953803, 15355205044245742257227, 16535796664963153560651, 18896979906397976167499, 20077571527115387470923, 21258163147832798774347, 23619346389267621381195, 24799938009985032684619, 25980529630702443988043, 28341712872137266594891, 29522304492854677898315, 30702896113572089201739, 33064079355006911808587, 37786445837876557022283, 38967037458593968325707, 40147629079311379629131, 42508812320746202235979, 43689403941463613539403, 44869995562181024842827, 47231178803615847449675, 48411770424333258753099, 49592362045050670056523, 51953545286485492663371, 56675911769355137877067, 57856503390072549180491, 59037095010789960483915, 61398278252224783090763, 66120644735094428304459, 67301236355811839607883, 68481827976529250911307, 70843011217964073518155, 75565377700833718731851, 80287744183703363945547, 85010110666573009159243, 89732477149442654372939, 94454843632312299586635, 99177210115181944800331, 103899576598051590014027, 108621943080921235227723, 151123241426748042150987, 153484424668182864757835, 170012707358226623005771, 172373890599661445612619, 188902173289705203860555, 191263356531140026467403, 207791639221183784715339, 210152822462618607322187, 226681105152662365570123, 245570571084140946424907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 4 (v := 7513974919395312715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 55 (v := 1188105595636806616139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 12 (v := 2368697216354217919563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 139 (v := 4729880457789040526411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 34 (v := 5910472078506451829835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 159 (v := 7091063699223863133259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 52 (v := 9452246940658685740107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 115 (v := 10632838561376097043531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 155 (v := 11813430182093508346955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 93 (v := 14174613423528330953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 25 (v := 15355205044245742257227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 133 (v := 16535796664963153560651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 81 (v := 18896979906397976167499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 165 (v := 20077571527115387470923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 171 (v := 21258163147832798774347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 18 (v := 23619346389267621381195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 5 (v := 24799938009985032684619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 119 (v := 25980529630702443988043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 28 (v := 28341712872137266594891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 115 (v := 29522304492854677898315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 135 (v := 30702896113572089201739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 49 (v := 33064079355006911808587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 181 (v := 37786445837876557022283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 49 (v := 38967037458593968325707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 131 (v := 40147629079311379629131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 52 (v := 42508812320746202235979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 24 (v := 43689403941463613539403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 123 (v := 44869995562181024842827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 100 (v := 47231178803615847449675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 78 (v := 48411770424333258753099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 150 (v := 49592362045050670056523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 84 (v := 51953545286485492663371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 176 (v := 56675911769355137877067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 51 (v := 57856503390072549180491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 32 (v := 59037095010789960483915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 131 (v := 61398278252224783090763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 132 (v := 66120644735094428304459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 81 (v := 67301236355811839607883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 18 (v := 68481827976529250911307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 99 (v := 70843011217964073518155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 38 (v := 75565377700833718731851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 120 (v := 80287744183703363945547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 166 (v := 85010110666573009159243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 69 (v := 89732477149442654372939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 148 (v := 94454843632312299586635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 28 (v := 99177210115181944800331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 89 (v := 103899576598051590014027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 154 (v := 108621943080921235227723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 116 (v := 151123241426748042150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 164 (v := 153484424668182864757835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 7 (v := 170012707358226623005771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 25 (v := 172373890599661445612619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 165 (v := 188902173289705203860555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 101 (v := 191263356531140026467403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 79 (v := 207791639221183784715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 51 (v := 210152822462618607322187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 133 (v := 226681105152662365570123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 37 (v := 245570571084140946424907) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (816, [(11, 12)]), (848, [(7, 8), (11, 12)]), (864, [(4, 5), (7, 8), (11, 12)]), (880, [(11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)])]
theorem walked : RowMask.check 7513974919395312715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7513974919395312715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7513974919395312715 keys moves eq walked)
end EmberLeaf7x15
