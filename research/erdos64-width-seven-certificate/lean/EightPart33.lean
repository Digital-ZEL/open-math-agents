import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_685 : Key := [1, 0, 0, 5, 1, 0, 6, 7, 0, 8, 1, 5, 1, 133, 136, 1, 9, 0, 5, 11, 0, 4, 9, 13, 0, 6, 1, 15, 136, 137, 1, 15, 136, 137, 142]
def cert7_685 : List (Raw64.Move × Ticket) := [
  (⟨3,4160,1,0,0⟩,⟨1354,[7, 9, 11, 3, 6, 2, 10, 0, 8, 4, 5, 12, 13, 1],[7, 13, 5, 3, 9, 10, 4, 0, 8, 1, 6, 2, 11, 12]⟩),
  (⟨3,8256,1,0,0⟩,⟨1354,[7, 9, 11, 3, 6, 2, 10, 0, 8, 4, 5, 13, 12, 1],[7, 13, 5, 3, 9, 10, 4, 0, 8, 1, 6, 2, 12, 11]⟩),
  (⟨0,4104,0,0,0⟩,⟨1602,[8, 7, 13, 1, 0, 5, 6, 2, 4, 12, 10, 3, 11, 9],[4, 3, 7, 11, 8, 5, 6, 1, 0, 13, 10, 12, 9, 2]⟩),
  (⟨0,8200,0,0,0⟩,⟨1602,[8, 7, 12, 1, 0, 5, 6, 2, 4, 13, 10, 3, 11, 9],[4, 3, 7, 11, 8, 5, 6, 1, 0, 13, 10, 12, 2, 9]⟩),
  (⟨0,4160,0,0,0⟩,⟨1197,[7, 10, 9, 8, 6, 5, 11, 3, 4, 12, 13, 0, 1, 2],[11, 12, 13, 7, 8, 5, 4, 0, 3, 2, 1, 6, 9, 10]⟩),
  (⟨0,8256,0,0,0⟩,⟨1197,[7, 10, 9, 8, 6, 5, 11, 3, 4, 13, 12, 0, 1, 2],[11, 12, 13, 7, 8, 5, 4, 0, 3, 2, 1, 6, 10, 9]⟩),
  (⟨7,256,73,0,1⟩,⟨115,[4, 10, 2, 8, 5, 0, 3, 11, 9, 6, 12, 13, 14, 7, 1],[5, 14, 2, 6, 0, 4, 9, 13, 3, 8, 1, 7, 10, 11, 12]⟩),
  (⟨6,256,9,0,1⟩,⟨824,[9, 8, 6, 1, 5, 14, 7, 0, 3, 12, 13, 4, 11, 2, 10],[7, 3, 13, 8, 11, 4, 2, 6, 1, 0, 14, 12, 9, 10, 5]⟩),
  (⟨3,4096,1,0,1⟩,⟨1013,[2, 0, 7, 6, 13, 10, 1, 8, 3, 14, 9, 11, 4, 5, 12],[1, 6, 0, 8, 12, 13, 3, 2, 7, 10, 5, 11, 14, 4, 9]⟩),
  (⟨3,8192,1,0,1⟩,⟨1013,[2, 0, 7, 6, 12, 10, 1, 8, 3, 14, 9, 11, 4, 5, 13],[1, 6, 0, 8, 12, 13, 3, 2, 7, 10, 5, 11, 4, 14, 9]⟩),
  (⟨3,64,1,0,1⟩,⟨928,[10, 12, 13, 4, 3, 11, 6, 1, 8, 5, 7, 2, 9, 14, 0],[14, 7, 11, 4, 3, 9, 6, 10, 8, 12, 0, 5, 1, 2, 13]⟩),
  (⟨0,4096,0,0,1⟩,⟨852,[11, 8, 6, 10, 7, 5, 12, 3, 9, 1, 4, 14, 0, 13, 2],[12, 9, 14, 7, 10, 5, 2, 4, 1, 8, 3, 0, 6, 13, 11]⟩),
  (⟨0,8192,0,0,1⟩,⟨852,[11, 8, 6, 10, 7, 5, 13, 3, 9, 1, 4, 14, 0, 12, 2],[12, 9, 14, 7, 10, 5, 2, 4, 1, 8, 3, 0, 13, 6, 11]⟩),
  (⟨0,8,0,0,1⟩,⟨300,[1, 4, 14, 7, 3, 9, 0, 11, 2, 6, 5, 12, 13, 10, 8],[6, 0, 8, 4, 1, 10, 9, 3, 14, 5, 13, 7, 11, 12, 2]⟩),
  (⟨0,64,0,0,1⟩,⟨722,[2, 8, 9, 4, 3, 5, 11, 14, 12, 13, 10, 6, 0, 1, 7],[12, 13, 0, 4, 3, 5, 11, 14, 1, 2, 10, 6, 8, 9, 7]⟩),
  (⟨14,8512,12745,1,0⟩,⟨993,[1, 7, 12, 3, 14, 9, 10, 6, 4, 11, 8, 2, 13, 5, 0],[14, 0, 11, 3, 8, 13, 7, 1, 10, 5, 6, 9, 2, 12, 4]⟩),
  (⟨14,4416,12745,1,0⟩,⟨993,[1, 7, 13, 3, 14, 9, 10, 6, 4, 11, 8, 2, 12, 5, 0],[14, 0, 11, 3, 8, 13, 7, 1, 10, 5, 6, 9, 12, 2, 4]⟩),
  (⟨14,8384,12745,1,0⟩,⟨374,[1, 11, 12, 9, 4, 7, 3, 5, 2, 0, 13, 10, 14, 8, 6],[9, 0, 8, 6, 4, 7, 14, 5, 13, 3, 11, 1, 2, 10, 12]⟩),
  (⟨14,4288,12745,1,0⟩,⟨374,[1, 11, 13, 9, 4, 7, 3, 5, 2, 0, 12, 10, 14, 8, 6],[9, 0, 8, 6, 4, 7, 14, 5, 13, 3, 11, 1, 10, 2, 12]⟩),
  (⟨14,8456,12745,1,0⟩,⟨374,[4, 11, 12, 5, 1, 8, 6, 9, 2, 0, 13, 10, 14, 7, 3],[9, 4, 8, 14, 0, 3, 6, 13, 5, 7, 11, 1, 2, 10, 12]⟩),
  (⟨14,4360,12745,1,0⟩,⟨374,[4, 11, 13, 5, 1, 8, 6, 9, 2, 0, 12, 10, 14, 7, 3],[9, 4, 8, 14, 0, 3, 6, 13, 5, 7, 11, 1, 10, 2, 12]⟩),
  (⟨14,8328,12745,1,0⟩,⟨993,[4, 8, 12, 6, 14, 5, 10, 3, 1, 11, 7, 2, 13, 9, 0],[14, 8, 11, 7, 0, 5, 3, 10, 1, 13, 6, 9, 2, 12, 4]⟩),
  (⟨14,4232,12745,1,0⟩,⟨993,[4, 8, 13, 6, 14, 5, 10, 3, 1, 11, 7, 2, 12, 9, 0],[14, 8, 11, 7, 0, 5, 3, 10, 1, 13, 6, 9, 12, 2, 4]⟩)]
