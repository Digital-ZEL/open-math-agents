import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_526 : Key := [0, 1, 1, 131, 0, 5, 6, 1, 1, 1, 0, 4, 7, 0, 9, 10, 1, 1, 4, 131, 132, 0, 11, 13, 0, 8, 15, 0, 4, 12, 16]
def cert7_526 : List (Raw64.Move × Ticket) := [
  (⟨6,512,54,0,1⟩,⟨419,[0, 13, 6, 7, 4, 14, 11, 12, 1, 2, 9, 8, 3, 5, 10],[0, 8, 9, 12, 4, 13, 2, 3, 11, 10, 14, 6, 7, 1, 5]⟩),
  (⟨5,512,22,0,1⟩,⟨725,[12, 10, 7, 11, 14, 8, 9, 6, 5, 1, 2, 4, 3, 0, 13],[13, 9, 10, 12, 11, 8, 7, 2, 5, 6, 1, 3, 0, 14, 4]⟩),
  (⟨5,64,22,0,1⟩,⟨1156,[10, 8, 11, 1, 2, 3, 6, 13, 7, 12, 0, 14, 5, 4, 9],[10, 3, 4, 5, 13, 12, 6, 8, 1, 14, 0, 2, 9, 7, 11]⟩),
  (⟨4,1024,6,0,1⟩,⟨1505,[5, 6, 11, 12, 4, 14, 0, 1, 2, 7, 9, 8, 13, 3, 10],[6, 7, 8, 13, 4, 0, 1, 9, 11, 10, 14, 2, 3, 12, 5]⟩),
  (⟨2,16,2,0,1⟩,⟨480,[12, 13, 7, 9, 10, 3, 8, 11, 0, 2, 1, 5, 6, 4, 14],[8, 10, 9, 5, 13, 11, 12, 2, 6, 3, 4, 7, 0, 1, 14]⟩),
  (⟨1,16,0,0,1⟩,⟨514,[12, 11, 13, 5, 6, 7, 3, 9, 1, 4, 0, 14, 10, 8, 2],[10, 8, 14, 6, 9, 3, 4, 5, 13, 7, 12, 1, 0, 2, 11]⟩),
  (⟨14,1104,1654,1,0⟩,⟨1075,[14, 10, 5, 11, 8, 0, 6, 9, 7, 12, 3, 1, 2, 13, 4],[5, 11, 12, 10, 14, 2, 6, 8, 4, 7, 1, 3, 9, 13, 0]⟩),
  (⟨14,1072,1654,1,0⟩,⟨1075,[14, 10, 6, 11, 8, 0, 5, 9, 7, 12, 3, 1, 2, 13, 4],[5, 11, 12, 10, 14, 6, 2, 8, 4, 7, 1, 3, 9, 13, 0]⟩),
  (⟨14,1540,1654,1,0⟩,⟨1075,[14, 10, 1, 12, 3, 0, 2, 4, 13, 11, 8, 5, 6, 7, 9],[5, 2, 6, 4, 7, 11, 12, 13, 10, 14, 1, 9, 3, 8, 0]⟩),
  (⟨14,1538,1654,1,0⟩,⟨1075,[14, 10, 2, 12, 3, 0, 1, 4, 13, 11, 8, 5, 6, 7, 9],[5, 6, 2, 4, 7, 11, 12, 13, 10, 14, 1, 9, 3, 8, 0]⟩),
  (⟨9,1024,118,0,1⟩,⟨924,[9, 1, 2, 7, 8, 14, 10, 12, 4, 0, 3, 11, 13, 5, 6],[9, 1, 2, 10, 8, 13, 14, 3, 4, 0, 6, 11, 7, 12, 5]⟩)]
