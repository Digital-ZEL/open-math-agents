import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_947 : Key := [1, 1, 130, 1, 130, 131, 1, 1, 0, 6, 0, 9, 0, 7, 8, 0, 4, 5, 0, 10, 1, 13, 130, 131, 132, 0, 10, 12, 13, 0, 9, 11, 1, 16]
def cert7_947 : List (Raw64.Move × Ticket) := [
  (⟨3,16,7,0,1⟩,⟨908,[3, 10, 14, 7, 9, 13, 4, 2, 8, 12, 6, 5, 11, 0, 1],[13, 14, 7, 0, 6, 11, 10, 3, 8, 4, 1, 12, 9, 5, 2]⟩),
  (⟨2,8,3,0,1⟩,⟨73,[9, 8, 7, 0, 1, 6, 2, 4, 12, 10, 14, 13, 11, 5, 3],[3, 4, 6, 14, 7, 13, 5, 2, 1, 0, 9, 12, 8, 11, 10]⟩),
  (⟨2,16,3,0,1⟩,⟨73,[9, 8, 7, 0, 1, 6, 2, 3, 12, 10, 14, 13, 11, 5, 4],[3, 4, 6, 7, 14, 13, 5, 2, 1, 0, 9, 12, 8, 11, 10]⟩),
  (⟨14,8212,9247,1,0⟩,⟨49,[8, 14, 12, 5, 10, 3, 6, 13, 4, 0, 1, 11, 9, 2, 7],[9, 10, 13, 5, 8, 3, 6, 14, 0, 12, 4, 11, 2, 7, 1]⟩),
  (⟨14,8204,9247,1,0⟩,⟨49,[8, 14, 12, 5, 10, 4, 6, 13, 3, 0, 1, 11, 9, 2, 7],[9, 10, 13, 8, 5, 3, 6, 14, 0, 12, 4, 11, 2, 7, 1]⟩),
  (⟨10,8192,31,0,1⟩,⟨776,[9, 13, 5, 0, 1, 3, 4, 14, 8, 7, 6, 2, 11, 10, 12],[3, 4, 11, 5, 6, 2, 10, 9, 8, 0, 13, 12, 14, 1, 7]⟩)]
