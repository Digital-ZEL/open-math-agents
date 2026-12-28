import Uni14B000
import Uni14B001
import Uni14B002
import Uni14B003
import Uni14B004
import Uni14B005
import Uni14B006
import Uni14B007
import Uni14B008
import Uni14B009
import Uni14B010
import Uni14B011
import Uni14B012
import Uni14B013
import Uni14B014
import Uni14B015
import Uni14B016
import Uni14B017
import Uni14B018
import Uni14B019
import Uni14B020
import Uni14B021
import Uni14B022
import Uni14B023
import Uni14B024
import Uni14B025
import Uni14B026
import Uni14B027
import Uni14B028
import Uni14B029
import Uni14B030
import Uni14B031
import Uni14B032
import Uni14B033
import Uni14B034
import Uni14B035
import Uni14B036
import Uni14B037
import Uni14B038
import Uni14B039
import Uni14B040
import Uni14B041
import Uni14B042
import Uni14B043
import Uni14B044
import Uni14B045
import Uni14B046
import Uni14B047
import Uni14B048
import Uni14B049
import Uni14B050
import Uni14B051
import Uni14B052
import Uni14B053
import Uni14B054
import Uni14B055
import Uni14B056
import Uni14B057
import Uni14B058
import Uni14B059
import Uni14B060
import Uni14B061
import Uni14B062
import Uni14B063
import Uni14B064
import Uni14B065
import Uni14B066
import Uni14B067
import Uni14B068
import Uni14B069
import Uni14B070
import Uni14B071
import Uni14B072
import Uni14B073
import Uni14B074
import Uni14B075
import Uni14B076
import Uni14B077
import Uni14B078
import Uni14B079
import Uni14B080
import Uni14B081
import Uni14B082
import Uni14B083
import Uni14B084
import Uni14B085
import Uni14B086
import Uni14B087
import Uni14B088
import Uni14B089
import Uni14B090
import Uni14B091
import Uni14B092
import Uni14B093
import Uni14B094
import Uni14B095
import Uni14B096
import Uni14B097
import Uni14B098
import Uni14B099
import Uni14B100
import Uni14B101
import Uni14B102
import Uni14B103
import Uni14B104
import Uni14B105
import Uni14B106
import Uni14B107
import Uni14B108
import Uni14B109
import Uni14B110
import Uni14B111
import Uni14B112
import Uni14B113
import Uni14B114
import Uni14B115
import Uni14B116
import Uni14B117
import Uni14B118
import Uni14B119
import Uni14B120
import Uni14B121
import Uni14B122
import Uni14B123
import Uni14B124
import Uni14B125
import Uni14B126
import Uni14B127
import Uni14B128
import Uni14B129
import Uni14B130
import Uni14B131
import Uni14B132
import Uni14B133
import Uni14B134
import Uni14B135
import Uni14B136
import Uni14B137
import Uni14B138
import Uni14B139
import Uni14B140
import Uni14B141
import Uni14B142
import Uni14B143
import Uni14B144
import Uni14B145
import Uni14B146
import Uni14B147
import Uni14B148
import Uni14B149
import Uni14B150
import Uni14B151
import Uni14B152
import Uni14B153
import Uni14B154
import Uni14B155
import Uni14B156
import Uni14B157
import Uni14B158
import Uni14B159
import Uni14B160
import Uni14B161
import Uni14B162
import Uni14B163
import Uni14B164
import Uni14B165
import Uni14B166
import Uni14B167
import Uni14B168
import Uni14B169
import Uni14B170
import Uni14B171
import Uni14B172
import Uni14B173
import Uni14B174
import Uni14B175
import Uni14B176
import Uni14B177
import Uni14B178
import Uni14B179
import Uni14B180
import Uni14B181
import Uni14B182
import Uni14B183
import Uni14B184
import Uni14B185
import Uni14B186
import Uni14B187
import Uni14B188
import Uni14B189
import Uni14B190
import Uni14B191
import Uni14B192
import Uni14B193
import Uni14B194
import Uni14B195
import Uni14B196
import Uni14B197
import Uni14B198
import Uni14B199
import Uni14B200
import Uni14B201
import Uni14B202
import Uni14B203
import Just14
namespace Core14.Universal
open Finset
set_option maxRecDepth 120000
set_option maxHeartbeats 500000000
def tableLLLLLLR := Uni14B001 ++ Uni14B002
theorem tableLLLLLLR_ok : tableLLLLLLR.all Quick14.good = true := by
  rw [tableLLLLLLR, List.all_append, Uni14B001_ok, Uni14B002_ok]; rfl
def tableLLLLLL := Uni14B000 ++ tableLLLLLLR
theorem tableLLLLLL_ok : tableLLLLLL.all Quick14.good = true := by
  rw [tableLLLLLL, List.all_append, Uni14B000_ok, tableLLLLLLR_ok]; rfl
def tableLLLLLRR := Uni14B004 ++ Uni14B005
theorem tableLLLLLRR_ok : tableLLLLLRR.all Quick14.good = true := by
  rw [tableLLLLLRR, List.all_append, Uni14B004_ok, Uni14B005_ok]; rfl
def tableLLLLLR := Uni14B003 ++ tableLLLLLRR
theorem tableLLLLLR_ok : tableLLLLLR.all Quick14.good = true := by
  rw [tableLLLLLR, List.all_append, Uni14B003_ok, tableLLLLLRR_ok]; rfl
def tableLLLLL := tableLLLLLL ++ tableLLLLLR
theorem tableLLLLL_ok : tableLLLLL.all Quick14.good = true := by
  rw [tableLLLLL, List.all_append, tableLLLLLL_ok, tableLLLLLR_ok]; rfl
def tableLLLLRLR := Uni14B007 ++ Uni14B008
theorem tableLLLLRLR_ok : tableLLLLRLR.all Quick14.good = true := by
  rw [tableLLLLRLR, List.all_append, Uni14B007_ok, Uni14B008_ok]; rfl
def tableLLLLRL := Uni14B006 ++ tableLLLLRLR
theorem tableLLLLRL_ok : tableLLLLRL.all Quick14.good = true := by
  rw [tableLLLLRL, List.all_append, Uni14B006_ok, tableLLLLRLR_ok]; rfl
def tableLLLLRRR := Uni14B010 ++ Uni14B011
theorem tableLLLLRRR_ok : tableLLLLRRR.all Quick14.good = true := by
  rw [tableLLLLRRR, List.all_append, Uni14B010_ok, Uni14B011_ok]; rfl
def tableLLLLRR := Uni14B009 ++ tableLLLLRRR
theorem tableLLLLRR_ok : tableLLLLRR.all Quick14.good = true := by
  rw [tableLLLLRR, List.all_append, Uni14B009_ok, tableLLLLRRR_ok]; rfl
def tableLLLLR := tableLLLLRL ++ tableLLLLRR
theorem tableLLLLR_ok : tableLLLLR.all Quick14.good = true := by
  rw [tableLLLLR, List.all_append, tableLLLLRL_ok, tableLLLLRR_ok]; rfl
def tableLLLL := tableLLLLL ++ tableLLLLR
theorem tableLLLL_ok : tableLLLL.all Quick14.good = true := by
  rw [tableLLLL, List.all_append, tableLLLLL_ok, tableLLLLR_ok]; rfl
def tableLLLRLLR := Uni14B013 ++ Uni14B014
theorem tableLLLRLLR_ok : tableLLLRLLR.all Quick14.good = true := by
  rw [tableLLLRLLR, List.all_append, Uni14B013_ok, Uni14B014_ok]; rfl
