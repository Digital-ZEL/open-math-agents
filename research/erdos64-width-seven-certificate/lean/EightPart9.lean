import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_599 : Key := [1, 0, 0, 0, 4, 5, 6, 1, 1, 0, 6, 8, 0, 5, 9, 10, 0, 6, 0, 5, 1, 13, 1, 13, 140, 1, 12, 140, 141, 1, 12, 140, 141, 142]
def cert7_599 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,17,0,1⟩,⟨1528,[14, 13, 1, 12, 3, 7, 5, 9, 10, 11, 0, 2, 8, 6, 4],[10, 2, 11, 4, 14, 6, 13, 5, 12, 7, 8, 9, 3, 1, 0]⟩),
  (⟨5,8192,17,0,1⟩,⟨1528,[14, 12, 1, 13, 3, 7, 5, 9, 10, 11, 0, 2, 8, 6, 4],[10, 2, 11, 4, 14, 6, 13, 5, 12, 7, 8, 9, 1, 3, 0]⟩),
  (⟨4,1024,1,0,1⟩,⟨837,[8, 11, 9, 5, 12, 13, 6, 1, 7, 2, 4, 10, 3, 14, 0],[14, 7, 9, 12, 10, 3, 6, 8, 0, 2, 11, 1, 4, 5, 13]⟩),
  (⟨4,2048,1,0,1⟩,⟨837,[8, 10, 9, 5, 12, 13, 6, 1, 7, 2, 4, 11, 3, 14, 0],[14, 7, 9, 12, 10, 3, 6, 8, 0, 2, 1, 11, 4, 5, 13]⟩),
  (⟨0,16,0,0,1⟩,⟨730,[8, 4, 9, 1, 2, 10, 11, 5, 12, 13, 6, 3, 14, 0, 7],[13, 3, 4, 11, 1, 7, 10, 14, 0, 2, 5, 6, 8, 9, 12]⟩),
  (⟨0,32,0,0,1⟩,⟨730,[9, 5, 8, 2, 1, 12, 13, 4, 10, 11, 7, 3, 14, 0, 6],[13, 4, 3, 11, 7, 1, 14, 10, 2, 0, 8, 9, 5, 6, 12]⟩),
  (⟨14,2081,15409,1,0⟩,⟨1075,[14, 0, 10, 6, 9, 3, 11, 4, 2, 7, 8, 12, 13, 1, 5],[1, 13, 8, 5, 7, 14, 3, 9, 10, 4, 2, 6, 11, 12, 0]⟩),
  (⟨14,1057,15409,1,0⟩,⟨1075,[14, 0, 11, 6, 9, 3, 10, 4, 2, 7, 8, 12, 13, 1, 5],[1, 13, 8, 5, 7, 14, 3, 9, 10, 4, 6, 2, 11, 12, 0]⟩),
  (⟨14,8209,15409,1,0⟩,⟨1075,[14, 0, 12, 7, 8, 3, 13, 5, 1, 6, 9, 10, 11, 2, 4],[1, 8, 13, 5, 14, 7, 9, 3, 4, 10, 11, 12, 2, 6, 0]⟩),
  (⟨14,4113,15409,1,0⟩,⟨1075,[14, 0, 13, 7, 8, 3, 12, 5, 1, 6, 9, 10, 11, 2, 4],[1, 8, 13, 5, 14, 7, 9, 3, 4, 10, 11, 12, 6, 2, 0]⟩)]
