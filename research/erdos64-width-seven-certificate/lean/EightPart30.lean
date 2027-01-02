import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_476 : Key := [0, 1, 1, 0, 0, 7, 0, 7, 1, 0, 4, 5, 6, 1, 9, 136, 1, 9, 136, 138, 1, 8, 136, 138, 139, 1, 8, 136, 138, 139, 140, 0, 4, 7, 0, 4, 10, 16]
def cert7_476 : List (Raw64.Move × Ticket) := [
  (⟨1,68,0,0,0⟩,⟨1274,[6, 0, 2, 13, 1, 7, 4, 5, 3, 12, 8, 9, 10, 11],[1, 4, 2, 8, 6, 7, 0, 5, 10, 11, 12, 13, 9, 3]⟩),
  (⟨2,64,2,0,1⟩,⟨75,[4, 5, 2, 6, 12, 0, 7, 14, 8, 9, 10, 11, 13, 1, 3],[5, 13, 2, 14, 0, 1, 3, 6, 8, 9, 10, 11, 4, 12, 7]⟩),
  (⟨1,4,0,0,1⟩,⟨1827,[8, 9, 10, 11, 12, 4, 5, 7, 14, 13, 6, 3, 2, 1, 0],[14, 13, 12, 11, 5, 6, 10, 7, 0, 1, 2, 3, 4, 9, 8]⟩),
  (⟨1,64,0,0,1⟩,⟨1168,[6, 3, 13, 4, 5, 7, 14, 2, 1, 0, 8, 9, 10, 11, 12],[9, 8, 7, 1, 3, 4, 0, 5, 10, 11, 12, 13, 14, 2, 6]⟩)]