def tableLLLRLL := Uni14B012 ++ tableLLLRLLR
theorem tableLLLRLL_ok : tableLLLRLL.all Quick14.good = true := by
  rw [tableLLLRLL, List.all_append, Uni14B012_ok, tableLLLRLLR_ok]; rfl
def tableLLLRLRR := Uni14B016 ++ Uni14B017
theorem tableLLLRLRR_ok : tableLLLRLRR.all Quick14.good = true := by
  rw [tableLLLRLRR, List.all_append, Uni14B016_ok, Uni14B017_ok]; rfl
def tableLLLRLR := Uni14B015 ++ tableLLLRLRR
theorem tableLLLRLR_ok : tableLLLRLR.all Quick14.good = true := by
  rw [tableLLLRLR, List.all_append, Uni14B015_ok, tableLLLRLRR_ok]; rfl
def tableLLLRL := tableLLLRLL ++ tableLLLRLR
theorem tableLLLRL_ok : tableLLLRL.all Quick14.good = true := by
  rw [tableLLLRL, List.all_append, tableLLLRLL_ok, tableLLLRLR_ok]; rfl
def tableLLLRRLR := Uni14B019 ++ Uni14B020
theorem tableLLLRRLR_ok : tableLLLRRLR.all Quick14.good = true := by
  rw [tableLLLRRLR, List.all_append, Uni14B019_ok, Uni14B020_ok]; rfl
def tableLLLRRL := Uni14B018 ++ tableLLLRRLR
theorem tableLLLRRL_ok : tableLLLRRL.all Quick14.good = true := by
  rw [tableLLLRRL, List.all_append, Uni14B018_ok, tableLLLRRLR_ok]; rfl
def tableLLLRRRL := Uni14B021 ++ Uni14B022
theorem tableLLLRRRL_ok : tableLLLRRRL.all Quick14.good = true := by
  rw [tableLLLRRRL, List.all_append, Uni14B021_ok, Uni14B022_ok]; rfl
def tableLLLRRRR := Uni14B023 ++ Uni14B024
theorem tableLLLRRRR_ok : tableLLLRRRR.all Quick14.good = true := by
  rw [tableLLLRRRR, List.all_append, Uni14B023_ok, Uni14B024_ok]; rfl
def tableLLLRRR := tableLLLRRRL ++ tableLLLRRRR
theorem tableLLLRRR_ok : tableLLLRRR.all Quick14.good = true := by
  rw [tableLLLRRR, List.all_append, tableLLLRRRL_ok, tableLLLRRRR_ok]; rfl
def tableLLLRR := tableLLLRRL ++ tableLLLRRR
theorem tableLLLRR_ok : tableLLLRR.all Quick14.good = true := by
  rw [tableLLLRR, List.all_append, tableLLLRRL_ok, tableLLLRRR_ok]; rfl
def tableLLLR := tableLLLRL ++ tableLLLRR
theorem tableLLLR_ok : tableLLLR.all Quick14.good = true := by
  rw [tableLLLR, List.all_append, tableLLLRL_ok, tableLLLRR_ok]; rfl
def tableLLL := tableLLLL ++ tableLLLR
theorem tableLLL_ok : tableLLL.all Quick14.good = true := by
  rw [tableLLL, List.all_append, tableLLLL_ok, tableLLLR_ok]; rfl
def tableLLRLLLR := Uni14B026 ++ Uni14B027
theorem tableLLRLLLR_ok : tableLLRLLLR.all Quick14.good = true := by
  rw [tableLLRLLLR, List.all_append, Uni14B026_ok, Uni14B027_ok]; rfl
def tableLLRLLL := Uni14B025 ++ tableLLRLLLR
theorem tableLLRLLL_ok : tableLLRLLL.all Quick14.good = true := by
  rw [tableLLRLLL, List.all_append, Uni14B025_ok, tableLLRLLLR_ok]; rfl
def tableLLRLLRR := Uni14B029 ++ Uni14B030
theorem tableLLRLLRR_ok : tableLLRLLRR.all Quick14.good = true := by
  rw [tableLLRLLRR, List.all_append, Uni14B029_ok, Uni14B030_ok]; rfl
def tableLLRLLR := Uni14B028 ++ tableLLRLLRR
theorem tableLLRLLR_ok : tableLLRLLR.all Quick14.good = true := by
  rw [tableLLRLLR, List.all_append, Uni14B028_ok, tableLLRLLRR_ok]; rfl
def tableLLRLL := tableLLRLLL ++ tableLLRLLR
theorem tableLLRLL_ok : tableLLRLL.all Quick14.good = true := by
  rw [tableLLRLL, List.all_append, tableLLRLLL_ok, tableLLRLLR_ok]; rfl
def tableLLRLRLR := Uni14B032 ++ Uni14B033
theorem tableLLRLRLR_ok : tableLLRLRLR.all Quick14.good = true := by
  rw [tableLLRLRLR, List.all_append, Uni14B032_ok, Uni14B033_ok]; rfl
def tableLLRLRL := Uni14B031 ++ tableLLRLRLR
theorem tableLLRLRL_ok : tableLLRLRL.all Quick14.good = true := by
  rw [tableLLRLRL, List.all_append, Uni14B031_ok, tableLLRLRLR_ok]; rfl
def tableLLRLRRL := Uni14B034 ++ Uni14B035
theorem tableLLRLRRL_ok : tableLLRLRRL.all Quick14.good = true := by
  rw [tableLLRLRRL, List.all_append, Uni14B034_ok, Uni14B035_ok]; rfl
def tableLLRLRRR := Uni14B036 ++ Uni14B037
theorem tableLLRLRRR_ok : tableLLRLRRR.all Quick14.good = true := by
  rw [tableLLRLRRR, List.all_append, Uni14B036_ok, Uni14B037_ok]; rfl
def tableLLRLRR := tableLLRLRRL ++ tableLLRLRRR
theorem tableLLRLRR_ok : tableLLRLRR.all Quick14.good = true := by
  rw [tableLLRLRR, List.all_append, tableLLRLRRL_ok, tableLLRLRRR_ok]; rfl
def tableLLRLR := tableLLRLRL ++ tableLLRLRR
theorem tableLLRLR_ok : tableLLRLR.all Quick14.good = true := by
  rw [tableLLRLR, List.all_append, tableLLRLRL_ok, tableLLRLRR_ok]; rfl
def tableLLRL := tableLLRLL ++ tableLLRLR
theorem tableLLRL_ok : tableLLRL.all Quick14.good = true := by
  rw [tableLLRL, List.all_append, tableLLRLL_ok, tableLLRLR_ok]; rfl
def tableLLRRLLR := Uni14B039 ++ Uni14B040
theorem tableLLRRLLR_ok : tableLLRRLLR.all Quick14.good = true := by
  rw [tableLLRRLLR, List.all_append, Uni14B039_ok, Uni14B040_ok]; rfl
def tableLLRRLL := Uni14B038 ++ tableLLRRLLR
theorem tableLLRRLL_ok : tableLLRRLL.all Quick14.good = true := by
  rw [tableLLRRLL, List.all_append, Uni14B038_ok, tableLLRRLLR_ok]; rfl
def tableLLRRLRR := Uni14B042 ++ Uni14B043
theorem tableLLRRLRR_ok : tableLLRRLRR.all Quick14.good = true := by
  rw [tableLLRRLRR, List.all_append, Uni14B042_ok, Uni14B043_ok]; rfl
