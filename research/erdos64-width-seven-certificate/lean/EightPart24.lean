import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_710 : Key := [1, 0, 1, 1, 0, 5, 0, 5, 1, 133, 1, 133, 136, 0, 7, 9, 1, 8, 136, 137, 0, 6, 12, 1, 9, 133, 136, 137, 139, 0, 8, 10, 11, 0, 4, 5, 14]
def cert7_710 : List (Raw64.Move × Ticket) := [
  (⟨2,2560,1,0,0⟩,⟨1125,[9, 5, 10, 3, 13, 11, 6, 7, 1, 12, 2, 0, 4, 8],[11, 8, 10, 3, 12, 1, 6, 7, 13, 0, 2, 5, 9, 4]⟩),
  (⟨0,2112,0,0,0⟩,⟨420,[5, 8, 0, 1, 11, 3, 9, 4, 13, 7, 2, 10, 12, 6],[2, 3, 10, 5, 7, 0, 13, 9, 1, 6, 11, 4, 12, 8]⟩),
  (⟨0,2176,0,0,0⟩,⟨420,[5, 8, 0, 1, 11, 3, 9, 4, 13, 6, 2, 10, 12, 7],[2, 3, 10, 5, 7, 0, 9, 13, 1, 6, 11, 4, 12, 8]⟩),
  (⟨3,512,5,0,1⟩,⟨122,[13, 12, 10, 14, 6, 7, 1, 2, 0, 3, 4, 8, 5, 11, 9],[8, 6, 7, 9, 10, 12, 4, 5, 11, 14, 2, 13, 1, 0, 3]⟩),
  (⟨2,512,1,0,1⟩,⟨815,[1, 9, 4, 10, 14, 8, 3, 11, 12, 2, 5, 13, 6, 7, 0],[14, 0, 9, 6, 2, 10, 12, 13, 5, 1, 3, 7, 8, 11, 4]⟩),
  (⟨2,2048,1,0,1⟩,⟨1306,[11, 4, 14, 0, 8, 6, 7, 2, 1, 9, 3, 5, 10, 12, 13],[3, 8, 7, 10, 1, 11, 5, 6, 4, 9, 12, 0, 13, 14, 2]⟩),
  (⟨0,2048,0,0,1⟩,⟨1513,[14, 9, 13, 10, 11, 3, 2, 8, 4, 12, 0, 1, 6, 7, 5],[10, 11, 6, 5, 8, 14, 12, 13, 7, 1, 3, 4, 9, 2, 0]⟩),
  (⟨0,8,0,0,1⟩,⟨1719,[6, 7, 10, 9, 11, 5, 0, 14, 8, 12, 13, 1, 4, 2, 3],[6, 11, 13, 14, 12, 5, 0, 1, 8, 3, 2, 4, 9, 10, 7]⟩),
  (⟨0,64,0,0,1⟩,⟨1173,[7, 5, 12, 1, 2, 9, 14, 13, 0, 3, 6, 10, 8, 11, 4],[8, 3, 4, 9, 14, 1, 10, 0, 12, 5, 11, 13, 2, 7, 6]⟩),
  (⟨0,128,0,0,1⟩,⟨1173,[6, 5, 12, 1, 2, 9, 14, 13, 0, 3, 7, 10, 8, 11, 4],[8, 3, 4, 9, 14, 1, 0, 10, 12, 5, 11, 13, 2, 7, 6]⟩),
  (⟨14,2688,2765,1,0⟩,⟨174,[14, 4, 1, 10, 11, 8, 5, 0, 2, 12, 6, 7, 13, 3, 9],[7, 2, 8, 13, 1, 6, 10, 11, 5, 14, 3, 4, 9, 12, 0]⟩),
  (⟨14,2624,2765,1,0⟩,⟨174,[14, 4, 1, 10, 11, 8, 5, 0, 2, 12, 7, 6, 13, 3, 9],[7, 2, 8, 13, 1, 6, 11, 10, 5, 14, 3, 4, 9, 12, 0]⟩),
  (⟨14,2561,2765,1,0⟩,⟨1410,[9, 4, 14, 0, 11, 1, 8, 10, 2, 3, 5, 13, 6, 7, 12],[3, 5, 8, 9, 1, 10, 12, 13, 6, 0, 7, 4, 14, 11, 2]⟩),
  (⟨14,2177,2765,1,0⟩,⟨1190,[7, 1, 14, 2, 3, 6, 0, 11, 9, 12, 5, 13, 8, 10, 4],[6, 1, 3, 4, 14, 10, 5, 0, 12, 8, 13, 7, 9, 11, 2]⟩),
  (⟨14,641,2765,1,0⟩,⟨174,[14, 4, 1, 8, 0, 10, 13, 11, 3, 12, 6, 7, 5, 2, 9],[4, 2, 13, 8, 1, 12, 10, 11, 3, 14, 5, 7, 9, 6, 0]⟩),
  (⟨14,2113,2765,1,0⟩,⟨1190,[6, 1, 14, 2, 3, 7, 0, 11, 9, 12, 5, 13, 8, 10, 4],[6, 1, 3, 4, 14, 10, 0, 5, 12, 8, 13, 7, 9, 11, 2]⟩),
  (⟨14,577,2765,1,0⟩,⟨174,[14, 4, 1, 8, 0, 10, 13, 11, 3, 12, 7, 6, 5, 2, 9],[4, 2, 13, 8, 1, 12, 11, 10, 3, 14, 5, 7, 9, 6, 0]⟩)]
