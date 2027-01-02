import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_786 : Key := [1, 1, 0, 0, 5, 0, 4, 7, 0, 6, 7, 1, 1, 131, 0, 6, 8, 10, 0, 6, 11, 1, 9, 137, 1, 131, 137, 1, 131, 137, 141, 0, 13, 15, 16]
def cert7_786 : List (Raw64.Move × Ticket) := [
  (⟨6,3072,3,0,0⟩,⟨1225,[12, 2, 9, 8, 0, 5, 6, 13, 4, 11, 1, 3, 7, 10],[4, 10, 1, 11, 8, 5, 6, 12, 3, 2, 13, 9, 0, 7]⟩),
  (⟨6,5120,3,0,0⟩,⟨1225,[11, 2, 9, 8, 0, 5, 6, 13, 4, 12, 1, 3, 7, 10],[4, 10, 1, 11, 8, 5, 6, 12, 3, 2, 13, 0, 9, 7]⟩),
  (⟨0,1152,0,0,0⟩,⟨1358,[1, 3, 2, 4, 9, 7, 5, 11, 12, 6, 8, 13, 10, 0],[13, 0, 2, 1, 3, 6, 9, 5, 10, 4, 12, 7, 8, 11]⟩),
  (⟨6,1024,3,0,1⟩,⟨680,[13, 9, 11, 12, 5, 3, 0, 4, 1, 2, 10, 8, 7, 14, 6],[6, 8, 9, 5, 7, 4, 14, 12, 11, 1, 10, 2, 3, 0, 13]⟩),
  (⟨6,2048,3,0,1⟩,⟨1328,[10, 13, 7, 3, 2, 4, 6, 9, 5, 12, 8, 14, 11, 0, 1],[13, 14, 4, 3, 5, 8, 6, 2, 10, 7, 0, 12, 9, 1, 11]⟩),
  (⟨6,4096,3,0,1⟩,⟨1328,[10, 13, 7, 3, 2, 4, 6, 9, 5, 11, 8, 14, 12, 0, 1],[13, 14, 4, 3, 5, 8, 6, 2, 10, 7, 0, 9, 12, 1, 11]⟩),
  (⟨1,64,1,0,1⟩,⟨278,[3, 2, 10, 9, 0, 4, 14, 1, 6, 13, 11, 12, 7, 5, 8],[4, 7, 1, 0, 5, 13, 8, 12, 14, 3, 2, 10, 11, 9, 6]⟩),
  (⟨0,1024,0,0,1⟩,⟨1153,[7, 2, 3, 11, 12, 0, 13, 14, 5, 1, 10, 9, 4, 6, 8],[5, 9, 1, 2, 12, 8, 13, 0, 14, 11, 10, 3, 4, 6, 7]⟩),
  (⟨0,128,0,0,1⟩,⟨199,[0, 9, 13, 2, 8, 10, 5, 3, 14, 7, 6, 11, 12, 4, 1],[0, 14, 3, 7, 13, 6, 10, 9, 4, 1, 5, 11, 12, 2, 8]⟩),
  (⟨14,5248,7363,1,0⟩,⟨174,[14, 9, 2, 4, 10, 3, 5, 6, 0, 13, 11, 12, 8, 1, 7],[8, 13, 2, 5, 3, 6, 7, 14, 12, 1, 4, 10, 11, 9, 0]⟩),
  (⟨14,3200,7363,1,0⟩,⟨174,[14, 9, 2, 4, 10, 3, 5, 6, 0, 13, 12, 11, 8, 1, 7],[8, 13, 2, 5, 3, 6, 7, 14, 12, 1, 4, 11, 10, 9, 0]⟩),
  (⟨14,5184,7363,1,0⟩,⟨1190,[12, 2, 14, 0, 1, 11, 6, 10, 7, 13, 5, 8, 3, 4, 9],[3, 4, 1, 12, 13, 10, 6, 8, 11, 14, 7, 5, 0, 9, 2]⟩),
  (⟨14,3136,7363,1,0⟩,⟨1190,[11, 2, 14, 0, 1, 12, 6, 10, 7, 13, 5, 8, 3, 4, 9],[3, 4, 1, 12, 13, 10, 6, 8, 11, 14, 7, 0, 5, 9, 2]⟩),
  (⟨14,4288,7363,1,0⟩,⟨174,[14, 9, 2, 3, 6, 4, 8, 10, 1, 13, 11, 12, 5, 0, 7],[13, 8, 2, 3, 5, 12, 4, 14, 6, 1, 7, 10, 11, 9, 0]⟩),
  (⟨14,2240,7363,1,0⟩,⟨174,[14, 9, 2, 3, 6, 4, 8, 10, 1, 13, 12, 11, 5, 0, 7],[13, 8, 2, 3, 5, 12, 4, 14, 6, 1, 7, 11, 10, 9, 0]⟩),
  (⟨14,1216,7363,1,0⟩,⟨1410,[7, 9, 14, 6, 10, 2, 3, 4, 0, 1, 5, 8, 11, 12, 13],[8, 9, 5, 6, 7, 10, 3, 0, 11, 1, 4, 12, 13, 14, 2]⟩),
  (⟨10,2048,195,0,1⟩,⟨1665,[1, 0, 5, 3, 2, 13, 11, 8, 4, 7, 9, 6, 12, 14, 10],[1, 0, 4, 3, 8, 2, 11, 9, 7, 10, 14, 6, 12, 5, 13]⟩),
  (⟨10,4096,195,0,1⟩,⟨1665,[1, 0, 5, 3, 2, 13, 12, 8, 4, 7, 9, 6, 11, 14, 10],[1, 0, 4, 3, 8, 2, 11, 9, 7, 10, 14, 12, 6, 5, 13]⟩)]