def path7_685 : List (Audit64.Path (Codec64.parse key7_685).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_685 : Quick64.row (Codec64.parse key7_685).rows (cert7_685.map Prod.fst) path7_685 = true := by decide
theorem pass7_685 : test key7_685 keys8 cert7_685 = true := by decide +kernel
theorem row7_685 : ready key7_685 keys8 := bundle _ _ cert7_685 path7_685 audit7_685 pass7_685
def key7_266 : Key := [0, 0, 4, 0, 0, 6, 1, 7, 1, 6, 134, 1, 134, 135, 1, 134, 135, 136, 0, 4, 10, 11, 0, 4, 1, 13, 1, 13, 0, 5, 6, 7, 1, 5, 134, 135, 136, 137]
def cert7_266 : List (Raw64.Move × Ticket) := [
  (⟨10,10240,240,0,0⟩,⟨218,[1, 2, 3, 11, 8, 10, 0, 4, 5, 9, 6, 7, 12, 13],[6, 0, 1, 2, 7, 8, 10, 11, 4, 9, 5, 3, 12, 13]⟩),
  (⟨7,1024,112,0,1⟩,⟨1427,[13, 1, 0, 11, 14, 10, 8, 6, 7, 2, 3, 4, 5, 9, 12],[2, 1, 9, 10, 11, 12, 7, 8, 6, 13, 5, 3, 14, 0, 4]⟩),
  (⟨7,2048,112,0,1⟩,⟨1427,[13, 1, 0, 10, 14, 11, 8, 6, 7, 2, 3, 4, 5, 9, 12],[2, 1, 9, 10, 11, 12, 7, 8, 6, 13, 3, 5, 14, 0, 4]⟩),
  (⟨6,1024,48,0,1⟩,⟨745,[6, 11, 2, 3, 4, 5, 7, 14, 8, 1, 9, 12, 13, 0, 10],[13, 9, 2, 3, 4, 5, 0, 6, 8, 10, 14, 1, 11, 12, 7]⟩),
  (⟨6,2048,48,0,1⟩,⟨745,[6, 10, 2, 3, 4, 5, 7, 14, 8, 1, 9, 12, 13, 0, 11],[13, 9, 2, 3, 4, 5, 0, 6, 8, 10, 1, 14, 11, 12, 7]⟩),
  (⟨14,10368,11504,1,0⟩,⟨1255,[13, 2, 3, 6, 10, 4, 5, 0, 7, 11, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 3, 8, 10, 11, 4, 9, 13, 0, 14]⟩),
  (⟨14,9344,11504,1,0⟩,⟨1255,[13, 2, 3, 6, 11, 4, 5, 0, 7, 10, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 3, 8, 10, 11, 9, 4, 13, 0, 14]⟩),
  (⟨14,10304,11504,1,0⟩,⟨1255,[13, 2, 3, 7, 10, 4, 5, 0, 6, 11, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 8, 3, 10, 11, 4, 9, 13, 0, 14]⟩),
  (⟨14,9280,11504,1,0⟩,⟨1255,[13, 2, 3, 7, 11, 4, 5, 0, 6, 10, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 8, 3, 10, 11, 9, 4, 13, 0, 14]⟩),
  (⟨14,8240,11504,1,0⟩,⟨1837,[6, 7, 10, 11, 1, 4, 5, 14, 8, 9, 0, 2, 3, 13, 12],[10, 4, 11, 12, 5, 6, 0, 1, 8, 9, 2, 3, 14, 13, 7]⟩),
  (⟨11,8192,1264,0,1⟩,⟨341,[12, 9, 13, 6, 7, 11, 14, 8, 1, 4, 5, 2, 3, 0, 10],[13, 8, 11, 12, 9, 10, 3, 4, 7, 1, 14, 5, 0, 2, 6]⟩),
  (⟨10,2048,240,0,1⟩,⟨834,[0, 14, 10, 13, 2, 3, 1, 12, 4, 5, 9, 6, 7, 8, 11],[0, 6, 4, 5, 8, 9, 11, 12, 13, 10, 2, 14, 7, 3, 1]⟩),
  (⟨10,8192,240,0,1⟩,⟨169,[8, 10, 9, 2, 3, 1, 13, 12, 4, 5, 6, 7, 0, 11, 14],[12, 5, 3, 4, 8, 9, 10, 11, 0, 2, 1, 13, 7, 6, 14]⟩)]
def path7_266 : List (Audit64.Path (Codec64.parse key7_266).rows) := [⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_266 : Quick64.row (Codec64.parse key7_266).rows (cert7_266.map Prod.fst) path7_266 = true := by decide
theorem pass7_266 : test key7_266 keys8 cert7_266 = true := by decide +kernel
theorem row7_266 : ready key7_266 keys8 := bundle _ _ cert7_266 path7_266 audit7_266 pass7_266
def key7_473 : Key := [0, 1, 1, 0, 0, 6, 7, 1, 1, 1, 8, 132, 135, 136, 0, 5, 7, 0, 4, 9, 0, 4, 10, 13, 0, 4, 7, 12]
def cert7_473 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,1⟩,⟨1510,[5, 6, 8, 1, 12, 11, 0, 7, 4, 3, 9, 10, 2],[6, 3, 12, 9, 8, 0, 1, 7, 2, 10, 11, 5, 4]⟩),
  (⟨1,128,0,0,1⟩,⟨1698,[2, 7, 0, 12, 9, 10, 4, 8, 1, 3, 11, 5, 6],[2, 8, 0, 9, 6, 11, 12, 1, 7, 4, 5, 10, 3]⟩),
  (⟨7,0,230,0,2⟩,⟨862,[4, 12, 13, 7, 2, 5, 6, 11, 9, 10, 1, 8, 3, 0],[13, 10, 4, 12, 0, 5, 6, 3, 11, 8, 9, 7, 1, 2]⟩),
  (⟨6,0,230,0,2⟩,⟨245,[3, 6, 1, 0, 4, 8, 10, 2, 7, 9, 5, 11, 12, 13],[3, 2, 7, 0, 4, 10, 1, 8, 5, 9, 6, 11, 12, 13]⟩),
  (⟨5,0,230,0,2⟩,⟨245,[3, 5, 1, 0, 4, 8, 9, 2, 7, 10, 6, 11, 12, 13],[3, 2, 7, 0, 4, 1, 10, 8, 5, 6, 9, 11, 12, 13]⟩),
  (⟨2,0,230,0,2⟩,⟨862,[4, 12, 13, 2, 7, 5, 6, 11, 9, 10, 1, 8, 3, 0],[13, 10, 3, 12, 0, 5, 6, 4, 11, 8, 9, 7, 1, 2]⟩),
  (⟨1,0,230,0,2⟩,⟨925,[8, 5, 6, 4, 11, 12, 13, 2, 7, 3, 1, 9, 10, 0],[13, 10, 7, 9, 3, 1, 2, 8, 0, 11, 12, 4, 5, 6]⟩),
  (⟨12,96,230,1,1⟩,⟨1066,[12, 5, 6, 3, 9, 10, 4, 0, 2, 7, 11, 8, 1, 13],[7, 12, 8, 3, 6, 1, 2, 9, 11, 4, 5, 10, 0, 13]⟩),
  (⟨12,130,230,1,1⟩,⟨1761,[5, 6, 2, 0, 8, 13, 11, 9, 10, 3, 7, 1, 4, 12],[3, 11, 2, 9, 12, 0, 1, 10, 4, 7, 8, 6, 13, 5]⟩),
  (⟨12,6,230,1,1⟩,⟨1761,[5, 6, 7, 0, 8, 13, 11, 9, 10, 3, 2, 1, 4, 12],[3, 11, 10, 9, 12, 0, 1, 2, 4, 7, 8, 6, 13, 5]⟩),
  (⟨12,128,230,1,2⟩,⟨915,[8, 7, 1, 11, 5, 6, 13, 14, 0, 2, 9, 10, 4, 12, 3],[8, 2, 9, 14, 12, 4, 5, 1, 0, 10, 11, 3, 13, 6, 7]⟩),
  (⟨12,64,230,1,2⟩,⟨2,[9, 11, 4, 12, 5, 1, 0, 6, 10, 2, 7, 13, 14, 3, 8],[6, 5, 9, 13, 2, 4, 7, 10, 14, 0, 8, 1, 3, 11, 12]⟩),
  (⟨12,32,230,1,2⟩,⟨2,[10, 11, 4, 12, 6, 1, 0, 5, 9, 2, 7, 13, 14, 3, 8],[6, 5, 9, 13, 2, 7, 4, 10, 14, 8, 0, 1, 3, 11, 12]⟩),
  (⟨12,4,230,1,2⟩,⟨915,[8, 2, 1, 11, 5, 6, 13, 14, 0, 7, 9, 10, 4, 12, 3],[8, 2, 1, 14, 12, 4, 5, 9, 0, 10, 11, 3, 13, 6, 7]⟩),
  (⟨12,2,230,1,2⟩,⟨795,[11, 1, 3, 4, 13, 14, 5, 6, 0, 8, 9, 10, 12, 2, 7],[8, 1, 13, 2, 3, 6, 7, 14, 9, 10, 11, 0, 12, 4, 5]⟩)]
