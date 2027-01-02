import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_181 : Key := [0, 0, 1, 1, 132, 0, 5, 0, 4, 0, 5, 8, 1, 9, 1, 9, 0, 6, 7, 8, 1, 5, 132, 133, 1, 1, 4, 0, 4, 10, 15]
def cert7_181 : List (Raw64.Move × Ticket) := [
  (⟨7,2304,12,0,0⟩,⟨1566,[12, 8, 10, 9, 5, 4, 11, 6, 2, 3, 13, 0, 1, 7],[11, 12, 8, 9, 5, 4, 7, 13, 1, 3, 2, 6, 0, 10]⟩),
  (⟨10,6144,396,0,0⟩,⟨821,[4, 12, 10, 6, 9, 2, 3, 0, 13, 11, 5, 1, 7, 8],[7, 11, 5, 6, 0, 10, 3, 12, 13, 4, 2, 9, 1, 8]⟩),
  (⟨7,256,12,0,1⟩,⟨275,[4, 7, 11, 5, 10, 6, 14, 0, 8, 13, 2, 3, 12, 1, 9],[7, 13, 10, 11, 0, 3, 5, 1, 8, 14, 4, 2, 12, 9, 6]⟩),
  (⟨7,2048,12,0,1⟩,⟨671,[4, 1, 11, 2, 3, 9, 5, 12, 0, 6, 7, 14, 13, 10, 8],[8, 1, 3, 4, 0, 6, 9, 10, 14, 5, 13, 2, 7, 12, 11]⟩),
  (⟨3,2048,4,0,1⟩,⟨1180,[12, 1, 0, 7, 8, 4, 11, 9, 2, 5, 3, 13, 6, 10, 14],[2, 1, 8, 10, 5, 9, 12, 3, 4, 7, 13, 6, 0, 11, 14]⟩),
  (⟨2,2048,0,0,1⟩,⟨1552,[10, 14, 2, 12, 1, 6, 7, 8, 5, 0, 9, 11, 3, 4, 13],[9, 4, 2, 12, 13, 8, 5, 6, 7, 10, 0, 11, 3, 14, 1]⟩),
  (⟨14,6400,7564,1,0⟩,⟨49,[9, 14, 0, 13, 10, 7, 6, 12, 8, 2, 3, 4, 1, 11, 5],[2, 12, 9, 10, 11, 14, 6, 5, 8, 0, 4, 13, 7, 3, 1]⟩),
  (⟨14,6272,7564,1,0⟩,⟨49,[9, 14, 0, 13, 10, 8, 6, 12, 7, 2, 3, 4, 1, 11, 5],[2, 12, 9, 10, 11, 14, 6, 8, 5, 0, 4, 13, 7, 3, 1]⟩),
  (⟨10,2048,396,0,1⟩,⟨1664,[2, 3, 4, 9, 12, 11, 10, 5, 6, 0, 14, 13, 1, 7, 8],[9, 12, 0, 1, 2, 7, 8, 13, 14, 3, 6, 5, 4, 11, 10]⟩),
  (⟨10,4096,396,0,1⟩,⟨1154,[11, 0, 1, 7, 8, 13, 9, 14, 10, 4, 12, 5, 6, 2, 3],[1, 2, 13, 14, 9, 11, 12, 3, 4, 6, 8, 0, 10, 5, 7]⟩),
  (⟨8,2048,140,0,1⟩,⟨307,[0, 6, 14, 12, 2, 3, 7, 9, 11, 10, 1, 13, 4, 8, 5],[0, 10, 4, 5, 12, 14, 1, 6, 13, 7, 9, 8, 3, 11, 2]⟩)]