def path7_710 : List (Audit64.Path (Codec64.parse key7_710).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_710 : Quick64.row (Codec64.parse key7_710).rows (cert7_710.map Prod.fst) path7_710 = true := by decide
theorem pass7_710 : test key7_710 keys8 cert7_710 = true := by decide +kernel
theorem row7_710 : ready key7_710 keys8 := bundle _ _ cert7_710 path7_710 audit7_710 pass7_710
def key7_386 : Key := [0, 0, 4, 1, 4, 1, 5, 132, 1, 132, 133, 1, 132, 133, 134, 1, 132, 133, 134, 135, 0, 8, 9, 0, 0, 10, 11, 12, 0, 4, 5, 12, 1, 1, 0, 12, 15, 16]
def cert7_386 : List (Raw64.Move × Ticket) := [
  (⟨6,2048,60,0,1⟩,⟨1785,[4, 5, 11, 7, 9, 8, 6, 13, 12, 10, 14, 2, 3, 0, 1],[13, 14, 11, 12, 0, 1, 6, 3, 5, 4, 9, 2, 8, 7, 10]⟩),
  (⟨6,4096,60,0,1⟩,⟨1785,[4, 5, 12, 7, 9, 8, 6, 13, 11, 10, 14, 2, 3, 0, 1],[13, 14, 11, 12, 0, 1, 6, 3, 5, 4, 9, 8, 2, 7, 10]⟩),
  (⟨5,2048,28,0,1⟩,⟨587,[10, 8, 12, 5, 6, 14, 11, 0, 1, 4, 9, 2, 3, 7, 13],[7, 8, 11, 12, 9, 3, 4, 13, 1, 10, 0, 6, 2, 14, 5]⟩),
  (⟨5,4096,28,0,1⟩,⟨587,[10, 8, 11, 5, 6, 14, 12, 0, 1, 4, 9, 2, 3, 7, 13],[7, 8, 11, 12, 9, 3, 4, 13, 1, 10, 0, 2, 6, 14, 5]⟩),
  (⟨4,2048,12,0,1⟩,⟨297,[7, 8, 11, 14, 6, 5, 12, 0, 1, 2, 3, 10, 4, 9, 13],[7, 8, 9, 10, 12, 5, 4, 0, 1, 13, 11, 2, 6, 14, 3]⟩),
  (⟨4,4096,12,0,1⟩,⟨297,[7, 8, 12, 14, 6, 5, 11, 0, 1, 2, 3, 10, 4, 9, 13],[7, 8, 9, 10, 12, 5, 4, 0, 1, 13, 11, 6, 2, 14, 3]⟩),
  (⟨3,2048,4,0,1⟩,⟨708,[3, 12, 0, 9, 8, 11, 13, 10, 2, 1, 14, 6, 4, 5, 7],[2, 9, 8, 0, 12, 13, 11, 14, 4, 3, 7, 5, 1, 6, 10]⟩),
  (⟨3,4096,4,0,1⟩,⟨708,[3, 11, 0, 9, 8, 12, 13, 10, 2, 1, 14, 6, 4, 5, 7],[2, 9, 8, 0, 12, 13, 11, 14, 4, 3, 7, 1, 5, 6, 10]⟩),
  (⟨2,2048,0,0,1⟩,⟨1794,[4, 5, 3, 14, 1, 13, 2, 0, 10, 7, 11, 12, 8, 9, 6],[7, 4, 6, 2, 0, 1, 14, 9, 12, 13, 8, 10, 11, 5, 3]⟩),
  (⟨2,4096,0,0,1⟩,⟨1794,[4, 5, 3, 14, 1, 13, 2, 0, 10, 7, 12, 11, 8, 9, 6],[7, 4, 6, 2, 0, 1, 14, 9, 12, 13, 8, 11, 10, 5, 3]⟩),
  (⟨14,4192,6268,1,0⟩,⟨637,[0, 1, 12, 6, 7, 10, 14, 4, 8, 2, 3, 13, 11, 5, 9],[0, 1, 9, 10, 7, 13, 3, 4, 8, 14, 5, 12, 2, 11, 6]⟩),
  (⟨14,2144,6268,1,0⟩,⟨637,[0, 1, 11, 6, 7, 10, 14, 4, 8, 2, 3, 13, 12, 5, 9],[0, 1, 9, 10, 7, 13, 3, 4, 8, 14, 5, 2, 12, 11, 6]⟩),
  (⟨14,4176,6268,1,0⟩,⟨637,[0, 1, 12, 6, 7, 10, 14, 5, 8, 2, 3, 13, 11, 4, 9],[0, 1, 9, 10, 13, 7, 3, 4, 8, 14, 5, 12, 2, 11, 6]⟩),
  (⟨14,2128,6268,1,0⟩,⟨637,[0, 1, 11, 6, 7, 10, 14, 5, 8, 2, 3, 13, 12, 4, 9],[0, 1, 9, 10, 13, 7, 3, 4, 8, 14, 5, 2, 12, 11, 6]⟩),
  (⟨11,4096,124,0,1⟩,⟨320,[8, 7, 2, 3, 0, 1, 10, 14, 12, 9, 4, 5, 6, 13, 11],[4, 5, 2, 3, 10, 11, 12, 1, 0, 9, 6, 14, 8, 13, 7]⟩)]
def path7_386 : List (Audit64.Path (Codec64.parse key7_386).rows) := [⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_386 : Quick64.row (Codec64.parse key7_386).rows (cert7_386.map Prod.fst) path7_386 = true := by decide
theorem pass7_386 : test key7_386 keys8 cert7_386 = true := by decide +kernel
theorem row7_386 : ready key7_386 keys8 := bundle _ _ cert7_386 path7_386 audit7_386 pass7_386
def key7_644 : Key := [1, 0, 0, 4, 5, 0, 1, 7, 1, 7, 134, 1, 134, 135, 1, 134, 135, 0, 10, 0, 11, 12, 0, 5, 6, 7, 0, 5, 12, 13]
def cert7_644 : List (Raw64.Move × Ticket) := [
  (⟨0,16,0,0,1⟩,⟨632,[8, 9, 12, 6, 7, 11, 5, 0, 1, 2, 4, 3, 10],[7, 8, 9, 11, 10, 6, 3, 4, 0, 1, 12, 5, 2]⟩),
  (⟨0,32,0,0,1⟩,⟨632,[8, 9, 12, 6, 7, 11, 4, 0, 1, 2, 5, 3, 10],[7, 8, 9, 11, 6, 10, 3, 4, 0, 1, 12, 5, 2]⟩),
  (⟨7,0,241,0,2⟩,⟨245,[10, 7, 0, 11, 3, 2, 9, 4, 5, 8, 6, 1, 12, 13],[2, 11, 5, 4, 7, 8, 10, 1, 9, 6, 0, 3, 12, 13]⟩),
  (⟨6,0,241,0,2⟩,⟨245,[10, 6, 0, 11, 3, 2, 8, 4, 5, 9, 7, 1, 12, 13],[2, 11, 5, 4, 7, 8, 1, 10, 6, 9, 0, 3, 12, 13]⟩),
  (⟨5,0,241,0,2⟩,⟨862,[3, 12, 13, 5, 4, 6, 7, 1, 8, 9, 0, 2, 10, 11],[10, 7, 11, 0, 4, 3, 5, 6, 8, 9, 12, 13, 1, 2]⟩),
  (⟨4,0,241,0,2⟩,⟨862,[3, 12, 13, 4, 5, 6, 7, 1, 8, 9, 0, 2, 10, 11],[10, 7, 11, 0, 3, 4, 5, 6, 8, 9, 12, 13, 1, 2]⟩),
  (⟨0,0,241,0,2⟩,⟨925,[2, 6, 7, 3, 1, 12, 13, 4, 5, 10, 0, 8, 9, 11],[10, 4, 0, 3, 7, 8, 1, 2, 11, 12, 9, 13, 5, 6]⟩),
  (⟨12,192,241,1,1⟩,⟨1066,[12, 6, 7, 10, 8, 9, 3, 11, 4, 5, 1, 2, 0, 13],[12, 10, 11, 6, 8, 9, 1, 2, 4, 5, 3, 7, 0, 13]⟩),
  (⟨12,33,241,1,1⟩,⟨1761,[6, 7, 4, 11, 2, 13, 1, 8, 9, 10, 5, 0, 3, 12],[11, 6, 4, 12, 2, 10, 0, 1, 7, 8, 9, 3, 13, 5]⟩),
  (⟨12,17,241,1,1⟩,⟨1761,[6, 7, 5, 11, 2, 13, 1, 8, 9, 10, 4, 0, 3, 12],[11, 6, 4, 12, 10, 2, 0, 1, 7, 8, 9, 3, 13, 5]⟩),
  (⟨12,128,241,1,2⟩,⟨2,[8, 1, 3, 12, 6, 0, 11, 7, 9, 4, 5, 13, 14, 10, 2],[5, 1, 14, 2, 9, 10, 4, 7, 0, 8, 13, 6, 3, 11, 12]⟩),
  (⟨12,64,241,1,2⟩,⟨2,[9, 1, 3, 12, 7, 0, 11, 6, 8, 4, 5, 13, 14, 10, 2],[5, 1, 14, 2, 9, 10, 7, 4, 8, 0, 13, 6, 3, 11, 12]⟩),
  (⟨12,32,241,1,2⟩,⟨915,[2, 5, 0, 1, 6, 7, 13, 14, 11, 4, 8, 9, 3, 12, 10],[2, 3, 0, 12, 9, 1, 4, 5, 10, 11, 14, 8, 13, 6, 7]⟩),
  (⟨12,16,241,1,2⟩,⟨915,[2, 4, 0, 1, 6, 7, 13, 14, 11, 5, 8, 9, 3, 12, 10],[2, 3, 0, 12, 1, 9, 4, 5, 10, 11, 14, 8, 13, 6, 7]⟩),
  (⟨12,1,241,1,2⟩,⟨795,[1, 0, 10, 3, 13, 14, 6, 7, 11, 2, 8, 9, 12, 4, 5],[1, 0, 9, 3, 13, 14, 6, 7, 10, 11, 2, 8, 12, 4, 5]⟩)]
def path7_644 : List (Audit64.Path (Codec64.parse key7_644).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_644 : Quick64.row (Codec64.parse key7_644).rows (cert7_644.map Prod.fst) path7_644 = true := by decide
theorem pass7_644 : test key7_644 keys8 cert7_644 = true := by decide +kernel
theorem row7_644 : ready key7_644 keys8 := bundle _ _ cert7_644 path7_644 audit7_644 pass7_644
def key7_318 : Key := [0, 0, 4, 0, 5, 1, 1, 133, 0, 5, 6, 0, 7, 8, 9, 0, 4, 0, 4, 11, 1, 6, 1, 11, 133, 134, 1, 12, 133, 134, 140]
def cert7_318 : List (Raw64.Move × Ticket) := [
  (⟨4,512,8,0,1⟩,⟨629,[1, 5, 9, 10, 11, 12, 6, 4, 0, 7, 8, 3, 2],[8, 0, 12, 11, 7, 1, 6, 9, 10, 2, 3, 4, 5]⟩),
  (⟨3,512,0,0,1⟩,⟨1754,[10, 11, 9, 4, 0, 2, 5, 6, 7, 8, 1, 12, 3],[4, 10, 5, 12, 3, 6, 7, 8, 9, 2, 0, 1, 11]⟩),
  (⟨4,0,3608,0,2⟩,⟨862,[6, 12, 13, 4, 3, 10, 11, 1, 7, 8, 9, 2, 5, 0],[13, 7, 11, 4, 3, 12, 0, 8, 9, 10, 5, 6, 1, 2]⟩),
  (⟨3,0,3608,0,2⟩,⟨862,[6, 12, 13, 3, 4, 10, 11, 1, 7, 8, 9, 2, 5, 0],[13, 7, 11, 3, 4, 12, 0, 8, 9, 10, 5, 6, 1, 2]⟩),
  (⟨12,3072,3608,1,1⟩,⟨1066,[12, 10, 11, 5, 7, 8, 6, 0, 3, 4, 1, 2, 9, 13],[7, 10, 11, 8, 9, 3, 6, 4, 5, 12, 1, 2, 0, 13]⟩),
  (⟨12,528,3608,1,1⟩,⟨1761,[10, 11, 3, 0, 2, 13, 1, 7, 8, 5, 4, 9, 6, 12],[3, 6, 4, 2, 10, 9, 12, 7, 8, 11, 0, 1, 13, 5]⟩),
  (⟨12,520,3608,1,1⟩,⟨1761,[10, 11, 4, 0, 2, 13, 1, 7, 8, 5, 3, 9, 6, 12],[3, 6, 4, 10, 2, 9, 12, 7, 8, 11, 0, 1, 13, 5]⟩),
  (⟨11,0,3608,0,2⟩,⟨245,[5, 11, 9, 0, 6, 2, 8, 3, 4, 7, 10, 1, 12, 13],[3, 11, 5, 7, 8, 0, 4, 9, 6, 2, 10, 1, 12, 13]⟩),
  (⟨10,0,3608,0,2⟩,⟨245,[5, 10, 9, 0, 6, 2, 7, 3, 4, 8, 11, 1, 12, 13],[3, 11, 5, 7, 8, 0, 4, 6, 9, 2, 1, 10, 12, 13]⟩),
  (⟨9,0,3608,0,2⟩,⟨925,[2, 10, 11, 6, 1, 12, 13, 3, 4, 5, 9, 7, 8, 0],[13, 4, 0, 7, 8, 9, 3, 11, 12, 10, 1, 2, 5, 6]⟩),
  (⟨12,2048,3608,1,2⟩,⟨2,[7, 1, 6, 12, 10, 9, 0, 11, 8, 3, 4, 13, 14, 5, 2],[6, 1, 14, 9, 10, 13, 2, 0, 8, 5, 4, 7, 3, 11, 12]⟩),
  (⟨12,1024,3608,1,2⟩,⟨2,[8, 1, 6, 12, 11, 9, 0, 10, 7, 3, 4, 13, 14, 5, 2],[6, 1, 14, 9, 10, 13, 2, 8, 0, 5, 7, 4, 3, 11, 12]⟩),
  (⟨12,512,3608,1,2⟩,⟨795,[1, 9, 5, 6, 13, 14, 10, 11, 0, 2, 7, 8, 12, 3, 4],[8, 0, 9, 13, 14, 2, 3, 10, 11, 1, 6, 7, 12, 4, 5]⟩),
  (⟨12,16,3608,1,2⟩,⟨915,[2, 4, 9, 1, 10, 11, 13, 14, 0, 3, 7, 8, 6, 12, 5],[8, 3, 0, 9, 1, 14, 12, 10, 11, 2, 4, 5, 13, 6, 7]⟩),
  (⟨12,8,3608,1,2⟩,⟨915,[2, 3, 9, 1, 10, 11, 13, 14, 0, 4, 7, 8, 6, 12, 5],[8, 3, 0, 1, 9, 14, 12, 10, 11, 2, 4, 5, 13, 6, 7]⟩)]
def path7_318 : List (Audit64.Path (Codec64.parse key7_318).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_318 : Quick64.row (Codec64.parse key7_318).rows (cert7_318.map Prod.fst) path7_318 = true := by decide
theorem pass7_318 : test key7_318 keys8 cert7_318 = true := by decide +kernel
theorem row7_318 : ready key7_318 keys8 := bundle _ _ cert7_318 path7_318 audit7_318 pass7_318
def key7_257 : Key := [0, 0, 4, 0, 0, 6, 0, 6, 7, 1, 1, 4, 1, 5, 0, 6, 10, 11, 0, 4, 5, 9, 1, 8, 135, 136, 137, 1, 7, 135, 136, 137, 140]
def cert7_257 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1271,[12, 9, 7, 6, 5, 10, 11, 1, 0, 3, 4, 8, 2],[8, 7, 12, 9, 10, 4, 3, 2, 11, 1, 5, 6, 0]⟩)]
def path7_257 : List (Audit64.Path (Codec64.parse key7_257).rows) := [⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_257 : Quick64.row (Codec64.parse key7_257).rows (cert7_257.map Prod.fst) path7_257 = true := by decide
theorem pass7_257 : test key7_257 keys8 cert7_257 = true := by decide +kernel
theorem row7_257 : ready key7_257 keys8 := bundle _ _ cert7_257 path7_257 audit7_257 pass7_257
def key7_718 : Key := [1, 0, 1, 1, 132, 0, 5, 1, 8, 0, 5, 1, 132, 133, 1, 10, 132, 133, 137, 0, 8, 12, 0, 5, 6, 7, 0, 4, 13, 0, 10, 11, 15]
def cert7_718 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1532,[0, 13, 11, 4, 6, 12, 1, 8, 7, 10, 5, 9, 2, 3],[0, 6, 12, 13, 3, 10, 4, 8, 7, 11, 9, 2, 5, 1]⟩)]
def path7_718 : List (Audit64.Path (Codec64.parse key7_718).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_718 : Quick64.row (Codec64.parse key7_718).rows (cert7_718.map Prod.fst) path7_718 = true := by decide
theorem pass7_718 : test key7_718 keys8 cert7_718 = true := by decide +kernel
theorem row7_718 : ready key7_718 keys8 := bundle _ _ cert7_718 path7_718 audit7_718 pass7_718
def key7_234 : Key := [0, 0, 4, 0, 0, 0, 6, 0, 6, 8, 1, 9, 1, 8, 136, 1, 4, 7, 136, 137, 1, 5, 7, 136, 137, 138, 0, 4, 5, 6, 1, 7]
def cert7_234 : List (Raw64.Move × Ticket) := [
  (⟨8,2048,0,0,0⟩,⟨196,[2, 8, 3, 0, 4, 5, 1, 9, 11, 10, 6, 7],[3, 6, 0, 2, 4, 5, 10, 11, 1, 7, 9, 8]⟩),
  (⟨8,0,0,0,1⟩,⟨1195,[11, 8, 3, 0, 9, 4, 5, 12, 10, 2, 1, 6, 7],[3, 10, 9, 2, 5, 6, 11, 12, 1, 4, 8, 0, 7]⟩)]
def path7_234 : List (Audit64.Path (Codec64.parse key7_234).rows) := []
theorem audit7_234 : Quick64.row (Codec64.parse key7_234).rows (cert7_234.map Prod.fst) path7_234 = true := by decide
theorem pass7_234 : test key7_234 keys8 cert7_234 = true := by decide +kernel
theorem row7_234 : ready key7_234 keys8 := bundle _ _ cert7_234 path7_234 audit7_234 pass7_234
def key7_737 : Key := [1, 0, 1, 130, 0, 4, 0, 6, 1, 130, 132, 0, 5, 6, 7, 0, 7, 8, 0, 5, 9, 0, 8, 11, 12, 1, 5, 135]
def cert7_737 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨481,[1, 8, 7, 11, 0, 3, 9, 2, 10, 5, 4, 6],[4, 0, 7, 5, 10, 9, 11, 2, 1, 6, 8, 3]⟩)]
def path7_737 : List (Audit64.Path (Codec64.parse key7_737).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_737 : Quick64.row (Codec64.parse key7_737).rows (cert7_737.map Prod.fst) path7_737 = true := by decide
theorem pass7_737 : test key7_737 keys8 cert7_737 = true := by decide +kernel
theorem row7_737 : ready key7_737 keys8 := bundle _ _ cert7_737 path7_737 audit7_737 pass7_737
def key7_174 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 5, 6, 0, 4, 7, 10, 1, 4, 132, 133, 135, 1, 5, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_174 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨522,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_174 : List (Audit64.Path (Codec64.parse key7_174).rows) := []
theorem audit7_174 : Quick64.row (Codec64.parse key7_174).rows (cert7_174.map Prod.fst) path7_174 = true := by decide
theorem pass7_174 : test key7_174 keys8 cert7_174 = true := by decide +kernel
theorem row7_174 : ready key7_174 keys8 := bundle _ _ cert7_174 path7_174 audit7_174 pass7_174
end Joined64