def path7_526 : List (Audit64.Path (Codec64.parse key7_526).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_526 : Quick64.row (Codec64.parse key7_526).rows (cert7_526.map Prod.fst) path7_526 = true := by decide
theorem pass7_526 : test key7_526 keys8 cert7_526 = true := by decide +kernel
theorem row7_526 : ready key7_526 keys8 := bundle _ _ cert7_526 path7_526 audit7_526 pass7_526
def key7_553 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 0, 0, 10, 0, 4, 8, 9, 0, 4, 7, 0, 4, 6, 13, 1, 11, 1, 10, 0, 5, 10, 11]
def cert7_553 : List (Raw64.Move × Ticket) := [
  (⟨5,6144,30,0,0⟩,⟨989,[0, 1, 11, 12, 9, 10, 8, 2, 3, 5, 4, 6, 7, 13],[0, 1, 7, 8, 10, 9, 11, 12, 6, 4, 5, 2, 3, 13]⟩),
  (⟨4,6144,14,0,0⟩,⟨542,[9, 10, 0, 1, 13, 8, 6, 7, 5, 2, 3, 11, 12, 4],[2, 3, 9, 10, 13, 8, 6, 7, 5, 0, 1, 11, 12, 4]⟩),
  (⟨3,6144,6,0,0⟩,⟨1065,[8, 4, 5, 3, 6, 7, 13, 0, 1, 10, 2, 11, 12, 9],[7, 8, 10, 3, 1, 2, 4, 5, 0, 13, 9, 11, 12, 6]⟩),
  (⟨2,6144,2,0,0⟩,⟨416,[6, 7, 10, 8, 4, 5, 1, 3, 13, 9, 11, 12, 0, 2],[12, 6, 13, 7, 4, 5, 0, 1, 3, 9, 2, 10, 11, 8]⟩),
  (⟨5,2048,30,0,1⟩,⟨1707,[2, 3, 13, 1, 11, 12, 0, 9, 10, 6, 8, 7, 14, 5, 4],[6, 3, 0, 1, 14, 13, 9, 11, 10, 7, 8, 4, 5, 2, 12]⟩),
  (⟨5,4096,30,0,1⟩,⟨1707,[2, 3, 13, 1, 12, 11, 0, 9, 10, 7, 8, 6, 14, 5, 4],[6, 3, 0, 1, 14, 13, 11, 9, 10, 7, 8, 5, 4, 2, 12]⟩),
  (⟨4,2048,14,0,1⟩,⟨1150,[1, 6, 0, 5, 14, 2, 3, 4, 9, 10, 7, 12, 13, 8, 11],[2, 0, 5, 6, 7, 3, 1, 10, 13, 8, 9, 14, 11, 12, 4]⟩),
  (⟨4,4096,14,0,1⟩,⟨1150,[1, 7, 0, 5, 14, 2, 3, 4, 9, 10, 6, 11, 13, 8, 12],[2, 0, 5, 6, 7, 3, 10, 1, 13, 8, 9, 11, 14, 12, 4]⟩),
  (⟨3,2048,6,0,1⟩,⟨1193,[14, 9, 3, 0, 10, 13, 1, 2, 8, 6, 11, 12, 4, 5, 7],[3, 6, 7, 2, 12, 13, 9, 14, 8, 1, 4, 10, 11, 5, 0]⟩),
  (⟨3,4096,6,0,1⟩,⟨1193,[14, 9, 3, 0, 10, 13, 1, 2, 8, 7, 12, 11, 4, 5, 6],[3, 6, 7, 2, 12, 13, 14, 9, 8, 1, 4, 11, 10, 5, 0]⟩),
  (⟨2,2048,2,0,1⟩,⟨1285,[12, 13, 14, 2, 9, 1, 0, 4, 5, 10, 7, 8, 11, 6, 3],[6, 5, 3, 14, 7, 8, 13, 10, 11, 4, 9, 12, 0, 1, 2]⟩),
  (⟨2,4096,2,0,1⟩,⟨1285,[11, 13, 14, 2, 9, 1, 0, 4, 5, 10, 6, 8, 12, 7, 3],[6, 5, 3, 14, 7, 8, 10, 13, 11, 4, 9, 0, 12, 1, 2]⟩),
  (⟨14,6176,6206,1,0⟩,⟨1771,[11, 12, 1, 9, 10, 14, 4, 8, 13, 0, 6, 7, 5, 2, 3],[9, 2, 13, 14, 6, 12, 10, 11, 7, 3, 4, 0, 1, 8, 5]⟩),
  (⟨14,6160,6206,1,0⟩,⟨1771,[11, 12, 1, 9, 10, 14, 5, 8, 13, 0, 6, 7, 4, 2, 3],[9, 2, 13, 14, 12, 6, 10, 11, 7, 3, 4, 0, 1, 8, 5]⟩),
  (⟨14,6152,6206,1,0⟩,⟨1074,[14, 11, 12, 4, 5, 8, 13, 9, 3, 2, 1, 0, 6, 7, 10],[11, 10, 9, 8, 3, 4, 12, 13, 5, 7, 14, 1, 2, 6, 0]⟩),
  (⟨14,4136,6206,1,0⟩,⟨1171,[12, 10, 6, 0, 8, 14, 1, 11, 4, 7, 13, 5, 3, 2, 9],[3, 6, 13, 12, 8, 11, 2, 9, 4, 14, 1, 7, 0, 10, 5]⟩),
  (⟨14,2088,6206,1,0⟩,⟨1171,[11, 10, 7, 0, 8, 14, 1, 12, 4, 6, 13, 5, 3, 2, 9],[3, 6, 13, 12, 8, 11, 9, 2, 4, 14, 1, 0, 7, 10, 5]⟩),
  (⟨14,4120,6206,1,0⟩,⟨1171,[12, 10, 6, 0, 8, 14, 1, 11, 5, 7, 13, 4, 3, 2, 9],[3, 6, 13, 12, 11, 8, 2, 9, 4, 14, 1, 7, 0, 10, 5]⟩),
  (⟨14,2072,6206,1,0⟩,⟨1171,[11, 10, 7, 0, 8, 14, 1, 12, 5, 6, 13, 4, 3, 2, 9],[3, 6, 13, 12, 11, 8, 9, 2, 4, 14, 1, 0, 7, 10, 5]⟩),
  (⟨14,6148,6206,1,0⟩,⟨1074,[14, 11, 12, 4, 5, 8, 13, 10, 2, 3, 1, 0, 6, 7, 9],[11, 10, 8, 9, 3, 4, 12, 13, 5, 14, 7, 1, 2, 6, 0]⟩),
  (⟨14,4132,6206,1,0⟩,⟨1171,[12, 9, 6, 0, 8, 14, 1, 11, 4, 7, 13, 5, 2, 3, 10],[3, 6, 12, 13, 8, 11, 2, 9, 4, 1, 14, 7, 0, 10, 5]⟩),
  (⟨14,2084,6206,1,0⟩,⟨1171,[11, 9, 7, 0, 8, 14, 1, 12, 4, 6, 13, 5, 2, 3, 10],[3, 6, 12, 13, 8, 11, 9, 2, 4, 1, 14, 0, 7, 10, 5]⟩),
  (⟨14,4116,6206,1,0⟩,⟨1171,[12, 9, 6, 0, 8, 14, 1, 11, 5, 7, 13, 4, 2, 3, 10],[3, 6, 12, 13, 11, 8, 2, 9, 4, 1, 14, 7, 0, 10, 5]⟩),
  (⟨14,2068,6206,1,0⟩,⟨1171,[11, 9, 7, 0, 8, 14, 1, 12, 5, 6, 13, 4, 2, 3, 10],[3, 6, 12, 13, 11, 8, 9, 2, 4, 1, 14, 0, 7, 10, 5]⟩),
  (⟨14,4108,6206,1,0⟩,⟨921,[14, 1, 11, 6, 8, 9, 10, 0, 4, 5, 12, 7, 13, 2, 3],[7, 1, 13, 14, 8, 9, 3, 11, 4, 5, 6, 2, 10, 12, 0]⟩),
  (⟨14,2060,6206,1,0⟩,⟨921,[14, 1, 12, 7, 8, 9, 10, 0, 4, 5, 11, 6, 13, 2, 3],[7, 1, 13, 14, 8, 9, 11, 3, 4, 5, 6, 10, 2, 12, 0]⟩),
  (⟨14,44,6206,1,0⟩,⟨455,[9, 10, 6, 7, 13, 5, 1, 11, 12, 14, 0, 8, 4, 2, 3],[10, 6, 13, 14, 12, 5, 2, 3, 11, 0, 1, 7, 8, 4, 9]⟩),
  (⟨14,28,6206,1,0⟩,⟨455,[9, 10, 6, 7, 13, 4, 1, 11, 12, 14, 0, 8, 5, 2, 3],[10, 6, 13, 14, 5, 12, 2, 3, 11, 0, 1, 7, 8, 4, 9]⟩),
  (⟨14,6146,6206,1,0⟩,⟨449,[9, 10, 6, 7, 13, 0, 8, 4, 5, 14, 1, 11, 12, 2, 3],[5, 10, 13, 14, 7, 8, 2, 3, 6, 0, 1, 11, 12, 4, 9]⟩),
  (⟨14,4130,6206,1,0⟩,⟨1771,[1, 12, 11, 9, 10, 14, 4, 8, 7, 0, 6, 13, 5, 2, 3],[9, 0, 13, 14, 6, 12, 10, 8, 7, 3, 4, 2, 1, 11, 5]⟩),
  (⟨14,2082,6206,1,0⟩,⟨1771,[1, 11, 12, 9, 10, 14, 4, 8, 6, 0, 7, 13, 5, 2, 3],[9, 0, 13, 14, 6, 12, 8, 10, 7, 3, 4, 1, 2, 11, 5]⟩),
  (⟨14,4114,6206,1,0⟩,⟨1771,[1, 12, 11, 9, 10, 14, 5, 8, 7, 0, 6, 13, 4, 2, 3],[9, 0, 13, 14, 12, 6, 10, 8, 7, 3, 4, 2, 1, 11, 5]⟩),
  (⟨14,2066,6206,1,0⟩,⟨1771,[1, 11, 12, 9, 10, 14, 5, 8, 6, 0, 7, 13, 4, 2, 3],[9, 0, 13, 14, 12, 6, 8, 10, 7, 3, 4, 1, 2, 11, 5]⟩),
  (⟨14,4106,6206,1,0⟩,⟨1074,[14, 1, 12, 4, 5, 8, 7, 9, 3, 2, 11, 0, 6, 13, 10],[11, 1, 9, 8, 3, 4, 12, 6, 5, 7, 14, 10, 2, 13, 0]⟩),
  (⟨14,2058,6206,1,0⟩,⟨1074,[14, 1, 11, 4, 5, 8, 6, 9, 3, 2, 12, 0, 7, 13, 10],[11, 1, 9, 8, 3, 4, 6, 12, 5, 7, 14, 2, 10, 13, 0]⟩),
  (⟨14,42,6206,1,0⟩,⟨1171,[1, 10, 13, 0, 8, 14, 11, 12, 4, 6, 7, 5, 3, 2, 9],[3, 0, 13, 12, 8, 11, 9, 10, 4, 14, 1, 6, 7, 2, 5]⟩),
  (⟨14,26,6206,1,0⟩,⟨1171,[1, 10, 13, 0, 8, 14, 11, 12, 5, 6, 7, 4, 3, 2, 9],[3, 0, 13, 12, 11, 8, 9, 10, 4, 14, 1, 6, 7, 2, 5]⟩),
  (⟨14,4102,6206,1,0⟩,⟨1074,[14, 1, 12, 4, 5, 8, 7, 10, 2, 3, 11, 0, 6, 13, 9],[11, 1, 8, 9, 3, 4, 12, 6, 5, 14, 7, 10, 2, 13, 0]⟩),
  (⟨14,2054,6206,1,0⟩,⟨1074,[14, 1, 11, 4, 5, 8, 6, 10, 2, 3, 12, 0, 7, 13, 9],[11, 1, 8, 9, 3, 4, 6, 12, 5, 14, 7, 2, 10, 13, 0]⟩),
  (⟨14,38,6206,1,0⟩,⟨1171,[1, 9, 13, 0, 8, 14, 11, 12, 4, 6, 7, 5, 2, 3, 10],[3, 0, 12, 13, 8, 11, 9, 10, 4, 1, 14, 6, 7, 2, 5]⟩),
  (⟨14,22,6206,1,0⟩,⟨1171,[1, 9, 13, 0, 8, 14, 11, 12, 5, 6, 7, 4, 2, 3, 10],[3, 0, 12, 13, 11, 8, 9, 10, 4, 1, 14, 6, 7, 2, 5]⟩),
  (⟨14,14,6206,1,0⟩,⟨921,[14, 11, 12, 13, 8, 9, 10, 0, 4, 5, 1, 6, 7, 2, 3],[7, 10, 13, 14, 8, 9, 11, 12, 4, 5, 6, 1, 2, 3, 0]⟩)]
