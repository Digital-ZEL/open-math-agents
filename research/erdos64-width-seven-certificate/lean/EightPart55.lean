import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_353 : Key := [0, 0, 4, 1, 1, 132, 0, 0, 6, 7, 1, 8, 1, 4, 132, 133, 1, 5, 132, 133, 137, 1, 1, 0, 8, 14, 0, 8, 9, 13, 0, 4, 5, 15]
def cert7_353 : List (Raw64.Move × Ticket) := [
  (⟨6,384,12,0,0⟩,⟨478,[0, 1, 11, 9, 4, 6, 12, 7, 8, 10, 2, 3, 13, 5],[0, 1, 10, 11, 4, 13, 5, 7, 8, 3, 9, 2, 6, 12]⟩),
  (⟨3,1088,4,0,0⟩,⟨485,[0, 1, 11, 9, 7, 8, 6, 5, 12, 13, 2, 10, 4, 3],[0, 1, 10, 13, 12, 7, 6, 4, 5, 3, 11, 2, 8, 9]⟩),
  (⟨2,1088,0,0,0⟩,⟨1158,[3, 2, 4, 7, 8, 10, 13, 12, 11, 6, 0, 1, 5, 9],[10, 11, 1, 0, 2, 12, 9, 3, 4, 13, 5, 8, 7, 6]⟩),
  (⟨7,1024,76,0,1⟩,⟨1329,[6, 5, 9, 11, 13, 12, 8, 4, 7, 14, 0, 2, 3, 10, 1],[10, 14, 11, 12, 7, 1, 0, 8, 6, 2, 13, 3, 5, 4, 9]⟩),
  (⟨6,256,12,0,1⟩,⟨223,[13, 4, 6, 10, 9, 5, 0, 1, 8, 2, 3, 12, 11, 7, 14],[6, 7, 9, 10, 1, 5, 2, 13, 8, 4, 3, 12, 11, 0, 14]⟩),
  (⟨6,128,12,0,1⟩,⟨223,[13, 4, 6, 10, 9, 5, 1, 0, 7, 2, 3, 12, 11, 8, 14],[7, 6, 9, 10, 1, 5, 2, 8, 13, 4, 3, 12, 11, 0, 14]⟩),
  (⟨3,1024,4,0,1⟩,⟨1243,[10, 12, 4, 7, 8, 9, 0, 1, 13, 3, 14, 6, 5, 2, 11],[6, 7, 13, 9, 2, 12, 11, 3, 4, 5, 0, 14, 1, 8, 10]⟩),
  (⟨3,64,4,0,1⟩,⟨405,[0, 1, 11, 12, 5, 4, 7, 8, 9, 2, 13, 14, 6, 10, 3],[0, 1, 9, 14, 5, 4, 12, 6, 7, 8, 13, 2, 3, 10, 11]⟩),
  (⟨2,1024,0,0,1⟩,⟨1113,[3, 4, 0, 1, 10, 13, 12, 6, 7, 8, 14, 11, 2, 9, 5],[2, 3, 12, 0, 1, 14, 7, 8, 9, 13, 4, 11, 6, 5, 10]⟩),
  (⟨2,64,0,0,1⟩,⟨1416,[6, 4, 11, 0, 1, 3, 13, 14, 10, 9, 5, 2, 12, 7, 8],[3, 4, 11, 5, 1, 10, 0, 13, 14, 9, 8, 2, 12, 6, 7]⟩),
  (⟨14,1408,1996,1,0⟩,⟨1765,[10, 7, 8, 5, 14, 4, 6, 0, 1, 9, 11, 13, 2, 3, 12],[7, 8, 12, 13, 5, 3, 6, 1, 2, 9, 0, 10, 14, 11, 4]⟩),
  (⟨14,1600,1996,1,0⟩,⟨491,[5, 12, 13, 9, 6, 2, 3, 10, 4, 11, 0, 1, 14, 7, 8],[10, 11, 5, 6, 8, 0, 4, 13, 14, 3, 7, 9, 1, 2, 12]⟩),
  (⟨14,1544,1996,1,0⟩,⟨1682,[6, 2, 0, 1, 7, 8, 12, 14, 5, 3, 10, 4, 9, 11, 13],[2, 3, 1, 9, 11, 8, 0, 4, 5, 12, 10, 13, 6, 14, 7]⟩),
  (⟨14,1288,1996,1,0⟩,⟨1345,[6, 11, 3, 2, 13, 14, 4, 9, 0, 12, 7, 1, 8, 10, 5],[8, 11, 3, 2, 6, 14, 0, 10, 12, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,1160,1996,1,0⟩,⟨1345,[6, 11, 3, 2, 13, 14, 4, 9, 1, 12, 8, 0, 7, 10, 5],[11, 8, 3, 2, 6, 14, 0, 12, 10, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,392,1996,1,0⟩,⟨1626,[9, 10, 4, 5, 12, 14, 6, 2, 0, 1, 13, 7, 8, 3, 11],[8, 9, 7, 13, 2, 3, 6, 11, 12, 0, 1, 14, 4, 10, 5]⟩),
  (⟨14,1096,1996,1,0⟩,⟨1618,[7, 8, 5, 14, 11, 6, 4, 0, 1, 13, 12, 2, 3, 10, 9],[7, 8, 11, 12, 6, 2, 5, 0, 1, 14, 13, 4, 10, 9, 3]⟩),
  (⟨14,584,1996,1,0⟩,⟨1083,[14, 6, 7, 8, 0, 1, 10, 3, 12, 11, 4, 2, 13, 5, 9],[4, 5, 11, 7, 10, 13, 1, 2, 3, 14, 6, 9, 8, 12, 0]⟩),
  (⟨14,1540,1996,1,0⟩,⟨1682,[6, 3, 0, 1, 7, 8, 12, 14, 5, 2, 10, 4, 9, 11, 13],[2, 3, 9, 1, 11, 8, 0, 4, 5, 12, 10, 13, 6, 14, 7]⟩),
  (⟨14,1284,1996,1,0⟩,⟨1345,[6, 11, 2, 3, 13, 14, 4, 9, 0, 12, 7, 1, 8, 10, 5],[8, 11, 2, 3, 6, 14, 0, 10, 12, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,1156,1996,1,0⟩,⟨1345,[6, 11, 2, 3, 13, 14, 4, 9, 1, 12, 8, 0, 7, 10, 5],[11, 8, 2, 3, 6, 14, 0, 12, 10, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,388,1996,1,0⟩,⟨1626,[9, 10, 4, 5, 12, 14, 6, 3, 0, 1, 13, 7, 8, 2, 11],[8, 9, 13, 7, 2, 3, 6, 11, 12, 0, 1, 14, 4, 10, 5]⟩),
  (⟨14,1092,1996,1,0⟩,⟨1618,[7, 8, 5, 14, 11, 6, 4, 0, 1, 13, 12, 3, 2, 10, 9],[7, 8, 12, 11, 6, 2, 5, 0, 1, 14, 13, 4, 10, 9, 3]⟩),
  (⟨14,580,1996,1,0⟩,⟨1083,[14, 6, 7, 8, 0, 1, 10, 2, 12, 11, 4, 3, 13, 5, 9],[4, 5, 7, 11, 10, 13, 1, 2, 3, 14, 6, 9, 8, 12, 0]⟩),
  (⟨9,1024,460,0,1⟩,⟨393,[11, 5, 2, 3, 12, 7, 8, 14, 9, 10, 4, 13, 6, 0, 1],[13, 14, 2, 3, 10, 1, 12, 5, 6, 8, 9, 0, 4, 11, 7]⟩),
  (⟨8,1024,204,0,1⟩,⟨651,[1, 8, 2, 3, 5, 10, 6, 0, 14, 11, 13, 12, 7, 4, 9],[7, 0, 2, 3, 13, 4, 6, 12, 1, 14, 5, 9, 11, 10, 8]⟩)]
def path7_353 : List (Audit64.Path (Codec64.parse key7_353).rows) := [⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_353 : Quick64.row (Codec64.parse key7_353).rows (cert7_353.map Prod.fst) path7_353 = true := by decide
theorem pass7_353 : test key7_353 keys8 cert7_353 = true := by decide +kernel
theorem row7_353 : ready key7_353 keys8 := bundle _ _ cert7_353 path7_353 audit7_353 pass7_353
def key7_367 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 5, 6, 12, 0, 4, 7, 12, 0, 10, 11, 12, 1, 4, 132, 133, 137, 1, 5, 132, 133, 137, 142]
def cert7_367 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1441,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 1, 14, 13, 4, 3, 2, 12, 10, 0, 5, 6, 9, 8, 7],[9, 1, 6, 5, 4, 10, 11, 14, 13, 12, 8, 0, 7, 3, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 1, 14, 13, 5, 3, 2, 12, 10, 0, 4, 6, 9, 8, 7],[9, 1, 6, 5, 10, 4, 11, 14, 13, 12, 8, 0, 7, 3, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 10, 3, 0, 6, 4, 1, 14, 12, 13, 7, 2, 11, 9, 8],[3, 6, 11, 2, 5, 0, 4, 10, 14, 13, 1, 12, 8, 9, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 10, 3, 0, 6, 5, 1, 14, 12, 13, 7, 2, 11, 9, 8],[3, 6, 11, 2, 0, 5, 4, 10, 14, 13, 1, 12, 8, 9, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 10, 2, 13, 6, 4, 5, 9, 12, 7],[5, 3, 7, 4, 10, 11, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 10, 2, 13, 6, 5, 4, 9, 12, 7],[5, 3, 7, 4, 11, 10, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 9, 3, 12, 6, 4, 5, 10, 13, 7],[3, 5, 4, 7, 10, 11, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 9, 3, 12, 6, 5, 4, 10, 13, 7],[3, 5, 4, 7, 11, 10, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1405,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1185,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1185,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_367 : List (Audit64.Path (Codec64.parse key7_367).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_367 : Quick64.row (Codec64.parse key7_367).rows (cert7_367.map Prod.fst) path7_367 = true := by decide
theorem pass7_367 : test key7_367 keys8 cert7_367 = true := by decide +kernel
theorem row7_367 : ready key7_367 keys8 := bundle _ _ cert7_367 path7_367 audit7_367 pass7_367
def key7_347 : Key := [0, 0, 4, 1, 1, 1, 0, 8, 1, 5, 134, 1, 4, 134, 136, 0, 7, 0, 6, 12, 0, 4, 9, 13, 0, 5, 9, 12]
def cert7_347 : List (Raw64.Move × Ticket) := [
  (⟨3,128,4,0,1⟩,⟨1093,[2, 0, 5, 8, 12, 1, 3, 6, 11, 7, 4, 10, 9],[1, 5, 0, 6, 10, 2, 7, 9, 3, 12, 11, 8, 4]⟩),
  (⟨2,64,0,0,1⟩,⟨1027,[2, 6, 10, 0, 8, 3, 1, 12, 9, 7, 4, 11, 5],[3, 6, 0, 5, 10, 12, 1, 9, 4, 8, 2, 11, 7]⟩),
  (⟨7,0,220,0,2⟩,⟨1576,[2, 12, 13, 7, 0, 10, 1, 3, 6, 11, 5, 8, 9, 4],[4, 6, 0, 7, 13, 10, 8, 3, 11, 12, 5, 9, 1, 2]⟩),
  (⟨6,0,220,0,2⟩,⟨1576,[3, 12, 13, 6, 1, 11, 0, 2, 7, 10, 5, 9, 8, 4],[6, 4, 7, 0, 13, 10, 3, 8, 12, 11, 9, 5, 1, 2]⟩),
  (⟨4,0,220,0,2⟩,⟨1822,[2, 3, 6, 7, 10, 11, 12, 13, 5, 0, 1, 8, 9, 4],[9, 10, 0, 1, 13, 8, 2, 3, 11, 12, 4, 5, 6, 7]⟩),
  (⟨3,0,220,0,2⟩,⟨1576,[6, 12, 13, 3, 8, 11, 9, 7, 2, 10, 5, 0, 1, 4],[11, 12, 8, 3, 13, 10, 0, 7, 4, 6, 9, 5, 1, 2]⟩),
  (⟨2,0,220,0,2⟩,⟨1576,[7, 12, 13, 2, 9, 10, 8, 6, 3, 11, 5, 1, 0, 4],[12, 11, 3, 8, 13, 10, 7, 0, 6, 4, 5, 9, 1, 2]⟩),
  (⟨12,144,220,1,1⟩,⟨1777,[2, 7, 6, 8, 13, 5, 11, 10, 4, 9, 3, 1, 0, 12],[12, 11, 0, 10, 8, 5, 2, 1, 3, 9, 7, 6, 13, 4]⟩),
  (⟨12,80,220,1,1⟩,⟨1777,[3, 6, 7, 9, 13, 5, 10, 11, 4, 8, 2, 0, 1, 12],[11, 12, 10, 0, 8, 5, 1, 2, 9, 3, 6, 7, 13, 4]⟩),
  (⟨12,24,220,1,1⟩,⟨1777,[6, 3, 2, 0, 13, 5, 10, 11, 4, 1, 7, 9, 8, 12],[3, 9, 2, 1, 8, 5, 0, 10, 12, 11, 6, 7, 13, 4]⟩),
  (⟨12,20,220,1,1⟩,⟨1777,[7, 2, 3, 1, 13, 5, 11, 10, 4, 0, 6, 8, 9, 12],[9, 3, 1, 2, 8, 5, 10, 0, 11, 12, 7, 6, 13, 4]⟩),
  (⟨12,128,220,1,2⟩,⟨1767,[3, 2, 4, 10, 5, 12, 7, 11, 9, 1, 6, 13, 14, 0, 8],[13, 9, 1, 0, 2, 4, 10, 6, 14, 8, 3, 7, 5, 11, 12]⟩),
  (⟨12,64,220,1,2⟩,⟨1767,[2, 3, 4, 11, 5, 12, 6, 10, 8, 0, 7, 13, 14, 1, 9],[9, 13, 0, 1, 2, 4, 6, 10, 8, 14, 7, 3, 5, 11, 12]⟩),
  (⟨12,16,220,1,2⟩,⟨1402,[4, 12, 5, 0, 1, 8, 9, 13, 14, 2, 3, 6, 7, 10, 11],[3, 4, 9, 10, 0, 2, 11, 12, 5, 6, 13, 14, 1, 7, 8]⟩),
  (⟨12,8,220,1,2⟩,⟨1767,[7, 6, 4, 11, 5, 12, 3, 10, 1, 9, 2, 13, 14, 8, 0],[14, 8, 10, 6, 2, 4, 1, 0, 13, 9, 7, 3, 5, 11, 12]⟩),
  (⟨12,4,220,1,2⟩,⟨1767,[6, 7, 4, 10, 5, 12, 2, 11, 0, 8, 3, 13, 14, 9, 1],[8, 14, 6, 10, 2, 4, 0, 1, 9, 13, 3, 7, 5, 11, 12]⟩)]
def path7_347 : List (Audit64.Path (Codec64.parse key7_347).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_347 : Quick64.row (Codec64.parse key7_347).rows (cert7_347.map Prod.fst) path7_347 = true := by decide
theorem pass7_347 : test key7_347 keys8 cert7_347 = true := by decide +kernel
theorem row7_347 : ready key7_347 keys8 := bundle _ _ cert7_347 path7_347 audit7_347 pass7_347
def key7_418 : Key := [0, 1, 0, 1, 0, 5, 6, 0, 1, 4, 1, 9, 131, 133, 1, 9, 131, 133, 137, 0, 6, 9, 0, 4, 6, 7, 1, 13, 131, 137, 138, 0, 4, 8, 10]
def cert7_418 : List (Raw64.Move × Ticket) := [
  (⟨6,2048,0,0,0⟩,⟨757,[0, 3, 5, 11, 1, 6, 7, 8, 9, 4, 10, 12, 2],[0, 4, 12, 1, 9, 2, 5, 6, 7, 8, 10, 3, 11]⟩),
  (⟨6,0,0,0,1⟩,⟨241,[5, 4, 12, 7, 8, 3, 11, 10, 9, 0, 6, 1, 13, 2],[9, 11, 13, 5, 1, 0, 10, 3, 4, 8, 7, 6, 2, 12]⟩)]
def path7_418 : List (Audit64.Path (Codec64.parse key7_418).rows) := [⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_418 : Quick64.row (Codec64.parse key7_418).rows (cert7_418.map Prod.fst) path7_418 = true := by decide
theorem pass7_418 : test key7_418 keys8 cert7_418 = true := by decide +kernel
theorem row7_418 : ready key7_418 keys8 := bundle _ _ cert7_418 path7_418 audit7_418 pass7_418
def key7_828 : Key := [1, 1, 1, 1, 131, 1, 131, 133, 0, 6, 0, 1, 0, 7, 8, 0, 4, 10, 11, 0, 9, 11, 0, 10, 12, 14, 0, 5, 9, 10]
def cert7_828 : List (Raw64.Move × Ticket) := [
  (⟨7,1,0,0,0⟩,⟨252,[6, 8, 2, 7, 9, 3, 4, 0, 11, 10, 5, 1, 12],[7, 11, 2, 5, 6, 10, 0, 3, 1, 4, 9, 8, 12]⟩),
  (⟨7,0,0,0,1⟩,⟨43,[8, 12, 9, 7, 5, 0, 13, 2, 1, 10, 11, 6, 3, 4],[5, 8, 7, 12, 13, 4, 11, 3, 0, 2, 9, 10, 1, 6]⟩)]
def path7_828 : List (Audit64.Path (Codec64.parse key7_828).rows) := [⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_828 : Quick64.row (Codec64.parse key7_828).rows (cert7_828.map Prod.fst) path7_828 = true := by decide
theorem pass7_828 : test key7_828 keys8 cert7_828 = true := by decide +kernel
theorem row7_828 : ready key7_828 keys8 := bundle _ _ cert7_828 path7_828 audit7_828 pass7_828
def key7_738 : Key := [1, 0, 1, 130, 0, 6, 0, 7, 0, 8, 1, 5, 9, 130, 0, 4, 5, 7, 1, 130, 132, 1, 130, 132, 1, 5, 0, 12, 13, 0, 8, 9, 15]
def cert7_738 : List (Raw64.Move × Ticket) := [
  (⟨6,4,0,0,0⟩,⟨1447,[2, 6, 0, 1, 3, 4, 5, 11, 10, 7, 12, 8, 9],[2, 3, 0, 4, 5, 6, 1, 9, 11, 12, 8, 7, 10]⟩),
  (⟨6,0,0,0,1⟩,⟨569,[4, 3, 7, 1, 0, 8, 9, 12, 13, 2, 5, 10, 11, 6],[4, 3, 9, 1, 0, 10, 13, 2, 5, 6, 11, 12, 7, 8]⟩)]
def path7_738 : List (Audit64.Path (Codec64.parse key7_738).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_738 : Quick64.row (Codec64.parse key7_738).rows (cert7_738.map Prod.fst) path7_738 = true := by decide
theorem pass7_738 : test key7_738 keys8 cert7_738 = true := by decide +kernel
theorem row7_738 : ready key7_738 keys8 := bundle _ _ cert7_738 path7_738 audit7_738 pass7_738
def key7_449 : Key := [0, 1, 0, 4, 0, 6, 0, 7, 1, 131, 1, 6, 135, 1, 7, 131, 135, 136, 1, 0, 4, 8, 9, 1, 4, 135, 137, 0, 10, 12, 0, 5, 8, 15]
def cert7_449 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨321,[2, 11, 5, 1, 9, 7, 3, 13, 8, 6, 0, 10, 4, 12],[10, 3, 0, 6, 12, 2, 9, 5, 8, 4, 11, 1, 13, 7]⟩)]
def path7_449 : List (Audit64.Path (Codec64.parse key7_449).rows) := [⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_449 : Quick64.row (Codec64.parse key7_449).rows (cert7_449.map Prod.fst) path7_449 = true := by decide
theorem pass7_449 : test key7_449 keys8 cert7_449 = true := by decide +kernel
theorem row7_449 : ready key7_449 keys8 := bundle _ _ cert7_449 path7_449 audit7_449 pass7_449
def key7_161 : Key := [0, 0, 1, 1, 4, 132, 1, 4, 132, 133, 1, 1, 0, 4, 0, 6, 10, 11, 0, 5, 6, 0, 5, 9, 11, 0, 5, 13, 1, 15, 132]
def cert7_161 : List (Raw64.Move × Ticket) := [
  (⟨2,32,0,0,0⟩,⟨1217,[5, 11, 1, 2, 7, 0, 9, 3, 4, 8, 6, 12, 10],[5, 2, 3, 7, 8, 0, 10, 4, 9, 6, 12, 1, 11]⟩),
  (⟨2,0,0,0,1⟩,⟨153,[11, 10, 1, 5, 9, 7, 13, 6, 3, 4, 8, 0, 2, 12],[11, 2, 12, 8, 9, 3, 7, 5, 10, 4, 1, 0, 13, 6]⟩)]
def path7_161 : List (Audit64.Path (Codec64.parse key7_161).rows) := [⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_161 : Quick64.row (Codec64.parse key7_161).rows (cert7_161.map Prod.fst) path7_161 = true := by decide
theorem pass7_161 : test key7_161 keys8 cert7_161 = true := by decide +kernel
theorem row7_161 : ready key7_161 keys8 := bundle _ _ cert7_161 path7_161 audit7_161 pass7_161
def key7_619 : Key := [1, 0, 0, 0, 6, 1, 130, 0, 6, 1, 5, 9, 130, 134, 1, 9, 0, 6, 8, 1, 7, 130, 0, 4, 12, 1, 5, 130, 134, 136, 0, 5, 7, 14]
def cert7_619 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨770,[10, 11, 6, 4, 12, 9, 7, 5, 8, 0, 3, 2, 13, 1],[9, 13, 11, 10, 3, 7, 2, 6, 8, 5, 0, 1, 4, 12]⟩)]
def path7_619 : List (Audit64.Path (Codec64.parse key7_619).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_619 : Quick64.row (Codec64.parse key7_619).rows (cert7_619.map Prod.fst) path7_619 = true := by decide
theorem pass7_619 : test key7_619 keys8 cert7_619 = true := by decide +kernel
theorem row7_619 : ready key7_619 keys8 := bundle _ _ cert7_619 path7_619 audit7_619 pass7_619
def key7_199 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 5, 8, 0, 5, 0, 5, 10, 1, 4, 11, 132, 133, 134, 1, 4, 10, 132, 133, 134, 0, 4, 9, 0, 6, 7, 14]
def cert7_199 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1654,[2, 3, 7, 5, 9, 11, 0, 6, 1, 8, 12, 10, 4],[6, 8, 0, 1, 12, 3, 7, 2, 9, 4, 11, 5, 10]⟩)]
def path7_199 : List (Audit64.Path (Codec64.parse key7_199).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_199 : Quick64.row (Codec64.parse key7_199).rows (cert7_199.map Prod.fst) path7_199 = true := by decide
theorem pass7_199 : test key7_199 keys8 cert7_199 = true := by decide +kernel
theorem row7_199 : ready key7_199 keys8 := bundle _ _ cert7_199 path7_199 audit7_199 pass7_199
def key7_668 : Key := [1, 0, 0, 5, 0, 4, 1, 6, 7, 1, 5, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 11, 0, 6, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 14, 0, 13, 15, 16]
def cert7_668 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[8, 6, 10, 7, 5, 3, 11, 4, 9, 13, 12, 2, 0, 1],[12, 13, 11, 5, 7, 4, 1, 3, 0, 8, 2, 6, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[9, 10, 2, 11, 13, 6, 1, 8, 3, 14, 0, 12, 4, 7, 5],[10, 6, 2, 8, 12, 14, 5, 13, 7, 0, 1, 3, 11, 4, 9]⟩)]
def path7_668 : List (Audit64.Path (Codec64.parse key7_668).rows) := []
theorem audit7_668 : Quick64.row (Codec64.parse key7_668).rows (cert7_668.map Prod.fst) path7_668 = true := by decide
theorem pass7_668 : test key7_668 keys8 cert7_668 = true := by decide +kernel
theorem row7_668 : ready key7_668 keys8 := bundle _ _ cert7_668 path7_668 audit7_668 pass7_668
def key7_952 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 1, 130, 131, 132, 133, 0, 4, 0, 5, 1, 0, 6, 7, 0, 4, 9, 11, 0, 10, 0, 9, 10, 14, 0, 8, 12, 14]
def cert7_952 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1207,[1, 10, 11, 0, 9, 4, 2, 3, 8, 5, 7, 13, 6, 12],[3, 0, 6, 7, 5, 9, 12, 10, 8, 4, 1, 2, 13, 11]⟩)]
def path7_952 : List (Audit64.Path (Codec64.parse key7_952).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_952 : Quick64.row (Codec64.parse key7_952).rows (cert7_952.map Prod.fst) path7_952 = true := by decide
theorem pass7_952 : test key7_952 keys8 cert7_952 = true := by decide +kernel
theorem row7_952 : ready key7_952 keys8 := bundle _ _ cert7_952 path7_952 audit7_952 pass7_952
end Joined64
