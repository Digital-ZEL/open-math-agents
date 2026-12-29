import Batch008
import Batch017
import Batch023
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch060
import Batch065
import Batch069
import Batch076
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch098
import Batch103
import Batch106
import Batch116
import Batch121
import Batch124
import Batch126
import Batch130
import Batch132
import Batch134
import Batch139
import Batch143
import Batch146
import Batch150
import Batch151
import Batch152
import Batch154
import Batch155
import Batch157
import Batch159
import Batch161
import Batch169
import Batch181
import Batch182
import Batch189
import Batch193
import Batch198
import Batch204
import Batch207
import Batch210
import Batch236
import Batch237
import Batch249
import Batch257
import Batch308
import Batch312
import Batch315
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x56
def keys : List Nat := [31148865763869230155, 2392332107198691837003, 4753515348633514443851, 7114698590068337050699, 9475881831503159657547, 11837065072937982264395, 14198248314372804871243, 18920614797242450084939, 21281798038677272691787, 23642981280112095298635, 26004164521546917905483, 28365347762981740512331, 30726531004416563119179, 33087714245851385726027, 37810080728721030939723, 40171263970155853546571, 42532447211590676153419, 44893630453025498760267, 47254813694460321367115, 49615996935895143973963, 51977180177329966580811, 56699546660199611794507, 59060729901634434401355, 61421913143069257008203, 63783096384504079615051, 66144279625938902221899, 68505462867373724828747, 70866646108808547435595, 75589012591678192649291, 80311379074547837862987, 85033745557417483076683, 89756112040287128290379, 94478478523156773504075, 99200845006026418717771, 103923211488896063931467, 108645577971765709145163, 151146876317592516068427, 160591609283331806495819, 226704740043506839487563, 236149473009246129914955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 116 (v := 31148865763869230155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 168 (v := 2392332107198691837003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 83 (v := 4753515348633514443851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 105 (v := 7114698590068337050699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 44 (v := 9475881831503159657547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 116 (v := 11837065072937982264395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 137 (v := 14198248314372804871243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 90 (v := 18920614797242450084939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 103 (v := 21281798038677272691787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 85 (v := 23642981280112095298635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 39 (v := 26004164521546917905483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 58 (v := 28365347762981740512331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 158 (v := 30726531004416563119179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 188 (v := 33087714245851385726027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 128 (v := 37810080728721030939723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 101 (v := 40171263970155853546571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 77 (v := 42532447211590676153419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 123 (v := 44893630453025498760267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 152 (v := 47254813694460321367115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 176 (v := 49615996935895143973963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 39 (v := 51977180177329966580811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 35 (v := 56699546660199611794507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 142 (v := 59060729901634434401355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 53 (v := 61421913143069257008203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 113 (v := 63783096384504079615051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 140 (v := 66144279625938902221899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 114 (v := 68505462867373724828747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 5 (v := 70866646108808547435595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 3 (v := 75589012591678192649291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 178 (v := 80311379074547837862987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 64 (v := 85033745557417483076683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 190 (v := 89756112040287128290379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 110 (v := 94478478523156773504075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 8 (v := 99200845006026418717771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 80 (v := 103923211488896063931467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 53 (v := 108645577971765709145163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 165 (v := 151146876317592516068427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 56 (v := 160591609283331806495819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 54 (v := 226704740043506839487563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 79 (v := 236149473009246129914955) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (480, [(11, 12)]), (736, [(11, 12)])]
theorem walked : RowMask.check 31148865763869230155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 31148865763869230155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 31148865763869230155 keys moves eq walked)
end FjordLeaf5x56
namespace FjordLeaf5x57
def keys : List Nat := [31725326516172653643, 1212316947233583957067, 2392908567950995260491, 3573500188668406563915, 4754091809385817867339, 5934683430103229170763, 7115275050820640474187, 8295866671538051777611, 9476458292255463081035, 11837641533690285687883, 14198824775125108294731, 16560008016559930901579, 18921191257994753508427, 20101782878712164811851, 21282374499429576115275, 22462966120146987418699, 23643557740864398722123, 24824149361581810025547, 26004740982299221328971, 28365924223734043935819, 30727107465168866542667, 33088290706603689149515, 37810657189473334363211, 38991248810190745666635, 40171840430908156970059, 41352432051625568273483, 42533023672342979576907, 43713615293060390880331, 44894206913777802183755, 47255390155212624790603, 49616573396647447397451, 51977756638082270004299, 56700123120951915217995, 57880714741669326521419, 59061306362386737824843, 61422489603821560431691, 66144856086691205645387, 75589589052430496072779, 80311955535300141286475, 85034322018169786500171, 89756688501039431713867, 94479054983909076927563, 99201421466778722141259, 103923787949648367354955, 151147452778344819491915, 160592185744084109919307, 226705316504259142911051, 236150049469998433338443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 117 (v := 31725326516172653643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 10 (v := 1212316947233583957067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 169 (v := 2392908567950995260491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 56 (v := 3573500188668406563915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 84 (v := 4754091809385817867339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 26 (v := 5934683430103229170763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 106 (v := 7115275050820640474187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 37 (v := 8295866671538051777611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 45 (v := 9476458292255463081035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 117 (v := 11837641533690285687883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 138 (v := 14198824775125108294731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 93 (v := 16560008016559930901579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 91 (v := 18921191257994753508427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 133 (v := 20101782878712164811851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 104 (v := 21282374499429576115275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 30 (v := 22462966120146987418699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 86 (v := 23643557740864398722123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 83 (v := 24824149361581810025547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 40 (v := 26004740982299221328971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 59 (v := 28365924223734043935819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 159 (v := 30727107465168866542667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 189 (v := 33088290706603689149515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 129 (v := 37810657189473334363211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 0 (v := 38991248810190745666635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 102 (v := 40171840430908156970059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 7 (v := 41352432051625568273483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 78 (v := 42533023672342979576907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 102 (v := 43713615293060390880331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 124 (v := 44894206913777802183755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 153 (v := 47255390155212624790603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 177 (v := 49616573396647447397451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 40 (v := 51977756638082270004299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 36 (v := 56700123120951915217995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 109 (v := 57880714741669326521419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 143 (v := 59061306362386737824843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 54 (v := 61422489603821560431691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 141 (v := 66144856086691205645387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 4 (v := 75589589052430496072779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 179 (v := 80311955535300141286475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 65 (v := 85034322018169786500171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 191 (v := 89756688501039431713867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 111 (v := 94479054983909076927563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 9 (v := 99201421466778722141259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 81 (v := 103923787949648367354955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 166 (v := 151147452778344819491915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 57 (v := 160592185744084109919307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 55 (v := 226705316504259142911051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 80 (v := 236150049469998433338443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 31725326516172653643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 31725326516172653643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 31725326516172653643 keys moves eq walked)
end FjordLeaf5x57
namespace FjordLeaf5x58
def keys : List Nat := [32301787268476077131, 18921767718747056931915, 37811233650225637786699, 56700699581704218641483, 75590165513182799496267, 94479631444661380351051, 151148029239097122915403, 226705892965011446334539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 127 (v := 32301787268476077131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 94 (v := 18921767718747056931915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 138 (v := 37811233650225637786699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 39 (v := 56700699581704218641483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 14 (v := 75590165513182799496267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 113 (v := 94479631444661380351051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 176 (v := 151148029239097122915403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 65 (v := 226705892965011446334539) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 32301787268476077131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32301787268476077131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32301787268476077131 keys moves eq walked)
end FjordLeaf5x58
namespace FjordLeaf5x59
def keys : List Nat := [33454708773082924107, 2394637950207905530955, 4755821191642728137803, 18922920640251663778891, 21284103881686486385739, 23645287123121308992587, 37812386571730244633675, 40173569813165067240523, 42534753054599889847371, 56701852503208825488459, 59063035744643648095307, 61424218986078470702155, 75591318434687406343243, 80313684917557051556939, 94480784366165987198027, 99203150849035632411723, 151149182160601729762379, 155871548643471374976075, 226707045886516053181515, 231429412369385698395211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 138 (v := 33454708773082924107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 177 (v := 2394637950207905530955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 92 (v := 4755821191642728137803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 98 (v := 18922920640251663778891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 105 (v := 21284103881686486385739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 88 (v := 23645287123121308992587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 149 (v := 37812386571730244633675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 110 (v := 40173569813165067240523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 86 (v := 42534753054599889847371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 43 (v := 56701852503208825488459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 144 (v := 59063035744643648095307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 55 (v := 61424218986078470702155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 24 (v := 75591318434687406343243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 187 (v := 80313684917557051556939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 116 (v := 94480784366165987198027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 11 (v := 99203150849035632411723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 186 (v := 151149182160601729762379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 9 (v := 155871548643471374976075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 73 (v := 226707045886516053181515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 126 (v := 231429412369385698395211) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (160, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (672, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (704, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (928, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 33454708773082924107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33454708773082924107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33454708773082924107 keys moves eq walked)
end FjordLeaf5x59
namespace FjordLeaf5x60
def keys : List Nat := [34607630277689771083, 4756974113147334984779, 18924073561756270625867, 23646440044625915839563, 37813539493234851480651, 42535905976104496694347, 56703005424713432335435, 61425371907583077549131, 75592471356192013190219, 80314837839061658403915, 94481937287670594045003, 99204303770540239258699, 151150335082106336609355, 226708198808020660028491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 149 (v := 34607630277689771083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 101 (v := 4756974113147334984779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 101 (v := 18924073561756270625867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 90 (v := 23646440044625915839563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 159 (v := 37813539493234851480651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 94 (v := 42535905976104496694347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 46 (v := 56703005424713432335435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 57 (v := 61425371907583077549131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 34 (v := 75592471356192013190219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 3 (v := 80314837839061658403915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 118 (v := 94481937287670594045003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 13 (v := 99204303770540239258699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 4 (v := 151150335082106336609355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 81 (v := 226708198808020660028491) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (704, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 34607630277689771083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34607630277689771083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34607630277689771083 keys moves eq walked)
end FjordLeaf5x60
