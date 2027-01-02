import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_887 : Key := [1, 1, 130, 0, 0, 1, 1, 6, 1, 7, 130, 131, 1, 130, 131, 136, 0, 6, 7, 8, 0, 5, 0, 4, 13, 1, 137, 0, 7, 13, 14, 0, 6, 11, 15]
def cert7_887 : List (Raw64.Move × Ticket) := [
  (⟨6,2048,51,0,1⟩,⟨1880,[0, 1, 7, 11, 5, 8, 4, 2, 12, 3, 9, 10, 6, 13, 14],[0, 1, 7, 9, 6, 4, 12, 2, 5, 10, 11, 3, 8, 13, 14]⟩),
  (⟨5,64,19,0,1⟩,⟨1796,[0, 1, 6, 11, 7, 3, 12, 4, 5, 14, 13, 9, 10, 2, 8],[0, 1, 13, 5, 7, 8, 2, 4, 14, 11, 12, 3, 6, 10, 9]⟩),
  (⟨4,2048,3,0,1⟩,⟨1485,[7, 14, 2, 8, 12, 3, 6, 4, 9, 10, 5, 11, 0, 1, 13],[12, 13, 2, 5, 7, 10, 6, 0, 3, 8, 9, 11, 4, 14, 1]⟩),
  (⟨4,128,3,0,1⟩,⟨905,[8, 5, 6, 7, 11, 0, 1, 14, 12, 3, 13, 2, 9, 10, 4],[5, 6, 11, 9, 14, 1, 2, 3, 0, 12, 13, 4, 8, 10, 7]⟩),
  (⟨1,16,1,0,1⟩,⟨1567,[7, 5, 4, 10, 1, 12, 2, 3, 11, 14, 6, 13, 9, 0, 8],[13, 4, 6, 7, 2, 1, 10, 0, 14, 12, 3, 8, 5, 11, 9]⟩),
  (⟨0,16,0,0,1⟩,⟨1519,[5, 6, 10, 14, 4, 7, 12, 3, 8, 2, 0, 11, 13, 1, 9],[10, 13, 9, 7, 4, 0, 1, 5, 8, 14, 2, 11, 6, 12, 3]⟩),
  (⟨14,2144,2291,1,0⟩,⟨1684,[4, 7, 9, 10, 0, 1, 2, 14, 13, 11, 6, 8, 5, 3, 12],[4, 5, 6, 13, 0, 12, 10, 1, 11, 2, 3, 9, 14, 8, 7]⟩),
  (⟨14,224,2291,1,0⟩,⟨1684,[4, 11, 9, 10, 0, 1, 2, 14, 13, 7, 6, 8, 5, 3, 12],[4, 5, 6, 13, 0, 12, 10, 9, 11, 2, 3, 1, 14, 8, 7]⟩),
  (⟨14,2128,2291,1,0⟩,⟨1619,[0, 1, 13, 14, 3, 4, 8, 9, 10, 12, 2, 7, 11, 6, 5],[0, 1, 10, 4, 5, 14, 13, 11, 6, 7, 8, 12, 9, 2, 3]⟩),
  (⟨14,208,2291,1,0⟩,⟨1619,[0, 1, 13, 14, 3, 4, 8, 9, 10, 12, 2, 11, 7, 6, 5],[0, 1, 10, 4, 5, 14, 13, 12, 6, 7, 8, 11, 9, 2, 3]⟩),
  (⟨14,2096,2291,1,0⟩,⟨1084,[14, 4, 0, 1, 9, 10, 6, 11, 2, 3, 8, 7, 12, 13, 5],[2, 3, 8, 9, 1, 14, 6, 11, 10, 4, 5, 7, 12, 13, 0]⟩),
  (⟨14,176,2291,1,0⟩,⟨1084,[14, 4, 0, 1, 9, 10, 6, 7, 2, 3, 8, 11, 12, 13, 5],[2, 3, 8, 9, 1, 14, 6, 7, 10, 4, 5, 11, 12, 13, 0]⟩),
  (⟨14,112,2291,1,0⟩,⟨492,[13, 2, 12, 5, 4, 7, 11, 6, 8, 3, 9, 10, 14, 0, 1],[13, 14, 1, 9, 4, 3, 7, 5, 8, 10, 11, 6, 2, 0, 12]⟩),
  (⟨14,2114,2291,1,0⟩,⟨1345,[4, 3, 11, 7, 12, 14, 8, 5, 10, 2, 0, 9, 1, 6, 13],[10, 12, 9, 1, 0, 7, 13, 3, 6, 11, 8, 2, 4, 14, 5]⟩),
  (⟨14,194,2291,1,0⟩,⟨1345,[4, 3, 7, 11, 12, 14, 8, 5, 10, 2, 0, 9, 1, 6, 13],[10, 12, 9, 1, 0, 7, 13, 2, 6, 11, 8, 3, 4, 14, 5]⟩),
  (⟨14,2113,2291,1,0⟩,⟨1345,[4, 3, 11, 7, 12, 14, 8, 5, 9, 2, 1, 10, 0, 6, 13],[12, 10, 9, 1, 0, 7, 13, 3, 6, 8, 11, 2, 4, 14, 5]⟩),
  (⟨14,193,2291,1,0⟩,⟨1345,[4, 3, 7, 11, 12, 14, 8, 5, 9, 2, 1, 10, 0, 6, 13],[12, 10, 9, 1, 0, 7, 13, 2, 6, 8, 11, 3, 4, 14, 5]⟩),
  (⟨14,2051,2291,1,0⟩,⟨1627,[5, 6, 8, 13, 2, 14, 4, 7, 9, 10, 12, 0, 1, 11, 3],[11, 12, 4, 14, 6, 0, 1, 7, 2, 8, 9, 13, 10, 3, 5]⟩),
  (⟨14,131,2291,1,0⟩,⟨1627,[5, 6, 8, 13, 2, 14, 4, 11, 9, 10, 12, 0, 1, 7, 3],[11, 12, 4, 14, 6, 0, 1, 13, 2, 8, 9, 7, 10, 3, 5]⟩),
  (⟨14,67,2291,1,0⟩,⟨1766,[6, 0, 1, 13, 14, 8, 4, 9, 10, 5, 3, 12, 7, 11, 2],[1, 2, 14, 10, 6, 9, 0, 12, 5, 7, 8, 13, 11, 3, 4]⟩)]