def tableLLRRLR := Uni14B041 ++ tableLLRRLRR
theorem tableLLRRLR_ok : tableLLRRLR.all Quick14.good = true := by
  rw [tableLLRRLR, List.all_append, Uni14B041_ok, tableLLRRLRR_ok]; rfl
def tableLLRRL := tableLLRRLL ++ tableLLRRLR
theorem tableLLRRL_ok : tableLLRRL.all Quick14.good = true := by
  rw [tableLLRRL, List.all_append, tableLLRRLL_ok, tableLLRRLR_ok]; rfl
def tableLLRRRLR := Uni14B045 ++ Uni14B046
theorem tableLLRRRLR_ok : tableLLRRRLR.all Quick14.good = true := by
  rw [tableLLRRRLR, List.all_append, Uni14B045_ok, Uni14B046_ok]; rfl
def tableLLRRRL := Uni14B044 ++ tableLLRRRLR
theorem tableLLRRRL_ok : tableLLRRRL.all Quick14.good = true := by
  rw [tableLLRRRL, List.all_append, Uni14B044_ok, tableLLRRRLR_ok]; rfl
def tableLLRRRRL := Uni14B047 ++ Uni14B048
theorem tableLLRRRRL_ok : tableLLRRRRL.all Quick14.good = true := by
  rw [tableLLRRRRL, List.all_append, Uni14B047_ok, Uni14B048_ok]; rfl
def tableLLRRRRR := Uni14B049 ++ Uni14B050
theorem tableLLRRRRR_ok : tableLLRRRRR.all Quick14.good = true := by
  rw [tableLLRRRRR, List.all_append, Uni14B049_ok, Uni14B050_ok]; rfl
def tableLLRRRR := tableLLRRRRL ++ tableLLRRRRR
theorem tableLLRRRR_ok : tableLLRRRR.all Quick14.good = true := by
  rw [tableLLRRRR, List.all_append, tableLLRRRRL_ok, tableLLRRRRR_ok]; rfl
def tableLLRRR := tableLLRRRL ++ tableLLRRRR
theorem tableLLRRR_ok : tableLLRRR.all Quick14.good = true := by
  rw [tableLLRRR, List.all_append, tableLLRRRL_ok, tableLLRRRR_ok]; rfl
def tableLLRR := tableLLRRL ++ tableLLRRR
theorem tableLLRR_ok : tableLLRR.all Quick14.good = true := by
  rw [tableLLRR, List.all_append, tableLLRRL_ok, tableLLRRR_ok]; rfl
def tableLLR := tableLLRL ++ tableLLRR
theorem tableLLR_ok : tableLLR.all Quick14.good = true := by
  rw [tableLLR, List.all_append, tableLLRL_ok, tableLLRR_ok]; rfl
def tableLL := tableLLL ++ tableLLR
theorem tableLL_ok : tableLL.all Quick14.good = true := by
  rw [tableLL, List.all_append, tableLLL_ok, tableLLR_ok]; rfl
def tableLRLLLLR := Uni14B052 ++ Uni14B053
theorem tableLRLLLLR_ok : tableLRLLLLR.all Quick14.good = true := by
  rw [tableLRLLLLR, List.all_append, Uni14B052_ok, Uni14B053_ok]; rfl
def tableLRLLLL := Uni14B051 ++ tableLRLLLLR
theorem tableLRLLLL_ok : tableLRLLLL.all Quick14.good = true := by
  rw [tableLRLLLL, List.all_append, Uni14B051_ok, tableLRLLLLR_ok]; rfl
def tableLRLLLRR := Uni14B055 ++ Uni14B056
theorem tableLRLLLRR_ok : tableLRLLLRR.all Quick14.good = true := by
  rw [tableLRLLLRR, List.all_append, Uni14B055_ok, Uni14B056_ok]; rfl
def tableLRLLLR := Uni14B054 ++ tableLRLLLRR
theorem tableLRLLLR_ok : tableLRLLLR.all Quick14.good = true := by
  rw [tableLRLLLR, List.all_append, Uni14B054_ok, tableLRLLLRR_ok]; rfl
def tableLRLLL := tableLRLLLL ++ tableLRLLLR
theorem tableLRLLL_ok : tableLRLLL.all Quick14.good = true := by
  rw [tableLRLLL, List.all_append, tableLRLLLL_ok, tableLRLLLR_ok]; rfl
def tableLRLLRLR := Uni14B058 ++ Uni14B059
theorem tableLRLLRLR_ok : tableLRLLRLR.all Quick14.good = true := by
  rw [tableLRLLRLR, List.all_append, Uni14B058_ok, Uni14B059_ok]; rfl
def tableLRLLRL := Uni14B057 ++ tableLRLLRLR
theorem tableLRLLRL_ok : tableLRLLRL.all Quick14.good = true := by
  rw [tableLRLLRL, List.all_append, Uni14B057_ok, tableLRLLRLR_ok]; rfl
def tableLRLLRRR := Uni14B061 ++ Uni14B062
theorem tableLRLLRRR_ok : tableLRLLRRR.all Quick14.good = true := by
  rw [tableLRLLRRR, List.all_append, Uni14B061_ok, Uni14B062_ok]; rfl
def tableLRLLRR := Uni14B060 ++ tableLRLLRRR
theorem tableLRLLRR_ok : tableLRLLRR.all Quick14.good = true := by
  rw [tableLRLLRR, List.all_append, Uni14B060_ok, tableLRLLRRR_ok]; rfl
def tableLRLLR := tableLRLLRL ++ tableLRLLRR
theorem tableLRLLR_ok : tableLRLLR.all Quick14.good = true := by
  rw [tableLRLLR, List.all_append, tableLRLLRL_ok, tableLRLLRR_ok]; rfl
def tableLRLL := tableLRLLL ++ tableLRLLR
theorem tableLRLL_ok : tableLRLL.all Quick14.good = true := by
  rw [tableLRLL, List.all_append, tableLRLLL_ok, tableLRLLR_ok]; rfl
def tableLRLRLLR := Uni14B064 ++ Uni14B065
theorem tableLRLRLLR_ok : tableLRLRLLR.all Quick14.good = true := by
  rw [tableLRLRLLR, List.all_append, Uni14B064_ok, Uni14B065_ok]; rfl
def tableLRLRLL := Uni14B063 ++ tableLRLRLLR
theorem tableLRLRLL_ok : tableLRLRLL.all Quick14.good = true := by
  rw [tableLRLRLL, List.all_append, Uni14B063_ok, tableLRLRLLR_ok]; rfl
def tableLRLRLRR := Uni14B067 ++ Uni14B068
theorem tableLRLRLRR_ok : tableLRLRLRR.all Quick14.good = true := by
  rw [tableLRLRLRR, List.all_append, Uni14B067_ok, Uni14B068_ok]; rfl
def tableLRLRLR := Uni14B066 ++ tableLRLRLRR
theorem tableLRLRLR_ok : tableLRLRLR.all Quick14.good = true := by
  rw [tableLRLRLR, List.all_append, Uni14B066_ok, tableLRLRLRR_ok]; rfl
def tableLRLRL := tableLRLRLL ++ tableLRLRLR
theorem tableLRLRL_ok : tableLRLRL.all Quick14.good = true := by
  rw [tableLRLRL, List.all_append, tableLRLRLL_ok, tableLRLRLR_ok]; rfl
def tableLRLRRLR := Uni14B070 ++ Uni14B071
theorem tableLRLRRLR_ok : tableLRLRRLR.all Quick14.good = true := by
  rw [tableLRLRRLR, List.all_append, Uni14B070_ok, Uni14B071_ok]; rfl
