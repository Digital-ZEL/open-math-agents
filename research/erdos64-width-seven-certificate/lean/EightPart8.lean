import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_598 : Key := [1, 0, 0, 0, 4, 5, 6, 1, 1, 0, 5, 9, 0, 6, 8, 10, 0, 6, 0, 5, 1, 13, 1, 13, 140, 1, 12, 140, 141, 1, 12, 140, 141, 142]
def cert7_598 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,17,0,1⟩,⟨1528,[14, 13, 1, 12, 3, 6, 5, 9, 10, 11, 0, 2, 8, 7, 4],[10, 2, 11, 4, 14, 6, 5, 13, 12, 7, 8, 9, 3, 1, 0]⟩),
  (⟨5,8192,17,0,1⟩,⟨1528,[14, 12, 1, 13, 3, 6, 5, 9, 10, 11, 0, 2, 8, 7, 4],[10, 2, 11, 4, 14, 6, 5, 13, 12, 7, 8, 9, 1, 3, 0]⟩),
  (⟨4,1024,1,0,1⟩,⟨837,[8, 11, 9, 5, 12, 13, 7, 1, 6, 2, 4, 10, 3, 14, 0],[14, 7, 9, 12, 10, 3, 8, 6, 0, 2, 11, 1, 4, 5, 13]⟩),
  (⟨4,2048,1,0,1⟩,⟨837,[8, 10, 9, 5, 12, 13, 7, 1, 6, 2, 4, 11, 3, 14, 0],[14, 7, 9, 12, 10, 3, 8, 6, 0, 2, 1, 11, 4, 5, 13]⟩),
  (⟨0,16,0,0,1⟩,⟨730,[8, 4, 9, 1, 2, 10, 11, 5, 12, 13, 7, 3, 14, 0, 6],[13, 3, 4, 11, 1, 7, 14, 10, 0, 2, 5, 6, 8, 9, 12]⟩),
  (⟨0,32,0,0,1⟩,⟨730,[9, 5, 8, 2, 1, 12, 13, 4, 10, 11, 6, 3, 14, 0, 7],[13, 4, 3, 11, 7, 1, 10, 14, 2, 0, 8, 9, 5, 6, 12]⟩),
  (⟨14,2081,15409,1,0⟩,⟨1075,[14, 0, 10, 7, 9, 3, 11, 4, 2, 6, 8, 12, 13, 1, 5],[1, 13, 8, 5, 7, 14, 9, 3, 10, 4, 2, 6, 11, 12, 0]⟩),
  (⟨14,1057,15409,1,0⟩,⟨1075,[14, 0, 11, 7, 9, 3, 10, 4, 2, 6, 8, 12, 13, 1, 5],[1, 13, 8, 5, 7, 14, 9, 3, 10, 4, 6, 2, 11, 12, 0]⟩),
  (⟨14,8209,15409,1,0⟩,⟨1075,[14, 0, 12, 6, 8, 3, 13, 5, 1, 7, 9, 10, 11, 2, 4],[1, 8, 13, 5, 14, 7, 3, 9, 4, 10, 11, 12, 2, 6, 0]⟩),
  (⟨14,4113,15409,1,0⟩,⟨1075,[14, 0, 13, 6, 8, 3, 12, 5, 1, 7, 9, 10, 11, 2, 4],[1, 8, 13, 5, 14, 7, 3, 9, 4, 10, 11, 12, 6, 2, 0]⟩)]