def path7_887 : List (Audit64.Path (Codec64.parse key7_887).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_887 : Quick64.row (Codec64.parse key7_887).rows (cert7_887.map Prod.fst) path7_887 = true := by decide
theorem pass7_887 : test key7_887 keys8 cert7_887 = true := by decide +kernel
theorem row7_887 : ready key7_887 keys8 := bundle _ _ cert7_887 path7_887 audit7_887 pass7_887
def key7_370 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 5, 7, 12, 0, 4, 6, 12, 0, 10, 11, 12, 1, 5, 132, 133, 137, 1, 4, 132, 133, 137, 142]
def cert7_370 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1444,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 0, 14, 13, 4, 3, 2, 12, 9, 1, 5, 6, 10, 8, 7],[1, 9, 6, 5, 4, 10, 11, 14, 13, 8, 12, 0, 7, 3, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 0, 14, 13, 5, 3, 2, 12, 9, 1, 4, 6, 10, 8, 7],[1, 9, 6, 5, 10, 4, 11, 14, 13, 8, 12, 0, 7, 3, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 9, 3, 1, 6, 4, 0, 14, 12, 13, 7, 2, 11, 10, 8],[6, 3, 11, 2, 5, 0, 4, 10, 14, 1, 13, 12, 8, 9, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 9, 3, 1, 6, 5, 0, 14, 12, 13, 7, 2, 11, 10, 8],[6, 3, 11, 2, 0, 5, 4, 10, 14, 1, 13, 12, 8, 9, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 9, 2, 13, 6, 4, 5, 10, 12, 7],[3, 5, 7, 4, 10, 11, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 9, 2, 13, 6, 5, 4, 10, 12, 7],[3, 5, 7, 4, 11, 10, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 10, 3, 12, 6, 4, 5, 9, 13, 7],[5, 3, 4, 7, 10, 11, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 10, 3, 12, 6, 5, 4, 9, 13, 7],[5, 3, 4, 7, 11, 10, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1411,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1191,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1191,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_370 : List (Audit64.Path (Codec64.parse key7_370).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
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
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_370 : Quick64.row (Codec64.parse key7_370).rows (cert7_370.map Prod.fst) path7_370 = true := by decide
theorem pass7_370 : test key7_370 keys8 cert7_370 = true := by decide +kernel
theorem row7_370 : ready key7_370 keys8 := bundle _ _ cert7_370 path7_370 audit7_370 pass7_370
def key7_438 : Key := [0, 1, 0, 4, 0, 1, 4, 0, 7, 1, 0, 7, 9, 10, 1, 134, 0, 4, 6, 12, 1, 9, 138, 0, 5, 6, 7]
def cert7_438 : List (Raw64.Move × Ticket) := [
  (⟨1,272,0,0,0⟩,⟨593,[2, 11, 6, 0, 3, 4, 7, 8, 5, 9, 1, 10],[3, 10, 0, 4, 5, 8, 2, 6, 7, 9, 11, 1]⟩),
  (⟨1,1088,0,0,0⟩,⟨1361,[4, 0, 5, 3, 2, 7, 1, 8, 11, 10, 9, 6],[1, 6, 4, 3, 0, 2, 11, 5, 7, 10, 9, 8]⟩),
  (⟨1,256,0,0,1⟩,⟨1230,[10, 9, 2, 0, 8, 7, 12, 5, 11, 6, 4, 1, 3],[3, 11, 2, 12, 10, 7, 9, 5, 4, 1, 0, 8, 6]⟩),
  (⟨1,1024,0,0,1⟩,⟨1124,[6, 1, 3, 8, 5, 11, 4, 7, 2, 12, 0, 9, 10],[10, 1, 8, 2, 6, 4, 0, 7, 3, 11, 12, 5, 9]⟩),
  (⟨1,16,0,0,1⟩,⟨1534,[4, 12, 0, 11, 9, 2, 6, 3, 5, 10, 8, 1, 7],[2, 11, 5, 7, 0, 8, 6, 12, 10, 4, 9, 3, 1]⟩),
  (⟨1,64,0,0,1⟩,⟨1422,[10, 5, 7, 3, 4, 0, 1, 6, 8, 12, 2, 9, 11],[5, 6, 10, 3, 4, 1, 7, 2, 8, 11, 0, 12, 9]⟩),
  (⟨12,1090,1362,1,0⟩,⟨1687,[4, 8, 3, 11, 1, 6, 10, 12, 0, 9, 5, 7, 2],[8, 4, 12, 2, 0, 10, 5, 11, 1, 9, 6, 3, 7]⟩),
  (⟨12,274,1362,1,0⟩,⟨1688,[6, 10, 2, 11, 1, 4, 8, 12, 5, 7, 0, 9, 3],[10, 4, 2, 12, 5, 8, 0, 9, 6, 11, 1, 3, 7]⟩),
  (⟨6,0,1362,0,2⟩,⟨1749,[4, 8, 12, 13, 11, 5, 3, 7, 2, 6, 0, 9, 1, 10],[10, 12, 8, 6, 0, 5, 9, 7, 1, 11, 13, 4, 2, 3]⟩),
  (⟨4,0,1362,0,2⟩,⟨1750,[6, 10, 12, 13, 11, 9, 2, 0, 3, 4, 5, 7, 1, 8],[7, 12, 6, 8, 9, 10, 0, 11, 13, 5, 1, 4, 2, 3]⟩),
  (⟨1,0,1362,0,2⟩,⟨1800,[4, 6, 8, 10, 2, 3, 12, 13, 11, 0, 5, 7, 9, 1],[9, 13, 4, 5, 0, 10, 1, 11, 2, 12, 3, 8, 6, 7]⟩),
  (⟨12,1088,1362,1,1⟩,⟨463,[0, 9, 5, 7, 4, 8, 13, 6, 10, 12, 2, 11, 3, 1],[0, 13, 10, 12, 4, 2, 7, 3, 5, 1, 8, 11, 9, 6]⟩),
  (⟨12,272,1362,1,1⟩,⟨465,[5, 7, 0, 9, 6, 10, 13, 4, 8, 12, 3, 11, 2, 1],[2, 13, 12, 10, 7, 0, 4, 1, 8, 3, 5, 11, 9, 6]⟩),
  (⟨12,1026,1362,1,1⟩,⟨1155,[6, 12, 5, 4, 8, 0, 9, 1, 3, 7, 10, 13, 11, 2],[5, 7, 13, 8, 3, 2, 0, 9, 4, 6, 10, 12, 1, 11]⟩),
  (⟨12,258,1362,1,1⟩,⟨1157,[4, 12, 9, 6, 10, 5, 7, 1, 2, 0, 8, 13, 11, 3],[9, 7, 8, 13, 0, 5, 3, 6, 10, 2, 4, 12, 1, 11]⟩),
  (⟨12,66,1362,1,1⟩,⟨1155,[10, 12, 7, 4, 8, 0, 9, 1, 3, 5, 6, 13, 11, 2],[5, 7, 13, 8, 3, 9, 10, 2, 4, 6, 0, 12, 1, 11]⟩),
  (⟨12,18,1362,1,1⟩,⟨1157,[8, 12, 0, 6, 10, 5, 7, 1, 2, 9, 4, 13, 11, 3],[2, 7, 8, 13, 10, 5, 3, 6, 0, 9, 4, 12, 1, 11]⟩),
  (⟨10,0,1362,0,2⟩,⟨1749,[4, 8, 12, 13, 11, 7, 3, 5, 2, 10, 0, 9, 1, 6],[10, 12, 8, 6, 0, 7, 13, 5, 1, 11, 9, 4, 2, 3]⟩),
  (⟨8,0,1362,0,2⟩,⟨1750,[6, 10, 12, 13, 11, 0, 2, 9, 3, 8, 5, 7, 1, 4],[5, 12, 6, 8, 13, 10, 0, 11, 9, 7, 1, 4, 2, 3]⟩),
  (⟨12,1024,1362,1,2⟩,⟨417,[2, 11, 5, 0, 9, 12, 4, 8, 1, 13, 14, 10, 3, 6, 7],[3, 8, 0, 12, 6, 2, 13, 14, 7, 4, 11, 1, 5, 9, 10]⟩),
  (⟨12,256,1362,1,2⟩,⟨418,[3, 11, 9, 5, 7, 12, 6, 10, 1, 13, 14, 8, 2, 4, 0],[14, 8, 12, 0, 13, 3, 6, 4, 11, 2, 7, 1, 5, 9, 10]⟩),
  (⟨12,64,1362,1,2⟩,⟨417,[2, 11, 7, 0, 9, 12, 4, 8, 1, 13, 14, 6, 3, 10, 5],[3, 8, 0, 12, 6, 14, 11, 2, 7, 4, 13, 1, 5, 9, 10]⟩),
  (⟨12,16,1362,1,2⟩,⟨418,[3, 11, 0, 5, 7, 12, 6, 10, 1, 13, 14, 4, 2, 8, 9],[2, 8, 12, 0, 11, 3, 6, 4, 13, 14, 7, 1, 5, 9, 10]⟩),
  (⟨12,2,1362,1,2⟩,⟨1383,[1, 12, 11, 0, 5, 7, 9, 13, 14, 4, 6, 8, 10, 2, 3],[3, 0, 13, 14, 9, 4, 10, 5, 11, 6, 12, 2, 1, 7, 8]⟩)]
def path7_438 : List (Audit64.Path (Codec64.parse key7_438).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_438 : Quick64.row (Codec64.parse key7_438).rows (cert7_438.map Prod.fst) path7_438 = true := by decide
theorem pass7_438 : test key7_438 keys8 cert7_438 = true := by decide +kernel
theorem row7_438 : ready key7_438 keys8 := bundle _ _ cert7_438 path7_438 audit7_438 pass7_438
def key7_430 : Key := [0, 1, 0, 1, 131, 1, 131, 133, 0, 6, 7, 0, 6, 8, 9, 1, 1, 0, 4, 5, 6, 0, 11, 12, 0, 4, 14, 1, 4, 15]
def cert7_430 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨422,[5, 6, 0, 2, 9, 7, 8, 1, 10, 13, 12, 11, 3, 4],[2, 7, 3, 12, 13, 0, 1, 5, 6, 4, 8, 11, 10, 9]⟩)]
def path7_430 : List (Audit64.Path (Codec64.parse key7_430).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_430 : Quick64.row (Codec64.parse key7_430).rows (cert7_430.map Prod.fst) path7_430 = true := by decide
theorem pass7_430 : test key7_430 keys8 cert7_430 = true := by decide +kernel
theorem row7_430 : ready key7_430 keys8 := bundle _ _ cert7_430 path7_430 audit7_430 pass7_430
def key7_848 : Key := [1, 1, 1, 131, 0, 5, 0, 6, 7, 0, 7, 8, 0, 9, 0, 4, 10, 1, 131, 132, 1, 131, 132, 138, 0, 10, 12, 13, 0, 4, 11, 1, 15]
def cert7_848 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨1203,[9, 11, 0, 6, 10, 8, 7, 12, 1, 2, 5, 3, 4],[2, 8, 9, 11, 12, 10, 3, 6, 5, 0, 4, 1, 7]⟩),
  (⟨0,512,0,0,0⟩,⟨1203,[8, 11, 0, 6, 10, 9, 7, 12, 1, 2, 5, 3, 4],[2, 8, 9, 11, 12, 10, 3, 6, 0, 5, 4, 1, 7]⟩),
  (⟨0,0,0,0,1⟩,⟨472,[3, 4, 0, 11, 12, 13, 7, 6, 8, 9, 1, 2, 5, 10],[2, 10, 11, 0, 1, 12, 7, 6, 8, 9, 13, 3, 4, 5]⟩)]