def tableLRLRRL := Uni14B069 ++ tableLRLRRLR
theorem tableLRLRRL_ok : tableLRLRRL.all Quick14.good = true := by
  rw [tableLRLRRL, List.all_append, Uni14B069_ok, tableLRLRRLR_ok]; rfl
def tableLRLRRRL := Uni14B072 ++ Uni14B073
theorem tableLRLRRRL_ok : tableLRLRRRL.all Quick14.good = true := by
  rw [tableLRLRRRL, List.all_append, Uni14B072_ok, Uni14B073_ok]; rfl
def tableLRLRRRR := Uni14B074 ++ Uni14B075
theorem tableLRLRRRR_ok : tableLRLRRRR.all Quick14.good = true := by
  rw [tableLRLRRRR, List.all_append, Uni14B074_ok, Uni14B075_ok]; rfl
def tableLRLRRR := tableLRLRRRL ++ tableLRLRRRR
theorem tableLRLRRR_ok : tableLRLRRR.all Quick14.good = true := by
  rw [tableLRLRRR, List.all_append, tableLRLRRRL_ok, tableLRLRRRR_ok]; rfl
def tableLRLRR := tableLRLRRL ++ tableLRLRRR
theorem tableLRLRR_ok : tableLRLRR.all Quick14.good = true := by
  rw [tableLRLRR, List.all_append, tableLRLRRL_ok, tableLRLRRR_ok]; rfl
def tableLRLR := tableLRLRL ++ tableLRLRR
theorem tableLRLR_ok : tableLRLR.all Quick14.good = true := by
  rw [tableLRLR, List.all_append, tableLRLRL_ok, tableLRLRR_ok]; rfl
def tableLRL := tableLRLL ++ tableLRLR
theorem tableLRL_ok : tableLRL.all Quick14.good = true := by
  rw [tableLRL, List.all_append, tableLRLL_ok, tableLRLR_ok]; rfl
def tableLRRLLLR := Uni14B077 ++ Uni14B078
theorem tableLRRLLLR_ok : tableLRRLLLR.all Quick14.good = true := by
  rw [tableLRRLLLR, List.all_append, Uni14B077_ok, Uni14B078_ok]; rfl
def tableLRRLLL := Uni14B076 ++ tableLRRLLLR
theorem tableLRRLLL_ok : tableLRRLLL.all Quick14.good = true := by
  rw [tableLRRLLL, List.all_append, Uni14B076_ok, tableLRRLLLR_ok]; rfl
def tableLRRLLRR := Uni14B080 ++ Uni14B081
theorem tableLRRLLRR_ok : tableLRRLLRR.all Quick14.good = true := by
  rw [tableLRRLLRR, List.all_append, Uni14B080_ok, Uni14B081_ok]; rfl
def tableLRRLLR := Uni14B079 ++ tableLRRLLRR
theorem tableLRRLLR_ok : tableLRRLLR.all Quick14.good = true := by
  rw [tableLRRLLR, List.all_append, Uni14B079_ok, tableLRRLLRR_ok]; rfl
def tableLRRLL := tableLRRLLL ++ tableLRRLLR
theorem tableLRRLL_ok : tableLRRLL.all Quick14.good = true := by
  rw [tableLRRLL, List.all_append, tableLRRLLL_ok, tableLRRLLR_ok]; rfl
def tableLRRLRLR := Uni14B083 ++ Uni14B084
theorem tableLRRLRLR_ok : tableLRRLRLR.all Quick14.good = true := by
  rw [tableLRRLRLR, List.all_append, Uni14B083_ok, Uni14B084_ok]; rfl
def tableLRRLRL := Uni14B082 ++ tableLRRLRLR
theorem tableLRRLRL_ok : tableLRRLRL.all Quick14.good = true := by
  rw [tableLRRLRL, List.all_append, Uni14B082_ok, tableLRRLRLR_ok]; rfl
def tableLRRLRRL := Uni14B085 ++ Uni14B086
theorem tableLRRLRRL_ok : tableLRRLRRL.all Quick14.good = true := by
  rw [tableLRRLRRL, List.all_append, Uni14B085_ok, Uni14B086_ok]; rfl
def tableLRRLRRR := Uni14B087 ++ Uni14B088
theorem tableLRRLRRR_ok : tableLRRLRRR.all Quick14.good = true := by
  rw [tableLRRLRRR, List.all_append, Uni14B087_ok, Uni14B088_ok]; rfl
def tableLRRLRR := tableLRRLRRL ++ tableLRRLRRR
theorem tableLRRLRR_ok : tableLRRLRR.all Quick14.good = true := by
  rw [tableLRRLRR, List.all_append, tableLRRLRRL_ok, tableLRRLRRR_ok]; rfl
def tableLRRLR := tableLRRLRL ++ tableLRRLRR
theorem tableLRRLR_ok : tableLRRLR.all Quick14.good = true := by
  rw [tableLRRLR, List.all_append, tableLRRLRL_ok, tableLRRLRR_ok]; rfl
def tableLRRL := tableLRRLL ++ tableLRRLR
theorem tableLRRL_ok : tableLRRL.all Quick14.good = true := by
  rw [tableLRRL, List.all_append, tableLRRLL_ok, tableLRRLR_ok]; rfl
def tableLRRRLLR := Uni14B090 ++ Uni14B091
theorem tableLRRRLLR_ok : tableLRRRLLR.all Quick14.good = true := by
  rw [tableLRRRLLR, List.all_append, Uni14B090_ok, Uni14B091_ok]; rfl
def tableLRRRLL := Uni14B089 ++ tableLRRRLLR
theorem tableLRRRLL_ok : tableLRRRLL.all Quick14.good = true := by
  rw [tableLRRRLL, List.all_append, Uni14B089_ok, tableLRRRLLR_ok]; rfl
def tableLRRRLRR := Uni14B093 ++ Uni14B094
theorem tableLRRRLRR_ok : tableLRRRLRR.all Quick14.good = true := by
  rw [tableLRRRLRR, List.all_append, Uni14B093_ok, Uni14B094_ok]; rfl
def tableLRRRLR := Uni14B092 ++ tableLRRRLRR
theorem tableLRRRLR_ok : tableLRRRLR.all Quick14.good = true := by
  rw [tableLRRRLR, List.all_append, Uni14B092_ok, tableLRRRLRR_ok]; rfl
def tableLRRRL := tableLRRRLL ++ tableLRRRLR
theorem tableLRRRL_ok : tableLRRRL.all Quick14.good = true := by
  rw [tableLRRRL, List.all_append, tableLRRRLL_ok, tableLRRRLR_ok]; rfl
def tableLRRRRLR := Uni14B096 ++ Uni14B097
theorem tableLRRRRLR_ok : tableLRRRRLR.all Quick14.good = true := by
  rw [tableLRRRRLR, List.all_append, Uni14B096_ok, Uni14B097_ok]; rfl
def tableLRRRRL := Uni14B095 ++ tableLRRRRLR
theorem tableLRRRRL_ok : tableLRRRRL.all Quick14.good = true := by
  rw [tableLRRRRL, List.all_append, Uni14B095_ok, tableLRRRRLR_ok]; rfl
def tableLRRRRRL := Uni14B098 ++ Uni14B099
theorem tableLRRRRRL_ok : tableLRRRRRL.all Quick14.good = true := by
  rw [tableLRRRRRL, List.all_append, Uni14B098_ok, Uni14B099_ok]; rfl