def path7_473 : List (Audit64.Path (Codec64.parse key7_473).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_473 : Quick64.row (Codec64.parse key7_473).rows (cert7_473.map Prod.fst) path7_473 = true := by decide
theorem pass7_473 : test key7_473 keys8 cert7_473 = true := by decide +kernel
theorem row7_473 : ready key7_473 keys8 := bundle _ _ cert7_473 path7_473 audit7_473 pass7_473
def key7_134 : Key := [0, 0, 1, 0, 6, 0, 4, 0, 5, 8, 0, 4, 5, 1, 8, 1, 9, 137, 1, 7, 1, 4, 137, 138, 1, 5, 137, 138, 140, 0, 7, 10, 13]
def cert7_134 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨505,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_134 : List (Audit64.Path (Codec64.parse key7_134).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_134 : Quick64.row (Codec64.parse key7_134).rows (cert7_134.map Prod.fst) path7_134 = true := by decide
theorem pass7_134 : test key7_134 keys8 cert7_134 = true := by decide +kernel
theorem row7_134 : ready key7_134 keys8 := bundle _ _ cert7_134 path7_134 audit7_134 pass7_134
def key7_646 : Key := [1, 0, 0, 4, 5, 1, 0, 4, 0, 8, 0, 5, 7, 9, 0, 1, 5, 1, 8, 0, 6, 9, 11, 1, 11, 138, 1, 11, 138, 141]
def cert7_646 : List (Raw64.Move × Ticket) := [
  (⟨0,512,0,0,0⟩,⟨252,[2, 7, 3, 4, 0, 11, 12, 9, 10, 5, 6, 8, 1],[4, 12, 0, 2, 3, 9, 10, 1, 11, 7, 8, 5, 6]⟩),
  (⟨0,0,0,0,1⟩,⟨43,[7, 1, 0, 4, 6, 13, 9, 3, 8, 5, 10, 2, 11, 12],[2, 1, 11, 7, 3, 9, 4, 0, 8, 6, 10, 12, 13, 5]⟩)]
def path7_646 : List (Audit64.Path (Codec64.parse key7_646).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_646 : Quick64.row (Codec64.parse key7_646).rows (cert7_646.map Prod.fst) path7_646 = true := by decide
theorem pass7_646 : test key7_646 keys8 cert7_646 = true := by decide +kernel
theorem row7_646 : ready key7_646 keys8 := bundle _ _ cert7_646 path7_646 audit7_646 pass7_646
def key7_437 : Key := [0, 1, 0, 4, 0, 1, 1, 131, 0, 8, 9, 1, 6, 0, 5, 7, 1, 4, 0, 4, 7, 10, 0, 6, 9, 12, 1, 7]
def cert7_437 : List (Raw64.Move × Ticket) := [
  (⟨5,512,0,0,0⟩,⟨609,[3, 8, 4, 7, 10, 11, 2, 6, 9, 1, 12, 0, 5],[11, 9, 6, 0, 2, 12, 7, 3, 1, 8, 4, 5, 10]⟩),
  (⟨5,4096,0,0,0⟩,⟨607,[0, 2, 1, 4, 10, 11, 6, 8, 12, 7, 9, 3, 5],[0, 2, 1, 11, 3, 12, 6, 9, 7, 10, 4, 5, 8]⟩),
  (⟨5,16,0,0,0⟩,⟨107,[10, 11, 0, 2, 3, 8, 5, 6, 4, 1, 7, 9, 12],[2, 9, 3, 4, 8, 6, 7, 10, 5, 11, 0, 1, 12]⟩),
  (⟨5,0,0,0,1⟩,⟨404,[0, 2, 3, 5, 6, 8, 10, 11, 1, 4, 7, 9, 12, 13],[0, 8, 1, 2, 9, 3, 4, 10, 5, 11, 6, 7, 12, 13]⟩)]
def path7_437 : List (Audit64.Path (Codec64.parse key7_437).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_437 : Quick64.row (Codec64.parse key7_437).rows (cert7_437.map Prod.fst) path7_437 = true := by decide
theorem pass7_437 : test key7_437 keys8 cert7_437 = true := by decide +kernel
theorem row7_437 : ready key7_437 keys8 := bundle _ _ cert7_437 path7_437 audit7_437 pass7_437
def key7_243 : Key := [0, 0, 4, 0, 0, 4, 6, 0, 5, 6, 1, 1, 0, 8, 9, 0, 7, 10, 11, 1, 6, 1, 4, 5]
def cert7_243 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨203,[2, 10, 0, 1, 5, 6, 3, 4, 11, 9, 7, 8],[2, 3, 0, 6, 7, 4, 5, 10, 11, 9, 1, 8]⟩)]
def path7_243 : List (Audit64.Path (Codec64.parse key7_243).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_243 : Quick64.row (Codec64.parse key7_243).rows (cert7_243.map Prod.fst) path7_243 = true := by decide
theorem pass7_243 : test key7_243 keys8 cert7_243 = true := by decide +kernel
theorem row7_243 : ready key7_243 keys8 := bundle _ _ cert7_243 path7_243 audit7_243 pass7_243
def key7_883 : Key := [1, 1, 130, 0, 0, 0, 6, 7, 0, 7, 0, 7, 8, 1, 9, 130, 0, 6, 9, 1, 10, 12, 0, 4, 5, 6]
def cert7_883 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨77,[2, 9, 5, 7, 8, 6, 4, 3, 11, 10, 1, 0],[11, 10, 0, 7, 6, 2, 5, 3, 4, 1, 9, 8]⟩)]
def path7_883 : List (Audit64.Path (Codec64.parse key7_883).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_883 : Quick64.row (Codec64.parse key7_883).rows (cert7_883.map Prod.fst) path7_883 = true := by decide
theorem pass7_883 : test key7_883 keys8 cert7_883 = true := by decide +kernel
theorem row7_883 : ready key7_883 keys8 := bundle _ _ cert7_883 path7_883 audit7_883 pass7_883
def key7_574 : Key := [0, 1, 4, 1, 0, 0, 7, 0, 4, 7, 1, 131, 1, 8, 136, 0, 6, 9, 11, 1, 131, 136, 137, 0, 8, 13, 1, 7, 131, 136, 137, 139, 0, 4, 10, 14]
def cert7_574 : List (Raw64.Move × Ticket) := [
  (⟨7,2,0,0,0⟩,⟨930,[4, 11, 9, 5, 8, 2, 1, 3, 7, 10, 6, 12, 0],[12, 6, 5, 7, 0, 3, 10, 8, 4, 2, 9, 1, 11]⟩),
  (⟨7,0,0,0,1⟩,⟨691,[7, 8, 2, 13, 0, 10, 11, 6, 4, 5, 3, 1, 9, 12],[4, 11, 2, 10, 8, 9, 7, 0, 1, 12, 5, 6, 13, 3]⟩)]
def path7_574 : List (Audit64.Path (Codec64.parse key7_574).rows) := [⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_574 : Quick64.row (Codec64.parse key7_574).rows (cert7_574.map Prod.fst) path7_574 = true := by decide
theorem pass7_574 : test key7_574 keys8 cert7_574 = true := by decide +kernel
theorem row7_574 : ready key7_574 keys8 := bundle _ _ cert7_574 path7_574 audit7_574 pass7_574
def key7_144 : Key := [0, 0, 1, 1, 0, 0, 6, 8, 0, 6, 7, 9, 1, 5, 132, 1, 5, 132, 137, 1, 4, 132, 137, 138, 1, 4, 132, 137, 138, 139, 0, 4, 8, 0, 5, 8, 15]
def cert7_144 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1457,[3, 13, 0, 1, 11, 12, 5, 2, 6, 4, 7, 8, 9, 10],[2, 3, 7, 0, 9, 6, 8, 10, 11, 12, 13, 4, 5, 1]⟩)]
def path7_144 : List (Audit64.Path (Codec64.parse key7_144).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_144 : Quick64.row (Codec64.parse key7_144).rows (cert7_144.map Prod.fst) path7_144 = true := by decide
theorem pass7_144 : test key7_144 keys8 cert7_144 = true := by decide +kernel
theorem row7_144 : ready key7_144 keys8 := bundle _ _ cert7_144 path7_144 audit7_144 pass7_144
def key7_590 : Key := [0, 1, 4, 1, 131, 1, 131, 132, 0, 5, 0, 4, 0, 8, 9, 1, 0, 8, 0, 4, 9, 11, 1, 12, 131, 132, 133, 1, 12, 131, 132, 133, 140, 0, 6, 7, 10]
def cert7_590 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1663,[10, 11, 0, 8, 4, 13, 12, 5, 9, 6, 2, 3, 7, 1],[2, 13, 10, 11, 4, 7, 9, 12, 3, 8, 0, 1, 6, 5]⟩)]
def path7_590 : List (Audit64.Path (Codec64.parse key7_590).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_590 : Quick64.row (Codec64.parse key7_590).rows (cert7_590.map Prod.fst) path7_590 = true := by decide
theorem pass7_590 : test key7_590 keys8 cert7_590 = true := by decide +kernel
theorem row7_590 : ready key7_590 keys8 := bundle _ _ cert7_590 path7_590 audit7_590 pass7_590
def key7_894 : Key := [1, 1, 130, 0, 0, 5, 1, 130, 131, 1, 0, 6, 0, 6, 8, 0, 7, 9, 10, 0, 5, 6, 10, 0, 4, 7, 11]
def cert7_894 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨540,[6, 9, 2, 0, 1, 8, 10, 4, 3, 7, 5, 11],[3, 4, 2, 8, 7, 10, 0, 9, 5, 1, 6, 11]⟩)]
def path7_894 : List (Audit64.Path (Codec64.parse key7_894).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_894 : Quick64.row (Codec64.parse key7_894).rows (cert7_894.map Prod.fst) path7_894 = true := by decide
theorem pass7_894 : test key7_894 keys8 cert7_894 = true := by decide +kernel
theorem row7_894 : ready key7_894 keys8 := bundle _ _ cert7_894 path7_894 audit7_894 pass7_894
end Joined64