def path7_786 : List (Audit64.Path (Codec64.parse key7_786).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_786 : Quick64.row (Codec64.parse key7_786).rows (cert7_786.map Prod.fst) path7_786 = true := by decide
theorem pass7_786 : test key7_786 keys8 cert7_786 = true := by decide +kernel
theorem row7_786 : ready key7_786 keys8 := bundle _ _ cert7_786 path7_786 audit7_786 pass7_786
def key7_396 : Key := [0, 0, 4, 1, 5, 1, 4, 132, 1, 132, 133, 1, 132, 133, 134, 1, 132, 133, 134, 135, 0, 8, 9, 0, 0, 10, 11, 12, 0, 4, 5, 12, 1, 1, 0, 12, 15, 16]
def cert7_396 : List (Raw64.Move × Ticket) := [
  (⟨6,2048,60,0,1⟩,⟨1786,[4, 5, 11, 7, 9, 8, 6, 13, 12, 10, 14, 2, 3, 0, 1],[13, 14, 11, 12, 0, 1, 6, 3, 5, 4, 9, 2, 8, 7, 10]⟩),
  (⟨6,4096,60,0,1⟩,⟨1786,[4, 5, 12, 7, 9, 8, 6, 13, 11, 10, 14, 2, 3, 0, 1],[13, 14, 11, 12, 0, 1, 6, 3, 5, 4, 9, 8, 2, 7, 10]⟩),
  (⟨5,2048,28,0,1⟩,⟨588,[10, 8, 12, 5, 6, 14, 11, 0, 1, 4, 9, 2, 3, 7, 13],[7, 8, 11, 12, 9, 3, 4, 13, 1, 10, 0, 6, 2, 14, 5]⟩),
  (⟨5,4096,28,0,1⟩,⟨588,[10, 8, 11, 5, 6, 14, 12, 0, 1, 4, 9, 2, 3, 7, 13],[7, 8, 11, 12, 9, 3, 4, 13, 1, 10, 0, 2, 6, 14, 5]⟩),
  (⟨4,2048,12,0,1⟩,⟨298,[7, 8, 11, 14, 6, 5, 12, 0, 1, 2, 3, 10, 4, 9, 13],[7, 8, 9, 10, 12, 5, 4, 0, 1, 13, 11, 2, 6, 14, 3]⟩),
  (⟨4,4096,12,0,1⟩,⟨298,[7, 8, 12, 14, 6, 5, 11, 0, 1, 2, 3, 10, 4, 9, 13],[7, 8, 9, 10, 12, 5, 4, 0, 1, 13, 11, 6, 2, 14, 3]⟩),
  (⟨3,2048,4,0,1⟩,⟨708,[3, 12, 1, 9, 8, 11, 13, 10, 2, 0, 14, 6, 4, 5, 7],[9, 2, 8, 0, 12, 13, 11, 14, 4, 3, 7, 5, 1, 6, 10]⟩),
  (⟨3,4096,4,0,1⟩,⟨708,[3, 11, 1, 9, 8, 12, 13, 10, 2, 0, 14, 6, 4, 5, 7],[9, 2, 8, 0, 12, 13, 11, 14, 4, 3, 7, 1, 5, 6, 10]⟩),
  (⟨2,2048,0,0,1⟩,⟨1794,[4, 5, 3, 14, 0, 13, 2, 1, 10, 7, 11, 12, 8, 9, 6],[4, 7, 6, 2, 0, 1, 14, 9, 12, 13, 8, 10, 11, 5, 3]⟩),
  (⟨2,4096,0,0,1⟩,⟨1794,[4, 5, 3, 14, 0, 13, 2, 1, 10, 7, 12, 11, 8, 9, 6],[4, 7, 6, 2, 0, 1, 14, 9, 12, 13, 8, 11, 10, 5, 3]⟩),
  (⟨14,4192,6268,1,0⟩,⟨638,[0, 1, 12, 6, 7, 10, 14, 4, 8, 2, 3, 13, 11, 5, 9],[0, 1, 9, 10, 7, 13, 3, 4, 8, 14, 5, 12, 2, 11, 6]⟩),
  (⟨14,2144,6268,1,0⟩,⟨638,[0, 1, 11, 6, 7, 10, 14, 4, 8, 2, 3, 13, 12, 5, 9],[0, 1, 9, 10, 7, 13, 3, 4, 8, 14, 5, 2, 12, 11, 6]⟩),
  (⟨14,4176,6268,1,0⟩,⟨638,[0, 1, 12, 6, 7, 10, 14, 5, 8, 2, 3, 13, 11, 4, 9],[0, 1, 9, 10, 13, 7, 3, 4, 8, 14, 5, 12, 2, 11, 6]⟩),
  (⟨14,2128,6268,1,0⟩,⟨638,[0, 1, 11, 6, 7, 10, 14, 5, 8, 2, 3, 13, 12, 4, 9],[0, 1, 9, 10, 13, 7, 3, 4, 8, 14, 5, 2, 12, 11, 6]⟩),
  (⟨11,4096,124,0,1⟩,⟨323,[8, 7, 2, 3, 0, 1, 10, 14, 12, 9, 4, 5, 6, 13, 11],[4, 5, 2, 3, 10, 11, 12, 1, 0, 9, 6, 14, 8, 13, 7]⟩)]
def path7_396 : List (Audit64.Path (Codec64.parse key7_396).rows) := [⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_396 : Quick64.row (Codec64.parse key7_396).rows (cert7_396.map Prod.fst) path7_396 = true := by decide
theorem pass7_396 : test key7_396 keys8 cert7_396 = true := by decide +kernel
theorem row7_396 : ready key7_396 keys8 := bundle _ _ cert7_396 path7_396 audit7_396 pass7_396
def key7_645 : Key := [1, 0, 0, 4, 5, 0, 1, 7, 1, 7, 134, 1, 134, 135, 1, 134, 135, 0, 11, 0, 10, 12, 0, 5, 6, 7, 0, 5, 12, 13]
def cert7_645 : List (Raw64.Move × Ticket) := [
  (⟨0,16,0,0,1⟩,⟨634,[8, 9, 12, 6, 7, 11, 5, 0, 1, 2, 4, 3, 10],[7, 8, 9, 11, 10, 6, 3, 4, 0, 1, 12, 5, 2]⟩),
  (⟨0,32,0,0,1⟩,⟨634,[8, 9, 12, 6, 7, 11, 4, 0, 1, 2, 5, 3, 10],[7, 8, 9, 11, 6, 10, 3, 4, 0, 1, 12, 5, 2]⟩),
  (⟨7,0,241,0,2⟩,⟨245,[10, 7, 0, 11, 3, 2, 8, 4, 5, 9, 6, 1, 12, 13],[2, 11, 5, 4, 7, 8, 10, 1, 6, 9, 0, 3, 12, 13]⟩),
  (⟨6,0,241,0,2⟩,⟨245,[10, 6, 0, 11, 3, 2, 9, 4, 5, 8, 7, 1, 12, 13],[2, 11, 5, 4, 7, 8, 1, 10, 9, 6, 0, 3, 12, 13]⟩),
  (⟨5,0,241,0,2⟩,⟨863,[3, 12, 13, 5, 4, 6, 7, 1, 8, 9, 0, 2, 10, 11],[10, 7, 11, 0, 4, 3, 5, 6, 8, 9, 12, 13, 1, 2]⟩),
  (⟨4,0,241,0,2⟩,⟨863,[3, 12, 13, 4, 5, 6, 7, 1, 8, 9, 0, 2, 10, 11],[10, 7, 11, 0, 3, 4, 5, 6, 8, 9, 12, 13, 1, 2]⟩),
  (⟨0,0,241,0,2⟩,⟨926,[2, 6, 7, 3, 1, 12, 13, 4, 5, 10, 0, 8, 9, 11],[10, 4, 0, 3, 7, 8, 1, 2, 11, 12, 9, 13, 5, 6]⟩),
  (⟨12,192,241,1,1⟩,⟨1067,[12, 6, 7, 10, 8, 9, 3, 11, 4, 5, 1, 2, 0, 13],[12, 10, 11, 6, 8, 9, 1, 2, 4, 5, 3, 7, 0, 13]⟩),
  (⟨12,33,241,1,1⟩,⟨1762,[6, 7, 4, 11, 2, 13, 1, 8, 9, 10, 5, 0, 3, 12],[11, 6, 4, 12, 2, 10, 0, 1, 7, 8, 9, 3, 13, 5]⟩),
  (⟨12,17,241,1,1⟩,⟨1762,[6, 7, 5, 11, 2, 13, 1, 8, 9, 10, 4, 0, 3, 12],[11, 6, 4, 12, 10, 2, 0, 1, 7, 8, 9, 3, 13, 5]⟩),
  (⟨12,128,241,1,2⟩,⟨2,[9, 1, 3, 12, 6, 0, 11, 7, 8, 4, 5, 13, 14, 10, 2],[5, 1, 14, 2, 9, 10, 4, 7, 8, 0, 13, 6, 3, 11, 12]⟩),
  (⟨12,64,241,1,2⟩,⟨2,[8, 1, 3, 12, 7, 0, 11, 6, 9, 4, 5, 13, 14, 10, 2],[5, 1, 14, 2, 9, 10, 7, 4, 0, 8, 13, 6, 3, 11, 12]⟩),
  (⟨12,32,241,1,2⟩,⟨916,[2, 5, 0, 1, 6, 7, 13, 14, 11, 4, 8, 9, 3, 12, 10],[2, 3, 0, 12, 9, 1, 4, 5, 10, 11, 14, 8, 13, 6, 7]⟩),
  (⟨12,16,241,1,2⟩,⟨916,[2, 4, 0, 1, 6, 7, 13, 14, 11, 5, 8, 9, 3, 12, 10],[2, 3, 0, 12, 1, 9, 4, 5, 10, 11, 14, 8, 13, 6, 7]⟩),
  (⟨12,1,241,1,2⟩,⟨796,[1, 0, 10, 3, 13, 14, 6, 7, 11, 2, 8, 9, 12, 4, 5],[1, 0, 9, 3, 13, 14, 6, 7, 10, 11, 2, 8, 12, 4, 5]⟩)]
def path7_645 : List (Audit64.Path (Codec64.parse key7_645).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_645 : Quick64.row (Codec64.parse key7_645).rows (cert7_645.map Prod.fst) path7_645 = true := by decide
theorem pass7_645 : test key7_645 keys8 cert7_645 = true := by decide +kernel
theorem row7_645 : ready key7_645 keys8 := bundle _ _ cert7_645 path7_645 audit7_645 pass7_645
def key7_33 : Key := [0, 0, 0, 1, 4, 1, 5, 1, 6, 0, 6, 0, 4, 10, 0, 5, 10, 11, 0, 4, 5, 6]
def cert7_33 : List (Raw64.Move × Ticket) := [
  (⟨5,0,56,0,2⟩,⟨1542,[10, 11, 5, 6, 7, 8, 9, 2, 3, 4, 0, 1],[10, 11, 7, 8, 9, 2, 3, 4, 5, 6, 0, 1]⟩),
  (⟨4,0,56,0,2⟩,⟨1544,[10, 11, 4, 8, 6, 7, 9, 1, 3, 5, 0, 2],[10, 7, 11, 8, 2, 9, 4, 5, 3, 6, 0, 1]⟩),
  (⟨3,0,56,0,2⟩,⟨1544,[10, 11, 3, 7, 6, 8, 9, 0, 4, 5, 1, 2],[7, 10, 11, 2, 8, 9, 4, 3, 5, 6, 0, 1]⟩),
  (⟨10,32,56,1,2⟩,⟨1043,[2, 5, 9, 7, 8, 6, 0, 1, 3, 4, 11, 12, 10],[6, 7, 0, 8, 9, 1, 5, 3, 4, 2, 12, 10, 11]⟩),
  (⟨10,16,56,1,2⟩,⟨1045,[1, 4, 9, 6, 7, 8, 0, 2, 3, 5, 11, 12, 10],[6, 0, 7, 8, 1, 9, 3, 4, 5, 2, 12, 10, 11]⟩),
  (⟨10,8,56,1,2⟩,⟨1045,[0, 3, 9, 6, 8, 7, 1, 2, 4, 5, 11, 12, 10],[0, 6, 7, 1, 8, 9, 3, 5, 4, 2, 12, 10, 11]⟩),
  (⟨10,0,56,1,3⟩,⟨545,[6, 7, 8, 3, 4, 5, 0, 1, 2, 11, 12, 13, 9, 10],[6, 7, 8, 3, 4, 5, 0, 1, 2, 12, 13, 9, 10, 11]⟩)]
def path7_33 : List (Audit64.Path (Codec64.parse key7_33).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_33 : Quick64.row (Codec64.parse key7_33).rows (cert7_33.map Prod.fst) path7_33 = true := by decide
theorem pass7_33 : test key7_33 keys8 cert7_33 = true := by decide +kernel
theorem row7_33 : ready key7_33 keys8 := bundle _ _ cert7_33 path7_33 audit7_33 pass7_33
def key7_101 : Key := [0, 0, 0, 5, 1, 0, 6, 1, 4, 1, 8, 135, 0, 4, 6, 7, 1, 5, 1, 5, 136, 0, 4, 1, 14, 136, 0, 8, 13, 14]
def cert7_101 : List (Raw64.Move × Ticket) := [
  (⟨9,8,0,0,0⟩,⟨1430,[3, 9, 8, 0, 2, 1, 11, 6, 5, 10, 12, 7, 4],[3, 5, 4, 0, 12, 8, 7, 11, 2, 1, 9, 6, 10]⟩),
  (⟨9,0,0,0,1⟩,⟨1634,[6, 11, 0, 12, 9, 8, 13, 2, 3, 10, 7, 4, 5, 1],[2, 13, 7, 8, 11, 12, 0, 10, 5, 4, 9, 1, 3, 6]⟩)]
def path7_101 : List (Audit64.Path (Codec64.parse key7_101).rows) := [⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_101 : Quick64.row (Codec64.parse key7_101).rows (cert7_101.map Prod.fst) path7_101 = true := by decide
theorem pass7_101 : test key7_101 keys8 cert7_101 = true := by decide +kernel
theorem row7_101 : ready key7_101 keys8 := bundle _ _ cert7_101 path7_101 audit7_101 pass7_101
def key7_64 : Key := [0, 0, 0, 4, 5, 1, 1, 4, 1, 5, 0, 4, 0, 5, 10, 0, 10, 11, 1, 6, 0, 7, 12, 13]
def cert7_64 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1050,[9, 11, 2, 3, 0, 1, 8, 4, 5, 6, 7, 10],[4, 5, 2, 3, 7, 8, 9, 10, 6, 0, 11, 1]⟩)]
def path7_64 : List (Audit64.Path (Codec64.parse key7_64).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_64 : Quick64.row (Codec64.parse key7_64).rows (cert7_64.map Prod.fst) path7_64 = true := by decide
theorem pass7_64 : test key7_64 keys8 cert7_64 = true := by decide +kernel
theorem row7_64 : ready key7_64 keys8 := bundle _ _ cert7_64 path7_64 audit7_64 pass7_64
def key7_604 : Key := [1, 0, 0, 0, 5, 0, 7, 0, 7, 8, 0, 4, 5, 0, 5, 6, 1, 6, 1, 11, 138, 1, 8, 1, 9, 1, 6, 10, 138, 139]
def cert7_604 : List (Raw64.Move × Ticket) := [
  (⟨12,1,0,0,0⟩,⟨293,[2, 6, 9, 10, 11, 7, 12, 3, 0, 4, 5, 1, 8],[8, 11, 0, 7, 9, 10, 1, 5, 12, 2, 3, 4, 6]⟩),
  (⟨12,0,0,0,1⟩,⟨887,[3, 8, 0, 9, 10, 11, 6, 1, 4, 5, 12, 2, 13, 7],[2, 7, 11, 0, 8, 9, 6, 13, 1, 3, 4, 5, 10, 12]⟩)]
def path7_604 : List (Audit64.Path (Codec64.parse key7_604).rows) := [⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_604 : Quick64.row (Codec64.parse key7_604).rows (cert7_604.map Prod.fst) path7_604 = true := by decide
theorem pass7_604 : test key7_604 keys8 cert7_604 = true := by decide +kernel
theorem row7_604 : ready key7_604 keys8 := bundle _ _ cert7_604 path7_604 audit7_604 pass7_604
def key7_334 : Key := [0, 0, 4, 1, 1, 0, 0, 6, 7, 8, 0, 4, 5, 8, 1, 5, 0, 4, 1, 12, 132, 133, 137, 0, 8, 11, 12]
def cert7_334 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨667,[4, 6, 9, 2, 3, 8, 1, 7, 0, 5, 10, 11],[8, 6, 3, 4, 0, 9, 1, 7, 5, 2, 10, 11]⟩)]
def path7_334 : List (Audit64.Path (Codec64.parse key7_334).rows) := [⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_334 : Quick64.row (Codec64.parse key7_334).rows (cert7_334.map Prod.fst) path7_334 = true := by decide
theorem pass7_334 : test key7_334 keys8 cert7_334 = true := by decide +kernel
theorem row7_334 : ready key7_334 keys8 := bundle _ _ cert7_334 path7_334 audit7_334 pass7_334
def key7_798 : Key := [1, 1, 0, 1, 1, 6, 131, 0, 6, 7, 0, 9, 1, 130, 131, 134, 1, 10, 131, 134, 137, 0, 5, 6, 0, 11, 0, 4, 10, 14, 0, 12, 13, 14]
def cert7_798 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1161,[13, 11, 8, 2, 10, 12, 4, 9, 6, 5, 0, 7, 3, 1],[10, 13, 3, 12, 6, 9, 8, 11, 2, 7, 4, 1, 5, 0]⟩)]
def path7_798 : List (Audit64.Path (Codec64.parse key7_798).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_798 : Quick64.row (Codec64.parse key7_798).rows (cert7_798.map Prod.fst) path7_798 = true := by decide
theorem pass7_798 : test key7_798 keys8 cert7_798 = true := by decide +kernel
theorem row7_798 : ready key7_798 keys8 := bundle _ _ cert7_798 path7_798 audit7_798 pass7_798
def key7_284 : Key := [0, 0, 4, 0, 4, 0, 4, 6, 1, 7, 0, 0, 9, 1, 5, 134, 1, 5, 134, 137, 1, 9, 134, 137, 138, 1, 10, 134, 137, 138, 139, 0, 8, 9, 10, 1, 6]
def cert7_284 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨172,[1, 2, 3, 11, 9, 10, 12, 0, 7, 8, 5, 6, 13, 4],[7, 0, 1, 2, 13, 10, 11, 8, 9, 4, 5, 3, 6, 12]⟩)]
def path7_284 : List (Audit64.Path (Codec64.parse key7_284).rows) := [⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_284 : Quick64.row (Codec64.parse key7_284).rows (cert7_284.map Prod.fst) path7_284 = true := by decide
theorem pass7_284 : test key7_284 keys8 cert7_284 = true := by decide +kernel
theorem row7_284 : ready key7_284 keys8 := bundle _ _ cert7_284 path7_284 audit7_284 pass7_284
def key7_807 : Key := [1, 1, 0, 1, 131, 0, 5, 6, 0, 6, 0, 7, 8, 0, 1, 10, 131, 133, 0, 4, 9, 12, 0, 6, 9, 11, 1, 11, 131, 133, 138, 1, 11, 131, 133, 138, 141]
def cert7_807 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1727,[11, 12, 7, 6, 4, 10, 5, 0, 1, 3, 9, 2, 13, 8],[7, 8, 11, 9, 4, 6, 3, 2, 13, 10, 5, 0, 1, 12]⟩)]
def path7_807 : List (Audit64.Path (Codec64.parse key7_807).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_807 : Quick64.row (Codec64.parse key7_807).rows (cert7_807.map Prod.fst) path7_807 = true := by decide
theorem pass7_807 : test key7_807 keys8 cert7_807 = true := by decide +kernel
theorem row7_807 : ready key7_807 keys8 := bundle _ _ cert7_807 path7_807 audit7_807 pass7_807
def key7_395 : Key := [0, 0, 4, 1, 5, 1, 4, 132, 1, 132, 133, 1, 132, 133, 134, 0, 6, 7, 0, 0, 10, 11, 0, 4, 5, 12, 0, 8, 9, 11, 1, 11, 132, 133, 134, 135]
def cert7_395 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨414,[8, 7, 0, 2, 4, 5, 1, 10, 6, 3, 9, 12, 11],[2, 6, 3, 9, 4, 5, 8, 1, 0, 10, 7, 12, 11]⟩)]
def path7_395 : List (Audit64.Path (Codec64.parse key7_395).rows) := []
theorem audit7_395 : Quick64.row (Codec64.parse key7_395).rows (cert7_395.map Prod.fst) path7_395 = true := by decide
theorem pass7_395 : test key7_395 keys8 cert7_395 = true := by decide +kernel
theorem row7_395 : ready key7_395 keys8 := bundle _ _ cert7_395 path7_395 audit7_395 pass7_395
end Joined64