def path7_947 : List (Audit64.Path (Codec64.parse key7_947).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_947 : Quick64.row (Codec64.parse key7_947).rows (cert7_947.map Prod.fst) path7_947 = true := by decide
theorem pass7_947 : test key7_947 keys8 cert7_947 = true := by decide +kernel
theorem row7_947 : ready key7_947 keys8 := bundle _ _ cert7_947 path7_947 audit7_947 pass7_947
def key7_366 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 4, 7, 12, 0, 5, 6, 12, 0, 10, 11, 12, 1, 5, 132, 133, 137, 1, 4, 132, 133, 137, 142]
def cert7_366 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1440,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 1, 14, 12, 4, 3, 2, 13, 9, 0, 5, 6, 10, 8, 7],[9, 1, 6, 5, 4, 10, 11, 14, 13, 8, 12, 0, 3, 7, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 1, 14, 12, 5, 3, 2, 13, 9, 0, 4, 6, 10, 8, 7],[9, 1, 6, 5, 10, 4, 11, 14, 13, 8, 12, 0, 3, 7, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 9, 3, 0, 6, 4, 1, 14, 13, 12, 7, 2, 11, 10, 8],[3, 6, 11, 2, 5, 0, 4, 10, 14, 1, 13, 12, 9, 8, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 9, 3, 0, 6, 5, 1, 14, 13, 12, 7, 2, 11, 10, 8],[3, 6, 11, 2, 0, 5, 4, 10, 14, 1, 13, 12, 9, 8, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 9, 2, 12, 6, 4, 5, 10, 13, 7],[5, 3, 7, 4, 10, 11, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 9, 2, 12, 6, 5, 4, 10, 13, 7],[5, 3, 7, 4, 11, 10, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 10, 3, 13, 6, 4, 5, 9, 12, 7],[3, 5, 4, 7, 10, 11, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 10, 3, 13, 6, 5, 4, 9, 12, 7],[3, 5, 4, 7, 11, 10, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1410,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1190,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1190,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_366 : List (Audit64.Path (Codec64.parse key7_366).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_366 : Quick64.row (Codec64.parse key7_366).rows (cert7_366.map Prod.fst) path7_366 = true := by decide
theorem pass7_366 : test key7_366 keys8 cert7_366 = true := by decide +kernel
theorem row7_366 : ready key7_366 keys8 := bundle _ _ cert7_366 path7_366 audit7_366 pass7_366
def key7_344 : Key := [0, 0, 4, 1, 1, 1, 0, 8, 1, 4, 134, 1, 5, 134, 136, 0, 7, 0, 6, 12, 0, 4, 9, 13, 0, 5, 9, 12]
def cert7_344 : List (Raw64.Move × Ticket) := [
  (⟨3,64,4,0,1⟩,⟨1093,[2, 0, 5, 8, 12, 1, 3, 7, 11, 6, 4, 10, 9],[1, 5, 0, 6, 10, 2, 9, 7, 3, 12, 11, 8, 4]⟩),
  (⟨2,128,0,0,1⟩,⟨1027,[2, 7, 10, 0, 8, 3, 1, 12, 9, 6, 4, 11, 5],[3, 6, 0, 5, 10, 12, 9, 1, 4, 8, 2, 11, 7]⟩),
  (⟨7,0,220,0,2⟩,⟨1576,[3, 12, 13, 7, 1, 11, 0, 2, 6, 10, 5, 9, 8, 4],[6, 4, 7, 0, 13, 10, 8, 3, 12, 11, 9, 5, 1, 2]⟩),
  (⟨6,0,220,0,2⟩,⟨1576,[2, 12, 13, 6, 0, 10, 1, 3, 7, 11, 5, 8, 9, 4],[4, 6, 0, 7, 13, 10, 3, 8, 11, 12, 5, 9, 1, 2]⟩),
  (⟨4,0,220,0,2⟩,⟨1815,[2, 3, 6, 7, 10, 11, 12, 13, 5, 0, 1, 8, 9, 4],[9, 10, 0, 1, 13, 8, 2, 3, 11, 12, 4, 5, 6, 7]⟩),
  (⟨3,0,220,0,2⟩,⟨1576,[7, 12, 13, 3, 8, 11, 9, 6, 2, 10, 5, 0, 1, 4],[11, 12, 8, 3, 13, 10, 7, 0, 4, 6, 9, 5, 1, 2]⟩),
  (⟨2,0,220,0,2⟩,⟨1576,[6, 12, 13, 2, 9, 10, 8, 7, 3, 11, 5, 1, 0, 4],[12, 11, 3, 8, 13, 10, 0, 7, 6, 4, 5, 9, 1, 2]⟩),
  (⟨12,144,220,1,1⟩,⟨1777,[3, 7, 6, 9, 13, 5, 10, 11, 4, 8, 2, 0, 1, 12],[11, 12, 10, 0, 8, 5, 2, 1, 9, 3, 6, 7, 13, 4]⟩),
  (⟨12,80,220,1,1⟩,⟨1777,[2, 6, 7, 8, 13, 5, 11, 10, 4, 9, 3, 1, 0, 12],[12, 11, 0, 10, 8, 5, 1, 2, 3, 9, 7, 6, 13, 4]⟩),
  (⟨12,24,220,1,1⟩,⟨1777,[7, 3, 2, 0, 13, 5, 10, 11, 4, 1, 6, 9, 8, 12],[3, 9, 2, 1, 8, 5, 10, 0, 12, 11, 6, 7, 13, 4]⟩),
  (⟨12,20,220,1,1⟩,⟨1777,[6, 2, 3, 1, 13, 5, 11, 10, 4, 0, 7, 8, 9, 12],[9, 3, 1, 2, 8, 5, 0, 10, 11, 12, 7, 6, 13, 4]⟩),
  (⟨12,128,220,1,2⟩,⟨1767,[2, 3, 4, 11, 5, 12, 7, 10, 8, 0, 6, 13, 14, 1, 9],[9, 13, 0, 1, 2, 4, 10, 6, 8, 14, 7, 3, 5, 11, 12]⟩),
  (⟨12,64,220,1,2⟩,⟨1767,[3, 2, 4, 10, 5, 12, 6, 11, 9, 1, 7, 13, 14, 0, 8],[13, 9, 1, 0, 2, 4, 6, 10, 14, 8, 3, 7, 5, 11, 12]⟩),
  (⟨12,16,220,1,2⟩,⟨1401,[4, 12, 5, 0, 1, 8, 9, 13, 14, 2, 3, 6, 7, 10, 11],[3, 4, 9, 10, 0, 2, 11, 12, 5, 6, 13, 14, 1, 7, 8]⟩),
  (⟨12,8,220,1,2⟩,⟨1767,[6, 7, 4, 11, 5, 12, 3, 10, 1, 9, 2, 13, 14, 8, 0],[14, 8, 10, 6, 2, 4, 0, 1, 13, 9, 7, 3, 5, 11, 12]⟩),
  (⟨12,4,220,1,2⟩,⟨1767,[7, 6, 4, 10, 5, 12, 2, 11, 0, 8, 3, 13, 14, 9, 1],[8, 14, 6, 10, 2, 4, 1, 0, 9, 13, 3, 7, 5, 11, 12]⟩)]
def path7_344 : List (Audit64.Path (Codec64.parse key7_344).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_344 : Quick64.row (Codec64.parse key7_344).rows (cert7_344.map Prod.fst) path7_344 = true := by decide
theorem pass7_344 : test key7_344 keys8 cert7_344 = true := by decide +kernel
theorem row7_344 : ready key7_344 keys8 := bundle _ _ cert7_344 path7_344 audit7_344 pass7_344
def key7_298 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 7, 0, 6, 0, 7, 1, 9, 1, 10, 1, 10, 138, 1, 5, 138, 139, 1, 4, 138, 139, 140, 0, 7, 8, 9]
def cert7_298 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨173,[6, 4, 12, 2, 10, 11, 13, 3, 8, 9, 0, 1, 7, 5],[10, 11, 3, 7, 1, 13, 0, 12, 8, 9, 4, 5, 2, 6]⟩)]
def path7_298 : List (Audit64.Path (Codec64.parse key7_298).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_298 : Quick64.row (Codec64.parse key7_298).rows (cert7_298.map Prod.fst) path7_298 = true := by decide
theorem pass7_298 : test key7_298 keys8 cert7_298 = true := by decide +kernel
theorem row7_298 : ready key7_298 keys8 := bundle _ _ cert7_298 path7_298 audit7_298 pass7_298
def key7_783 : Key := [1, 1, 0, 0, 4, 1, 1, 6, 1, 131, 135, 0, 7, 0, 5, 7, 11, 0, 6, 10, 0, 6, 8, 1, 14, 0, 8, 11, 13]
def cert7_783 : List (Raw64.Move × Ticket) := [
  (⟨4,2048,0,0,0⟩,⟨797,[10, 5, 4, 0, 9, 2, 8, 7, 1, 6, 12, 11, 3],[3, 8, 5, 12, 2, 1, 9, 7, 6, 4, 0, 11, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨254,[4, 9, 1, 7, 3, 12, 0, 10, 11, 8, 2, 13, 6, 5],[6, 2, 10, 4, 0, 13, 12, 3, 9, 1, 7, 8, 5, 11]⟩)]
def path7_783 : List (Audit64.Path (Codec64.parse key7_783).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_783 : Quick64.row (Codec64.parse key7_783).rows (cert7_783.map Prod.fst) path7_783 = true := by decide
theorem pass7_783 : test key7_783 keys8 cert7_783 = true := by decide +kernel
theorem row7_783 : ready key7_783 keys8 := bundle _ _ cert7_783 path7_783 audit7_783 pass7_783
def key7_699 : Key := [1, 0, 1, 0, 4, 0, 4, 1, 5, 7, 0, 7, 1, 5, 135, 1, 0, 6, 10, 0, 8, 10, 12, 0, 5, 8, 13]
def cert7_699 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1548,[2, 8, 10, 0, 1, 11, 7, 5, 9, 4, 6, 12, 3],[3, 4, 0, 12, 9, 7, 10, 6, 1, 8, 2, 5, 11]⟩)]
def path7_699 : List (Audit64.Path (Codec64.parse key7_699).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_699 : Quick64.row (Codec64.parse key7_699).rows (cert7_699.map Prod.fst) path7_699 = true := by decide
theorem pass7_699 : test key7_699 keys8 cert7_699 = true := by decide +kernel
theorem row7_699 : ready key7_699 keys8 := bundle _ _ cert7_699 path7_699 audit7_699 pass7_699
def key7_381 : Key := [0, 0, 4, 1, 4, 1, 0, 1, 8, 1, 8, 135, 0, 5, 8, 1, 5, 133, 135, 136, 1, 133, 135, 136, 138, 0, 11, 13, 0, 4, 7, 0, 7, 14, 15]
def cert7_381 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1638,[5, 6, 7, 11, 12, 8, 13, 3, 0, 1, 10, 4, 9, 2],[8, 9, 13, 7, 11, 0, 1, 2, 5, 12, 10, 3, 4, 6]⟩)]
def path7_381 : List (Audit64.Path (Codec64.parse key7_381).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_381 : Quick64.row (Codec64.parse key7_381).rows (cert7_381.map Prod.fst) path7_381 = true := by decide
theorem pass7_381 : test key7_381 keys8 cert7_381 = true := by decide +kernel
theorem row7_381 : ready key7_381 keys8 := bundle _ _ cert7_381 path7_381 audit7_381 pass7_381
def key7_109 : Key := [0, 0, 1, 0, 0, 5, 6, 0, 7, 1, 5, 132, 0, 4, 5, 7, 1, 8, 1, 9, 136, 1, 4, 132, 136, 139, 1, 4, 132, 136, 139, 140, 0, 6, 7, 9]
def cert7_109 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨303,[1, 3, 8, 6, 4, 10, 11, 12, 9, 2, 0, 5, 13, 7],[10, 0, 9, 1, 4, 11, 3, 13, 2, 8, 5, 6, 7, 12]⟩)]
def path7_109 : List (Audit64.Path (Codec64.parse key7_109).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_109 : Quick64.row (Codec64.parse key7_109).rows (cert7_109.map Prod.fst) path7_109 = true := by decide
theorem pass7_109 : test key7_109 keys8 cert7_109 = true := by decide +kernel
theorem row7_109 : ready key7_109 keys8 := bundle _ _ cert7_109 path7_109 audit7_109 pass7_109
def key7_508 : Key := [0, 1, 1, 4, 1, 131, 1, 131, 133, 0, 1, 131, 133, 134, 0, 8, 0, 4, 5, 11, 0, 7, 9, 0, 4, 9, 10, 1, 9, 131, 133, 0, 10, 11, 13]
def cert7_508 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1428,[4, 7, 8, 1, 12, 11, 13, 9, 2, 6, 3, 0, 10, 5],[11, 3, 8, 10, 0, 13, 9, 1, 2, 7, 12, 5, 4, 6]⟩)]
def path7_508 : List (Audit64.Path (Codec64.parse key7_508).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_508 : Quick64.row (Codec64.parse key7_508).rows (cert7_508.map Prod.fst) path7_508 = true := by decide
theorem pass7_508 : test key7_508 keys8 cert7_508 = true := by decide +kernel
theorem row7_508 : ready key7_508 keys8 := bundle _ _ cert7_508 path7_508 audit7_508 pass7_508
def key7_85 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 4, 1, 5, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 6, 134, 135, 138, 1, 7, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_85 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨557,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_85 : List (Audit64.Path (Codec64.parse key7_85).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_85 : Quick64.row (Codec64.parse key7_85).rows (cert7_85.map Prod.fst) path7_85 = true := by decide
theorem pass7_85 : test key7_85 keys8 cert7_85 = true := by decide +kernel
theorem row7_85 : ready key7_85 keys8 := bundle _ _ cert7_85 path7_85 audit7_85 pass7_85
def key7_461 : Key := [0, 1, 0, 4, 5, 1, 131, 0, 1, 6, 8, 1, 131, 133, 1, 131, 133, 136, 0, 5, 7, 8, 0, 10, 11, 0, 4, 13, 0, 4, 8, 14]
def cert7_461 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1452,[5, 12, 9, 0, 1, 2, 11, 3, 4, 8, 6, 7, 10],[3, 4, 5, 7, 8, 0, 10, 11, 9, 2, 12, 6, 1]⟩)]
def path7_461 : List (Audit64.Path (Codec64.parse key7_461).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_461 : Quick64.row (Codec64.parse key7_461).rows (cert7_461.map Prod.fst) path7_461 = true := by decide
theorem pass7_461 : test key7_461 keys8 cert7_461 = true := by decide +kernel
theorem row7_461 : ready key7_461 keys8 := bundle _ _ cert7_461 path7_461 audit7_461 pass7_461
def key7_863 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 6, 12, 0, 5, 12, 14, 0, 8, 13, 0, 7, 13, 16]
def cert7_863 : List (Raw64.Move × Ticket) := [
  (⟨5,1,0,0,0⟩,⟨580,[12, 13, 6, 5, 10, 11, 3, 4, 1, 2, 0, 8, 7, 9],[10, 8, 9, 6, 7, 3, 2, 12, 11, 13, 4, 5, 0, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨650,[10, 11, 3, 4, 8, 1, 2, 14, 0, 7, 5, 12, 13, 6, 9],[8, 5, 6, 2, 3, 10, 13, 9, 4, 14, 0, 1, 11, 12, 7]⟩)]
def path7_863 : List (Audit64.Path (Codec64.parse key7_863).rows) := []
theorem audit7_863 : Quick64.row (Codec64.parse key7_863).rows (cert7_863.map Prod.fst) path7_863 = true := by decide
theorem pass7_863 : test key7_863 keys8 cert7_863 = true := by decide +kernel
theorem row7_863 : ready key7_863 keys8 := bundle _ _ cert7_863 path7_863 audit7_863 pass7_863
end Joined64