def tableLRRRRRR := Uni14B100 ++ Uni14B101
theorem tableLRRRRRR_ok : tableLRRRRRR.all Quick14.good = true := by
  rw [tableLRRRRRR, List.all_append, Uni14B100_ok, Uni14B101_ok]; rfl
def tableLRRRRR := tableLRRRRRL ++ tableLRRRRRR
theorem tableLRRRRR_ok : tableLRRRRR.all Quick14.good = true := by
  rw [tableLRRRRR, List.all_append, tableLRRRRRL_ok, tableLRRRRRR_ok]; rfl
def tableLRRRR := tableLRRRRL ++ tableLRRRRR
theorem tableLRRRR_ok : tableLRRRR.all Quick14.good = true := by
  rw [tableLRRRR, List.all_append, tableLRRRRL_ok, tableLRRRRR_ok]; rfl
def tableLRRR := tableLRRRL ++ tableLRRRR
theorem tableLRRR_ok : tableLRRR.all Quick14.good = true := by
  rw [tableLRRR, List.all_append, tableLRRRL_ok, tableLRRRR_ok]; rfl
def tableLRR := tableLRRL ++ tableLRRR
theorem tableLRR_ok : tableLRR.all Quick14.good = true := by
  rw [tableLRR, List.all_append, tableLRRL_ok, tableLRRR_ok]; rfl
def tableLR := tableLRL ++ tableLRR
theorem tableLR_ok : tableLR.all Quick14.good = true := by
  rw [tableLR, List.all_append, tableLRL_ok, tableLRR_ok]; rfl
def tableL := tableLL ++ tableLR
theorem tableL_ok : tableL.all Quick14.good = true := by
  rw [tableL, List.all_append, tableLL_ok, tableLR_ok]; rfl
def tableRLLLLLR := Uni14B103 ++ Uni14B104
theorem tableRLLLLLR_ok : tableRLLLLLR.all Quick14.good = true := by
  rw [tableRLLLLLR, List.all_append, Uni14B103_ok, Uni14B104_ok]; rfl
def tableRLLLLL := Uni14B102 ++ tableRLLLLLR
theorem tableRLLLLL_ok : tableRLLLLL.all Quick14.good = true := by
  rw [tableRLLLLL, List.all_append, Uni14B102_ok, tableRLLLLLR_ok]; rfl
def tableRLLLLRR := Uni14B106 ++ Uni14B107
theorem tableRLLLLRR_ok : tableRLLLLRR.all Quick14.good = true := by
  rw [tableRLLLLRR, List.all_append, Uni14B106_ok, Uni14B107_ok]; rfl
def tableRLLLLR := Uni14B105 ++ tableRLLLLRR
theorem tableRLLLLR_ok : tableRLLLLR.all Quick14.good = true := by
  rw [tableRLLLLR, List.all_append, Uni14B105_ok, tableRLLLLRR_ok]; rfl
def tableRLLLL := tableRLLLLL ++ tableRLLLLR
theorem tableRLLLL_ok : tableRLLLL.all Quick14.good = true := by
  rw [tableRLLLL, List.all_append, tableRLLLLL_ok, tableRLLLLR_ok]; rfl
def tableRLLLRLR := Uni14B109 ++ Uni14B110
theorem tableRLLLRLR_ok : tableRLLLRLR.all Quick14.good = true := by
  rw [tableRLLLRLR, List.all_append, Uni14B109_ok, Uni14B110_ok]; rfl
def tableRLLLRL := Uni14B108 ++ tableRLLLRLR
theorem tableRLLLRL_ok : tableRLLLRL.all Quick14.good = true := by
  rw [tableRLLLRL, List.all_append, Uni14B108_ok, tableRLLLRLR_ok]; rfl
def tableRLLLRRR := Uni14B112 ++ Uni14B113
theorem tableRLLLRRR_ok : tableRLLLRRR.all Quick14.good = true := by
  rw [tableRLLLRRR, List.all_append, Uni14B112_ok, Uni14B113_ok]; rfl
def tableRLLLRR := Uni14B111 ++ tableRLLLRRR
theorem tableRLLLRR_ok : tableRLLLRR.all Quick14.good = true := by
  rw [tableRLLLRR, List.all_append, Uni14B111_ok, tableRLLLRRR_ok]; rfl
def tableRLLLR := tableRLLLRL ++ tableRLLLRR
theorem tableRLLLR_ok : tableRLLLR.all Quick14.good = true := by
  rw [tableRLLLR, List.all_append, tableRLLLRL_ok, tableRLLLRR_ok]; rfl
def tableRLLL := tableRLLLL ++ tableRLLLR
theorem tableRLLL_ok : tableRLLL.all Quick14.good = true := by
  rw [tableRLLL, List.all_append, tableRLLLL_ok, tableRLLLR_ok]; rfl
def tableRLLRLLR := Uni14B115 ++ Uni14B116
theorem tableRLLRLLR_ok : tableRLLRLLR.all Quick14.good = true := by
  rw [tableRLLRLLR, List.all_append, Uni14B115_ok, Uni14B116_ok]; rfl
def tableRLLRLL := Uni14B114 ++ tableRLLRLLR
theorem tableRLLRLL_ok : tableRLLRLL.all Quick14.good = true := by
  rw [tableRLLRLL, List.all_append, Uni14B114_ok, tableRLLRLLR_ok]; rfl
def tableRLLRLRR := Uni14B118 ++ Uni14B119
theorem tableRLLRLRR_ok : tableRLLRLRR.all Quick14.good = true := by
  rw [tableRLLRLRR, List.all_append, Uni14B118_ok, Uni14B119_ok]; rfl
def tableRLLRLR := Uni14B117 ++ tableRLLRLRR
theorem tableRLLRLR_ok : tableRLLRLR.all Quick14.good = true := by
  rw [tableRLLRLR, List.all_append, Uni14B117_ok, tableRLLRLRR_ok]; rfl
def tableRLLRL := tableRLLRLL ++ tableRLLRLR
theorem tableRLLRL_ok : tableRLLRL.all Quick14.good = true := by
  rw [tableRLLRL, List.all_append, tableRLLRLL_ok, tableRLLRLR_ok]; rfl
def tableRLLRRLR := Uni14B121 ++ Uni14B122
theorem tableRLLRRLR_ok : tableRLLRRLR.all Quick14.good = true := by
  rw [tableRLLRRLR, List.all_append, Uni14B121_ok, Uni14B122_ok]; rfl
def tableRLLRRL := Uni14B120 ++ tableRLLRRLR
theorem tableRLLRRL_ok : tableRLLRRL.all Quick14.good = true := by
  rw [tableRLLRRL, List.all_append, Uni14B120_ok, tableRLLRRLR_ok]; rfl
def tableRLLRRRL := Uni14B123 ++ Uni14B124
theorem tableRLLRRRL_ok : tableRLLRRRL.all Quick14.good = true := by
  rw [tableRLLRRRL, List.all_append, Uni14B123_ok, Uni14B124_ok]; rfl
def tableRLLRRRR := Uni14B125 ++ Uni14B126
theorem tableRLLRRRR_ok : tableRLLRRRR.all Quick14.good = true := by
  rw [tableRLLRRRR, List.all_append, Uni14B125_ok, Uni14B126_ok]; rfl
def tableRLLRRR := tableRLLRRRL ++ tableRLLRRRR
theorem tableRLLRRR_ok : tableRLLRRR.all Quick14.good = true := by
  rw [tableRLLRRR, List.all_append, tableRLLRRRL_ok, tableRLLRRRR_ok]; rfl
