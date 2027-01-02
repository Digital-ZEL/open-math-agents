import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_354 : Key := [0, 0, 4, 1, 1, 132, 0, 0, 6, 7, 1, 8, 1, 5, 132, 133, 1, 4, 132, 133, 137, 1, 1, 0, 8, 14, 0, 8, 9, 13, 0, 4, 5, 15]
def cert7_354 : List (Raw64.Move × Ticket) := [
  (⟨6,384,12,0,0⟩,⟨479,[0, 1, 11, 9, 4, 6, 12, 7, 8, 10, 2, 3, 13, 5],[0, 1, 10, 11, 4, 13, 5, 7, 8, 3, 9, 2, 6, 12]⟩),
  (⟨3,1088,4,0,0⟩,⟨486,[0, 1, 11, 9, 7, 8, 6, 5, 12, 13, 2, 10, 4, 3],[0, 1, 10, 13, 12, 7, 6, 4, 5, 3, 11, 2, 8, 9]⟩),
  (⟨2,1088,0,0,0⟩,⟨1159,[3, 2, 4, 7, 8, 10, 13, 12, 11, 6, 0, 1, 5, 9],[10, 11, 1, 0, 2, 12, 9, 3, 4, 13, 5, 8, 7, 6]⟩),
  (⟨7,1024,76,0,1⟩,⟨1329,[6, 5, 9, 11, 13, 12, 8, 4, 7, 14, 1, 2, 3, 10, 0],[14, 10, 11, 12, 7, 1, 0, 8, 6, 2, 13, 3, 5, 4, 9]⟩),
  (⟨6,256,12,0,1⟩,⟨223,[13, 4, 6, 10, 9, 5, 1, 0, 8, 2, 3, 12, 11, 7, 14],[7, 6, 9, 10, 1, 5, 2, 13, 8, 4, 3, 12, 11, 0, 14]⟩),
  (⟨6,128,12,0,1⟩,⟨223,[13, 4, 6, 10, 9, 5, 0, 1, 7, 2, 3, 12, 11, 8, 14],[6, 7, 9, 10, 1, 5, 2, 8, 13, 4, 3, 12, 11, 0, 14]⟩),
  (⟨3,1024,4,0,1⟩,⟨1244,[10, 12, 4, 7, 8, 9, 0, 1, 13, 3, 14, 6, 5, 2, 11],[6, 7, 13, 9, 2, 12, 11, 3, 4, 5, 0, 14, 1, 8, 10]⟩),
  (⟨3,64,4,0,1⟩,⟨406,[0, 1, 11, 12, 5, 4, 7, 8, 9, 2, 13, 14, 6, 10, 3],[0, 1, 9, 14, 5, 4, 12, 6, 7, 8, 13, 2, 3, 10, 11]⟩),
  (⟨2,1024,0,0,1⟩,⟨1114,[3, 4, 0, 1, 10, 13, 12, 6, 7, 8, 14, 11, 2, 9, 5],[2, 3, 12, 0, 1, 14, 7, 8, 9, 13, 4, 11, 6, 5, 10]⟩),
  (⟨2,64,0,0,1⟩,⟨1417,[6, 4, 11, 0, 1, 3, 13, 14, 10, 9, 5, 2, 12, 7, 8],[3, 4, 11, 5, 1, 10, 0, 13, 14, 9, 8, 2, 12, 6, 7]⟩),
  (⟨14,1408,1996,1,0⟩,⟨1766,[10, 7, 8, 5, 14, 4, 6, 0, 1, 9, 11, 13, 2, 3, 12],[7, 8, 12, 13, 5, 3, 6, 1, 2, 9, 0, 10, 14, 11, 4]⟩),
  (⟨14,1600,1996,1,0⟩,⟨492,[5, 12, 13, 9, 6, 2, 3, 10, 4, 11, 0, 1, 14, 7, 8],[10, 11, 5, 6, 8, 0, 4, 13, 14, 3, 7, 9, 1, 2, 12]⟩),
  (⟨14,1544,1996,1,0⟩,⟨1684,[6, 2, 0, 1, 7, 8, 12, 14, 5, 3, 10, 4, 9, 11, 13],[2, 3, 1, 9, 11, 8, 0, 4, 5, 12, 10, 13, 6, 14, 7]⟩),
  (⟨14,1288,1996,1,0⟩,⟨1345,[6, 11, 3, 2, 13, 14, 4, 9, 1, 12, 7, 0, 8, 10, 5],[11, 8, 3, 2, 6, 14, 0, 10, 12, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,1160,1996,1,0⟩,⟨1345,[6, 11, 3, 2, 13, 14, 4, 9, 0, 12, 8, 1, 7, 10, 5],[8, 11, 3, 2, 6, 14, 0, 12, 10, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,392,1996,1,0⟩,⟨1627,[9, 10, 4, 5, 12, 14, 6, 2, 0, 1, 13, 7, 8, 3, 11],[8, 9, 7, 13, 2, 3, 6, 11, 12, 0, 1, 14, 4, 10, 5]⟩),
  (⟨14,1096,1996,1,0⟩,⟨1619,[7, 8, 5, 14, 11, 6, 4, 0, 1, 13, 12, 2, 3, 10, 9],[7, 8, 11, 12, 6, 2, 5, 0, 1, 14, 13, 4, 10, 9, 3]⟩),
  (⟨14,584,1996,1,0⟩,⟨1084,[14, 6, 7, 8, 0, 1, 10, 3, 12, 11, 4, 2, 13, 5, 9],[4, 5, 11, 7, 10, 13, 1, 2, 3, 14, 6, 9, 8, 12, 0]⟩),
  (⟨14,1540,1996,1,0⟩,⟨1684,[6, 3, 0, 1, 7, 8, 12, 14, 5, 2, 10, 4, 9, 11, 13],[2, 3, 9, 1, 11, 8, 0, 4, 5, 12, 10, 13, 6, 14, 7]⟩),
  (⟨14,1284,1996,1,0⟩,⟨1345,[6, 11, 2, 3, 13, 14, 4, 9, 1, 12, 7, 0, 8, 10, 5],[11, 8, 2, 3, 6, 14, 0, 10, 12, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,1156,1996,1,0⟩,⟨1345,[6, 11, 2, 3, 13, 14, 4, 9, 0, 12, 8, 1, 7, 10, 5],[8, 11, 2, 3, 6, 14, 0, 12, 10, 7, 13, 1, 9, 4, 5]⟩),
  (⟨14,388,1996,1,0⟩,⟨1627,[9, 10, 4, 5, 12, 14, 6, 3, 0, 1, 13, 7, 8, 2, 11],[8, 9, 13, 7, 2, 3, 6, 11, 12, 0, 1, 14, 4, 10, 5]⟩),
  (⟨14,1092,1996,1,0⟩,⟨1619,[7, 8, 5, 14, 11, 6, 4, 0, 1, 13, 12, 3, 2, 10, 9],[7, 8, 12, 11, 6, 2, 5, 0, 1, 14, 13, 4, 10, 9, 3]⟩),
  (⟨14,580,1996,1,0⟩,⟨1084,[14, 6, 7, 8, 0, 1, 10, 2, 12, 11, 4, 3, 13, 5, 9],[4, 5, 7, 11, 10, 13, 1, 2, 3, 14, 6, 9, 8, 12, 0]⟩),
  (⟨9,1024,460,0,1⟩,⟨394,[11, 5, 2, 3, 12, 7, 8, 14, 9, 10, 4, 13, 6, 0, 1],[13, 14, 2, 3, 10, 1, 12, 5, 6, 8, 9, 0, 4, 11, 7]⟩),
  (⟨8,1024,204,0,1⟩,⟨651,[0, 8, 2, 3, 5, 10, 6, 1, 14, 11, 13, 12, 7, 4, 9],[0, 7, 2, 3, 13, 4, 6, 12, 1, 14, 5, 9, 11, 10, 8]⟩)]
def path7_354 : List (Audit64.Path (Codec64.parse key7_354).rows) := [⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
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
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_354 : Quick64.row (Codec64.parse key7_354).rows (cert7_354.map Prod.fst) path7_354 = true := by decide
theorem pass7_354 : test key7_354 keys8 cert7_354 = true := by decide +kernel
theorem row7_354 : ready key7_354 keys8 := bundle _ _ cert7_354 path7_354 audit7_354 pass7_354
def key7_368 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 5, 6, 12, 0, 4, 7, 12, 0, 10, 11, 12, 1, 5, 132, 133, 137, 1, 4, 132, 133, 137, 142]
def cert7_368 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1443,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 1, 14, 12, 4, 3, 2, 13, 10, 0, 5, 6, 9, 8, 7],[9, 1, 6, 5, 4, 10, 11, 14, 13, 12, 8, 0, 3, 7, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 1, 14, 12, 5, 3, 2, 13, 10, 0, 4, 6, 9, 8, 7],[9, 1, 6, 5, 10, 4, 11, 14, 13, 12, 8, 0, 3, 7, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 10, 3, 0, 6, 4, 1, 14, 13, 12, 7, 2, 11, 9, 8],[3, 6, 11, 2, 5, 0, 4, 10, 14, 13, 1, 12, 9, 8, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 10, 3, 0, 6, 5, 1, 14, 13, 12, 7, 2, 11, 9, 8],[3, 6, 11, 2, 0, 5, 4, 10, 14, 13, 1, 12, 9, 8, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 10, 2, 12, 6, 4, 5, 9, 13, 7],[5, 3, 7, 4, 10, 11, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 10, 2, 12, 6, 5, 4, 9, 13, 7],[5, 3, 7, 4, 11, 10, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 9, 3, 13, 6, 4, 5, 10, 12, 7],[3, 5, 4, 7, 10, 11, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 9, 3, 13, 6, 5, 4, 10, 12, 7],[3, 5, 4, 7, 11, 10, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1409,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1187,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1187,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_368 : List (Audit64.Path (Codec64.parse key7_368).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_368 : Quick64.row (Codec64.parse key7_368).rows (cert7_368.map Prod.fst) path7_368 = true := by decide
theorem pass7_368 : test key7_368 keys8 cert7_368 = true := by decide +kernel
theorem row7_368 : ready key7_368 keys8 := bundle _ _ cert7_368 path7_368 audit7_368 pass7_368
def key7_348 : Key := [0, 0, 4, 1, 1, 1, 0, 8, 1, 5, 134, 1, 4, 134, 136, 0, 7, 0, 6, 12, 0, 5, 9, 13, 0, 4, 9, 12]
def cert7_348 : List (Raw64.Move × Ticket) := [
  (⟨3,64,4,0,1⟩,⟨1093,[2, 1, 5, 8, 12, 0, 3, 7, 11, 6, 4, 10, 9],[5, 1, 0, 6, 10, 2, 9, 7, 3, 12, 11, 8, 4]⟩),
  (⟨2,128,0,0,1⟩,⟨1027,[2, 7, 10, 1, 8, 3, 0, 12, 9, 6, 4, 11, 5],[6, 3, 0, 5, 10, 12, 9, 1, 4, 8, 2, 11, 7]⟩),
  (⟨7,0,220,0,2⟩,⟨1576,[3, 12, 13, 7, 0, 11, 1, 2, 6, 10, 5, 9, 8, 4],[4, 6, 7, 0, 13, 10, 8, 3, 12, 11, 9, 5, 1, 2]⟩),
  (⟨6,0,220,0,2⟩,⟨1576,[2, 12, 13, 6, 1, 10, 0, 3, 7, 11, 5, 8, 9, 4],[6, 4, 0, 7, 13, 10, 3, 8, 11, 12, 5, 9, 1, 2]⟩),
  (⟨4,0,220,0,2⟩,⟨1825,[2, 3, 6, 7, 10, 11, 12, 13, 5, 0, 1, 8, 9, 4],[9, 10, 0, 1, 13, 8, 2, 3, 11, 12, 4, 5, 6, 7]⟩),
  (⟨3,0,220,0,2⟩,⟨1576,[7, 12, 13, 3, 8, 11, 9, 6, 2, 10, 5, 1, 0, 4],[12, 11, 8, 3, 13, 10, 7, 0, 4, 6, 9, 5, 1, 2]⟩),
  (⟨2,0,220,0,2⟩,⟨1576,[6, 12, 13, 2, 9, 10, 8, 7, 3, 11, 5, 0, 1, 4],[11, 12, 3, 8, 13, 10, 0, 7, 6, 4, 5, 9, 1, 2]⟩),
  (⟨12,144,220,1,1⟩,⟨1777,[3, 7, 6, 9, 13, 5, 10, 11, 4, 8, 2, 1, 0, 12],[12, 11, 10, 0, 8, 5, 2, 1, 9, 3, 6, 7, 13, 4]⟩),
  (⟨12,80,220,1,1⟩,⟨1777,[2, 6, 7, 8, 13, 5, 11, 10, 4, 9, 3, 0, 1, 12],[11, 12, 0, 10, 8, 5, 1, 2, 3, 9, 7, 6, 13, 4]⟩),
  (⟨12,24,220,1,1⟩,⟨1777,[7, 3, 2, 1, 13, 5, 10, 11, 4, 0, 6, 9, 8, 12],[9, 3, 2, 1, 8, 5, 10, 0, 12, 11, 6, 7, 13, 4]⟩),
  (⟨12,20,220,1,1⟩,⟨1777,[6, 2, 3, 0, 13, 5, 11, 10, 4, 1, 7, 8, 9, 12],[3, 9, 1, 2, 8, 5, 0, 10, 11, 12, 7, 6, 13, 4]⟩),
  (⟨12,128,220,1,2⟩,⟨1767,[2, 3, 4, 11, 5, 12, 7, 10, 8, 1, 6, 13, 14, 0, 9],[13, 9, 0, 1, 2, 4, 10, 6, 8, 14, 7, 3, 5, 11, 12]⟩),
  (⟨12,64,220,1,2⟩,⟨1767,[3, 2, 4, 10, 5, 12, 6, 11, 9, 0, 7, 13, 14, 1, 8],[9, 13, 1, 0, 2, 4, 6, 10, 14, 8, 3, 7, 5, 11, 12]⟩),
  (⟨12,16,220,1,2⟩,⟨1403,[4, 12, 5, 0, 1, 8, 9, 13, 14, 2, 3, 6, 7, 10, 11],[3, 4, 9, 10, 0, 2, 11, 12, 5, 6, 13, 14, 1, 7, 8]⟩),
  (⟨12,8,220,1,2⟩,⟨1767,[6, 7, 4, 11, 5, 12, 3, 10, 0, 9, 2, 13, 14, 8, 1],[8, 14, 10, 6, 2, 4, 0, 1, 13, 9, 7, 3, 5, 11, 12]⟩),
  (⟨12,4,220,1,2⟩,⟨1767,[7, 6, 4, 10, 5, 12, 2, 11, 1, 8, 3, 13, 14, 9, 0],[14, 8, 6, 10, 2, 4, 1, 0, 9, 13, 3, 7, 5, 11, 12]⟩)]
def path7_348 : List (Audit64.Path (Codec64.parse key7_348).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_348 : Quick64.row (Codec64.parse key7_348).rows (cert7_348.map Prod.fst) path7_348 = true := by decide
theorem pass7_348 : test key7_348 keys8 cert7_348 = true := by decide +kernel
theorem row7_348 : ready key7_348 keys8 := bundle _ _ cert7_348 path7_348 audit7_348 pass7_348
def key7_425 : Key := [0, 1, 0, 1, 6, 1, 0, 0, 9, 0, 6, 7, 9, 1, 10, 134, 1, 10, 134, 0, 4, 5, 9, 1, 4, 131, 134, 138, 139, 0, 4, 6, 8]
def cert7_425 : List (Raw64.Move × Ticket) := [
  (⟨3,2048,0,0,0⟩,⟨464,[2, 12, 6, 5, 4, 3, 7, 11, 1, 8, 9, 0, 10],[11, 8, 0, 5, 4, 3, 2, 6, 9, 10, 12, 7, 1]⟩),
  (⟨3,2,0,0,0⟩,⟨1038,[12, 4, 3, 8, 9, 10, 6, 0, 2, 1, 11, 5, 7],[7, 9, 8, 2, 1, 11, 6, 12, 3, 4, 5, 10, 0]⟩),
  (⟨3,0,0,0,1⟩,⟨1449,[4, 12, 11, 8, 9, 1, 7, 3, 13, 0, 6, 5, 10, 2],[9, 5, 13, 7, 0, 11, 10, 6, 3, 4, 12, 2, 1, 8]⟩)]
def path7_425 : List (Audit64.Path (Codec64.parse key7_425).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_425 : Quick64.row (Codec64.parse key7_425).rows (cert7_425.map Prod.fst) path7_425 = true := by decide
theorem pass7_425 : test key7_425 keys8 cert7_425 = true := by decide +kernel
theorem row7_425 : ready key7_425 keys8 := bundle _ _ cert7_425 path7_425 audit7_425 pass7_425
def key7_833 : Key := [1, 1, 1, 130, 1, 130, 132, 0, 1, 0, 9, 0, 6, 8, 0, 8, 10, 0, 4, 11, 1, 12, 0, 7, 10, 13, 0, 5, 8, 9]
def cert7_833 : List (Raw64.Move × Ticket) := [
  (⟨5,4,0,0,0⟩,⟨823,[8, 1, 12, 6, 4, 11, 9, 7, 5, 3, 2, 10, 0],[12, 1, 10, 9, 4, 8, 3, 7, 0, 6, 11, 5, 2]⟩),
  (⟨5,0,0,0,1⟩,⟨1421,[10, 8, 4, 6, 7, 11, 2, 3, 5, 12, 9, 1, 13, 0],[13, 11, 6, 7, 2, 8, 3, 4, 1, 10, 0, 5, 9, 12]⟩)]
def path7_833 : List (Audit64.Path (Codec64.parse key7_833).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_833 : Quick64.row (Codec64.parse key7_833).rows (cert7_833.map Prod.fst) path7_833 = true := by decide
theorem pass7_833 : test key7_833 keys8 cert7_833 = true := by decide +kernel
theorem row7_833 : ready key7_833 keys8 := bundle _ _ cert7_833 path7_833 audit7_833 pass7_833
def key7_751 : Key := [1, 0, 4, 0, 1, 5, 1, 1, 133, 1, 135, 1, 135, 0, 6, 11, 0, 8, 0, 6, 7, 12, 0, 9, 10, 13, 0, 5, 6, 13]
def cert7_751 : List (Raw64.Move × Ticket) := [
  (⟨3,16,0,0,0⟩,⟨13,[11, 10, 12, 9, 7, 4, 2, 6, 1, 5, 3, 0, 8],[11, 8, 6, 10, 5, 9, 7, 4, 12, 3, 1, 0, 2]⟩),
  (⟨3,1,0,0,0⟩,⟨780,[9, 7, 11, 3, 10, 8, 4, 12, 5, 6, 2, 0, 1],[11, 12, 10, 3, 6, 8, 9, 1, 5, 0, 4, 2, 7]⟩),
  (⟨3,0,0,0,1⟩,⟨858,[1, 7, 13, 12, 3, 10, 8, 11, 2, 6, 5, 0, 9, 4],[11, 0, 8, 4, 13, 10, 9, 1, 6, 12, 5, 7, 3, 2]⟩)]
def path7_751 : List (Audit64.Path (Codec64.parse key7_751).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_751 : Quick64.row (Codec64.parse key7_751).rows (cert7_751.map Prod.fst) path7_751 = true := by decide
theorem pass7_751 : test key7_751 keys8 cert7_751 = true := by decide +kernel
theorem row7_751 : ready key7_751 keys8 := bundle _ _ cert7_751 path7_751 audit7_751 pass7_751
def key7_450 : Key := [0, 1, 0, 4, 1, 1, 1, 6, 133, 134, 0, 0, 6, 10, 0, 4, 10, 1, 4, 135, 0, 5, 10, 13, 0, 7, 8, 11, 1, 12, 135, 139]
def cert7_450 : List (Raw64.Move × Ticket) := [
  (⟨9,16,0,0,0⟩,⟨1300,[4, 10, 3, 12, 1, 7, 5, 8, 9, 11, 2, 6, 0],[12, 4, 10, 2, 0, 6, 11, 5, 7, 8, 1, 9, 3]⟩),
  (⟨9,8,0,0,0⟩,⟨1300,[3, 10, 4, 12, 1, 7, 5, 8, 9, 11, 2, 6, 0],[12, 4, 10, 0, 2, 6, 11, 5, 7, 8, 1, 9, 3]⟩),
  (⟨9,2,0,0,0⟩,⟨1515,[3, 4, 0, 1, 9, 12, 2, 11, 8, 6, 10, 7, 5],[2, 3, 6, 0, 1, 12, 9, 11, 8, 4, 10, 7, 5]⟩),
  (⟨9,0,0,0,1⟩,⟨870,[10, 12, 3, 4, 9, 1, 13, 5, 0, 6, 8, 11, 2, 7],[8, 5, 12, 2, 3, 7, 9, 13, 10, 4, 0, 11, 1, 6]⟩)]
def path7_450 : List (Audit64.Path (Codec64.parse key7_450).rows) := []
theorem audit7_450 : Quick64.row (Codec64.parse key7_450).rows (cert7_450.map Prod.fst) path7_450 = true := by decide
theorem pass7_450 : test key7_450 keys8 cert7_450 = true := by decide +kernel
theorem row7_450 : ready key7_450 keys8 := bundle _ _ cert7_450 path7_450 audit7_450 pass7_450
def key7_165 : Key := [0, 0, 1, 1, 5, 0, 4, 5, 0, 0, 5, 9, 1, 8, 133, 0, 4, 6, 9, 1, 4, 10, 133, 0, 9, 1, 14, 133, 137, 139, 1, 14, 133, 137, 139, 141]
def cert7_165 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨816,[0, 13, 9, 5, 2, 3, 4, 11, 12, 1, 10, 6, 7, 8],[0, 9, 4, 5, 6, 3, 11, 12, 13, 2, 10, 7, 8, 1]⟩)]
def path7_165 : List (Audit64.Path (Codec64.parse key7_165).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_165 : Quick64.row (Codec64.parse key7_165).rows (cert7_165.map Prod.fst) path7_165 = true := by decide
theorem pass7_165 : test key7_165 keys8 cert7_165 = true := by decide +kernel
theorem row7_165 : ready key7_165 keys8 := bundle _ _ cert7_165 path7_165 audit7_165 pass7_165
def key7_621 : Key := [1, 0, 0, 1, 0, 5, 1, 8, 130, 0, 8, 1, 5, 130, 135, 0, 4, 10, 0, 5, 6, 12, 1, 6, 130, 135, 137, 1, 10, 130, 135, 137, 0, 6, 7, 15]
def cert7_621 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨58,[9, 11, 4, 10, 2, 5, 3, 8, 1, 0, 13, 6, 7, 12],[9, 8, 4, 6, 2, 5, 11, 12, 7, 0, 3, 1, 13, 10]⟩)]
def path7_621 : List (Audit64.Path (Codec64.parse key7_621).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_621 : Quick64.row (Codec64.parse key7_621).rows (cert7_621.map Prod.fst) path7_621 = true := by decide
theorem pass7_621 : test key7_621 keys8 cert7_621 = true := by decide +kernel
theorem row7_621 : ready key7_621 keys8 := bundle _ _ cert7_621 path7_621 audit7_621 pass7_621
def key7_202 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 1, 132, 133, 134, 0, 4, 0, 5, 0, 7, 8, 9, 0, 4, 6, 10, 1, 5, 10, 132, 133, 134, 135, 0, 4, 5, 11, 1, 11]
def cert7_202 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨268,[10, 7, 2, 1, 3, 4, 5, 6, 0, 13, 8, 9, 11, 12],[8, 3, 2, 4, 5, 6, 7, 1, 10, 11, 0, 12, 13, 9]⟩)]
def path7_202 : List (Audit64.Path (Codec64.parse key7_202).rows) := [⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_202 : Quick64.row (Codec64.parse key7_202).rows (cert7_202.map Prod.fst) path7_202 = true := by decide
theorem pass7_202 : test key7_202 keys8 cert7_202 = true := by decide +kernel
theorem row7_202 : ready key7_202 keys8 := bundle _ _ cert7_202 path7_202 audit7_202 pass7_202
def key7_669 : Key := [1, 0, 0, 5, 0, 4, 1, 6, 7, 1, 5, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 11, 0, 6, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 15, 0, 13, 14, 16]
def cert7_669 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[8, 6, 11, 7, 5, 3, 10, 4, 9, 13, 12, 2, 0, 1],[12, 13, 11, 5, 7, 4, 1, 3, 0, 8, 6, 2, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[9, 11, 2, 10, 13, 6, 1, 8, 3, 14, 0, 12, 4, 7, 5],[10, 6, 2, 8, 12, 14, 5, 13, 7, 0, 3, 1, 11, 4, 9]⟩)]
def path7_669 : List (Audit64.Path (Codec64.parse key7_669).rows) := []
theorem audit7_669 : Quick64.row (Codec64.parse key7_669).rows (cert7_669.map Prod.fst) path7_669 = true := by decide
theorem pass7_669 : test key7_669 keys8 cert7_669 = true := by decide +kernel
theorem row7_669 : ready key7_669 keys8 := bundle _ _ cert7_669 path7_669 audit7_669 pass7_669
def key7_953 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 1, 130, 131, 132, 133, 0, 6, 7, 8, 0, 0, 4, 0, 5, 11, 0, 10, 0, 11, 12, 13, 1, 10, 0, 6, 10, 13]
def cert7_953 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨127,[9, 5, 10, 0, 1, 11, 12, 13, 2, 3, 4, 7, 8, 6],[3, 4, 8, 9, 10, 1, 13, 11, 12, 0, 2, 5, 6, 7]⟩)]
def path7_953 : List (Audit64.Path (Codec64.parse key7_953).rows) := [⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_953 : Quick64.row (Codec64.parse key7_953).rows (cert7_953.map Prod.fst) path7_953 = true := by decide
theorem pass7_953 : test key7_953 keys8 cert7_953 = true := by decide +kernel
theorem row7_953 : ready key7_953 keys8 := bundle _ _ cert7_953 path7_953 audit7_953 pass7_953
end Joined64
