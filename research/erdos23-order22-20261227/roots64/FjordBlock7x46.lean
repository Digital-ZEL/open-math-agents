import Batch008
import Batch009
import Batch012
import Batch017
import Batch018
import Batch023
import Batch025
import Batch028
import Batch034
import Batch036
import Batch039
import Batch043
import Batch044
import Batch046
import Batch052
import Batch060
import Batch065
import Batch069
import Batch076
import Batch078
import Batch080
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
import Batch177
import Batch181
import Batch182
import Batch184
import Batch185
import Batch186
import Batch189
import Batch192
import Batch194
import Batch195
import Batch198
import Batch200
import Batch204
import Batch207
import Batch210
import Batch225
import Batch226
import Batch227
import Batch228
import Batch236
import Batch237
import Batch239
import Batch241
import Batch243
import Batch244
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch269
import Batch270
import Batch273
import Batch274
import Batch277
import Batch280
import Batch298
import Batch299
import Batch300
import Batch301
import Batch308
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group26
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x42
def keys : List Nat := [30841004713557656651, 621136815072263308363, 1211432625430968960075, 1801728435789674611787, 2392024246148380263499, 2982320056507085915211, 3572615866865791566923, 4753207487583202870347, 5343503297941908522059, 5933799108300614173771, 6524094918659319825483, 7114390729018025477195, 7704686539376731128907, 8294982349735436780619, 9475573970452848084043, 11836757211887670690891, 14197940453322493297739, 16559123694757315904587, 18920306936192138511435, 19510602746550844163147, 20100898556909549814859, 20691194367268255466571, 23642673419061783725131, 24232969229420489376843, 24823265039779195028555, 25413560850137900680267, 28365039901931428938827, 33087406384801074152523, 56699238799149300221003, 57289534609508005872715, 57879830419866711524427, 58470126230225417176139, 61421605282018945434699, 62011901092377651086411, 62602196902736356738123, 66143971764888590648395, 70866338247758235862091, 75588704730627881075787, 76769296351345292379211, 77949887972062703682635, 79130479592780114986059, 80311071213497526289483, 81491662834214937592907, 82672254454932348896331, 83852846075649760199755, 85033437696367171503179, 87394620937801994110027, 89755804179236816716875, 92116987420671639323723, 94478170662106461930571, 95658762282823873233995, 99200537144976107144267, 100381128765693518447691, 103922903627845752357963, 108645270110715397571659, 132257102525063623640139, 133437694145781034943563, 136979469007933268853835, 141701835490802914067531, 151146568456542204494923, 153507751697977027101771, 160591301422281494922315, 162952484663716317529163, 226704432182456527914059, 229065615423891350520907, 236149165148195818341451, 238510348389630640948299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 53 (v := 30841004713557656651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 2 (v := 621136815072263308363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 57 (v := 1211432625430968960075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 85 (v := 1801728435789674611787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 40 (v := 2392024246148380263499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 73 (v := 2982320056507085915211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 26 (v := 3572615866865791566923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 85 (v := 4753207487583202870347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 8 (v := 5343503297941908522059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 49 (v := 5933799108300614173771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 62 (v := 6524094918659319825483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 11 (v := 7114390729018025477195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 28 (v := 7704686539376731128907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 63 (v := 8294982349735436780619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 10 (v := 9475573970452848084043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 1 (v := 11836757211887670690891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 64 (v := 14197940453322493297739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 12 (v := 16559123694757315904587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 72 (v := 18920306936192138511435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 92 (v := 19510602746550844163147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 18 (v := 20100898556909549814859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 29 (v := 20691194367268255466571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 22 (v := 23642673419061783725131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 31 (v := 24232969229420489376843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 50 (v := 24823265039779195028555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 54 (v := 25413560850137900680267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 22 (v := 28365039901931428938827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 17 (v := 33087406384801074152523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 40 (v := 56699238799149300221003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 46 (v := 57289534609508005872715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 50 (v := 57879830419866711524427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 53 (v := 58470126230225417176139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 76 (v := 61421605282018945434699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 77 (v := 62011901092377651086411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 80 (v := 62602196902736356738123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 95 (v := 66143971764888590648395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 22 (v := 70866338247758235862091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 82 (v := 75588704730627881075787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 31 (v := 76769296351345292379211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 59 (v := 77949887972062703682635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 73 (v := 79130479592780114986059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 21 (v := 80311071213497526289483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 51 (v := 81491662834214937592907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 69 (v := 82672254454932348896331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 78 (v := 83852846075649760199755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 95 (v := 85033437696367171503179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 25 (v := 87394620937801994110027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 40 (v := 89755804179236816716875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 47 (v := 92116987420671639323723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 63 (v := 94478170662106461930571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 77 (v := 95658762282823873233995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 4 (v := 99200537144976107144267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 13 (v := 100381128765693518447691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 27 (v := 103922903627845752357963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 43 (v := 108645270110715397571659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 74 (v := 132257102525063623640139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 75 (v := 133437694145781034943563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 79 (v := 136979469007933268853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 82 (v := 141701835490802914067531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 40 (v := 151146568456542204494923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 24 (v := 153507751697977027101771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 3 (v := 160591301422281494922315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 39 (v := 162952484663716317529163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 36 (v := 226704432182456527914059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 59 (v := 229065615423891350520907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 20 (v := 236149165148195818341451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 24 (v := 238510348389630640948299) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (120, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)])]
theorem walked : RowMask.check 30841004713557656651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 30841004713557656651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 30841004713557656651 keys moves eq walked)
end FjordLeaf7x42
namespace FjordLeaf7x43
def keys : List Nat := [32282156594316215371, 9477015122333606642763, 18921748088072897070155, 56700679951030058779723, 75590145882508639634507, 94479611813987220489291, 132258543676944382198859, 151148009608422963053643, 226705873334337286472779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 118 (v := 32282156594316215371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 46 (v := 9477015122333606642763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 92 (v := 18921748088072897070155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 37 (v := 56700679951030058779723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 5 (v := 75590145882508639634507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 112 (v := 94479611813987220489291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 3 (v := 132258543676944382198859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 167 (v := 151148009608422963053643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 56 (v := 226705873334337286472779) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (512, [(8, 9)]), (640, [(8, 9)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1536, [(8, 9)]), (1664, [(8, 9)]), (1920, [(11, 12)])]
theorem walked : RowMask.check 32282156594316215371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32282156594316215371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32282156594316215371 keys moves eq walked)
end FjordLeaf7x43
namespace FjordLeaf7x44
def keys : List Nat := [34587999603529909323, 4756954482473175123019, 18924053931082110764107, 23646420413951755977803, 56702985794039272473675, 61425352276908917687371, 75592451725517853328459, 80314818208387498542155, 94481917656996434183243, 99204284139866079396939, 132260849519953595892811, 136983216002823241106507, 151150315451432176747595, 226708179177346500166731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 142 (v := 34587999603529909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 95 (v := 4756954482473175123019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 100 (v := 18924053931082110764107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 89 (v := 23646420413951755977803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 45 (v := 56702985794039272473675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 56 (v := 61425352276908917687371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 27 (v := 75592451725517853328459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 189 (v := 80314818208387498542155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 117 (v := 94481917656996434183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 12 (v := 99204284139866079396939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 4 (v := 132260849519953595892811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 177 (v := 136983216002823241106507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 190 (v := 151150315451432176747595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 75 (v := 226708179177346500166731) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (11, 12)]), (192, [(0, 7), (5, 11), (6, 12), (11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12)]), (1216, [(0, 7), (5, 11), (6, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1920, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 34587999603529909323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34587999603529909323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34587999603529909323 keys moves eq walked)
end FjordLeaf7x44
namespace FjordLeaf7x45
def keys : List Nat := [36893842612743603275, 75594757568527067022411, 151152621294441390441547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 162 (v := 36893842612743603275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 47 (v := 75594757568527067022411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 15 (v := 151152621294441390441547) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36893842612743603275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36893842612743603275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36893842612743603275 keys moves eq walked)
end FjordLeaf7x45
namespace FjordLeaf7x46
def keys : List Nat := [37037957800819459147, 627333768159525110859, 1217629578518230762571, 1807925388876936414283, 2398221199235642065995, 2988517009594347717707, 3578812819953053369419, 4169108630311759021131, 4759404440670464672843, 5349700251029170324555, 5939996061387875976267, 6530291871746581627979, 7120587682105287279691, 7710883492463992931403, 8301179302822698583115, 9481770923540109886539, 11842954164974932493387, 14204137406409755100235, 16565320647844577707083, 18926503889279400313931, 19516799699638105965643, 20107095509996811617355, 20697391320355517269067, 23648870372149045527627, 24239166182507751179339, 24829461992866456831051, 25419757803225162482763, 28371236855018690741323, 33093603337888335955019, 56705435752236562023499, 57295731562595267675211, 57886027372953973326923, 58476323183312678978635, 61427802235106207237195, 62018098045464912888907, 62608393855823618540619, 63198689666182324192331, 66150168717975852450891, 70872535200845497664587, 75594901683715142878283, 76775493304432554181707, 77956084925149965485131, 79136676545867376788555, 80317268166584788091979, 81497859787302199395403, 82678451408019610698827, 83859043028737022002251, 85039634649454433305675, 87400817890889255912523, 89762001132324078519371, 92123184373758901126219, 94484367615193723733067, 95664959235911135036491, 99206734098063368946763, 100387325718780780250187, 103929100580933014160459, 108651467063802659374155, 132263299478150885442635, 133443891098868296746059, 136985665961020530656331, 138166257581737941959755, 141708032443890175870027, 146430398926759821083723, 151152765409629466297419, 151743061219988171949131, 152333357030346877600843, 152923652840705583252555, 153513948651064288904267, 154104244461422994555979, 154694540271781700207691, 155284836082140405859403, 155875131892499111511115, 156465427702857817162827, 157055723513216522814539, 157646019323575228466251, 158236315133933934117963, 158826610944292639769675, 159416906754651345421387, 160597498375368756724811, 162958681616803579331659, 165319864858238401938507, 167681048099673224545355, 170042231341108047152203, 170632527151466752803915, 171222822961825458455627, 171813118772184164107339, 174764597823977692365899, 175354893634336398017611, 175945189444695103669323, 176535485255053809321035, 179486964306847337579595, 184209330789716982793291, 207821163204065208861771, 208411459014423914513483, 209001754824782620165195, 209592050635141325816907, 212543529686934854075467, 213133825497293559727179, 213724121307652265378891, 214314417118010971030603, 217265896169804499289163, 221988262652674144502859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 12 (v := 37037957800819459147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 174 (v := 627333768159525110859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 16 (v := 1217629578518230762571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 52 (v := 1807925388876936414283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 188 (v := 2398221199235642065995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 161 (v := 2988517009594347717707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 60 (v := 3578812819953053369419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 139 (v := 4169108630311759021131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 107 (v := 4759404440670464672843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 123 (v := 5349700251029170324555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 31 (v := 5939996061387875976267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 153 (v := 6530291871746581627979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 116 (v := 7120587682105287279691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 141 (v := 7710883492463992931403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 39 (v := 8301179302822698583115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 77 (v := 9481770923540109886539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 131 (v := 11842954164974932493387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 154 (v := 14204137406409755100235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 101 (v := 16565320647844577707083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 104 (v := 18926503889279400313931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 149 (v := 19516799699638105965643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 135 (v := 20107095509996811617355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 45 (v := 20697391320355517269067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 92 (v := 23648870372149045527627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 74 (v := 24239166182507751179339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 85 (v := 24829461992866456831051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 125 (v := 25419757803225162482763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 88 (v := 28371236855018690741323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 13 (v := 33093603337888335955019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 49 (v := 56705435752236562023499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 3 (v := 57295731562595267675211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 111 (v := 57886027372953973326923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 135 (v := 58476323183312678978635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 59 (v := 61427802235106207237195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 127 (v := 62018098045464912888907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 0 (v := 62608393855823618540619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 14 (v := 63198689666182324192331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 165 (v := 66150168717975852450891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 20 (v := 70872535200845497664587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 72 (v := 75594901683715142878283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 135 (v := 76775493304432554181707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 40 (v := 77956084925149965485131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 43 (v := 79136676545867376788555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 9 (v := 80317268166584788091979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 96 (v := 81497859787302199395403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 181 (v := 82678451408019610698827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 92 (v := 83859043028737022002251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 92 (v := 85039634649454433305675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 49 (v := 87400817890889255912523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 14 (v := 89762001132324078519371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 2 (v := 92123184373758901126219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 121 (v := 94484367615193723733067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 108 (v := 95664959235911135036491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 15 (v := 99206734098063368946763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 185 (v := 100387325718780780250187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 108 (v := 103929100580933014160459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 68 (v := 108651467063802659374155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 6 (v := 132263299478150885442635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 84 (v := 133443891098868296746059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 178 (v := 136985665961020530656331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 41 (v := 138166257581737941959755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 57 (v := 141708032443890175870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 88 (v := 146430398926759821083723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 57 (v := 151152765409629466297419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 175 (v := 151743061219988171949131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 64 (v := 152333357030346877600843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 109 (v := 152923652840705583252555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 180 (v := 153513948651064288904267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 144 (v := 154104244461422994555979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 92 (v := 154694540271781700207691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 118 (v := 155284836082140405859403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 12 (v := 155875131892499111511115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 169 (v := 156465427702857817162827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 154 (v := 157055723513216522814539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 175 (v := 157646019323575228466251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 52 (v := 158236315133933934117963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 127 (v := 158826610944292639769675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 34 (v := 159416906754651345421387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 58 (v := 160597498375368756724811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 93 (v := 162958681616803579331659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 120 (v := 165319864858238401938507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 162 (v := 167681048099673224545355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 79 (v := 170042231341108047152203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 130 (v := 170632527151466752803915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 47 (v := 171222822961825458455627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 61 (v := 171813118772184164107339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 106 (v := 174764597823977692365899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 176 (v := 175354893634336398017611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 49 (v := 175945189444695103669323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 56 (v := 176535485255053809321035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 86 (v := 179486964306847337579595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 52 (v := 184209330789716982793291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 99 (v := 207821163204065208861771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 169 (v := 208411459014423914513483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 0 (v := 209001754824782620165195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 8 (v := 209592050635141325816907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 139 (v := 212543529686934854075467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 157 (v := 213133825497293559727179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 170 (v := 213724121307652265378891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 174 (v := 214314417118010971030603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 150 (v := 217265896169804499289163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 105 (v := 221988262652674144502859) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (60, [(11, 12)]), (68, [(11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (124, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(8, 9)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1028, [(0, 2), (1, 2), (2, 8), (3, 7), (4, 9), (5, 11), (6, 12), (7, 8), (8, 11), (9, 11), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1060, [(11, 12)]), (1076, [(11, 12)]), (1092, [(11, 12)]), (1108, [(11, 12)]), (1124, [(11, 12)]), (1140, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2168, [(1, 3), (2, 4), (8, 12), (9, 12), (10, 12), (11, 12)]), (2560, [(8, 9)]), (2568, [(8, 9)]), (2576, [(8, 9)]), (2584, [(8, 9)]), (2624, [(8, 9)]), (2632, [(8, 9)]), (2640, [(8, 9)]), (2648, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)])]
theorem walked : RowMask.check 37037957800819459147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37037957800819459147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37037957800819459147 keys moves eq walked)
end FjordLeaf7x46