def path7_181 : List (Audit64.Path (Codec64.parse key7_181).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_181 : Quick64.row (Codec64.parse key7_181).rows (cert7_181.map Prod.fst) path7_181 = true := by decide
theorem pass7_181 : test key7_181 keys8 cert7_181 = true := by decide +kernel
theorem row7_181 : ready key7_181 keys8 := bundle _ _ cert7_181 path7_181 audit7_181 pass7_181
def key7_552 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 0, 0, 10, 0, 4, 8, 9, 0, 4, 6, 0, 4, 7, 13, 1, 11, 1, 10, 0, 5, 10, 11]
def cert7_552 : List (Raw64.Move × Ticket) := [
  (⟨5,6144,30,0,0⟩,⟨988,[0, 1, 11, 12, 9, 10, 8, 2, 3, 5, 4, 6, 7, 13],[0, 1, 7, 8, 10, 9, 11, 12, 6, 4, 5, 2, 3, 13]⟩),
  (⟨4,6144,14,0,0⟩,⟨541,[9, 10, 0, 1, 13, 8, 6, 7, 5, 2, 3, 11, 12, 4],[2, 3, 9, 10, 13, 8, 6, 7, 5, 0, 1, 11, 12, 4]⟩),
  (⟨3,6144,6,0,0⟩,⟨1065,[8, 4, 5, 3, 6, 7, 13, 0, 1, 9, 2, 11, 12, 10],[7, 8, 10, 3, 1, 2, 4, 5, 0, 9, 13, 11, 12, 6]⟩),
  (⟨2,6144,2,0,0⟩,⟨416,[6, 7, 9, 8, 4, 5, 1, 3, 13, 10, 11, 12, 0, 2],[12, 6, 13, 7, 4, 5, 0, 1, 3, 2, 9, 10, 11, 8]⟩),
  (⟨5,2048,30,0,1⟩,⟨1706,[2, 3, 13, 1, 11, 12, 0, 9, 10, 6, 8, 7, 14, 5, 4],[6, 3, 0, 1, 14, 13, 9, 11, 10, 7, 8, 4, 5, 2, 12]⟩),
  (⟨5,4096,30,0,1⟩,⟨1706,[2, 3, 13, 1, 12, 11, 0, 9, 10, 7, 8, 6, 14, 5, 4],[6, 3, 0, 1, 14, 13, 11, 9, 10, 7, 8, 5, 4, 2, 12]⟩),
  (⟨4,2048,14,0,1⟩,⟨1149,[1, 6, 0, 5, 14, 2, 3, 4, 9, 10, 7, 12, 13, 8, 11],[2, 0, 5, 6, 7, 3, 1, 10, 13, 8, 9, 14, 11, 12, 4]⟩),
  (⟨4,4096,14,0,1⟩,⟨1149,[1, 7, 0, 5, 14, 2, 3, 4, 9, 10, 6, 11, 13, 8, 12],[2, 0, 5, 6, 7, 3, 10, 1, 13, 8, 9, 11, 14, 12, 4]⟩),
  (⟨3,2048,6,0,1⟩,⟨1193,[14, 10, 3, 0, 9, 13, 1, 2, 8, 6, 11, 12, 4, 5, 7],[3, 6, 7, 2, 12, 13, 9, 14, 8, 4, 1, 10, 11, 5, 0]⟩),
  (⟨3,4096,6,0,1⟩,⟨1193,[14, 10, 3, 0, 9, 13, 1, 2, 8, 7, 12, 11, 4, 5, 6],[3, 6, 7, 2, 12, 13, 14, 9, 8, 4, 1, 11, 10, 5, 0]⟩),
  (⟨2,2048,2,0,1⟩,⟨1285,[12, 13, 14, 2, 10, 1, 0, 4, 5, 9, 7, 8, 11, 6, 3],[6, 5, 3, 14, 7, 8, 13, 10, 11, 9, 4, 12, 0, 1, 2]⟩),
  (⟨2,4096,2,0,1⟩,⟨1285,[11, 13, 14, 2, 10, 1, 0, 4, 5, 9, 6, 8, 12, 7, 3],[6, 5, 3, 14, 7, 8, 10, 13, 11, 9, 4, 0, 12, 1, 2]⟩),
  (⟨14,6176,6206,1,0⟩,⟨1770,[11, 12, 1, 9, 10, 14, 4, 8, 13, 0, 6, 7, 5, 2, 3],[9, 2, 13, 14, 6, 12, 10, 11, 7, 3, 4, 0, 1, 8, 5]⟩),
  (⟨14,6160,6206,1,0⟩,⟨1770,[11, 12, 1, 9, 10, 14, 5, 8, 13, 0, 6, 7, 4, 2, 3],[9, 2, 13, 14, 12, 6, 10, 11, 7, 3, 4, 0, 1, 8, 5]⟩),
  (⟨14,6152,6206,1,0⟩,⟨1074,[14, 11, 12, 4, 5, 8, 13, 10, 3, 2, 1, 0, 6, 7, 9],[11, 10, 9, 8, 3, 4, 12, 13, 5, 14, 7, 1, 2, 6, 0]⟩),
  (⟨14,4136,6206,1,0⟩,⟨1171,[12, 9, 6, 0, 8, 14, 1, 11, 4, 7, 13, 5, 3, 2, 10],[3, 6, 13, 12, 8, 11, 2, 9, 4, 1, 14, 7, 0, 10, 5]⟩),
  (⟨14,2088,6206,1,0⟩,⟨1171,[11, 9, 7, 0, 8, 14, 1, 12, 4, 6, 13, 5, 3, 2, 10],[3, 6, 13, 12, 8, 11, 9, 2, 4, 1, 14, 0, 7, 10, 5]⟩),
  (⟨14,4120,6206,1,0⟩,⟨1171,[12, 9, 6, 0, 8, 14, 1, 11, 5, 7, 13, 4, 3, 2, 10],[3, 6, 13, 12, 11, 8, 2, 9, 4, 1, 14, 7, 0, 10, 5]⟩),
  (⟨14,2072,6206,1,0⟩,⟨1171,[11, 9, 7, 0, 8, 14, 1, 12, 5, 6, 13, 4, 3, 2, 10],[3, 6, 13, 12, 11, 8, 9, 2, 4, 1, 14, 0, 7, 10, 5]⟩),
  (⟨14,6148,6206,1,0⟩,⟨1074,[14, 11, 12, 4, 5, 8, 13, 9, 2, 3, 1, 0, 6, 7, 10],[11, 10, 8, 9, 3, 4, 12, 13, 5, 7, 14, 1, 2, 6, 0]⟩),
  (⟨14,4132,6206,1,0⟩,⟨1171,[12, 10, 6, 0, 8, 14, 1, 11, 4, 7, 13, 5, 2, 3, 9],[3, 6, 12, 13, 8, 11, 2, 9, 4, 14, 1, 7, 0, 10, 5]⟩),
  (⟨14,2084,6206,1,0⟩,⟨1171,[11, 10, 7, 0, 8, 14, 1, 12, 4, 6, 13, 5, 2, 3, 9],[3, 6, 12, 13, 8, 11, 9, 2, 4, 14, 1, 0, 7, 10, 5]⟩),
  (⟨14,4116,6206,1,0⟩,⟨1171,[12, 10, 6, 0, 8, 14, 1, 11, 5, 7, 13, 4, 2, 3, 9],[3, 6, 12, 13, 11, 8, 2, 9, 4, 14, 1, 7, 0, 10, 5]⟩),
  (⟨14,2068,6206,1,0⟩,⟨1171,[11, 10, 7, 0, 8, 14, 1, 12, 5, 6, 13, 4, 2, 3, 9],[3, 6, 12, 13, 11, 8, 9, 2, 4, 14, 1, 0, 7, 10, 5]⟩),
  (⟨14,4108,6206,1,0⟩,⟨920,[14, 1, 11, 6, 8, 9, 10, 0, 4, 5, 12, 7, 13, 2, 3],[7, 1, 13, 14, 8, 9, 3, 11, 4, 5, 6, 2, 10, 12, 0]⟩),
  (⟨14,2060,6206,1,0⟩,⟨920,[14, 1, 12, 7, 8, 9, 10, 0, 4, 5, 11, 6, 13, 2, 3],[7, 1, 13, 14, 8, 9, 11, 3, 4, 5, 6, 10, 2, 12, 0]⟩),
  (⟨14,44,6206,1,0⟩,⟨454,[9, 10, 6, 7, 13, 5, 1, 11, 12, 14, 0, 8, 4, 2, 3],[10, 6, 13, 14, 12, 5, 2, 3, 11, 0, 1, 7, 8, 4, 9]⟩),
  (⟨14,28,6206,1,0⟩,⟨454,[9, 10, 6, 7, 13, 4, 1, 11, 12, 14, 0, 8, 5, 2, 3],[10, 6, 13, 14, 5, 12, 2, 3, 11, 0, 1, 7, 8, 4, 9]⟩),
  (⟨14,6146,6206,1,0⟩,⟨448,[9, 10, 6, 7, 13, 0, 8, 4, 5, 14, 1, 11, 12, 2, 3],[5, 10, 13, 14, 7, 8, 2, 3, 6, 0, 1, 11, 12, 4, 9]⟩),
  (⟨14,4130,6206,1,0⟩,⟨1770,[1, 12, 11, 9, 10, 14, 4, 8, 7, 0, 6, 13, 5, 2, 3],[9, 0, 13, 14, 6, 12, 10, 8, 7, 3, 4, 2, 1, 11, 5]⟩),
  (⟨14,2082,6206,1,0⟩,⟨1770,[1, 11, 12, 9, 10, 14, 4, 8, 6, 0, 7, 13, 5, 2, 3],[9, 0, 13, 14, 6, 12, 8, 10, 7, 3, 4, 1, 2, 11, 5]⟩),
  (⟨14,4114,6206,1,0⟩,⟨1770,[1, 12, 11, 9, 10, 14, 5, 8, 7, 0, 6, 13, 4, 2, 3],[9, 0, 13, 14, 12, 6, 10, 8, 7, 3, 4, 2, 1, 11, 5]⟩),
  (⟨14,2066,6206,1,0⟩,⟨1770,[1, 11, 12, 9, 10, 14, 5, 8, 6, 0, 7, 13, 4, 2, 3],[9, 0, 13, 14, 12, 6, 8, 10, 7, 3, 4, 1, 2, 11, 5]⟩),
  (⟨14,4106,6206,1,0⟩,⟨1074,[14, 1, 12, 4, 5, 8, 7, 10, 3, 2, 11, 0, 6, 13, 9],[11, 1, 9, 8, 3, 4, 12, 6, 5, 14, 7, 10, 2, 13, 0]⟩),
  (⟨14,2058,6206,1,0⟩,⟨1074,[14, 1, 11, 4, 5, 8, 6, 10, 3, 2, 12, 0, 7, 13, 9],[11, 1, 9, 8, 3, 4, 6, 12, 5, 14, 7, 2, 10, 13, 0]⟩),
  (⟨14,42,6206,1,0⟩,⟨1171,[1, 9, 13, 0, 8, 14, 11, 12, 4, 6, 7, 5, 3, 2, 10],[3, 0, 13, 12, 8, 11, 9, 10, 4, 1, 14, 6, 7, 2, 5]⟩),
  (⟨14,26,6206,1,0⟩,⟨1171,[1, 9, 13, 0, 8, 14, 11, 12, 5, 6, 7, 4, 3, 2, 10],[3, 0, 13, 12, 11, 8, 9, 10, 4, 1, 14, 6, 7, 2, 5]⟩),
  (⟨14,4102,6206,1,0⟩,⟨1074,[14, 1, 12, 4, 5, 8, 7, 9, 2, 3, 11, 0, 6, 13, 10],[11, 1, 8, 9, 3, 4, 12, 6, 5, 7, 14, 10, 2, 13, 0]⟩),
  (⟨14,2054,6206,1,0⟩,⟨1074,[14, 1, 11, 4, 5, 8, 6, 9, 2, 3, 12, 0, 7, 13, 10],[11, 1, 8, 9, 3, 4, 6, 12, 5, 7, 14, 2, 10, 13, 0]⟩),
  (⟨14,38,6206,1,0⟩,⟨1171,[1, 10, 13, 0, 8, 14, 11, 12, 4, 6, 7, 5, 2, 3, 9],[3, 0, 12, 13, 8, 11, 9, 10, 4, 14, 1, 6, 7, 2, 5]⟩),
  (⟨14,22,6206,1,0⟩,⟨1171,[1, 10, 13, 0, 8, 14, 11, 12, 5, 6, 7, 4, 2, 3, 9],[3, 0, 12, 13, 11, 8, 9, 10, 4, 14, 1, 6, 7, 2, 5]⟩),
  (⟨14,14,6206,1,0⟩,⟨920,[14, 11, 12, 13, 8, 9, 10, 0, 4, 5, 1, 6, 7, 2, 3],[7, 10, 13, 14, 8, 9, 11, 12, 4, 5, 6, 1, 2, 3, 0]⟩)]
