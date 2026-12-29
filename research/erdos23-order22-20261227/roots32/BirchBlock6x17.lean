import Batch004
import Batch015
import Batch021
import Batch027
import Batch031
import Batch032
import Batch038
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch113
import Batch122
import Batch123
import Batch128
import Batch133
import Batch137
import Batch142
import Batch165
import Batch172
import Batch179
import Batch180
import Batch184
import Batch213
import Batch218
import Batch232
import Batch233
import Batch240
import Batch242
import Batch243
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch259
import Batch260
import Batch284
import Batch288
import Batch290
import Batch291
import Batch292
import Batch294
import Batch296
import Batch305
import Batch308
import Batch311
import Batch312
import Batch324
import Batch325
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group08
import Group09
import Group10
import Group12
import Group13
import Group14
import Group17
import Group18
import Group19
import Group21
import Group22
import Group23
import Group24
import Group25
import Group27
import Group28
import Group29
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf6x13
def keys : List Nat := [6067775316062307403, 1186659396033473610827, 2367251016750884914251, 3547842637468296217675, 4728434258185707521099, 5909025878903118824523, 7089617499620530127947, 8270209120337941431371, 18895533706794643162187, 20076125327512054465611, 21256716948229465769035, 22437308568946877072459, 23617900189664288375883, 24798491810381699679307, 25979083431099110982731, 27159675051816522286155, 37784999638273224016971, 40146182879708046623819, 42507366121142869230667, 44868549362577691837515, 75563931501230385726539, 76744523121947797029963, 80286297984100030940235, 81466889604817442243659, 113342863364187547436107, 118065229847057192649803, 151121795227144709145675, 152302386847862120449099, 155844161710014354359371, 157024753330731765662795, 170011261158623290000459, 171191852779340701303883, 174733627641492935214155, 175914219262210346517579, 188900727090101870855243, 193623093572971516068939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 19 (v := 6067775316062307403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 28 (v := 1186659396033473610827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 11 (v := 2367251016750884914251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 95 (v := 3547842637468296217675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 57 (v := 4728434258185707521099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 26 (v := 5909025878903118824523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 80 (v := 7089617499620530127947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 44 (v := 8270209120337941431371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 56 (v := 18895533706794643162187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 9 (v := 20076125327512054465611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 46 (v := 21256716948229465769035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 83 (v := 22437308568946877072459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 9 (v := 23617900189664288375883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 42 (v := 24798491810381699679307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 70 (v := 25979083431099110982731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 91 (v := 27159675051816522286155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 77 (v := 37784999638273224016971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 64 (v := 40146182879708046623819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 25 (v := 42507366121142869230667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 84 (v := 44868549362577691837515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 53 (v := 75563931501230385726539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 16 (v := 76744523121947797029963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 93 (v := 80286297984100030940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 40 (v := 81466889604817442243659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 60 (v := 113342863364187547436107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 16 (v := 118065229847057192649803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 15 (v := 151121795227144709145675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 72 (v := 152302386847862120449099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 73 (v := 155844161710014354359371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 17 (v := 157024753330731765662795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 9 (v := 170011261158623290000459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 31 (v := 171191852779340701303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 69 (v := 174733627641492935214155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 83 (v := 175914219262210346517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 65 (v := 188900727090101870855243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 27 (v := 193623093572971516068939) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(3072, [(0, 10), (1, 3), (2, 5), (3, 7), (4, 8), (5, 12), (6, 11), (7, 10), (8, 10), (9, 12)]), (3088, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 12), (8, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6067775316062307403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6067775316062307403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6067775316062307403 keys moves eq walked)
end BirchLeaf6x13
namespace BirchLeaf6x14
def keys : List Nat := [9238309453731136587, 37788170172410892846155, 75567102035368054555723, 113346033898325216265291, 151124965761282377974859, 188903897624239539684427, 226682829487196701393995, 264461761350153863103563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 88 (v := 9238309453731136587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 53 (v := 37788170172410892846155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 98 (v := 75567102035368054555723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 18 (v := 113346033898325216265291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 190 (v := 151124965761282377974859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 35 (v := 188903897624239539684427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 0 (v := 226682829487196701393995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 1 (v := 264461761350153863103563) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 9238309453731136587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9238309453731136587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9238309453731136587 keys moves eq walked)
end BirchLeaf6x14
namespace BirchLeaf6x15
def keys : List Nat := [9526539829882848331, 1190118160547294151755, 2370709781264705455179, 3551301401982116758603, 4731893022699528062027, 5912484643416939365451, 7093076264134350668875, 8273667884851761972299, 9454259505569173275723, 11815442747003995882571, 37788458402787044557899, 40149641644221867164747, 42510824885656689771595, 44872008127091512378443, 47233191368526334985291, 49594374609961157592139, 75567390265744206267467, 76747981886461617570891, 80289756748613851481163, 81470348369331262784587, 113346322128701367977035, 118068688611571013190731, 151125253991658529686603, 152305845612375940990027, 153486437233093352293451, 154667028853810763596875, 155847620474528174900299, 157028212095245586203723, 158208803715962997507147, 159389395336680408810571, 160569986957397820113995, 162931170198832642720843, 188904185854615691396171, 191265369096050514003019, 193626552337485336609867, 195987735578920159216715, 198348918820354981823563, 200710102061789804430411, 226683117717572853105739, 227863709338290264409163, 231405484200442498319435, 232586075821159909622859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 114 (v := 9526539829882848331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 90 (v := 1190118160547294151755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 69 (v := 2370709781264705455179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 79 (v := 3551301401982116758603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 170 (v := 4731893022699528062027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 50 (v := 5912484643416939365451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 1 (v := 7093076264134350668875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 141 (v := 8273667884851761972299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 86 (v := 9454259505569173275723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 185 (v := 11815442747003995882571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 77 (v := 37788458402787044557899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 162 (v := 40149641644221867164747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 79 (v := 42510824885656689771595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 141 (v := 44872008127091512378443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 122 (v := 47233191368526334985291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 164 (v := 49594374609961157592139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 121 (v := 75567390265744206267467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 156 (v := 76747981886461617570891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 144 (v := 80289756748613851481163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 8 (v := 81470348369331262784587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 29 (v := 113346322128701367977035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 151 (v := 118068688611571013190731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 22 (v := 151125253991658529686603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 152 (v := 152305845612375940990027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 180 (v := 153486437233093352293451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 38 (v := 154667028853810763596875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 109 (v := 155847620474528174900299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 86 (v := 157028212095245586203723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 137 (v := 158208803715962997507147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 190 (v := 159389395336680408810571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 83 (v := 160569986957397820113995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 173 (v := 162931170198832642720843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 58 (v := 188904185854615691396171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 108 (v := 191265369096050514003019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 175 (v := 193626552337485336609867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 125 (v := 195987735578920159216715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 103 (v := 198348918820354981823563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 50 (v := 200710102061789804430411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 22 (v := 226683117717572853105739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 177 (v := 227863709338290264409163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 93 (v := 231405484200442498319435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 180 (v := 232586075821159909622859) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9526539829882848331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9526539829882848331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9526539829882848331 keys moves eq walked)
end BirchLeaf6x15
namespace BirchLeaf6x16
def keys : List Nat := [9814770206034560075, 1190406390923445863499, 2370998011640857166923, 4732181253075679773771, 7093364494510502380619, 9454547735945324987467, 11815730977380147594315, 37788746633163196269643, 40149929874598018876491, 42511113116032841483339, 44872296357467664090187, 47233479598902486697035, 49594662840337309303883, 75567678496120357979211, 76748270116837769282635, 80290044978990003192907, 113346610359077519688779, 118068976841947164902475, 151125542222034681398347, 153486725463469504005195, 155847908704904326612043, 158209091946339149218891, 160570275187773971825739, 162931458429208794432587, 188904474084991843107915, 191265657326426665714763, 193626840567861488321611, 195988023809296310928459, 198349207050731133535307, 200710390292165956142155, 226683405947949004817483, 231405772430818650031179, 264462337810906166527051, 269184704293775811740747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 145 (v := 9814770206034560075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 118 (v := 1190406390923445863499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 100 (v := 2370998011640857166923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 3 (v := 4732181253075679773771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 23 (v := 7093364494510502380619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 112 (v := 9454547735945324987467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 15 (v := 11815730977380147594315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 106 (v := 37788746633163196269643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 179 (v := 40149929874598018876491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 103 (v := 42511113116032841483339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 153 (v := 44872296357467664090187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 143 (v := 47233479598902486697035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 175 (v := 49594662840337309303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 149 (v := 75567678496120357979211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 177 (v := 76748270116837769282635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 168 (v := 80290044978990003192907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 50 (v := 113346610359077519688779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 168 (v := 118068976841947164902475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 52 (v := 151125542222034681398347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 18 (v := 153486725463469504005195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 134 (v := 155847908704904326612043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 159 (v := 158209091946339149218891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 109 (v := 160570275187773971825739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 3 (v := 162931458429208794432587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 86 (v := 188904474084991843107915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 125 (v := 191265657326426665714763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 6 (v := 193626840567861488321611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 137 (v := 195988023809296310928459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 124 (v := 198349207050731133535307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 61 (v := 200710390292165956142155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 50 (v := 226683405947949004817483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 117 (v := 231405772430818650031179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 27 (v := 264462337810906166527051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 177 (v := 269184704293775811740747) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (1104, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2784, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9814770206034560075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9814770206034560075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9814770206034560075 keys moves eq walked)
end BirchLeaf6x16
namespace BirchLeaf6x17
def keys : List Nat := [10391230958337983563, 2371574472393160590411, 4732757713827983197259, 9455124196697628410955, 37789323093915499693131, 40150506335350322299979, 42511689576785144906827, 47234056059654790120523, 75568254956872661402699, 80290621439742306616395, 113347186819829823112267, 118069553302699468325963, 151126118682786984821835, 155848485165656630035531, 160570851648526275249227, 188905050545744146531403, 193627417028613791745099, 198349783511483436958795, 226683982408701308240971, 231406348891570953454667, 264462914271658469950539, 269185280754528115164235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 181 (v := 10391230958337983563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 134 (v := 2371574472393160590411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 34 (v := 4732757713827983197259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 139 (v := 9455124196697628410955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 139 (v := 37789323093915499693131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 7 (v := 40150506335350322299979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 130 (v := 42511689576785144906827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 162 (v := 47234056059654790120523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 178 (v := 75568254956872661402699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 1 (v := 80290621439742306616395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 73 (v := 113347186819829823112267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 182 (v := 118069553302699468325963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 87 (v := 151126118682786984821835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 165 (v := 155848485165656630035531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 135 (v := 160570851648526275249227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 118 (v := 188905050545744146531403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 33 (v := 193627417028613791745099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 143 (v := 198349783511483436958795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 79 (v := 226683982408701308240971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 141 (v := 231406348891570953454667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 49 (v := 264462914271658469950539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 189 (v := 269185280754528115164235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10391230958337983563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10391230958337983563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10391230958337983563 keys moves eq walked)
end BirchLeaf6x17
