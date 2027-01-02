import First64
namespace Four64
open Audit64
set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
def row7 := (Codec64.parse [0, 0, 0, 5, 1, 6, 1, 5, 1, 5, 6, 1, 4, 1, 4, 136, 1, 4, 136, 137]).rows
def listed7 : List Raw64.Move := [⟨5,256,0,0,0⟩,⟨5,64,0,0,0⟩,⟨5,128,0,0,0⟩,⟨5,0,0,0,1⟩]
def paths7 : List (Path row7) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩]
theorem ok7 : Quick64.row row7 listed7 paths7 = true := by decide
def row8 := (Codec64.parse [0, 0, 1, 5, 1, 5, 0, 5, 1, 8, 1, 8, 135, 1, 4, 135, 136, 1, 4, 135, 136, 137, 1, 4, 135, 136, 137, 138]).rows
def listed8 : List Raw64.Move := [⟨2,264,0,0,0⟩,⟨2,520,0,0,0⟩,⟨2,136,0,0,0⟩,⟨3,256,4,0,1⟩,⟨3,512,4,0,1⟩,⟨3,128,4,0,1⟩,⟨2,256,0,0,1⟩,⟨2,512,0,0,1⟩,⟨2,8,0,0,1⟩,⟨2,128,0,0,1⟩,⟨10,584,1004,1,0⟩,⟨10,328,1004,1,0⟩,⟨10,200,1004,1,0⟩,⟨10,552,1004,1,0⟩,⟨10,296,1004,1,0⟩,⟨10,168,1004,1,0⟩,⟨10,580,1004,1,0⟩,⟨10,324,1004,1,0⟩,⟨10,196,1004,1,0⟩,⟨10,548,1004,1,0⟩,⟨10,292,1004,1,0⟩,⟨10,164,1004,1,0⟩]
def paths8 : List (Path row8) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩]
theorem ok8 : Quick64.row row8 listed8 paths8 = true := by decide
def row9 := (Codec64.parse [0, 0, 1, 5, 1, 5, 132, 1, 4, 132, 133, 1, 4, 132, 133, 134, 1, 5, 132, 133, 134, 135, 1, 4, 132, 133, 134, 135, 136, 1, 0, 10, 11, 12]).rows
def listed9 : List Raw64.Move := [⟨6,256,0,0,0⟩,⟨6,0,0,0,1⟩]
def paths9 : List (Path row9) := []
theorem ok9 : Quick64.row row9 listed9 paths9 = true := by decide
def row10 := (Codec64.parse [0, 0, 4, 0, 4, 5, 1, 5, 1, 4, 1, 6]).rows
def listed10 : List Raw64.Move := [⟨6,56,56,1,0⟩,⟨6,48,56,1,1⟩,⟨6,40,56,1,1⟩,⟨6,24,56,1,1⟩,⟨5,0,56,0,2⟩,⟨4,0,56,0,2⟩,⟨3,0,56,0,2⟩,⟨6,32,56,1,2⟩,⟨6,16,56,1,2⟩,⟨6,8,56,1,2⟩,⟨6,0,56,1,3⟩]
def paths10 : List (Path row10) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem ok10 : Quick64.row row10 listed10 paths10 = true := by decide
def row11 := (Codec64.parse [0, 0, 4, 1, 4, 0, 6, 1, 5, 132, 1, 5, 132, 134, 1, 7, 1, 7, 1, 4, 132, 134, 135]).rows
def listed11 : List Raw64.Move := [⟨2,64,0,0,0⟩,⟨2,128,0,0,0⟩,⟨2,0,0,0,1⟩]
def paths11 : List (Path row11) := []
theorem ok11 : Quick64.row row11 listed11 paths11 = true := by decide
def row12 := (Codec64.parse [0, 1, 1, 1, 4, 0, 4, 0, 4, 5, 6, 1, 8, 1, 8, 136]).rows
def listed12 : List Raw64.Move := [⟨1,68,0,0,0⟩,⟨1,132,0,0,0⟩,⟨2,64,2,0,1⟩,⟨2,128,2,0,1⟩,⟨1,4,0,0,1⟩,⟨1,64,0,0,1⟩,⟨1,128,0,0,1⟩,⟨8,140,206,1,0⟩,⟨8,76,206,1,0⟩,⟨8,138,206,1,0⟩,⟨8,74,206,1,0⟩,⟨7,0,206,0,2⟩,⟨6,0,206,0,2⟩,⟨3,0,206,0,2⟩,⟨2,0,206,0,2⟩,⟨1,0,206,0,2⟩,⟨8,136,206,1,1⟩,⟨8,72,206,1,1⟩,⟨8,132,206,1,1⟩,⟨8,68,206,1,1⟩,⟨8,12,206,1,1⟩,⟨8,130,206,1,1⟩,⟨8,66,206,1,1⟩,⟨8,10,206,1,1⟩,⟨8,128,206,1,2⟩,⟨8,64,206,1,2⟩,⟨8,8,206,1,2⟩,⟨8,4,206,1,2⟩,⟨8,2,206,1,2⟩]
def paths12 : List (Path row12) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,⟨⟨7,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩]⟩]
theorem ok12 : Quick64.row row12 listed12 paths12 = true := by decide
def row13 := (Codec64.parse [0, 1, 1, 131, 1, 4, 0, 4, 1, 4, 131, 132, 0, 5, 6, 9, 1, 8, 131, 132, 135, 1, 8, 131, 132, 135, 137]).rows
def listed13 : List Raw64.Move := [⟨5,8,0,0,0⟩,⟨5,0,0,0,1⟩]
def paths13 : List (Path row13) := []
theorem ok13 : Quick64.row row13 listed13 paths13 = true := by decide
def row14 := (Codec64.parse [0, 1, 4, 1, 1, 132, 1, 4, 0, 6, 7, 0, 4, 8, 9]).rows
def listed14 : List Raw64.Move := [⟨4,0,0,0,1⟩]
def paths14 : List (Path row14) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩]
theorem ok14 : Quick64.row row14 listed14 paths14 = true := by decide
def row15 := (Codec64.parse [0, 1, 4, 1, 4, 0, 4, 5, 0, 1, 8, 1, 8, 135, 1, 7, 8, 135, 136]).rows
def listed15 : List Raw64.Move := [⟨1,32,0,0,0⟩,⟨1,64,0,0,0⟩,⟨1,0,0,0,1⟩]
def paths15 : List (Path row15) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩]
theorem ok15 : Quick64.row row15 listed15 paths15 = true := by decide
def row16 := (Codec64.parse [0, 1, 4, 1, 4, 131, 1, 131, 0, 4, 6, 7, 0, 7, 1, 9, 131, 133, 1, 9, 131, 133, 136]).rows
def listed16 : List Raw64.Move := [⟨2,64,0,0,0⟩,⟨2,128,0,0,0⟩,⟨2,0,0,0,1⟩]
def paths16 : List (Path row16) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩]
theorem ok16 : Quick64.row row16 listed16 paths16 = true := by decide
def row17 := (Codec64.parse [1, 0, 4, 0, 1, 6, 130, 1, 6, 130, 133, 1, 6, 130, 133, 134, 1, 0, 5, 10, 1, 5, 11, 130]).rows
def listed17 : List Raw64.Move := [⟨8,32,0,0,0⟩,⟨8,16,0,0,0⟩,⟨8,8,0,0,0⟩,⟨8,0,0,0,1⟩]
def paths17 : List (Path row17) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem ok17 : Quick64.row row17 listed17 paths17 = true := by decide
def row18 := (Codec64.parse [1, 1, 1, 0, 0, 4, 7, 1, 7, 130, 1, 7, 130, 135, 0, 5, 6, 8]).rows
def listed18 : List Raw64.Move := [⟨1,36,1,0,0⟩,⟨1,68,1,0,0⟩,⟨2,32,3,0,1⟩,⟨2,64,3,0,1⟩,⟨1,4,1,0,1⟩,⟨1,32,1,0,1⟩,⟨1,64,1,0,1⟩,⟨8,69,103,1,0⟩,⟨8,37,103,1,0⟩,⟨8,67,103,1,0⟩,⟨8,35,103,1,0⟩,⟨6,0,103,0,2⟩,⟨5,0,103,0,2⟩,⟨2,0,103,0,2⟩,⟨1,0,103,0,2⟩,⟨0,0,103,0,2⟩,⟨8,68,103,1,1⟩,⟨8,36,103,1,1⟩,⟨8,66,103,1,1⟩,⟨8,34,103,1,1⟩,⟨8,65,103,1,1⟩,⟨8,33,103,1,1⟩,⟨8,5,103,1,1⟩,⟨8,3,103,1,1⟩,⟨8,64,103,1,2⟩,⟨8,32,103,1,2⟩,⟨8,4,103,1,2⟩,⟨8,2,103,1,2⟩,⟨8,1,103,1,2⟩]
def paths18 : List (Path row18) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩]
theorem ok18 : Quick64.row row18 listed18 paths18 = true := by decide
def row19 := (Codec64.parse [1, 1, 1, 130, 1, 130, 132, 0, 4, 0, 5, 8, 1, 8, 1, 9, 130, 131, 132, 133, 0, 4, 6, 7]).rows
def listed19 : List Raw64.Move := [⟨0,64,0,0,0⟩,⟨0,0,0,0,1⟩]
def paths19 : List (Path row19) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩]
theorem ok19 : Quick64.row row19 listed19 paths19 = true := by decide
def row20 := (Codec64.parse [1, 1, 130, 0, 4, 0, 5, 6, 1, 6, 130, 131, 1, 7, 130, 131, 134, 1, 0, 8, 9, 10]).rows
def listed20 : List Raw64.Move := [⟨4,64,0,0,0⟩,⟨4,0,0,0,1⟩]
def paths20 : List (Path row20) := []
theorem ok20 : Quick64.row row20 listed20 paths20 = true := by decide
def row21 := (Codec64.parse [1, 1, 130, 0, 4, 5, 0, 1, 7, 1, 7, 1, 6, 130, 131, 0, 7, 10, 1, 11]).rows
def listed21 : List Raw64.Move := [⟨6,256,0,0,0⟩,⟨6,0,0,0,1⟩]
def paths21 : List (Path row21) := [⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem ok21 : Quick64.row row21 listed21 paths21 = true := by decide
def row22 := (Codec64.parse [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 1, 1, 1, 0, 4, 5, 0, 6, 7, 11, 0, 8, 9, 10]).rows
def listed22 : List Raw64.Move := [⟨5,64,31,0,1⟩,⟨4,32,15,0,1⟩,⟨4,64,15,0,1⟩,⟨3,16,7,0,1⟩,⟨3,32,7,0,1⟩,⟨3,64,7,0,1⟩,⟨2,16,3,0,1⟩,⟨2,32,3,0,1⟩,⟨2,64,3,0,1⟩,⟨1,16,1,0,1⟩,⟨1,32,1,0,1⟩,⟨1,64,1,0,1⟩,⟨0,16,0,0,1⟩,⟨0,32,0,0,1⟩,⟨0,64,0,0,1⟩,⟨10,74,127,1,0⟩,⟨10,42,127,1,0⟩,⟨10,26,127,1,0⟩,⟨10,70,127,1,0⟩,⟨10,38,127,1,0⟩,⟨10,22,127,1,0⟩,⟨10,73,127,1,0⟩,⟨10,41,127,1,0⟩,⟨10,25,127,1,0⟩,⟨10,69,127,1,0⟩,⟨10,37,127,1,0⟩,⟨10,21,127,1,0⟩]
def paths22 : List (Path row22) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩]⟩,⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩]
theorem ok22 : Quick64.row row22 listed22 paths22 = true := by decide
theorem verified : Quick64.row [] [Root64.rootMove] [] = true ∧
    Quick64.row Star64.row1 Star64.listed1 Star64.paths1 = true ∧
    Quick64.row First64.row2 First64.listed2 First64.paths2 = true ∧
    Quick64.row First64.row3 First64.listed3 First64.paths3 = true ∧
    Quick64.row First64.row4 First64.listed4 First64.paths4 = true ∧
    Quick64.row First64.row5 First64.listed5 First64.paths5 = true ∧
    Quick64.row First64.row6 First64.listed6 First64.paths6 = true ∧
    Quick64.row row7 listed7 paths7 = true ∧
    Quick64.row row8 listed8 paths8 = true ∧
    Quick64.row row9 listed9 paths9 = true ∧
    Quick64.row row10 listed10 paths10 = true ∧
    Quick64.row row11 listed11 paths11 = true ∧
    Quick64.row row12 listed12 paths12 = true ∧
    Quick64.row row13 listed13 paths13 = true ∧
    Quick64.row row14 listed14 paths14 = true ∧
    Quick64.row row15 listed15 paths15 = true ∧
    Quick64.row row16 listed16 paths16 = true ∧
    Quick64.row row17 listed17 paths17 = true ∧
    Quick64.row row18 listed18 paths18 = true ∧
    Quick64.row row19 listed19 paths19 = true ∧
    Quick64.row row20 listed20 paths20 = true ∧
    Quick64.row row21 listed21 paths21 = true ∧
    Quick64.row row22 listed22 paths22 = true :=
  ⟨Root64.verified.1,Star64.verified.1,First64.ok2,First64.ok3,First64.ok4,First64.ok5,First64.ok6,ok7,ok8,ok9,ok10,ok11,ok12,ok13,ok14,ok15,ok16,ok17,ok18,ok19,ok20,ok21,ok22⟩
end Four64