def path7_552 : List (Audit64.Path (Codec64.parse key7_552).rows) := [⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_552 : Quick64.row (Codec64.parse key7_552).rows (cert7_552.map Prod.fst) path7_552 = true := by decide
theorem pass7_552 : test key7_552 keys8 cert7_552 = true := by decide +kernel
theorem row7_552 : ready key7_552 keys8 := bundle _ _ cert7_552 path7_552 audit7_552 pass7_552
def key7_68 : Key := [0, 0, 0, 4, 5, 1, 4, 1, 5, 133, 0, 5, 0, 4, 9, 0, 1, 11, 1, 11, 0, 9, 10, 11, 1, 6, 133, 134]
def cert7_68 : List (Raw64.Move × Ticket) := [
  (⟨8,512,24,0,1⟩,⟨518,[7, 8, 10, 9, 3, 4, 11, 5, 6, 0, 1, 12, 2],[9, 10, 12, 4, 5, 7, 8, 0, 1, 3, 2, 6, 11]⟩),
  (⟨4,0,2840,0,2⟩,⟨248,[5, 7, 11, 0, 1, 6, 8, 9, 10, 2, 4, 3, 12, 13],[3, 4, 9, 11, 10, 0, 5, 1, 6, 7, 8, 2, 12, 13]⟩),
  (⟨3,0,2840,0,2⟩,⟨248,[6, 7, 11, 1, 0, 5, 8, 9, 10, 2, 3, 4, 12, 13],[4, 3, 9, 10, 11, 5, 0, 1, 6, 7, 8, 2, 12, 13]⟩),
  (⟨11,0,2840,0,2⟩,⟨315,[11, 10, 3, 4, 5, 6, 12, 13, 0, 1, 2, 8, 9, 7],[8, 9, 10, 2, 3, 4, 5, 13, 11, 12, 1, 0, 6, 7]⟩),
  (⟨9,0,2840,0,2⟩,⟨432,[5, 6, 2, 0, 1, 8, 7, 3, 4, 10, 9, 11, 12, 13],[3, 4, 2, 7, 8, 0, 1, 6, 5, 10, 9, 11, 12, 13]⟩),
  (⟨8,0,2840,0,2⟩,⟨432,[5, 6, 2, 0, 1, 9, 7, 3, 4, 10, 8, 11, 12, 13],[3, 4, 2, 7, 8, 0, 1, 6, 10, 5, 9, 11, 12, 13]⟩),
  (⟨12,2048,2840,1,2⟩,⟨1692,[8, 9, 5, 6, 11, 12, 3, 4, 10, 7, 13, 14, 2, 0, 1],[13, 14, 12, 6, 7, 2, 3, 9, 0, 1, 8, 4, 5, 10, 11]⟩),
  (⟨12,512,2840,1,2⟩,⟨1773,[3, 4, 8, 10, 5, 6, 7, 11, 9, 2, 13, 14, 0, 1, 12],[12, 13, 9, 0, 1, 4, 5, 6, 2, 8, 3, 7, 14, 10, 11]⟩),
  (⟨12,256,2840,1,2⟩,⟨1773,[3, 4, 9, 10, 5, 6, 7, 11, 8, 2, 13, 14, 0, 1, 12],[12, 13, 9, 0, 1, 4, 5, 6, 8, 2, 3, 7, 14, 10, 11]⟩),
  (⟨12,16,2840,1,2⟩,⟨1020,[0, 3, 5, 12, 4, 2, 6, 7, 1, 13, 14, 11, 8, 9, 10],[0, 8, 5, 1, 4, 2, 6, 7, 12, 13, 14, 11, 3, 9, 10]⟩),
  (⟨12,8,2840,1,2⟩,⟨1020,[1, 4, 6, 12, 3, 2, 5, 7, 0, 13, 14, 11, 8, 9, 10],[8, 0, 5, 4, 1, 6, 2, 7, 12, 13, 14, 11, 3, 9, 10]⟩)]
def path7_68 : List (Audit64.Path (Codec64.parse key7_68).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_68 : Quick64.row (Codec64.parse key7_68).rows (cert7_68.map Prod.fst) path7_68 = true := by decide
theorem pass7_68 : test key7_68 keys8 cert7_68 = true := by decide +kernel
theorem row7_68 : ready key7_68 keys8 := bundle _ _ cert7_68 path7_68 audit7_68 pass7_68
def key7_54 : Key := [0, 0, 0, 4, 1, 1, 6, 133, 1, 6, 133, 134, 1, 0, 4, 7, 0, 5, 10, 0, 5, 1, 5, 13, 0, 4, 11, 13, 1, 12, 133, 134, 135, 136]
def cert7_54 : List (Raw64.Move × Ticket) := [
  (⟨10,8,0,0,0⟩,⟨503,[11, 9, 7, 1, 10, 8, 12, 6, 0, 2, 3, 4, 5],[8, 3, 9, 10, 11, 12, 7, 2, 5, 1, 4, 0, 6]⟩),
  (⟨10,0,0,0,1⟩,⟨1070,[8, 6, 12, 0, 3, 9, 2, 1, 4, 5, 7, 11, 10, 13],[3, 7, 6, 4, 8, 9, 1, 10, 0, 5, 12, 11, 2, 13]⟩)]
def path7_54 : List (Audit64.Path (Codec64.parse key7_54).rows) := [⟨⟨10,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_54 : Quick64.row (Codec64.parse key7_54).rows (cert7_54.map Prod.fst) path7_54 = true := by decide
theorem pass7_54 : test key7_54 keys8 cert7_54 = true := by decide +kernel
theorem row7_54 : ready key7_54 keys8 := bundle _ _ cert7_54 path7_54 audit7_54 pass7_54
def key7_586 : Key := [0, 1, 4, 1, 4, 131, 1, 4, 131, 132, 0, 0, 8, 0, 1, 131, 132, 133, 0, 10, 1, 10, 137, 0, 8, 11, 12, 0, 9, 10, 12, 1, 8, 9]
def cert7_586 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨1732,[7, 3, 12, 8, 11, 1, 2, 4, 6, 0, 10, 9, 5],[9, 5, 6, 1, 7, 12, 8, 0, 3, 11, 10, 4, 2]⟩),
  (⟨12,4,0,0,0⟩,⟨1732,[7, 2, 12, 8, 11, 1, 3, 4, 6, 0, 10, 9, 5],[9, 5, 1, 6, 7, 12, 8, 0, 3, 11, 10, 4, 2]⟩),
  (⟨12,2,0,0,0⟩,⟨1732,[7, 1, 12, 8, 11, 2, 3, 4, 6, 0, 10, 9, 5],[9, 1, 5, 6, 7, 12, 8, 0, 3, 11, 10, 4, 2]⟩),
  (⟨12,0,0,0,1⟩,⟨290,[4, 6, 13, 7, 11, 1, 2, 3, 5, 10, 0, 9, 8, 12],[10, 5, 6, 7, 0, 8, 1, 3, 12, 11, 9, 4, 13, 2]⟩)]
def path7_586 : List (Audit64.Path (Codec64.parse key7_586).rows) := [⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_586 : Quick64.row (Codec64.parse key7_586).rows (cert7_586.map Prod.fst) path7_586 = true := by decide
theorem pass7_586 : test key7_586 keys8 cert7_586 = true := by decide +kernel
theorem row7_586 : ready key7_586 keys8 := bundle _ _ cert7_586 path7_586 audit7_586 pass7_586
def key7_323 : Key := [0, 0, 4, 1, 0, 1, 1, 132, 1, 132, 135, 0, 4, 7, 8, 0, 4, 9, 10, 1, 5, 7, 132, 1, 132, 135, 136, 0, 7, 14, 0, 5, 6, 15]
def cert7_323 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨816,[3, 13, 9, 0, 4, 2, 11, 5, 6, 12, 8, 1, 10, 7],[3, 11, 5, 0, 4, 7, 8, 13, 10, 2, 12, 6, 9, 1]⟩)]
def path7_323 : List (Audit64.Path (Codec64.parse key7_323).rows) := [⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_323 : Quick64.row (Codec64.parse key7_323).rows (cert7_323.map Prod.fst) path7_323 = true := by decide
theorem pass7_323 : test key7_323 keys8 cert7_323 = true := by decide +kernel
theorem row7_323 : ready key7_323 keys8 := bundle _ _ cert7_323 path7_323 audit7_323 pass7_323
def key7_180 : Key := [0, 0, 1, 1, 132, 0, 5, 0, 4, 0, 4, 9, 0, 5, 6, 1, 4, 132, 133, 0, 5, 7, 11, 1, 8, 10, 133, 1, 8, 9, 133]
def cert7_180 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨553,[6, 10, 4, 9, 8, 0, 5, 11, 2, 1, 12, 3, 7],[5, 9, 8, 11, 2, 6, 0, 12, 4, 3, 1, 7, 10]⟩)]
def path7_180 : List (Audit64.Path (Codec64.parse key7_180).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_180 : Quick64.row (Codec64.parse key7_180).rows (cert7_180.map Prod.fst) path7_180 = true := by decide
theorem pass7_180 : test key7_180 keys8 cert7_180 = true := by decide +kernel
theorem row7_180 : ready key7_180 keys8 := bundle _ _ cert7_180 path7_180 audit7_180 pass7_180
def key7_787 : Key := [1, 1, 0, 0, 5, 0, 5, 6, 1, 1, 135, 0, 9, 10, 1, 6, 7, 131, 135, 136, 0, 4, 0, 7, 11, 13, 0, 6, 8, 13]
def cert7_787 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1662,[5, 6, 1, 7, 9, 12, 2, 8, 10, 4, 11, 3, 0],[12, 2, 6, 11, 9, 0, 1, 3, 7, 4, 8, 10, 5]⟩)]
def path7_787 : List (Audit64.Path (Codec64.parse key7_787).rows) := [⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_787 : Quick64.row (Codec64.parse key7_787).rows (cert7_787.map Prod.fst) path7_787 = true := by decide
theorem pass7_787 : test key7_787 keys8 cert7_787 = true := by decide +kernel
theorem row7_787 : ready key7_787 keys8 := bundle _ _ cert7_787 path7_787 audit7_787 pass7_787
def key7_510 : Key := [0, 1, 1, 4, 1, 132, 1, 0, 4, 5, 0, 4, 8, 0, 0, 10, 11, 1, 12, 132, 133, 0, 6, 7, 11, 1, 131, 132, 133, 139, 0, 9, 11, 15]
def cert7_510 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨152,[5, 7, 12, 1, 4, 13, 0, 2, 6, 8, 10, 11, 3, 9],[6, 3, 7, 12, 4, 0, 8, 1, 9, 13, 10, 11, 2, 5]⟩)]
def path7_510 : List (Audit64.Path (Codec64.parse key7_510).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_510 : Quick64.row (Codec64.parse key7_510).rows (cert7_510.map Prod.fst) path7_510 = true := by decide
theorem pass7_510 : test key7_510 keys8 cert7_510 = true := by decide +kernel
theorem row7_510 : ready key7_510 keys8 := bundle _ _ cert7_510 path7_510 audit7_510 pass7_510
def key7_87 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 5, 1, 4, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 6, 134, 135, 138, 1, 7, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_87 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨558,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_87 : List (Audit64.Path (Codec64.parse key7_87).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_87 : Quick64.row (Codec64.parse key7_87).rows (cert7_87.map Prod.fst) path7_87 = true := by decide
theorem pass7_87 : test key7_87 keys8 cert7_87 = true := by decide +kernel
theorem row7_87 : ready key7_87 keys8 := bundle _ _ cert7_87 path7_87 audit7_87 pass7_87
def key7_524 : Key := [0, 1, 1, 131, 0, 4, 5, 0, 6, 1, 1, 131, 132, 1, 131, 132, 136, 0, 9, 0, 7, 8, 0, 4, 10, 11, 1, 4, 12, 131, 132, 136, 137, 0, 8, 12, 13]
def cert7_524 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨443,[4, 12, 0, 3, 11, 6, 7, 9, 10, 1, 5, 2, 8, 13],[2, 9, 11, 3, 0, 10, 5, 6, 12, 7, 8, 4, 1, 13]⟩)]
def path7_524 : List (Audit64.Path (Codec64.parse key7_524).rows) := [⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_524 : Quick64.row (Codec64.parse key7_524).rows (cert7_524.map Prod.fst) path7_524 = true := by decide
theorem pass7_524 : test key7_524 keys8 cert7_524 = true := by decide +kernel
theorem row7_524 : ready key7_524 keys8 := bundle _ _ cert7_524 path7_524 audit7_524 pass7_524
def key7_871 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 5, 12, 0, 6, 13, 14, 0, 7, 13, 0, 8, 12, 16]
def cert7_871 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨327,[7, 9, 1, 4, 6, 5, 10, 13, 11, 12, 8, 14, 2, 3, 0],[14, 2, 12, 13, 3, 5, 4, 0, 10, 1, 6, 8, 9, 7, 11]⟩)]
def path7_871 : List (Audit64.Path (Codec64.parse key7_871).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_871 : Quick64.row (Codec64.parse key7_871).rows (cert7_871.map Prod.fst) path7_871 = true := by decide
theorem pass7_871 : test key7_871 keys8 cert7_871 = true := by decide +kernel
theorem row7_871 : ready key7_871 keys8 := bundle _ _ cert7_871 path7_871 audit7_871 pass7_871
end Joined64