def tableRLLRR := tableRLLRRL ++ tableRLLRRR
theorem tableRLLRR_ok : tableRLLRR.all Quick14.good = true := by
  rw [tableRLLRR, List.all_append, tableRLLRRL_ok, tableRLLRRR_ok]; rfl
def tableRLLR := tableRLLRL ++ tableRLLRR
theorem tableRLLR_ok : tableRLLR.all Quick14.good = true := by
  rw [tableRLLR, List.all_append, tableRLLRL_ok, tableRLLRR_ok]; rfl
def tableRLL := tableRLLL ++ tableRLLR
theorem tableRLL_ok : tableRLL.all Quick14.good = true := by
  rw [tableRLL, List.all_append, tableRLLL_ok, tableRLLR_ok]; rfl
def tableRLRLLLR := Uni14B128 ++ Uni14B129
theorem tableRLRLLLR_ok : tableRLRLLLR.all Quick14.good = true := by
  rw [tableRLRLLLR, List.all_append, Uni14B128_ok, Uni14B129_ok]; rfl
def tableRLRLLL := Uni14B127 ++ tableRLRLLLR
theorem tableRLRLLL_ok : tableRLRLLL.all Quick14.good = true := by
  rw [tableRLRLLL, List.all_append, Uni14B127_ok, tableRLRLLLR_ok]; rfl
def tableRLRLLRR := Uni14B131 ++ Uni14B132
theorem tableRLRLLRR_ok : tableRLRLLRR.all Quick14.good = true := by
  rw [tableRLRLLRR, List.all_append, Uni14B131_ok, Uni14B132_ok]; rfl
def tableRLRLLR := Uni14B130 ++ tableRLRLLRR
theorem tableRLRLLR_ok : tableRLRLLR.all Quick14.good = true := by
  rw [tableRLRLLR, List.all_append, Uni14B130_ok, tableRLRLLRR_ok]; rfl
def tableRLRLL := tableRLRLLL ++ tableRLRLLR
theorem tableRLRLL_ok : tableRLRLL.all Quick14.good = true := by
  rw [tableRLRLL, List.all_append, tableRLRLLL_ok, tableRLRLLR_ok]; rfl
def tableRLRLRLR := Uni14B134 ++ Uni14B135
theorem tableRLRLRLR_ok : tableRLRLRLR.all Quick14.good = true := by
  rw [tableRLRLRLR, List.all_append, Uni14B134_ok, Uni14B135_ok]; rfl
def tableRLRLRL := Uni14B133 ++ tableRLRLRLR
theorem tableRLRLRL_ok : tableRLRLRL.all Quick14.good = true := by
  rw [tableRLRLRL, List.all_append, Uni14B133_ok, tableRLRLRLR_ok]; rfl
def tableRLRLRRL := Uni14B136 ++ Uni14B137
theorem tableRLRLRRL_ok : tableRLRLRRL.all Quick14.good = true := by
  rw [tableRLRLRRL, List.all_append, Uni14B136_ok, Uni14B137_ok]; rfl
def tableRLRLRRR := Uni14B138 ++ Uni14B139
theorem tableRLRLRRR_ok : tableRLRLRRR.all Quick14.good = true := by
  rw [tableRLRLRRR, List.all_append, Uni14B138_ok, Uni14B139_ok]; rfl
def tableRLRLRR := tableRLRLRRL ++ tableRLRLRRR
theorem tableRLRLRR_ok : tableRLRLRR.all Quick14.good = true := by
  rw [tableRLRLRR, List.all_append, tableRLRLRRL_ok, tableRLRLRRR_ok]; rfl
def tableRLRLR := tableRLRLRL ++ tableRLRLRR
theorem tableRLRLR_ok : tableRLRLR.all Quick14.good = true := by
  rw [tableRLRLR, List.all_append, tableRLRLRL_ok, tableRLRLRR_ok]; rfl
def tableRLRL := tableRLRLL ++ tableRLRLR
theorem tableRLRL_ok : tableRLRL.all Quick14.good = true := by
  rw [tableRLRL, List.all_append, tableRLRLL_ok, tableRLRLR_ok]; rfl
def tableRLRRLLR := Uni14B141 ++ Uni14B142
theorem tableRLRRLLR_ok : tableRLRRLLR.all Quick14.good = true := by
  rw [tableRLRRLLR, List.all_append, Uni14B141_ok, Uni14B142_ok]; rfl
def tableRLRRLL := Uni14B140 ++ tableRLRRLLR
theorem tableRLRRLL_ok : tableRLRRLL.all Quick14.good = true := by
  rw [tableRLRRLL, List.all_append, Uni14B140_ok, tableRLRRLLR_ok]; rfl
def tableRLRRLRR := Uni14B144 ++ Uni14B145
theorem tableRLRRLRR_ok : tableRLRRLRR.all Quick14.good = true := by
  rw [tableRLRRLRR, List.all_append, Uni14B144_ok, Uni14B145_ok]; rfl
def tableRLRRLR := Uni14B143 ++ tableRLRRLRR
theorem tableRLRRLR_ok : tableRLRRLR.all Quick14.good = true := by
  rw [tableRLRRLR, List.all_append, Uni14B143_ok, tableRLRRLRR_ok]; rfl
def tableRLRRL := tableRLRRLL ++ tableRLRRLR
theorem tableRLRRL_ok : tableRLRRL.all Quick14.good = true := by
  rw [tableRLRRL, List.all_append, tableRLRRLL_ok, tableRLRRLR_ok]; rfl
def tableRLRRRLR := Uni14B147 ++ Uni14B148
theorem tableRLRRRLR_ok : tableRLRRRLR.all Quick14.good = true := by
  rw [tableRLRRRLR, List.all_append, Uni14B147_ok, Uni14B148_ok]; rfl
def tableRLRRRL := Uni14B146 ++ tableRLRRRLR
theorem tableRLRRRL_ok : tableRLRRRL.all Quick14.good = true := by
  rw [tableRLRRRL, List.all_append, Uni14B146_ok, tableRLRRRLR_ok]; rfl
def tableRLRRRRL := Uni14B149 ++ Uni14B150
theorem tableRLRRRRL_ok : tableRLRRRRL.all Quick14.good = true := by
  rw [tableRLRRRRL, List.all_append, Uni14B149_ok, Uni14B150_ok]; rfl
def tableRLRRRRR := Uni14B151 ++ Uni14B152
theorem tableRLRRRRR_ok : tableRLRRRRR.all Quick14.good = true := by
  rw [tableRLRRRRR, List.all_append, Uni14B151_ok, Uni14B152_ok]; rfl
def tableRLRRRR := tableRLRRRRL ++ tableRLRRRRR
theorem tableRLRRRR_ok : tableRLRRRR.all Quick14.good = true := by
  rw [tableRLRRRR, List.all_append, tableRLRRRRL_ok, tableRLRRRRR_ok]; rfl
def tableRLRRR := tableRLRRRL ++ tableRLRRRR
theorem tableRLRRR_ok : tableRLRRR.all Quick14.good = true := by
  rw [tableRLRRR, List.all_append, tableRLRRRL_ok, tableRLRRRR_ok]; rfl
def tableRLRR := tableRLRRL ++ tableRLRRR
theorem tableRLRR_ok : tableRLRR.all Quick14.good = true := by
  rw [tableRLRR, List.all_append, tableRLRRL_ok, tableRLRRR_ok]; rfl