def path7_599 : List (Audit64.Path (Codec64.parse key7_599).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_599 : Quick64.row (Codec64.parse key7_599).rows (cert7_599.map Prod.fst) path7_599 = true := by decide
theorem pass7_599 : test key7_599 keys8 cert7_599 = true := by decide +kernel
theorem row7_599 : ready key7_599 keys8 := bundle _ _ cert7_599 path7_599 audit7_599 pass7_599
def key7_781 : Key := [1, 1, 0, 0, 4, 0, 5, 7, 0, 6, 0, 6, 9, 1, 1, 9, 1, 10, 138, 0, 7, 8, 0, 6, 11, 14]
def cert7_781 : List (Raw64.Move × Ticket) := [
  (⟨7,768,3,0,0⟩,⟨1008,[2, 8, 9, 0, 1, 11, 3, 4, 10, 5, 6, 7],[3, 4, 0, 6, 7, 9, 10, 11, 1, 2, 8, 5]⟩),
  (⟨7,256,3,0,1⟩,⟨239,[7, 3, 4, 12, 8, 5, 9, 11, 10, 2, 0, 1, 6],[10, 11, 9, 1, 2, 5, 12, 0, 4, 6, 8, 7, 3]⟩),
  (⟨7,512,3,0,1⟩,⟨239,[7, 3, 4, 12, 9, 6, 8, 11, 10, 2, 0, 1, 5],[10, 11, 9, 1, 2, 12, 5, 0, 6, 4, 8, 7, 3]⟩),
  (⟨1,128,1,0,1⟩,⟨236,[11, 5, 6, 7, 4, 10, 3, 12, 2, 1, 8, 9, 0],[12, 9, 8, 6, 4, 1, 2, 3, 10, 11, 5, 0, 7]⟩),
  (⟨0,128,0,0,1⟩,⟨140,[4, 0, 10, 7, 3, 1, 5, 6, 8, 9, 12, 11, 2],[1, 5, 12, 4, 0, 6, 7, 3, 8, 9, 2, 11, 10]⟩),
  (⟨12,896,899,1,0⟩,⟨1686,[0, 1, 2, 11, 7, 8, 9, 12, 3, 4, 5, 6, 10],[0, 1, 2, 8, 9, 10, 11, 4, 5, 6, 12, 3, 7]⟩),
  (⟨12,131,899,1,0⟩,⟨1686,[8, 9, 10, 11, 7, 0, 1, 12, 5, 6, 3, 4, 2],[5, 6, 12, 10, 11, 8, 9, 4, 0, 1, 2, 3, 7]⟩),
  (⟨7,0,899,0,2⟩,⟨1804,[0, 1, 8, 9, 2, 10, 12, 13, 11, 3, 4, 5, 6, 7],[0, 1, 4, 9, 10, 11, 12, 13, 2, 3, 5, 8, 6, 7]⟩),
  (⟨1,0,899,0,2⟩,⟨1749,[8, 9, 12, 13, 11, 3, 10, 4, 2, 1, 5, 6, 7, 0],[13, 9, 8, 5, 7, 10, 11, 12, 0, 1, 6, 4, 2, 3]⟩),
  (⟨0,0,899,0,2⟩,⟨1749,[8, 9, 12, 13, 11, 4, 10, 3, 2, 0, 5, 6, 7, 1],[9, 13, 8, 7, 5, 10, 11, 12, 0, 1, 6, 4, 2, 3]⟩),
  (⟨12,768,899,1,1⟩,⟨462,[3, 4, 5, 6, 0, 1, 13, 8, 9, 12, 10, 11, 2, 7],[4, 5, 12, 0, 1, 2, 3, 13, 7, 8, 10, 11, 9, 6]⟩),
  (⟨12,640,899,1,1⟩,⟨1155,[8, 12, 6, 0, 1, 3, 4, 7, 2, 5, 9, 13, 11, 10],[3, 4, 8, 5, 6, 9, 2, 7, 0, 10, 13, 12, 1, 11]⟩),
  (⟨12,384,899,1,1⟩,⟨1155,[9, 12, 5, 0, 1, 3, 4, 7, 2, 6, 8, 13, 11, 10],[3, 4, 8, 5, 6, 2, 9, 7, 10, 0, 13, 12, 1, 11]⟩),
  (⟨12,130,899,1,1⟩,⟨1155,[0, 12, 4, 8, 9, 5, 6, 7, 10, 3, 1, 13, 11, 2],[0, 10, 13, 9, 2, 5, 6, 7, 3, 4, 8, 12, 1, 11]⟩),
  (⟨12,129,899,1,1⟩,⟨1155,[1, 12, 3, 8, 9, 5, 6, 7, 10, 4, 0, 13, 11, 2],[10, 0, 13, 2, 9, 5, 6, 7, 3, 4, 8, 12, 1, 11]⟩),
  (⟨12,3,899,1,1⟩,⟨462,[5, 6, 3, 4, 8, 9, 13, 0, 1, 12, 2, 11, 10, 7],[7, 8, 10, 2, 3, 0, 1, 13, 4, 5, 12, 11, 9, 6]⟩),
  (⟨9,0,899,0,2⟩,⟨1749,[0, 1, 12, 13, 11, 5, 2, 6, 10, 9, 3, 4, 7, 8],[0, 1, 6, 10, 11, 5, 7, 12, 13, 9, 8, 4, 2, 3]⟩),
  (⟨8,0,899,0,2⟩,⟨1749,[0, 1, 12, 13, 11, 6, 2, 5, 10, 8, 3, 4, 7, 9],[0, 1, 6, 10, 11, 7, 5, 12, 9, 13, 8, 4, 2, 3]⟩),
  (⟨12,512,899,1,2⟩,⟨417,[10, 11, 6, 3, 4, 12, 0, 1, 7, 13, 14, 9, 2, 8, 5],[6, 7, 12, 3, 4, 14, 2, 8, 13, 11, 0, 1, 5, 9, 10]⟩),
  (⟨12,256,899,1,2⟩,⟨417,[10, 11, 5, 3, 4, 12, 0, 1, 7, 13, 14, 8, 2, 9, 6],[6, 7, 12, 3, 4, 2, 14, 8, 11, 13, 0, 1, 5, 9, 10]⟩),
  (⟨12,128,899,1,2⟩,⟨1390,[7, 12, 11, 3, 4, 5, 6, 13, 14, 0, 1, 8, 9, 2, 10],[9, 10, 13, 3, 4, 5, 6, 0, 11, 12, 14, 2, 1, 7, 8]⟩),
  (⟨12,2,899,1,2⟩,⟨417,[2, 11, 4, 5, 6, 12, 8, 9, 7, 13, 14, 1, 10, 0, 3],[13, 11, 0, 14, 2, 3, 4, 8, 6, 7, 12, 1, 5, 9, 10]⟩),
  (⟨12,1,899,1,2⟩,⟨417,[2, 11, 3, 5, 6, 12, 8, 9, 7, 13, 14, 0, 10, 1, 4],[11, 13, 0, 2, 14, 3, 4, 8, 6, 7, 12, 1, 5, 9, 10]⟩)]
def path7_781 : List (Audit64.Path (Codec64.parse key7_781).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_781 : Quick64.row (Codec64.parse key7_781).rows (cert7_781.map Prod.fst) path7_781 = true := by decide
theorem pass7_781 : test key7_781 keys8 cert7_781 = true := by decide +kernel
theorem row7_781 : ready key7_781 keys8 := bundle _ _ cert7_781 path7_781 audit7_781 pass7_781
def key7_327 : Key := [0, 0, 4, 1, 0, 1, 5, 132, 1, 4, 132, 134, 0, 4, 5, 1, 7, 1, 7, 0, 10, 0, 7, 13, 0, 6, 13, 14]
def cert7_327 : List (Raw64.Move × Ticket) := [
  (⟨7,256,52,0,1⟩,⟨944,[10, 4, 5, 3, 9, 0, 1, 2, 7, 11, 12, 8, 6],[5, 6, 7, 3, 1, 2, 12, 8, 11, 4, 0, 9, 10]⟩),
  (⟨2,256,0,0,1⟩,⟨619,[0, 1, 8, 7, 12, 10, 11, 4, 5, 9, 2, 3, 6],[0, 1, 10, 11, 7, 8, 12, 3, 2, 9, 5, 6, 4]⟩),
  (⟨2,128,0,0,1⟩,⟨619,[0, 1, 7, 8, 12, 10, 11, 4, 5, 9, 2, 3, 6],[0, 1, 10, 11, 7, 8, 12, 2, 3, 9, 5, 6, 4]⟩),
  (⟨7,0,436,0,2⟩,⟨863,[3, 12, 13, 7, 8, 4, 5, 9, 0, 1, 2, 11, 10, 6],[8, 9, 10, 0, 5, 6, 13, 3, 4, 7, 12, 11, 1, 2]⟩),
  (⟨5,0,436,0,2⟩,⟨245,[10, 5, 2, 6, 3, 11, 0, 7, 8, 1, 4, 9, 12, 13],[6, 9, 2, 4, 10, 1, 3, 7, 8, 11, 0, 5, 12, 13]⟩),
  (⟨4,0,436,0,2⟩,⟨245,[10, 4, 2, 6, 3, 11, 1, 7, 8, 0, 5, 9, 12, 13],[9, 6, 2, 4, 1, 10, 3, 7, 8, 11, 0, 5, 12, 13]⟩),
  (⟨2,0,436,0,2⟩,⟨926,[11, 4, 5, 3, 9, 12, 13, 7, 8, 10, 2, 0, 1, 6],[11, 12, 10, 3, 1, 2, 13, 7, 8, 4, 9, 0, 5, 6]⟩),
  (⟨12,48,436,1,1⟩,⟨1067,[12, 4, 5, 10, 0, 1, 3, 6, 7, 8, 9, 11, 2, 13],[4, 5, 12, 6, 1, 2, 7, 8, 9, 10, 3, 11, 0, 13]⟩),
  (⟨12,260,436,1,1⟩,⟨1762,[4, 5, 7, 6, 11, 13, 9, 0, 1, 10, 8, 2, 3, 12],[7, 8, 11, 12, 0, 1, 3, 2, 10, 6, 9, 4, 13, 5]⟩),
  (⟨12,132,436,1,1⟩,⟨1762,[4, 5, 8, 6, 11, 13, 9, 0, 1, 10, 7, 2, 3, 12],[7, 8, 11, 12, 0, 1, 3, 10, 2, 6, 9, 4, 13, 5]⟩),
  (⟨8,0,436,0,2⟩,⟨863,[3, 12, 13, 8, 7, 4, 5, 9, 0, 1, 2, 11, 10, 6],[8, 9, 10, 0, 5, 6, 13, 4, 3, 7, 12, 11, 1, 2]⟩),
  (⟨12,256,436,1,2⟩,⟨916,[11, 8, 2, 9, 4, 5, 13, 14, 6, 7, 0, 1, 3, 12, 10],[10, 11, 2, 12, 4, 5, 8, 9, 1, 3, 14, 0, 13, 6, 7]⟩),
  (⟨12,128,436,1,2⟩,⟨916,[11, 7, 2, 9, 4, 5, 13, 14, 6, 8, 0, 1, 3, 12, 10],[10, 11, 2, 12, 4, 5, 8, 1, 9, 3, 14, 0, 13, 6, 7]⟩),
  (⟨12,32,436,1,2⟩,⟨2,[1, 9, 3, 12, 4, 2, 6, 5, 0, 7, 8, 13, 14, 10, 11],[8, 0, 5, 2, 4, 7, 6, 9, 10, 1, 13, 14, 3, 11, 12]⟩),
  (⟨12,16,436,1,2⟩,⟨2,[0, 9, 3, 12, 5, 2, 6, 4, 1, 7, 8, 13, 14, 10, 11],[0, 8, 5, 2, 7, 4, 6, 9, 10, 1, 13, 14, 3, 11, 12]⟩),
  (⟨12,4,436,1,2⟩,⟨796,[9, 2, 10, 3, 13, 14, 4, 5, 6, 11, 0, 1, 12, 7, 8],[10, 11, 1, 3, 6, 7, 8, 13, 14, 0, 2, 9, 12, 4, 5]⟩)]
def path7_327 : List (Audit64.Path (Codec64.parse key7_327).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_327 : Quick64.row (Codec64.parse key7_327).rows (cert7_327.map Prod.fst) path7_327 = true := by decide
theorem pass7_327 : test key7_327 keys8 cert7_327 = true := by decide +kernel
theorem row7_327 : ready key7_327 keys8 := bundle _ _ cert7_327 path7_327 audit7_327 pass7_327
def key7_486 : Key := [0, 1, 1, 0, 4, 0, 7, 1, 0, 9, 0, 6, 10, 0, 4, 5, 10, 0, 6, 7, 11, 1, 8, 131, 1, 8, 131, 140, 1, 4, 131, 140, 141]
def cert7_486 : List (Raw64.Move × Ticket) := [
  (⟨2,4096,0,0,0⟩,⟨985,[2, 10, 11, 12, 4, 6, 7, 9, 3, 8, 0, 1, 5],[10, 11, 0, 8, 4, 12, 5, 6, 9, 7, 1, 2, 3]⟩),
  (⟨2,2,0,0,0⟩,⟨123,[9, 4, 7, 5, 10, 11, 2, 12, 1, 3, 6, 0, 8],[11, 8, 6, 9, 1, 3, 10, 2, 12, 0, 4, 5, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨828,[2, 1, 8, 0, 9, 3, 10, 11, 12, 6, 7, 5, 4, 13],[3, 1, 0, 5, 12, 11, 9, 10, 2, 4, 6, 7, 8, 13]⟩)]
def path7_486 : List (Audit64.Path (Codec64.parse key7_486).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_486 : Quick64.row (Codec64.parse key7_486).rows (cert7_486.map Prod.fst) path7_486 = true := by decide
theorem pass7_486 : test key7_486 keys8 cert7_486 = true := by decide +kernel
theorem row7_486 : ready key7_486 keys8 := bundle _ _ cert7_486 path7_486 audit7_486 pass7_486
def key7_920 : Key := [1, 1, 130, 0, 1, 130, 131, 0, 7, 1, 1, 130, 131, 1, 130, 131, 136, 0, 6, 11, 0, 6, 10, 12, 0, 4, 5, 8, 0, 8, 9, 0, 6, 9, 15]
def cert7_920 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨1343,[7, 10, 6, 0, 1, 4, 11, 12, 2, 9, 8, 3, 5],[3, 4, 8, 11, 5, 12, 2, 0, 10, 9, 1, 6, 7]⟩),
  (⟨5,128,0,0,0⟩,⟨1343,[6, 10, 7, 0, 1, 4, 11, 12, 2, 8, 9, 3, 5],[3, 4, 8, 11, 5, 12, 0, 2, 9, 10, 1, 6, 7]⟩),
  (⟨5,2,0,0,0⟩,⟨1224,[3, 12, 2, 5, 6, 7, 8, 9, 4, 1, 10, 0, 11],[11, 9, 2, 0, 8, 3, 4, 5, 6, 7, 10, 12, 1]⟩),
  (⟨5,1,0,0,0⟩,⟨1224,[3, 12, 2, 5, 6, 7, 8, 9, 4, 0, 10, 1, 11],[9, 11, 2, 0, 8, 3, 4, 5, 6, 7, 10, 12, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨1715,[0, 1, 5, 6, 7, 10, 12, 2, 3, 11, 13, 8, 9, 4],[0, 1, 7, 8, 13, 2, 3, 4, 11, 12, 5, 9, 6, 10]⟩)]
def path7_920 : List (Audit64.Path (Codec64.parse key7_920).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_920 : Quick64.row (Codec64.parse key7_920).rows (cert7_920.map Prod.fst) path7_920 = true := by decide
theorem pass7_920 : test key7_920 keys8 cert7_920 = true := by decide +kernel
theorem row7_920 : ready key7_920 keys8 := bundle _ _ cert7_920 path7_920 audit7_920 pass7_920
def key7_924 : Key := [1, 1, 130, 0, 4, 5, 1, 0, 6, 0, 8, 0, 7, 9, 1, 0, 0, 7, 11, 12, 1, 12, 130, 131, 133, 1, 8, 130, 131, 140, 0, 9, 10, 12]
def cert7_924 : List (Raw64.Move × Ticket) := [
  (⟨3,128,0,0,0⟩,⟨1356,[7, 3, 2, 9, 8, 4, 6, 5, 11, 0, 1, 12, 10],[9, 10, 2, 1, 5, 7, 6, 0, 4, 3, 12, 8, 11]⟩),
  (⟨3,0,0,0,1⟩,⟨1284,[7, 3, 10, 8, 4, 13, 12, 0, 1, 9, 11, 5, 6, 2],[7, 8, 13, 1, 4, 11, 12, 0, 3, 9, 2, 10, 6, 5]⟩)]
def path7_924 : List (Audit64.Path (Codec64.parse key7_924).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_924 : Quick64.row (Codec64.parse key7_924).rows (cert7_924.map Prod.fst) path7_924 = true := by decide
theorem pass7_924 : test key7_924 keys8 cert7_924 = true := by decide +kernel
theorem row7_924 : ready key7_924 keys8 := bundle _ _ cert7_924 path7_924 audit7_924 pass7_924
def key7_571 : Key := [0, 1, 4, 0, 4, 0, 0, 6, 7, 1, 7, 0, 6, 0, 8, 0, 4, 7, 1, 11, 12, 1, 11, 1, 10, 131, 139, 1, 10, 131, 139, 141]
def cert7_571 : List (Raw64.Move × Ticket) := [
  (⟨9,1024,0,0,0⟩,⟨86,[2, 8, 4, 6, 1, 5, 10, 3, 7, 9, 11, 12, 0],[12, 4, 0, 7, 2, 5, 3, 8, 1, 9, 6, 10, 11]⟩),
  (⟨9,0,0,0,1⟩,⟨1703,[11, 12, 7, 10, 5, 8, 1, 9, 2, 4, 13, 3, 6, 0],[13, 6, 8, 11, 9, 4, 12, 2, 5, 7, 3, 0, 1, 10]⟩)]
def path7_571 : List (Audit64.Path (Codec64.parse key7_571).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_571 : Quick64.row (Codec64.parse key7_571).rows (cert7_571.map Prod.fst) path7_571 = true := by decide
theorem pass7_571 : test key7_571 keys8 cert7_571 = true := by decide +kernel
theorem row7_571 : ready key7_571 keys8 := bundle _ _ cert7_571 path7_571 audit7_571 pass7_571
def key7_279 : Key := [0, 0, 4, 0, 4, 0, 0, 0, 5, 8, 0, 6, 8, 9, 1, 4, 1, 7, 1, 7, 1, 7, 8, 137, 1, 5, 137, 140, 1, 6, 137, 140, 141]
def cert7_279 : List (Raw64.Move × Ticket) := [
  (⟨10,512,0,0,0⟩,⟨82,[1, 2, 10, 9, 11, 12, 0, 7, 8, 5, 6, 4, 3],[6, 0, 1, 12, 11, 9, 10, 7, 8, 3, 2, 4, 5]⟩),
  (⟨10,256,0,0,0⟩,⟨82,[1, 2, 10, 8, 11, 12, 0, 7, 9, 5, 6, 4, 3],[6, 0, 1, 12, 11, 9, 10, 7, 3, 8, 2, 4, 5]⟩),
  (⟨10,0,0,0,1⟩,⟨1580,[8, 9, 7, 0, 11, 12, 13, 10, 1, 2, 3, 5, 6, 4],[3, 8, 9, 10, 13, 11, 12, 2, 0, 1, 7, 4, 5, 6]⟩)]
def path7_279 : List (Audit64.Path (Codec64.parse key7_279).rows) := []
theorem audit7_279 : Quick64.row (Codec64.parse key7_279).rows (cert7_279.map Prod.fst) path7_279 = true := by decide
theorem pass7_279 : test key7_279 keys8 cert7_279 = true := by decide +kernel
theorem row7_279 : ready key7_279 keys8 := bundle _ _ cert7_279 path7_279 audit7_279 pass7_279
def key7_731 : Key := [1, 0, 1, 5, 130, 0, 4, 6, 1, 1, 0, 0, 10, 0, 5, 9, 0, 5, 8, 12, 0, 7, 10, 11, 1, 11, 130, 132, 1, 10, 130, 132, 141]
def cert7_731 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨220,[1, 6, 7, 13, 3, 11, 12, 0, 8, 9, 10, 2, 4, 5],[7, 0, 11, 4, 12, 13, 1, 2, 8, 9, 10, 5, 6, 3]⟩)]
def path7_731 : List (Audit64.Path (Codec64.parse key7_731).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_731 : Quick64.row (Codec64.parse key7_731).rows (cert7_731.map Prod.fst) path7_731 = true := by decide
theorem pass7_731 : test key7_731 keys8 cert7_731 = true := by decide +kernel
theorem row7_731 : ready key7_731 keys8 := bundle _ _ cert7_731 path7_731 audit7_731 pass7_731
def key7_237 : Key := [0, 0, 4, 0, 0, 0, 7, 1, 5, 0, 5, 6, 0, 7, 8, 10, 1, 6, 135, 1, 6, 135, 138, 1, 4, 7, 135, 138, 139, 1, 4, 8, 135, 138, 139]
def cert7_237 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨123,[7, 2, 3, 12, 8, 9, 4, 5, 11, 6, 10, 1, 0],[12, 11, 1, 2, 6, 7, 9, 0, 4, 5, 10, 8, 3]⟩)]
def path7_237 : List (Audit64.Path (Codec64.parse key7_237).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_237 : Quick64.row (Codec64.parse key7_237).rows (cert7_237.map Prod.fst) path7_237 = true := by decide
theorem pass7_237 : test key7_237 keys8 cert7_237 = true := by decide +kernel
theorem row7_237 : ready key7_237 keys8 := bundle _ _ cert7_237 path7_237 audit7_237 pass7_237
def key7_753 : Key := [1, 0, 4, 0, 5, 0, 0, 5, 7, 0, 8, 0, 9, 0, 9, 10, 1, 6, 10, 1, 6, 11, 138, 1, 7, 138, 139, 1, 7, 138, 139, 140]
def cert7_753 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨945,[5, 10, 11, 4, 6, 9, 0, 7, 3, 8, 2, 1, 12],[6, 11, 10, 8, 3, 0, 4, 7, 9, 5, 1, 2, 12]⟩)]
def path7_753 : List (Audit64.Path (Codec64.parse key7_753).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_753 : Quick64.row (Codec64.parse key7_753).rows (cert7_753.map Prod.fst) path7_753 = true := by decide
theorem pass7_753 : test key7_753 keys8 cert7_753 = true := by decide +kernel
theorem row7_753 : ready key7_753 keys8 := bundle _ _ cert7_753 path7_753 audit7_753 pass7_753
def key7_177 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 5, 7, 0, 4, 6, 10, 1, 5, 132, 133, 135, 1, 4, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_177 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨528,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_177 : List (Audit64.Path (Codec64.parse key7_177).rows) := []
theorem audit7_177 : Quick64.row (Codec64.parse key7_177).rows (cert7_177.map Prod.fst) path7_177 = true := by decide
theorem pass7_177 : test key7_177 keys8 cert7_177 = true := by decide +kernel
theorem row7_177 : ready key7_177 keys8 := bundle _ _ cert7_177 path7_177 audit7_177 pass7_177
end Joined64