def path7_848 : List (Audit64.Path (Codec64.parse key7_848).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_848 : Quick64.row (Codec64.parse key7_848).rows (cert7_848.map Prod.fst) path7_848 = true := by decide
theorem pass7_848 : test key7_848 keys8 cert7_848 = true := by decide +kernel
theorem row7_848 : ready key7_848 keys8 := bundle _ _ cert7_848 path7_848 audit7_848 pass7_848
def key7_759 : Key := [1, 0, 4, 1, 0, 0, 1, 0, 7, 8, 0, 6, 10, 1, 8, 130, 132, 135, 0, 5, 6, 7, 1, 11, 0, 5, 8, 9, 1, 7, 138]
def cert7_759 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨804,[4, 13, 11, 8, 0, 6, 1, 9, 10, 12, 5, 7, 2, 3],[4, 6, 12, 13, 0, 10, 5, 11, 3, 7, 8, 2, 9, 1]⟩)]
def path7_759 : List (Audit64.Path (Codec64.parse key7_759).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_759 : Quick64.row (Codec64.parse key7_759).rows (cert7_759.map Prod.fst) path7_759 = true := by decide
theorem pass7_759 : test key7_759 keys8 cert7_759 = true := by decide +kernel
theorem row7_759 : ready key7_759 keys8 := bundle _ _ cert7_759 path7_759 audit7_759 pass7_759
def key7_472 : Key := [0, 1, 1, 0, 0, 5, 7, 0, 6, 8, 0, 4, 1, 4, 1, 0, 9, 10, 1, 10, 131, 132, 137, 0, 7, 12, 13, 1, 4, 7, 137, 140]
def cert7_472 : List (Raw64.Move × Ticket) := [
  (⟨12,4,0,0,0⟩,⟨458,[3, 12, 6, 9, 8, 11, 0, 1, 7, 5, 10, 4, 2],[6, 7, 12, 0, 11, 9, 2, 8, 4, 3, 10, 5, 1]⟩),
  (⟨12,0,0,0,1⟩,⟨520,[6, 0, 9, 7, 4, 12, 2, 5, 3, 8, 1, 11, 13, 10],[1, 10, 6, 8, 4, 7, 0, 3, 9, 2, 13, 11, 5, 12]⟩)]
def path7_472 : List (Audit64.Path (Codec64.parse key7_472).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_472 : Quick64.row (Codec64.parse key7_472).rows (cert7_472.map Prod.fst) path7_472 = true := by decide
theorem pass7_472 : test key7_472 keys8 cert7_472 = true := by decide +kernel
theorem row7_472 : ready key7_472 keys8 := bundle _ _ cert7_472 path7_472 audit7_472 pass7_472
def key7_200 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 6, 7, 0, 5, 8, 0, 4, 0, 4, 5, 0, 4, 9, 12, 1, 5, 1, 10, 11, 132, 133, 134, 1, 11]
def cert7_200 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨766,[6, 10, 7, 12, 0, 2, 3, 1, 4, 8, 11, 13, 9, 5],[4, 7, 5, 6, 8, 13, 0, 2, 9, 12, 1, 10, 3, 11]⟩)]
def path7_200 : List (Audit64.Path (Codec64.parse key7_200).rows) := [⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_200 : Quick64.row (Codec64.parse key7_200).rows (cert7_200.map Prod.fst) path7_200 = true := by decide
theorem pass7_200 : test key7_200 keys8 cert7_200 = true := by decide +kernel
theorem row7_200 : ready key7_200 keys8 := bundle _ _ cert7_200 path7_200 audit7_200 pass7_200
def key7_636 : Key := [1, 0, 0, 1, 130, 1, 130, 133, 1, 130, 133, 134, 0, 4, 0, 5, 10, 0, 8, 9, 10, 1, 6, 0, 5, 7, 1, 6, 11, 133, 134, 135, 0, 5, 6, 14]
def cert7_636 : List (Raw64.Move × Ticket) := [
  (⟨11,512,0,0,0⟩,⟨1373,[3, 10, 8, 0, 12, 7, 1, 9, 4, 5, 2, 11, 6],[3, 6, 10, 0, 8, 9, 12, 5, 2, 7, 1, 11, 4]⟩),
  (⟨11,0,0,0,1⟩,⟨1268,[9, 12, 13, 6, 3, 11, 7, 8, 2, 0, 4, 5, 1, 10],[9, 12, 8, 4, 10, 11, 3, 6, 7, 0, 13, 5, 1, 2]⟩)]
def path7_636 : List (Audit64.Path (Codec64.parse key7_636).rows) := [⟨⟨11,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_636 : Quick64.row (Codec64.parse key7_636).rows (cert7_636.map Prod.fst) path7_636 = true := by decide
theorem pass7_636 : test key7_636 keys8 cert7_636 = true := by decide +kernel
theorem row7_636 : ready key7_636 keys8 := bundle _ _ cert7_636 path7_636 audit7_636 pass7_636
def key7_212 : Key := [0, 0, 1, 4, 1, 4, 132, 0, 1, 5, 132, 133, 1, 1, 132, 133, 135, 0, 5, 0, 8, 11, 0, 5, 10, 12, 1, 8, 12, 132, 133, 135, 137, 0, 4, 8, 13]
def cert7_212 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨688,[1, 10, 6, 7, 8, 0, 4, 13, 9, 2, 3, 5, 12, 11],[5, 0, 9, 10, 6, 11, 2, 3, 4, 8, 1, 13, 12, 7]⟩)]
def path7_212 : List (Audit64.Path (Codec64.parse key7_212).rows) := [⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_212 : Quick64.row (Codec64.parse key7_212).rows (cert7_212.map Prod.fst) path7_212 = true := by decide
theorem pass7_212 : test key7_212 keys8 cert7_212 = true := by decide +kernel
theorem row7_212 : ready key7_212 keys8 := bundle _ _ cert7_212 path7_212 audit7_212 pass7_212
def key7_671 : Key := [1, 0, 0, 5, 0, 4, 1, 6, 7, 1, 5, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 10, 0, 5, 11, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 15, 0, 13, 14, 16]
def cert7_671 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 6, 10, 7, 5, 3, 11, 4, 8, 12, 13, 2, 0, 1],[12, 13, 11, 5, 7, 4, 1, 3, 8, 0, 2, 6, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 10, 2, 11, 12, 6, 1, 9, 3, 14, 0, 13, 4, 7, 5],[10, 6, 2, 8, 12, 14, 5, 13, 0, 7, 1, 3, 4, 11, 9]⟩)]
def path7_671 : List (Audit64.Path (Codec64.parse key7_671).rows) := []
theorem audit7_671 : Quick64.row (Codec64.parse key7_671).rows (cert7_671.map Prod.fst) path7_671 = true := by decide
theorem pass7_671 : test key7_671 keys8 cert7_671 = true := by decide +kernel
theorem row7_671 : ready key7_671 keys8 := bundle _ _ cert7_671 path7_671 audit7_671 pass7_671
def key7_79 : Key := [0, 0, 0, 5, 0, 4, 5, 1, 5, 0, 4, 8, 1, 134, 1, 134, 136, 0, 6, 10, 11, 1, 7, 134, 136, 137, 0, 4, 6, 9]
def cert7_79 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨76,[10, 3, 4, 11, 0, 2, 1, 5, 6, 7, 9, 8],[4, 6, 5, 1, 2, 7, 8, 9, 11, 10, 0, 3]⟩)]
def path7_79 : List (Audit64.Path (Codec64.parse key7_79).rows) := []
theorem audit7_79 : Quick64.row (Codec64.parse key7_79).rows (cert7_79.map Prod.fst) path7_79 = true := by decide
theorem pass7_79 : test key7_79 keys8 cert7_79 = true := by decide +kernel
theorem row7_79 : ready key7_79 keys8 := bundle _ _ cert7_79 path7_79 audit7_79 pass7_79
def key7_651 : Key := [1, 0, 0, 5, 0, 1, 7, 130, 1, 7, 130, 134, 0, 4, 0, 10, 1, 6, 11, 130, 134, 135, 0, 5, 6, 7, 0, 5, 10, 11]
def cert7_651 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨501,[2, 8, 1, 6, 9, 4, 5, 10, 11, 3, 7, 0],[11, 2, 0, 9, 5, 6, 3, 10, 1, 4, 7, 8]⟩)]
def path7_651 : List (Audit64.Path (Codec64.parse key7_651).rows) := []
theorem audit7_651 : Quick64.row (Codec64.parse key7_651).rows (cert7_651.map Prod.fst) path7_651 = true := by decide
theorem pass7_651 : test key7_651 keys8 cert7_651 = true := by decide +kernel
theorem row7_651 : ready key7_651 keys8 := bundle _ _ cert7_651 path7_651 audit7_651 pass7_651
end Joined64