def path7_553 : List (Audit64.Path (Codec64.parse key7_553).rows) := [⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_553 : Quick64.row (Codec64.parse key7_553).rows (cert7_553.map Prod.fst) path7_553 = true := by decide
theorem pass7_553 : test key7_553 keys8 cert7_553 = true := by decide +kernel
theorem row7_553 : ready key7_553 keys8 := bundle _ _ cert7_553 path7_553 audit7_553 pass7_553
def key7_70 : Key := [0, 0, 0, 4, 5, 1, 5, 1, 4, 133, 0, 4, 0, 5, 9, 0, 1, 11, 1, 11, 0, 9, 10, 11, 1, 6, 133, 134]
def cert7_70 : List (Raw64.Move × Ticket) := [
  (⟨8,512,24,0,1⟩,⟨519,[7, 8, 10, 9, 3, 4, 11, 5, 6, 0, 1, 12, 2],[9, 10, 12, 4, 5, 7, 8, 0, 1, 3, 2, 6, 11]⟩),
  (⟨4,0,2840,0,2⟩,⟨248,[5, 7, 11, 1, 0, 6, 8, 9, 10, 2, 4, 3, 12, 13],[4, 3, 9, 11, 10, 0, 5, 1, 6, 7, 8, 2, 12, 13]⟩),
  (⟨3,0,2840,0,2⟩,⟨248,[6, 7, 11, 0, 1, 5, 8, 9, 10, 2, 3, 4, 12, 13],[3, 4, 9, 10, 11, 5, 0, 1, 6, 7, 8, 2, 12, 13]⟩),
  (⟨11,0,2840,0,2⟩,⟨316,[11, 10, 3, 4, 5, 6, 12, 13, 0, 1, 2, 8, 9, 7],[8, 9, 10, 2, 3, 4, 5, 13, 11, 12, 1, 0, 6, 7]⟩),
  (⟨9,0,2840,0,2⟩,⟨427,[5, 6, 2, 0, 1, 8, 7, 3, 4, 10, 9, 11, 12, 13],[3, 4, 2, 7, 8, 0, 1, 6, 5, 10, 9, 11, 12, 13]⟩),
  (⟨8,0,2840,0,2⟩,⟨427,[5, 6, 2, 0, 1, 9, 7, 3, 4, 10, 8, 11, 12, 13],[3, 4, 2, 7, 8, 0, 1, 6, 10, 5, 9, 11, 12, 13]⟩),
  (⟨12,2048,2840,1,2⟩,⟨1691,[8, 9, 5, 6, 11, 12, 3, 4, 10, 7, 13, 14, 2, 0, 1],[13, 14, 12, 6, 7, 2, 3, 9, 0, 1, 8, 4, 5, 10, 11]⟩),
  (⟨12,512,2840,1,2⟩,⟨1774,[3, 4, 8, 10, 5, 6, 7, 11, 9, 2, 13, 14, 0, 1, 12],[12, 13, 9, 0, 1, 4, 5, 6, 2, 8, 3, 7, 14, 10, 11]⟩),
  (⟨12,256,2840,1,2⟩,⟨1774,[3, 4, 9, 10, 5, 6, 7, 11, 8, 2, 13, 14, 0, 1, 12],[12, 13, 9, 0, 1, 4, 5, 6, 8, 2, 3, 7, 14, 10, 11]⟩),
  (⟨12,16,2840,1,2⟩,⟨1020,[1, 3, 5, 12, 4, 2, 6, 7, 0, 13, 14, 11, 8, 9, 10],[8, 0, 5, 1, 4, 2, 6, 7, 12, 13, 14, 11, 3, 9, 10]⟩),
  (⟨12,8,2840,1,2⟩,⟨1020,[0, 4, 6, 12, 3, 2, 5, 7, 1, 13, 14, 11, 8, 9, 10],[0, 8, 5, 4, 1, 6, 2, 7, 12, 13, 14, 11, 3, 9, 10]⟩)]
def path7_70 : List (Audit64.Path (Codec64.parse key7_70).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_70 : Quick64.row (Codec64.parse key7_70).rows (cert7_70.map Prod.fst) path7_70 = true := by decide
theorem pass7_70 : test key7_70 keys8 cert7_70 = true := by decide +kernel
theorem row7_70 : ready key7_70 keys8 := bundle _ _ cert7_70 path7_70 audit7_70 pass7_70
def key7_72 : Key := [0, 0, 0, 5, 0, 4, 0, 4, 5, 1, 5, 6, 1, 1, 136, 0, 6, 7, 1, 12, 1, 8, 0, 4, 10, 11, 1, 7]
def cert7_72 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,0,0,0⟩,⟨1302,[10, 5, 9, 12, 3, 6, 7, 0, 4, 2, 11, 8, 1],[7, 12, 9, 4, 8, 1, 5, 6, 11, 2, 0, 10, 3]⟩),
  (⟨5,0,0,0,1⟩,⟨153,[5, 4, 1, 10, 2, 0, 9, 12, 6, 7, 3, 11, 8, 13],[5, 2, 4, 10, 1, 0, 8, 9, 12, 6, 3, 11, 7, 13]⟩)]