def path7_598 : List (Audit64.Path (Codec64.parse key7_598).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_598 : Quick64.row (Codec64.parse key7_598).rows (cert7_598.map Prod.fst) path7_598 = true := by decide
theorem pass7_598 : test key7_598 keys8 cert7_598 = true := by decide +kernel
theorem row7_598 : ready key7_598 keys8 := bundle _ _ cert7_598 path7_598 audit7_598 pass7_598
def key7_330 : Key := [0, 0, 4, 1, 0, 4, 5, 6, 0, 0, 8, 0, 4, 8, 0, 5, 9, 1, 9, 1, 8, 1, 10, 1, 11, 140]
def cert7_330 : List (Raw64.Move × Ticket) := [
  (⟨2,0,3844,0,2⟩,⟨1493,[12, 13, 4, 5, 2, 0, 1, 8, 9, 6, 7, 3, 10, 11],[5, 6, 4, 11, 2, 3, 9, 10, 7, 8, 12, 13, 0, 1]⟩),
  (⟨12,1536,3844,1,1⟩,⟨1332,[8, 4, 10, 0, 2, 12, 13, 7, 6, 1, 3, 9, 11, 5],[3, 9, 4, 10, 1, 13, 8, 7, 0, 11, 2, 12, 5, 6]⟩),
  (⟨12,2304,3844,1,1⟩,⟨1332,[9, 5, 11, 1, 2, 12, 13, 6, 7, 0, 3, 8, 10, 4],[9, 3, 4, 10, 13, 1, 7, 8, 11, 0, 12, 2, 5, 6]⟩),
  (⟨12,768,3844,1,1⟩,⟨661,[4, 5, 10, 11, 8, 9, 13, 2, 3, 6, 7, 0, 1, 12],[11, 12, 7, 8, 0, 1, 9, 10, 4, 5, 2, 3, 13, 6]⟩),
  (⟨12,2052,3844,1,1⟩,⟨866,[1, 13, 11, 7, 2, 8, 10, 3, 12, 9, 4, 5, 6, 0],[13, 0, 4, 7, 10, 11, 12, 3, 5, 9, 6, 2, 8, 1]⟩),
  (⟨12,1028,3844,1,1⟩,⟨866,[0, 13, 10, 6, 2, 9, 11, 3, 12, 8, 5, 4, 7, 1],[0, 13, 4, 7, 11, 10, 3, 12, 9, 5, 2, 6, 8, 1]⟩),
  (⟨11,0,3844,0,2⟩,⟨868,[3, 12, 13, 11, 7, 10, 6, 4, 8, 9, 2, 0, 5, 1],[11, 13, 10, 0, 7, 12, 6, 4, 8, 9, 5, 3, 1, 2]⟩),
  (⟨10,0,3844,0,2⟩,⟨868,[3, 12, 13, 10, 6, 11, 7, 5, 9, 8, 2, 1, 4, 0],[13, 11, 10, 0, 12, 7, 4, 6, 9, 8, 3, 5, 1, 2]⟩),
  (⟨9,0,3844,0,2⟩,⟨1338,[11, 5, 10, 6, 9, 1, 2, 12, 13, 3, 7, 0, 4, 8],[11, 5, 6, 9, 12, 1, 3, 10, 13, 4, 2, 0, 7, 8]⟩),
  (⟨8,0,3844,0,2⟩,⟨1338,[10, 4, 11, 7, 8, 0, 2, 12, 13, 3, 6, 1, 5, 9],[5, 11, 6, 9, 1, 12, 10, 3, 4, 13, 0, 2, 7, 8]⟩),
  (⟨12,2048,3844,1,2⟩,⟨1252,[8, 1, 7, 10, 6, 13, 14, 4, 9, 0, 2, 12, 5, 3, 11],[9, 1, 10, 13, 7, 12, 4, 2, 0, 8, 3, 14, 11, 5, 6]⟩),
  (⟨12,1024,3844,1,2⟩,⟨1252,[9, 0, 6, 11, 7, 13, 14, 5, 8, 1, 2, 12, 4, 3, 10],[1, 9, 10, 13, 12, 7, 2, 4, 8, 0, 14, 3, 11, 5, 6]⟩),
  (⟨12,512,3844,1,2⟩,⟨811,[4, 8, 6, 11, 13, 14, 12, 7, 3, 9, 2, 1, 0, 10, 5],[12, 11, 10, 8, 0, 14, 2, 7, 1, 9, 13, 3, 6, 4, 5]⟩),
  (⟨12,256,3844,1,2⟩,⟨811,[5, 9, 7, 10, 13, 14, 12, 6, 3, 8, 2, 0, 1, 11, 4],[11, 12, 10, 8, 14, 0, 7, 2, 9, 1, 3, 13, 6, 4, 5]⟩),
  (⟨12,4,3844,1,2⟩,⟨30,[3, 12, 4, 5, 0, 1, 6, 7, 2, 13, 14, 8, 9, 10, 11],[4, 5, 8, 0, 2, 3, 6, 7, 11, 12, 13, 14, 1, 9, 10]⟩)]
def path7_330 : List (Audit64.Path (Codec64.parse key7_330).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_330 : Quick64.row (Codec64.parse key7_330).rows (cert7_330.map Prod.fst) path7_330 = true := by decide
theorem pass7_330 : test key7_330 keys8 cert7_330 = true := by decide +kernel
theorem row7_330 : ready key7_330 keys8 := bundle _ _ cert7_330 path7_330 audit7_330 pass7_330
def key7_325 : Key := [0, 0, 4, 1, 0, 1, 4, 132, 1, 5, 132, 134, 0, 4, 5, 1, 7, 1, 7, 0, 10, 0, 7, 13, 0, 6, 13, 14]
def cert7_325 : List (Raw64.Move × Ticket) := [
  (⟨7,256,52,0,1⟩,⟨943,[10, 4, 5, 3, 9, 0, 1, 2, 7, 11, 12, 8, 6],[5, 6, 7, 3, 1, 2, 12, 8, 11, 4, 0, 9, 10]⟩),
  (⟨2,256,0,0,1⟩,⟨618,[0, 1, 8, 7, 12, 10, 11, 4, 5, 9, 2, 3, 6],[0, 1, 10, 11, 7, 8, 12, 3, 2, 9, 5, 6, 4]⟩),
  (⟨2,128,0,0,1⟩,⟨618,[0, 1, 7, 8, 12, 10, 11, 4, 5, 9, 2, 3, 6],[0, 1, 10, 11, 7, 8, 12, 2, 3, 9, 5, 6, 4]⟩),
  (⟨7,0,436,0,2⟩,⟨862,[3, 12, 13, 7, 8, 4, 5, 9, 0, 1, 2, 11, 10, 6],[8, 9, 10, 0, 5, 6, 13, 3, 4, 7, 12, 11, 1, 2]⟩),
  (⟨5,0,436,0,2⟩,⟨245,[10, 5, 2, 6, 3, 11, 1, 7, 8, 0, 4, 9, 12, 13],[9, 6, 2, 4, 10, 1, 3, 7, 8, 11, 0, 5, 12, 13]⟩),
  (⟨4,0,436,0,2⟩,⟨245,[10, 4, 2, 6, 3, 11, 0, 7, 8, 1, 5, 9, 12, 13],[6, 9, 2, 4, 1, 10, 3, 7, 8, 11, 0, 5, 12, 13]⟩),
  (⟨2,0,436,0,2⟩,⟨925,[11, 4, 5, 3, 9, 12, 13, 7, 8, 10, 2, 0, 1, 6],[11, 12, 10, 3, 1, 2, 13, 7, 8, 4, 9, 0, 5, 6]⟩),
  (⟨12,48,436,1,1⟩,⟨1066,[12, 4, 5, 10, 0, 1, 3, 6, 7, 8, 9, 11, 2, 13],[4, 5, 12, 6, 1, 2, 7, 8, 9, 10, 3, 11, 0, 13]⟩),
  (⟨12,260,436,1,1⟩,⟨1761,[4, 5, 7, 6, 11, 13, 9, 0, 1, 10, 8, 2, 3, 12],[7, 8, 11, 12, 0, 1, 3, 2, 10, 6, 9, 4, 13, 5]⟩),
  (⟨12,132,436,1,1⟩,⟨1761,[4, 5, 8, 6, 11, 13, 9, 0, 1, 10, 7, 2, 3, 12],[7, 8, 11, 12, 0, 1, 3, 10, 2, 6, 9, 4, 13, 5]⟩),
  (⟨8,0,436,0,2⟩,⟨862,[3, 12, 13, 8, 7, 4, 5, 9, 0, 1, 2, 11, 10, 6],[8, 9, 10, 0, 5, 6, 13, 4, 3, 7, 12, 11, 1, 2]⟩),
  (⟨12,256,436,1,2⟩,⟨915,[11, 8, 2, 9, 4, 5, 13, 14, 6, 7, 0, 1, 3, 12, 10],[10, 11, 2, 12, 4, 5, 8, 9, 1, 3, 14, 0, 13, 6, 7]⟩),
  (⟨12,128,436,1,2⟩,⟨915,[11, 7, 2, 9, 4, 5, 13, 14, 6, 8, 0, 1, 3, 12, 10],[10, 11, 2, 12, 4, 5, 8, 1, 9, 3, 14, 0, 13, 6, 7]⟩),
  (⟨12,32,436,1,2⟩,⟨2,[0, 9, 3, 12, 4, 2, 6, 5, 1, 7, 8, 13, 14, 10, 11],[0, 8, 5, 2, 4, 7, 6, 9, 10, 1, 13, 14, 3, 11, 12]⟩),
  (⟨12,16,436,1,2⟩,⟨2,[1, 9, 3, 12, 5, 2, 6, 4, 0, 7, 8, 13, 14, 10, 11],[8, 0, 5, 2, 7, 4, 6, 9, 10, 1, 13, 14, 3, 11, 12]⟩),
  (⟨12,4,436,1,2⟩,⟨795,[9, 2, 10, 3, 13, 14, 4, 5, 6, 11, 0, 1, 12, 7, 8],[10, 11, 1, 3, 6, 7, 8, 13, 14, 0, 2, 9, 12, 4, 5]⟩)]
def path7_325 : List (Audit64.Path (Codec64.parse key7_325).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_325 : Quick64.row (Codec64.parse key7_325).rows (cert7_325.map Prod.fst) path7_325 = true := by decide
theorem pass7_325 : test key7_325 keys8 cert7_325 = true := by decide +kernel
theorem row7_325 : ready key7_325 keys8 := bundle _ _ cert7_325 path7_325 audit7_325 pass7_325
def key7_485 : Key := [0, 1, 1, 0, 4, 0, 7, 0, 4, 0, 8, 0, 6, 9, 10, 1, 7, 1, 10, 1, 8, 1, 9, 138, 140, 0, 4, 5, 6]
def cert7_485 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,0⟩,⟨296,[5, 4, 8, 1, 9, 11, 0, 6, 12, 2, 3, 7, 10],[6, 3, 9, 10, 1, 0, 7, 11, 2, 4, 12, 5, 8]⟩),
  (⟨2,0,0,0,1⟩,⟨1634,[11, 8, 4, 0, 12, 13, 1, 7, 9, 3, 6, 5, 10, 2],[3, 6, 13, 9, 2, 11, 10, 7, 1, 8, 12, 0, 4, 5]⟩)]
def path7_485 : List (Audit64.Path (Codec64.parse key7_485).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_485 : Quick64.row (Codec64.parse key7_485).rows (cert7_485.map Prod.fst) path7_485 = true := by decide
theorem pass7_485 : test key7_485 keys8 cert7_485 = true := by decide +kernel
theorem row7_485 : ready key7_485 keys8 := bundle _ _ cert7_485 path7_485 audit7_485 pass7_485
def key7_919 : Key := [1, 1, 130, 0, 1, 130, 131, 0, 7, 1, 1, 130, 131, 1, 130, 131, 136, 0, 6, 10, 0, 6, 11, 12, 0, 4, 5, 8, 0, 8, 9, 0, 6, 9, 15]
def cert7_919 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨1343,[7, 10, 6, 0, 1, 4, 11, 12, 2, 8, 9, 3, 5],[3, 4, 8, 11, 5, 12, 2, 0, 9, 10, 1, 6, 7]⟩),
  (⟨5,128,0,0,0⟩,⟨1343,[6, 10, 7, 0, 1, 4, 11, 12, 2, 9, 8, 3, 5],[3, 4, 8, 11, 5, 12, 0, 2, 10, 9, 1, 6, 7]⟩),
  (⟨5,2,0,0,0⟩,⟨1223,[3, 12, 2, 5, 6, 7, 8, 9, 4, 1, 10, 0, 11],[11, 9, 2, 0, 8, 3, 4, 5, 6, 7, 10, 12, 1]⟩),
  (⟨5,1,0,0,0⟩,⟨1223,[3, 12, 2, 5, 6, 7, 8, 9, 4, 0, 10, 1, 11],[9, 11, 2, 0, 8, 3, 4, 5, 6, 7, 10, 12, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨1714,[0, 1, 5, 6, 7, 10, 12, 2, 3, 11, 13, 8, 9, 4],[0, 1, 7, 8, 13, 2, 3, 4, 11, 12, 5, 9, 6, 10]⟩)]
def path7_919 : List (Audit64.Path (Codec64.parse key7_919).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_919 : Quick64.row (Codec64.parse key7_919).rows (cert7_919.map Prod.fst) path7_919 = true := by decide
theorem pass7_919 : test key7_919 keys8 cert7_919 = true := by decide +kernel
theorem row7_919 : ready key7_919 keys8 := bundle _ _ cert7_919 path7_919 audit7_919 pass7_919
def key7_902 : Key := [1, 1, 130, 0, 1, 1, 1, 6, 0, 6, 0, 8, 10, 1, 130, 131, 133, 134, 0, 6, 7, 10, 0, 7, 11, 0, 4, 5, 0, 12, 14, 15]
def cert7_902 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨923,[7, 0, 1, 9, 12, 13, 5, 11, 2, 3, 8, 6, 4, 10],[1, 2, 8, 9, 12, 6, 11, 0, 10, 3, 13, 7, 4, 5]⟩)]
def path7_902 : List (Audit64.Path (Codec64.parse key7_902).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_902 : Quick64.row (Codec64.parse key7_902).rows (cert7_902.map Prod.fst) path7_902 = true := by decide
theorem pass7_902 : test key7_902 keys8 cert7_902 = true := by decide +kernel
theorem row7_902 : ready key7_902 keys8 := bundle _ _ cert7_902 path7_902 audit7_902 pass7_902
def key7_568 : Key := [0, 1, 4, 0, 0, 6, 0, 6, 1, 7, 131, 1, 6, 131, 0, 4, 7, 1, 0, 4, 8, 1, 13, 131, 136, 0, 11, 12, 14, 1, 8, 131, 136]
def cert7_568 : List (Raw64.Move × Ticket) := [
  (⟨10,32,0,0,0⟩,⟨1321,[8, 4, 12, 9, 1, 11, 3, 10, 6, 0, 7, 2, 5],[9, 4, 11, 6, 1, 12, 8, 10, 0, 3, 7, 5, 2]⟩),
  (⟨10,0,0,0,1⟩,⟨310,[4, 11, 13, 8, 10, 2, 1, 12, 5, 3, 6, 0, 9, 7],[11, 6, 5, 9, 0, 8, 10, 13, 3, 12, 4, 1, 7, 2]⟩)]
def path7_568 : List (Audit64.Path (Codec64.parse key7_568).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_568 : Quick64.row (Codec64.parse key7_568).rows (cert7_568.map Prod.fst) path7_568 = true := by decide
theorem pass7_568 : test key7_568 keys8 cert7_568 = true := by decide +kernel
theorem row7_568 : ready key7_568 keys8 := bundle _ _ cert7_568 path7_568 audit7_568 pass7_568
def key7_277 : Key := [0, 0, 4, 0, 1, 6, 1, 0, 5, 1, 9, 0, 6, 10, 1, 4, 133, 134, 136, 0, 4, 8, 11, 0, 5, 6, 9]
def cert7_277 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨481,[9, 0, 10, 11, 3, 2, 1, 6, 4, 8, 5, 7],[1, 6, 5, 4, 8, 10, 7, 11, 9, 0, 2, 3]⟩)]
def path7_277 : List (Audit64.Path (Codec64.parse key7_277).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_277 : Quick64.row (Codec64.parse key7_277).rows (cert7_277.map Prod.fst) path7_277 = true := by decide
theorem pass7_277 : test key7_277 keys8 cert7_277 = true := by decide +kernel
theorem row7_277 : ready key7_277 keys8 := bundle _ _ cert7_277 path7_277 audit7_277 pass7_277
def key7_730 : Key := [1, 0, 1, 5, 130, 0, 4, 6, 1, 1, 0, 0, 10, 0, 5, 9, 0, 5, 8, 12, 0, 7, 10, 11, 1, 10, 130, 132, 1, 11, 130, 132, 141]
def cert7_730 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨219,[1, 6, 7, 13, 3, 11, 12, 0, 8, 9, 10, 2, 4, 5],[7, 0, 11, 4, 12, 13, 1, 2, 8, 9, 10, 5, 6, 3]⟩)]
def path7_730 : List (Audit64.Path (Codec64.parse key7_730).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_730 : Quick64.row (Codec64.parse key7_730).rows (cert7_730.map Prod.fst) path7_730 = true := by decide
theorem pass7_730 : test key7_730 keys8 cert7_730 = true := by decide +kernel
theorem row7_730 : ready key7_730 keys8 := bundle _ _ cert7_730 path7_730 audit7_730 pass7_730
def key7_236 : Key := [0, 0, 4, 0, 0, 0, 6, 7, 0, 4, 8, 1, 7, 1, 9, 136, 1, 5, 7, 136, 137, 1, 136, 137, 138, 0, 4, 6, 13, 1, 5, 6, 136, 137, 139]
def cert7_236 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1336,[6, 1, 9, 0, 3, 7, 4, 12, 10, 5, 8, 11, 2],[3, 1, 12, 4, 6, 9, 0, 5, 10, 2, 8, 11, 7]⟩)]
def path7_236 : List (Audit64.Path (Codec64.parse key7_236).rows) := [⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_236 : Quick64.row (Codec64.parse key7_236).rows (cert7_236.map Prod.fst) path7_236 = true := by decide
theorem pass7_236 : test key7_236 keys8 cert7_236 = true := by decide +kernel
theorem row7_236 : ready key7_236 keys8 := bundle _ _ cert7_236 path7_236 audit7_236 pass7_236
def key7_744 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 0, 5, 8, 0, 5, 7, 0, 5, 6, 10, 1, 0, 4, 0, 12, 1, 13, 14, 130, 132, 133, 134, 1, 14, 130, 132, 133, 134, 141, 0, 9, 13, 16]
def cert7_744 : List (Raw64.Move × Ticket) := [
  (⟨11,256,0,0,0⟩,⟨604,[6, 7, 12, 10, 2, 3, 0, 9, 5, 11, 13, 1, 4, 8],[6, 11, 4, 5, 12, 8, 0, 1, 13, 7, 3, 9, 2, 10]⟩),
  (⟨11,0,0,0,1⟩,⟨636,[11, 10, 2, 3, 13, 1, 0, 8, 4, 12, 9, 5, 14, 6, 7],[6, 5, 2, 3, 8, 11, 13, 14, 7, 10, 1, 0, 9, 4, 12]⟩)]
def path7_744 : List (Audit64.Path (Codec64.parse key7_744).rows) := []
theorem audit7_744 : Quick64.row (Codec64.parse key7_744).rows (cert7_744.map Prod.fst) path7_744 = true := by decide
theorem pass7_744 : test key7_744 keys8 cert7_744 = true := by decide +kernel
theorem row7_744 : ready key7_744 keys8 := bundle _ _ cert7_744 path7_744 audit7_744 pass7_744
def key7_176 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 5, 7, 0, 4, 6, 10, 1, 4, 132, 133, 135, 1, 5, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_176 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨526,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_176 : List (Audit64.Path (Codec64.parse key7_176).rows) := []
theorem audit7_176 : Quick64.row (Codec64.parse key7_176).rows (cert7_176.map Prod.fst) path7_176 = true := by decide
theorem pass7_176 : test key7_176 keys8 cert7_176 = true := by decide +kernel
theorem row7_176 : ready key7_176 keys8 := bundle _ _ cert7_176 path7_176 audit7_176 pass7_176
end Joined64