def tableRLR := tableRLRL ++ tableRLRR
theorem tableRLR_ok : tableRLR.all Quick14.good = true := by
  rw [tableRLR, List.all_append, tableRLRL_ok, tableRLRR_ok]; rfl
def tableRL := tableRLL ++ tableRLR
theorem tableRL_ok : tableRL.all Quick14.good = true := by
  rw [tableRL, List.all_append, tableRLL_ok, tableRLR_ok]; rfl
def tableRRLLLLR := Uni14B154 ++ Uni14B155
theorem tableRRLLLLR_ok : tableRRLLLLR.all Quick14.good = true := by
  rw [tableRRLLLLR, List.all_append, Uni14B154_ok, Uni14B155_ok]; rfl
def tableRRLLLL := Uni14B153 ++ tableRRLLLLR
theorem tableRRLLLL_ok : tableRRLLLL.all Quick14.good = true := by
  rw [tableRRLLLL, List.all_append, Uni14B153_ok, tableRRLLLLR_ok]; rfl
def tableRRLLLRR := Uni14B157 ++ Uni14B158
theorem tableRRLLLRR_ok : tableRRLLLRR.all Quick14.good = true := by
  rw [tableRRLLLRR, List.all_append, Uni14B157_ok, Uni14B158_ok]; rfl
def tableRRLLLR := Uni14B156 ++ tableRRLLLRR
theorem tableRRLLLR_ok : tableRRLLLR.all Quick14.good = true := by
  rw [tableRRLLLR, List.all_append, Uni14B156_ok, tableRRLLLRR_ok]; rfl
def tableRRLLL := tableRRLLLL ++ tableRRLLLR
theorem tableRRLLL_ok : tableRRLLL.all Quick14.good = true := by
  rw [tableRRLLL, List.all_append, tableRRLLLL_ok, tableRRLLLR_ok]; rfl
def tableRRLLRLR := Uni14B160 ++ Uni14B161
theorem tableRRLLRLR_ok : tableRRLLRLR.all Quick14.good = true := by
  rw [tableRRLLRLR, List.all_append, Uni14B160_ok, Uni14B161_ok]; rfl
def tableRRLLRL := Uni14B159 ++ tableRRLLRLR
theorem tableRRLLRL_ok : tableRRLLRL.all Quick14.good = true := by
  rw [tableRRLLRL, List.all_append, Uni14B159_ok, tableRRLLRLR_ok]; rfl
def tableRRLLRRR := Uni14B163 ++ Uni14B164
theorem tableRRLLRRR_ok : tableRRLLRRR.all Quick14.good = true := by
  rw [tableRRLLRRR, List.all_append, Uni14B163_ok, Uni14B164_ok]; rfl
def tableRRLLRR := Uni14B162 ++ tableRRLLRRR
theorem tableRRLLRR_ok : tableRRLLRR.all Quick14.good = true := by
  rw [tableRRLLRR, List.all_append, Uni14B162_ok, tableRRLLRRR_ok]; rfl
def tableRRLLR := tableRRLLRL ++ tableRRLLRR
theorem tableRRLLR_ok : tableRRLLR.all Quick14.good = true := by
  rw [tableRRLLR, List.all_append, tableRRLLRL_ok, tableRRLLRR_ok]; rfl
def tableRRLL := tableRRLLL ++ tableRRLLR
theorem tableRRLL_ok : tableRRLL.all Quick14.good = true := by
  rw [tableRRLL, List.all_append, tableRRLLL_ok, tableRRLLR_ok]; rfl
def tableRRLRLLR := Uni14B166 ++ Uni14B167
theorem tableRRLRLLR_ok : tableRRLRLLR.all Quick14.good = true := by
  rw [tableRRLRLLR, List.all_append, Uni14B166_ok, Uni14B167_ok]; rfl
def tableRRLRLL := Uni14B165 ++ tableRRLRLLR
theorem tableRRLRLL_ok : tableRRLRLL.all Quick14.good = true := by
  rw [tableRRLRLL, List.all_append, Uni14B165_ok, tableRRLRLLR_ok]; rfl
def tableRRLRLRR := Uni14B169 ++ Uni14B170
theorem tableRRLRLRR_ok : tableRRLRLRR.all Quick14.good = true := by
  rw [tableRRLRLRR, List.all_append, Uni14B169_ok, Uni14B170_ok]; rfl
def tableRRLRLR := Uni14B168 ++ tableRRLRLRR
theorem tableRRLRLR_ok : tableRRLRLR.all Quick14.good = true := by
  rw [tableRRLRLR, List.all_append, Uni14B168_ok, tableRRLRLRR_ok]; rfl
def tableRRLRL := tableRRLRLL ++ tableRRLRLR
theorem tableRRLRL_ok : tableRRLRL.all Quick14.good = true := by
  rw [tableRRLRL, List.all_append, tableRRLRLL_ok, tableRRLRLR_ok]; rfl
def tableRRLRRLR := Uni14B172 ++ Uni14B173
theorem tableRRLRRLR_ok : tableRRLRRLR.all Quick14.good = true := by
  rw [tableRRLRRLR, List.all_append, Uni14B172_ok, Uni14B173_ok]; rfl
def tableRRLRRL := Uni14B171 ++ tableRRLRRLR
theorem tableRRLRRL_ok : tableRRLRRL.all Quick14.good = true := by
  rw [tableRRLRRL, List.all_append, Uni14B171_ok, tableRRLRRLR_ok]; rfl
def tableRRLRRRL := Uni14B174 ++ Uni14B175
theorem tableRRLRRRL_ok : tableRRLRRRL.all Quick14.good = true := by
  rw [tableRRLRRRL, List.all_append, Uni14B174_ok, Uni14B175_ok]; rfl
def tableRRLRRRR := Uni14B176 ++ Uni14B177
theorem tableRRLRRRR_ok : tableRRLRRRR.all Quick14.good = true := by
  rw [tableRRLRRRR, List.all_append, Uni14B176_ok, Uni14B177_ok]; rfl
def tableRRLRRR := tableRRLRRRL ++ tableRRLRRRR
theorem tableRRLRRR_ok : tableRRLRRR.all Quick14.good = true := by
  rw [tableRRLRRR, List.all_append, tableRRLRRRL_ok, tableRRLRRRR_ok]; rfl
def tableRRLRR := tableRRLRRL ++ tableRRLRRR
theorem tableRRLRR_ok : tableRRLRR.all Quick14.good = true := by
  rw [tableRRLRR, List.all_append, tableRRLRRL_ok, tableRRLRRR_ok]; rfl
def tableRRLR := tableRRLRL ++ tableRRLRR
theorem tableRRLR_ok : tableRRLR.all Quick14.good = true := by
  rw [tableRRLR, List.all_append, tableRRLRL_ok, tableRRLRR_ok]; rfl
def tableRRL := tableRRLL ++ tableRRLR
theorem tableRRL_ok : tableRRL.all Quick14.good = true := by
  rw [tableRRL, List.all_append, tableRRLL_ok, tableRRLR_ok]; rfl
def tableRRRLLLR := Uni14B179 ++ Uni14B180
theorem tableRRRLLLR_ok : tableRRRLLLR.all Quick14.good = true := by
  rw [tableRRRLLLR, List.all_append, Uni14B179_ok, Uni14B180_ok]; rfl
def tableRRRLLL := Uni14B178 ++ tableRRRLLLR
theorem tableRRRLLL_ok : tableRRRLLL.all Quick14.good = true := by
  rw [tableRRRLLL, List.all_append, Uni14B178_ok, tableRRRLLLR_ok]; rfl