def path7_72 : List (Audit64.Path (Codec64.parse key7_72).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_72 : Quick64.row (Codec64.parse key7_72).rows (cert7_72.map Prod.fst) path7_72 = true := by decide
theorem pass7_72 : test key7_72 keys8 cert7_72 = true := by decide +kernel
theorem row7_72 : ready key7_72 keys8 := bundle _ _ cert7_72 path7_72 audit7_72 pass7_72
def key7_611 : Key := [1, 0, 0, 0, 6, 0, 4, 7, 1, 6, 0, 5, 1, 10, 1, 10, 137, 0, 5, 8, 1, 7, 1, 5, 130, 137, 138, 140, 0, 6, 9, 13]
def cert7_611 : List (Raw64.Move × Ticket) := [
  (⟨5,1,0,0,0⟩,⟨563,[4, 9, 1, 12, 11, 3, 6, 10, 7, 8, 2, 5, 0],[12, 2, 10, 5, 0, 11, 6, 8, 9, 1, 7, 4, 3]⟩),
  (⟨5,0,0,0,1⟩,⟨22,[9, 3, 5, 2, 1, 7, 8, 6, 10, 13, 11, 12, 4, 0],[13, 4, 3, 1, 12, 2, 7, 5, 6, 0, 8, 10, 11, 9]⟩)]
def path7_611 : List (Audit64.Path (Codec64.parse key7_611).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_611 : Quick64.row (Codec64.parse key7_611).rows (cert7_611.map Prod.fst) path7_611 = true := by decide
theorem pass7_611 : test key7_611 keys8 cert7_611 = true := by decide +kernel
theorem row7_611 : ready key7_611 keys8 := bundle _ _ cert7_611 path7_611 audit7_611 pass7_611
def key7_390 : Key := [0, 0, 4, 1, 5, 0, 6, 1, 0, 5, 1, 7, 0, 4, 0, 4, 8, 1, 9, 132, 134, 0, 7, 9, 12, 1, 11, 139, 1, 11, 139]
def cert7_390 : List (Raw64.Move × Ticket) := [
  (⟨2,64,0,0,0⟩,⟨990,[8, 9, 11, 12, 6, 3, 1, 4, 0, 2, 10, 7, 5],[8, 6, 9, 5, 7, 12, 4, 11, 0, 1, 10, 2, 3]⟩),
  (⟨2,0,0,0,1⟩,⟨591,[8, 10, 9, 2, 13, 7, 5, 3, 11, 12, 4, 6, 1, 0],[13, 12, 3, 7, 10, 6, 11, 5, 0, 2, 1, 8, 9, 4]⟩)]
def path7_390 : List (Audit64.Path (Codec64.parse key7_390).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_390 : Quick64.row (Codec64.parse key7_390).rows (cert7_390.map Prod.fst) path7_390 = true := by decide
theorem pass7_390 : test key7_390 keys8 cert7_390 = true := by decide +kernel
theorem row7_390 : ready key7_390 keys8 := bundle _ _ cert7_390 path7_390 audit7_390 pass7_390
def key7_189 : Key := [0, 0, 1, 1, 132, 1, 0, 4, 8, 1, 0, 5, 10, 0, 6, 7, 0, 9, 11, 12, 1, 4, 132, 133, 1, 5, 0, 4, 5, 14]
def cert7_189 : List (Raw64.Move × Ticket) := [
  (⟨10,64,0,0,0⟩,⟨1302,[4, 10, 11, 6, 7, 2, 3, 9, 5, 12, 8, 1, 0],[12, 11, 5, 6, 0, 8, 3, 4, 10, 7, 1, 2, 9]⟩),
  (⟨10,0,0,0,1⟩,⟨153,[10, 5, 0, 4, 12, 9, 11, 6, 2, 3, 7, 8, 1, 13],[2, 12, 8, 9, 3, 1, 7, 10, 11, 5, 0, 6, 4, 13]⟩)]
def path7_189 : List (Audit64.Path (Codec64.parse key7_189).rows) := [⟨⟨10,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_189 : Quick64.row (Codec64.parse key7_189).rows (cert7_189.map Prod.fst) path7_189 = true := by decide
theorem pass7_189 : test key7_189 keys8 cert7_189 = true := by decide +kernel
theorem row7_189 : ready key7_189 keys8 := bundle _ _ cert7_189 path7_189 audit7_189 pass7_189
def key7_788 : Key := [1, 1, 0, 0, 5, 0, 6, 1, 131, 0, 5, 6, 0, 4, 6, 1, 7, 1, 8, 130, 131, 135, 0, 7, 11, 0, 8, 9, 14, 1, 10, 135, 139]
def cert7_788 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨770,[4, 12, 1, 5, 2, 0, 8, 3, 11, 9, 7, 10, 13, 6],[5, 2, 4, 7, 0, 3, 13, 10, 6, 9, 11, 8, 1, 12]⟩)]
def path7_788 : List (Audit64.Path (Codec64.parse key7_788).rows) := [⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_788 : Quick64.row (Codec64.parse key7_788).rows (cert7_788.map Prod.fst) path7_788 = true := by decide
theorem pass7_788 : test key7_788 keys8 cert7_788 = true := by decide +kernel
theorem row7_788 : ready key7_788 keys8 := bundle _ _ cert7_788 path7_788 audit7_788 pass7_788
def key7_516 : Key := [0, 1, 1, 131, 0, 1, 4, 131, 132, 0, 4, 7, 0, 5, 6, 0, 4, 10, 0, 7, 9, 1, 11, 131, 132, 0, 7, 13, 1, 12, 131, 132, 139, 1, 14]
def cert7_516 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨715,[5, 13, 6, 3, 0, 4, 11, 9, 10, 12, 7, 1, 2, 8],[4, 11, 12, 3, 5, 0, 2, 10, 13, 7, 8, 6, 9, 1]⟩)]
def path7_516 : List (Audit64.Path (Codec64.parse key7_516).rows) := [⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_516 : Quick64.row (Codec64.parse key7_516).rows (cert7_516.map Prod.fst) path7_516 = true := by decide
theorem pass7_516 : test key7_516 keys8 cert7_516 = true := by decide +kernel
theorem row7_516 : ready key7_516 keys8 := bundle _ _ cert7_516 path7_516 audit7_516 pass7_516
def key7_88 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 5, 1, 4, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 7, 134, 135, 138, 1, 6, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_88 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨562,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_88 : List (Audit64.Path (Codec64.parse key7_88).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_88 : Quick64.row (Codec64.parse key7_88).rows (cert7_88.map Prod.fst) path7_88 = true := by decide
theorem pass7_88 : test key7_88 keys8 cert7_88 = true := by decide +kernel
theorem row7_88 : ready key7_88 keys8 := bundle _ _ cert7_88 path7_88 audit7_88 pass7_88
def key7_535 : Key := [0, 1, 1, 131, 1, 4, 131, 132, 0, 5, 0, 6, 1, 9, 131, 132, 133, 0, 1, 11, 131, 132, 133, 136, 1, 11, 131, 132, 133, 136, 138, 1, 9, 0, 8, 10, 0, 4, 6, 8, 0, 4, 11, 15]
def cert7_535 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1471,[3, 10, 11, 12, 1, 7, 6, 5, 14, 8, 9, 4, 13, 2, 0],[14, 4, 13, 0, 11, 7, 6, 5, 9, 10, 1, 2, 3, 12, 8]⟩)]
def path7_535 : List (Audit64.Path (Codec64.parse key7_535).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_535 : Quick64.row (Codec64.parse key7_535).rows (cert7_535.map Prod.fst) path7_535 = true := by decide
theorem pass7_535 : test key7_535 keys8 cert7_535 = true := by decide +kernel
theorem row7_535 : ready key7_535 keys8 := bundle _ _ cert7_535 path7_535 audit7_535 pass7_535
def key7_872 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 5, 13, 0, 6, 13, 0, 7, 12, 14, 0, 8, 12, 15]
def cert7_872 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨327,[7, 9, 3, 4, 6, 5, 12, 13, 10, 11, 8, 14, 1, 2, 0],[14, 12, 13, 2, 3, 5, 4, 0, 10, 1, 8, 9, 6, 7, 11]⟩)]
def path7_872 : List (Audit64.Path (Codec64.parse key7_872).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_872 : Quick64.row (Codec64.parse key7_872).rows (cert7_872.map Prod.fst) path7_872 = true := by decide
theorem pass7_872 : test key7_872 keys8 cert7_872 = true := by decide +kernel
theorem row7_872 : ready key7_872 keys8 := bundle _ _ cert7_872 path7_872 audit7_872 pass7_872
end Joined64