def path7_476 : List (Audit64.Path (Codec64.parse key7_476).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_476 : Quick64.row (Codec64.parse key7_476).rows (cert7_476.map Prod.fst) path7_476 = true := by decide
theorem pass7_476 : test key7_476 keys8 cert7_476 = true := by decide +kernel
theorem row7_476 : ready key7_476 keys8 := bundle _ _ cert7_476 path7_476 audit7_476 pass7_476
def key7_163 : Key := [0, 0, 1, 1, 4, 132, 1, 4, 132, 133, 1, 5, 132, 133, 134, 0, 4, 6, 0, 1, 1, 0, 5, 10, 0, 5, 11, 14, 0, 11, 12, 13, 1, 11, 132, 133, 134, 135]
def cert7_163 : List (Raw64.Move × Ticket) := [
  (⟨5,256,28,0,1⟩,⟨1479,[9, 8, 11, 12, 2, 5, 3, 4, 14, 0, 6, 13, 7, 10, 1],[9, 14, 4, 6, 7, 5, 10, 12, 1, 0, 13, 2, 3, 11, 8]⟩),
  (⟨5,512,28,0,1⟩,⟨1479,[8, 9, 11, 12, 2, 5, 3, 4, 14, 0, 6, 13, 7, 10, 1],[9, 14, 4, 6, 7, 5, 10, 12, 0, 1, 13, 2, 3, 11, 8]⟩),
  (⟨8,512,60,0,1⟩,⟨726,[1, 9, 7, 11, 14, 13, 5, 10, 2, 3, 4, 12, 0, 6, 8],[12, 0, 8, 9, 10, 6, 13, 2, 14, 1, 7, 3, 11, 5, 4]⟩)]
def path7_163 : List (Audit64.Path (Codec64.parse key7_163).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_163 : Quick64.row (Codec64.parse key7_163).rows (cert7_163.map Prod.fst) path7_163 = true := by decide
theorem pass7_163 : test key7_163 keys8 cert7_163 = true := by decide +kernel
theorem row7_163 : ready key7_163 keys8 := bundle _ _ cert7_163 path7_163 audit7_163 pass7_163
def key7_493 : Key := [0, 1, 1, 0, 5, 0, 4, 7, 0, 4, 6, 1, 1, 4, 0, 0, 7, 8, 12, 1, 12, 131, 137, 0, 9, 10, 12]
def cert7_493 : List (Raw64.Move × Ticket) := [
  (⟨7,0,1222,0,2⟩,⟨868,[3, 12, 13, 7, 0, 10, 8, 11, 2, 6, 1, 9, 5, 4],[4, 10, 8, 0, 13, 12, 9, 3, 6, 11, 5, 7, 1, 2]⟩),
  (⟨6,0,1222,0,2⟩,⟨1338,[7, 5, 10, 8, 6, 4, 1, 12, 13, 3, 0, 9, 11, 2],[10, 6, 13, 9, 5, 1, 4, 0, 3, 11, 2, 12, 7, 8]⟩),
  (⟨2,0,1222,0,2⟩,⟨1338,[10, 11, 7, 0, 2, 9, 1, 12, 13, 3, 8, 4, 5, 6],[3, 6, 4, 9, 11, 12, 13, 2, 10, 5, 0, 1, 7, 8]⟩),
  (⟨1,0,1222,0,2⟩,⟨1487,[12, 13, 5, 11, 1, 4, 9, 2, 6, 0, 8, 3, 7, 10],[9, 4, 7, 11, 5, 2, 8, 12, 10, 6, 13, 3, 0, 1]⟩),
  (⟨12,1088,1222,1,1⟩,⟨1332,[2, 11, 10, 9, 1, 12, 13, 0, 8, 4, 3, 6, 7, 5],[7, 4, 0, 10, 9, 13, 11, 12, 8, 3, 2, 1, 5, 6]⟩),
  (⟨12,132,1222,1,1⟩,⟨1332,[6, 5, 7, 4, 1, 12, 13, 8, 0, 9, 3, 2, 10, 11],[8, 4, 11, 10, 3, 1, 0, 2, 7, 9, 12, 13, 5, 6]⟩),
  (⟨12,68,1222,1,1⟩,⟨654,[5, 11, 7, 10, 2, 6, 13, 1, 3, 0, 8, 4, 9, 12],[9, 7, 4, 8, 11, 0, 5, 2, 10, 12, 3, 1, 13, 6]⟩),
  (⟨12,1026,1222,1,1⟩,⟨866,[9, 13, 10, 8, 1, 6, 7, 3, 12, 2, 5, 11, 0, 4],[12, 4, 9, 7, 13, 10, 5, 6, 3, 0, 2, 11, 8, 1]⟩),
  (⟨12,130,1222,1,1⟩,⟨866,[4, 13, 7, 0, 1, 2, 10, 3, 12, 6, 11, 5, 8, 9],[3, 4, 5, 7, 0, 11, 9, 2, 12, 13, 6, 10, 8, 1]⟩),
  (⟨10,0,1222,0,2⟩,⟨868,[3, 12, 13, 10, 8, 7, 0, 5, 6, 2, 1, 4, 11, 9],[6, 10, 9, 0, 11, 7, 8, 5, 4, 13, 3, 12, 1, 2]⟩),
  (⟨12,1024,1222,1,2⟩,⟨1252,[6, 9, 8, 7, 0, 13, 14, 5, 2, 4, 1, 12, 11, 3, 10],[4, 10, 8, 13, 9, 7, 0, 3, 2, 1, 14, 12, 11, 5, 6]⟩),
  (⟨12,128,1222,1,2⟩,⟨1252,[2, 4, 0, 10, 8, 13, 14, 11, 6, 9, 1, 12, 5, 3, 7],[2, 10, 0, 13, 1, 12, 8, 14, 4, 9, 3, 7, 11, 5, 6]⟩),
  (⟨12,64,1222,1,2⟩,⟨811,[11, 2, 8, 7, 13, 14, 12, 0, 3, 6, 1, 4, 9, 10, 5],[7, 10, 1, 8, 11, 14, 9, 3, 2, 12, 13, 0, 6, 4, 5]⟩),
  (⟨12,4,1222,1,2⟩,⟨811,[5, 6, 0, 10, 13, 14, 12, 8, 3, 2, 1, 9, 4, 7, 11],[2, 10, 9, 8, 12, 0, 1, 13, 7, 11, 3, 14, 6, 4, 5]⟩),
  (⟨12,2,1222,1,2⟩,⟨28,[3, 12, 5, 11, 4, 9, 0, 8, 1, 13, 14, 2, 6, 7, 10],[6, 8, 11, 0, 4, 2, 12, 13, 7, 5, 14, 3, 1, 9, 10]⟩)]
def path7_493 : List (Audit64.Path (Codec64.parse key7_493).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_493 : Quick64.row (Codec64.parse key7_493).rows (cert7_493.map Prod.fst) path7_493 = true := by decide
theorem pass7_493 : test key7_493 keys8 cert7_493 = true := by decide +kernel
theorem row7_493 : ready key7_493 keys8 := bundle _ _ cert7_493 path7_493 audit7_493 pass7_493
def key7_371 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 0, 6, 7, 0, 8, 9, 0, 5, 9, 1, 12, 0, 5, 10, 11, 1, 4, 9, 1, 4]
def cert7_371 : List (Raw64.Move × Ticket) := [
  (⟨11,4096,0,0,0⟩,⟨86,[10, 5, 1, 6, 4, 9, 12, 8, 0, 11, 2, 3, 7],[8, 2, 10, 11, 4, 1, 3, 12, 7, 5, 0, 9, 6]⟩),
  (⟨11,8,0,0,0⟩,⟨1529,[9, 4, 10, 2, 1, 0, 5, 11, 7, 6, 8, 3, 12],[5, 4, 3, 11, 1, 6, 9, 8, 10, 0, 2, 7, 12]⟩),
  (⟨11,4,0,0,0⟩,⟨1529,[9, 4, 10, 3, 1, 0, 5, 11, 7, 6, 8, 2, 12],[5, 4, 11, 3, 1, 6, 9, 8, 10, 0, 2, 7, 12]⟩),
  (⟨11,0,0,0,1⟩,⟨1703,[2, 3, 0, 12, 9, 5, 4, 11, 10, 1, 13, 8, 6, 7],[2, 9, 0, 1, 6, 5, 12, 13, 11, 4, 8, 7, 3, 10]⟩)]
def path7_371 : List (Audit64.Path (Codec64.parse key7_371).rows) := [⟨⟨11,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_371 : Quick64.row (Codec64.parse key7_371).rows (cert7_371.map Prod.fst) path7_371 = true := by decide
theorem pass7_371 : test key7_371 keys8 cert7_371 = true := by decide +kernel
theorem row7_371 : ready key7_371 keys8 := bundle _ _ cert7_371 path7_371 audit7_371 pass7_371
def key7_804 : Key := [1, 1, 0, 1, 6, 1, 133, 1, 0, 6, 8, 1, 0, 9, 11, 0, 4, 0, 11, 13, 0, 5, 10, 14, 0, 6, 12, 13]
def cert7_804 : List (Raw64.Move × Ticket) := [
  (⟨7,8,0,0,0⟩,⟨488,[12, 8, 11, 4, 1, 9, 6, 10, 7, 5, 0, 2, 3],[10, 4, 11, 12, 3, 9, 6, 8, 1, 5, 7, 2, 0]⟩),
  (⟨7,0,0,0,1⟩,⟨67,[7, 2, 11, 13, 10, 0, 3, 4, 5, 8, 12, 6, 1, 9],[5, 12, 1, 6, 7, 8, 11, 0, 9, 13, 4, 2, 10, 3]⟩)]
def path7_804 : List (Audit64.Path (Codec64.parse key7_804).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_804 : Quick64.row (Codec64.parse key7_804).rows (cert7_804.map Prod.fst) path7_804 = true := by decide
theorem pass7_804 : test key7_804 keys8 cert7_804 = true := by decide +kernel
theorem row7_804 : ready key7_804 keys8 := bundle _ _ cert7_804 path7_804 audit7_804 pass7_804
def key7_705 : Key := [1, 0, 1, 0, 5, 0, 1, 132, 0, 5, 9, 0, 4, 7, 0, 6, 10, 1, 7, 8, 132, 0, 8, 11, 12, 1, 8, 1, 5, 132]
def cert7_705 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨882,[10, 13, 12, 5, 2, 4, 6, 7, 9, 1, 11, 3, 8, 0],[13, 9, 4, 11, 5, 3, 6, 7, 12, 8, 0, 10, 2, 1]⟩)]
def path7_705 : List (Audit64.Path (Codec64.parse key7_705).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_705 : Quick64.row (Codec64.parse key7_705).rows (cert7_705.map Prod.fst) path7_705 = true := by decide
theorem pass7_705 : test key7_705 keys8 cert7_705 = true := by decide +kernel
theorem row7_705 : ready key7_705 keys8 := bundle _ _ cert7_705 path7_705 audit7_705 pass7_705
def key7_413 : Key := [0, 1, 0, 0, 6, 0, 6, 7, 1, 0, 4, 9, 1, 135, 0, 8, 10, 11, 0, 4, 5, 7, 1, 4, 6]
def cert7_413 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨539,[2, 3, 4, 5, 9, 10, 6, 7, 0, 8, 1, 11],[8, 10, 0, 1, 2, 3, 6, 7, 9, 4, 5, 11]⟩)]
def path7_413 : List (Audit64.Path (Codec64.parse key7_413).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_413 : Quick64.row (Codec64.parse key7_413).rows (cert7_413.map Prod.fst) path7_413 = true := by decide
theorem pass7_413 : test key7_413 keys8 cert7_413 = true := by decide +kernel
theorem row7_413 : ready key7_413 keys8 := bundle _ _ cert7_413 path7_413 audit7_413 pass7_413
def key7_132 : Key := [0, 0, 1, 0, 5, 6, 0, 4, 1, 8, 0, 0, 5, 10, 1, 4, 135, 1, 4, 135, 138, 1, 5, 1, 7, 10, 135, 138, 139, 0, 8, 10, 11]
def cert7_132 : List (Raw64.Move × Ticket) := [
  (⟨11,4,0,0,0⟩,⟨1318,[5, 3, 2, 0, 11, 12, 8, 9, 4, 10, 1, 6, 7],[3, 10, 2, 1, 8, 0, 11, 12, 6, 7, 9, 4, 5]⟩),
  (⟨11,0,0,0,1⟩,⟨1558,[5, 2, 3, 8, 9, 0, 10, 13, 1, 11, 4, 6, 7, 12],[5, 8, 1, 2, 10, 0, 11, 12, 3, 4, 6, 9, 13, 7]⟩)]
def path7_132 : List (Audit64.Path (Codec64.parse key7_132).rows) := [⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_132 : Quick64.row (Codec64.parse key7_132).rows (cert7_132.map Prod.fst) path7_132 = true := by decide
theorem pass7_132 : test key7_132 keys8 cert7_132 = true := by decide +kernel
theorem row7_132 : ready key7_132 keys8 := bundle _ _ cert7_132 path7_132 audit7_132 pass7_132
def key7_543 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 5, 0, 5, 0, 4, 0, 4, 8, 0, 6, 8, 10, 1, 9, 1, 9, 1, 10, 131, 132, 133, 0, 4, 7, 11]
def cert7_543 : List (Raw64.Move × Ticket) := [
  (⟨1,512,0,0,0⟩,⟨595,[4, 8, 11, 7, 0, 9, 1, 10, 12, 2, 5, 6, 3],[4, 6, 9, 12, 0, 10, 11, 3, 1, 5, 7, 2, 8]⟩),
  (⟨1,1024,0,0,0⟩,⟨595,[4, 8, 11, 7, 0, 10, 1, 9, 12, 2, 5, 6, 3],[4, 6, 9, 12, 0, 10, 11, 3, 1, 7, 5, 2, 8]⟩),
  (⟨1,0,0,0,1⟩,⟨510,[4, 1, 7, 12, 3, 5, 2, 8, 6, 13, 11, 9, 10, 0],[13, 1, 6, 4, 0, 5, 8, 2, 7, 11, 12, 10, 3, 9]⟩)]
def path7_543 : List (Audit64.Path (Codec64.parse key7_543).rows) := []
theorem audit7_543 : Quick64.row (Codec64.parse key7_543).rows (cert7_543.map Prod.fst) path7_543 = true := by decide
theorem pass7_543 : test key7_543 keys8 cert7_543 = true := by decide +kernel
theorem row7_543 : ready key7_543 keys8 := bundle _ _ cert7_543 path7_543 audit7_543 pass7_543
def key7_130 : Key := [0, 0, 1, 0, 5, 1, 4, 132, 0, 4, 6, 7, 0, 4, 8, 1, 132, 134, 1, 132, 134, 137, 0, 5, 12, 0, 5, 11, 13, 1, 10, 1, 7, 132, 134, 137, 138]
def cert7_130 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1291,[12, 1, 11, 13, 0, 7, 8, 9, 10, 5, 2, 4, 6, 3],[4, 1, 10, 13, 11, 9, 12, 5, 6, 7, 8, 2, 0, 3]⟩)]
def path7_130 : List (Audit64.Path (Codec64.parse key7_130).rows) := [⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_130 : Quick64.row (Codec64.parse key7_130).rows (cert7_130.map Prod.fst) path7_130 = true := by decide
theorem pass7_130 : test key7_130 keys8 cert7_130 = true := by decide +kernel
theorem row7_130 : ready key7_130 keys8 := bundle _ _ cert7_130 path7_130 audit7_130 pass7_130
def key7_550 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 0, 4, 8, 0, 7, 0, 4, 10, 1, 9, 1, 131, 132, 133, 134, 0, 4, 5, 6, 0, 8, 13, 0, 10, 11, 15]
def cert7_550 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨973,[0, 1, 2, 8, 5, 7, 10, 13, 12, 11, 4, 3, 9, 6],[0, 1, 2, 11, 10, 4, 13, 5, 3, 12, 6, 9, 8, 7]⟩)]
def path7_550 : List (Audit64.Path (Codec64.parse key7_550).rows) := [⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_550 : Quick64.row (Codec64.parse key7_550).rows (cert7_550.map Prod.fst) path7_550 = true := by decide
theorem pass7_550 : test key7_550 keys8 cert7_550 = true := by decide +kernel
theorem row7_550 : ready key7_550 keys8 := bundle _ _ cert7_550 path7_550 audit7_550 pass7_550
def key7_879 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 7, 13, 0, 6, 13, 0, 8, 12, 14, 0, 5, 12, 15]
def cert7_879 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨332,[7, 9, 1, 4, 6, 5, 12, 13, 10, 11, 8, 14, 2, 3, 0],[14, 2, 12, 13, 3, 5, 4, 0, 10, 1, 8, 9, 6, 7, 11]⟩)]
def path7_879 : List (Audit64.Path (Codec64.parse key7_879).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_879 : Quick64.row (Codec64.parse key7_879).rows (cert7_879.map Prod.fst) path7_879 = true := by decide
theorem pass7_879 : test key7_879 keys8 cert7_879 = true := by decide +kernel
theorem row7_879 : ready key7_879 keys8 := bundle _ _ cert7_879 path7_879 audit7_879 pass7_879
end Joined64