def tableRRRLLRR := Uni14B182 ++ Uni14B183
theorem tableRRRLLRR_ok : tableRRRLLRR.all Quick14.good = true := by
  rw [tableRRRLLRR, List.all_append, Uni14B182_ok, Uni14B183_ok]; rfl
def tableRRRLLR := Uni14B181 ++ tableRRRLLRR
theorem tableRRRLLR_ok : tableRRRLLR.all Quick14.good = true := by
  rw [tableRRRLLR, List.all_append, Uni14B181_ok, tableRRRLLRR_ok]; rfl
def tableRRRLL := tableRRRLLL ++ tableRRRLLR
theorem tableRRRLL_ok : tableRRRLL.all Quick14.good = true := by
  rw [tableRRRLL, List.all_append, tableRRRLLL_ok, tableRRRLLR_ok]; rfl
def tableRRRLRLR := Uni14B185 ++ Uni14B186
theorem tableRRRLRLR_ok : tableRRRLRLR.all Quick14.good = true := by
  rw [tableRRRLRLR, List.all_append, Uni14B185_ok, Uni14B186_ok]; rfl
def tableRRRLRL := Uni14B184 ++ tableRRRLRLR
theorem tableRRRLRL_ok : tableRRRLRL.all Quick14.good = true := by
  rw [tableRRRLRL, List.all_append, Uni14B184_ok, tableRRRLRLR_ok]; rfl
def tableRRRLRRL := Uni14B187 ++ Uni14B188
theorem tableRRRLRRL_ok : tableRRRLRRL.all Quick14.good = true := by
  rw [tableRRRLRRL, List.all_append, Uni14B187_ok, Uni14B188_ok]; rfl
def tableRRRLRRR := Uni14B189 ++ Uni14B190
theorem tableRRRLRRR_ok : tableRRRLRRR.all Quick14.good = true := by
  rw [tableRRRLRRR, List.all_append, Uni14B189_ok, Uni14B190_ok]; rfl
def tableRRRLRR := tableRRRLRRL ++ tableRRRLRRR
theorem tableRRRLRR_ok : tableRRRLRR.all Quick14.good = true := by
  rw [tableRRRLRR, List.all_append, tableRRRLRRL_ok, tableRRRLRRR_ok]; rfl
def tableRRRLR := tableRRRLRL ++ tableRRRLRR
theorem tableRRRLR_ok : tableRRRLR.all Quick14.good = true := by
  rw [tableRRRLR, List.all_append, tableRRRLRL_ok, tableRRRLRR_ok]; rfl
def tableRRRL := tableRRRLL ++ tableRRRLR
theorem tableRRRL_ok : tableRRRL.all Quick14.good = true := by
  rw [tableRRRL, List.all_append, tableRRRLL_ok, tableRRRLR_ok]; rfl
def tableRRRRLLR := Uni14B192 ++ Uni14B193
theorem tableRRRRLLR_ok : tableRRRRLLR.all Quick14.good = true := by
  rw [tableRRRRLLR, List.all_append, Uni14B192_ok, Uni14B193_ok]; rfl
def tableRRRRLL := Uni14B191 ++ tableRRRRLLR
theorem tableRRRRLL_ok : tableRRRRLL.all Quick14.good = true := by
  rw [tableRRRRLL, List.all_append, Uni14B191_ok, tableRRRRLLR_ok]; rfl
def tableRRRRLRR := Uni14B195 ++ Uni14B196
theorem tableRRRRLRR_ok : tableRRRRLRR.all Quick14.good = true := by
  rw [tableRRRRLRR, List.all_append, Uni14B195_ok, Uni14B196_ok]; rfl
def tableRRRRLR := Uni14B194 ++ tableRRRRLRR
theorem tableRRRRLR_ok : tableRRRRLR.all Quick14.good = true := by
  rw [tableRRRRLR, List.all_append, Uni14B194_ok, tableRRRRLRR_ok]; rfl
def tableRRRRL := tableRRRRLL ++ tableRRRRLR
theorem tableRRRRL_ok : tableRRRRL.all Quick14.good = true := by
  rw [tableRRRRL, List.all_append, tableRRRRLL_ok, tableRRRRLR_ok]; rfl
def tableRRRRRLR := Uni14B198 ++ Uni14B199
theorem tableRRRRRLR_ok : tableRRRRRLR.all Quick14.good = true := by
  rw [tableRRRRRLR, List.all_append, Uni14B198_ok, Uni14B199_ok]; rfl
def tableRRRRRL := Uni14B197 ++ tableRRRRRLR
theorem tableRRRRRL_ok : tableRRRRRL.all Quick14.good = true := by
  rw [tableRRRRRL, List.all_append, Uni14B197_ok, tableRRRRRLR_ok]; rfl
def tableRRRRRRL := Uni14B200 ++ Uni14B201
theorem tableRRRRRRL_ok : tableRRRRRRL.all Quick14.good = true := by
  rw [tableRRRRRRL, List.all_append, Uni14B200_ok, Uni14B201_ok]; rfl
def tableRRRRRRR := Uni14B202 ++ Uni14B203
theorem tableRRRRRRR_ok : tableRRRRRRR.all Quick14.good = true := by
  rw [tableRRRRRRR, List.all_append, Uni14B202_ok, Uni14B203_ok]; rfl
def tableRRRRRR := tableRRRRRRL ++ tableRRRRRRR
theorem tableRRRRRR_ok : tableRRRRRR.all Quick14.good = true := by
  rw [tableRRRRRR, List.all_append, tableRRRRRRL_ok, tableRRRRRRR_ok]; rfl
def tableRRRRR := tableRRRRRL ++ tableRRRRRR
theorem tableRRRRR_ok : tableRRRRR.all Quick14.good = true := by
  rw [tableRRRRR, List.all_append, tableRRRRRL_ok, tableRRRRRR_ok]; rfl
def tableRRRR := tableRRRRL ++ tableRRRRR
theorem tableRRRR_ok : tableRRRR.all Quick14.good = true := by
  rw [tableRRRR, List.all_append, tableRRRRL_ok, tableRRRRR_ok]; rfl
def tableRRR := tableRRRL ++ tableRRRR
theorem tableRRR_ok : tableRRR.all Quick14.good = true := by
  rw [tableRRR, List.all_append, tableRRRL_ok, tableRRRR_ok]; rfl
def tableRR := tableRRL ++ tableRRR
theorem tableRR_ok : tableRR.all Quick14.good = true := by
  rw [tableRR, List.all_append, tableRRL_ok, tableRRR_ok]; rfl
def tableR := tableRL ++ tableRR
theorem tableR_ok : tableR.all Quick14.good = true := by
  rw [tableR, List.all_append, tableRL_ok, tableRR_ok]; rfl
def table := tableL ++ tableR
theorem table_ok : table.all Quick14.good = true := by
  rw [table, List.all_append, tableL_ok, tableR_ok]; rfl
theorem count : table.length = 19569 := by decide +kernel
theorem verified {α : Type} (N : Finset α) (sz : N.card = 7) (r : Row) (listed : r ∈ table)
    (m : α → ℕ) (bound : ∀ i ∈ N, m i < 16384)
    (ind : ∀ i ∈ N, ∀ x y, bit (m i) x → bit (m i) y → edge r.g x y = false) :
    ∃ s : ℕ, base r.g s + 2 * ∑ i ∈ N, fee (m i) s < 36 :=
  average N sz r (Quick14.justify r (List.all_eq_true.mp table_ok r listed)) m bound ind
end Core14.Universal
