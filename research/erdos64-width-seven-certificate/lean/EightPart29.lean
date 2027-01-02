import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_475 : Key := [0, 1, 1, 0, 0, 7, 0, 7, 1, 0, 4, 5, 6, 1, 8, 136, 1, 8, 136, 138, 1, 9, 136, 138, 139, 1, 9, 136, 138, 139, 140, 0, 4, 7, 0, 4, 10, 16]
def cert7_475 : List (Raw64.Move × Ticket) := [
  (⟨1,68,0,0,0⟩,⟨1273,[6, 0, 2, 13, 1, 7, 4, 5, 3, 12, 8, 9, 10, 11],[1, 4, 2, 8, 6, 7, 0, 5, 10, 11, 12, 13, 9, 3]⟩),
  (⟨2,64,2,0,1⟩,⟨74,[4, 5, 2, 6, 12, 0, 7, 14, 8, 9, 10, 11, 13, 1, 3],[5, 13, 2, 14, 0, 1, 3, 6, 8, 9, 10, 11, 4, 12, 7]⟩),
  (⟨1,4,0,0,1⟩,⟨1826,[8, 9, 10, 11, 12, 4, 5, 7, 14, 13, 6, 3, 2, 1, 0],[14, 13, 12, 11, 5, 6, 10, 7, 0, 1, 2, 3, 4, 9, 8]⟩),
  (⟨1,64,0,0,1⟩,⟨1167,[6, 3, 13, 4, 5, 7, 14, 2, 1, 0, 8, 9, 10, 11, 12],[9, 8, 7, 1, 3, 4, 0, 5, 10, 11, 12, 13, 14, 2, 6]⟩)]
def path7_475 : List (Audit64.Path (Codec64.parse key7_475).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_475 : Quick64.row (Codec64.parse key7_475).rows (cert7_475.map Prod.fst) path7_475 = true := by decide
theorem pass7_475 : test key7_475 keys8 cert7_475 = true := by decide +kernel
theorem row7_475 : ready key7_475 keys8 := bundle _ _ cert7_475 path7_475 audit7_475 pass7_475
def key7_78 : Key := [0, 0, 0, 5, 0, 4, 1, 1, 134, 1, 134, 135, 1, 134, 135, 136, 1, 4, 1, 4, 1, 7, 134, 135, 136, 137, 0, 6, 10, 11, 0, 5, 8, 9, 0, 5, 6, 7]
def cert7_78 : List (Raw64.Move × Ticket) := [
  (⟨8,512,240,0,1⟩,⟨351,[13, 0, 4, 5, 6, 7, 8, 1, 2, 9, 10, 14, 11, 12, 3],[1, 7, 8, 14, 2, 3, 4, 5, 6, 9, 10, 12, 13, 0, 11]⟩)]
def path7_78 : List (Audit64.Path (Codec64.parse key7_78).rows) := [⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_78 : Quick64.row (Codec64.parse key7_78).rows (cert7_78.map Prod.fst) path7_78 = true := by decide
theorem pass7_78 : test key7_78 keys8 cert7_78 = true := by decide +kernel
theorem row7_78 : ready key7_78 keys8 := bundle _ _ cert7_78 path7_78 audit7_78 pass7_78
def key7_492 : Key := [0, 1, 1, 0, 5, 0, 1, 132, 1, 8, 0, 4, 9, 0, 7, 8, 11, 1, 4, 135, 0, 4, 8, 0, 6, 7, 14]
def cert7_492 : List (Raw64.Move × Ticket) := [
  (⟨1,512,0,0,1⟩,⟨719,[3, 6, 7, 1, 2, 9, 12, 5, 11, 4, 0, 10, 8],[10, 3, 4, 0, 9, 7, 1, 2, 12, 5, 11, 8, 6]⟩),
  (⟨6,0,614,0,2⟩,⟨1823,[1, 2, 5, 9, 8, 10, 12, 13, 4, 0, 3, 7, 11, 6],[9, 0, 1, 10, 8, 2, 13, 11, 4, 3, 5, 12, 6, 7]⟩),
  (⟨5,0,614,0,2⟩,⟨1576,[1, 12, 13, 5, 7, 8, 0, 2, 9, 10, 4, 11, 3, 6],[6, 0, 7, 12, 10, 3, 13, 4, 5, 8, 9, 11, 1, 2]⟩),
  (⟨2,0,614,0,2⟩,⟨1576,[9, 12, 13, 2, 11, 10, 3, 5, 1, 8, 4, 7, 0, 6],[12, 8, 3, 6, 10, 7, 13, 11, 9, 0, 5, 4, 1, 2]⟩),
  (⟨1,0,614,0,2⟩,⟨1576,[5, 12, 13, 1, 3, 8, 11, 9, 2, 10, 4, 0, 7, 6],[11, 3, 8, 4, 10, 0, 13, 12, 5, 7, 9, 6, 1, 2]⟩),
  (⟨12,576,614,1,1⟩,⟨1777,[2, 9, 5, 3, 13, 4, 8, 10, 6, 11, 1, 7, 0, 12],[12, 10, 0, 3, 5, 2, 8, 11, 6, 1, 7, 9, 13, 4]⟩),
  (⟨12,96,614,1,1⟩,⟨1777,[1, 5, 9, 11, 13, 4, 10, 8, 6, 3, 2, 0, 7, 12],[11, 0, 10, 9, 5, 1, 8, 12, 7, 2, 6, 3, 13, 4]⟩),
  (⟨12,68,614,1,1⟩,⟨1777,[9, 2, 1, 7, 13, 4, 8, 10, 6, 0, 5, 3, 11, 12],[9, 2, 1, 11, 5, 10, 8, 3, 6, 0, 7, 12, 13, 4]⟩),
  (⟨12,66,614,1,1⟩,⟨1777,[5, 1, 2, 0, 13, 4, 10, 8, 6, 7, 9, 11, 3, 12],[3, 1, 2, 12, 5, 0, 8, 9, 7, 10, 6, 11, 13, 4]⟩),
  (⟨9,0,614,0,2⟩,⟨1576,[2, 12, 13, 9, 0, 10, 7, 1, 5, 8, 4, 3, 11, 6],[4, 7, 0, 11, 10, 8, 13, 6, 9, 3, 5, 12, 1, 2]⟩),
  (⟨12,512,614,1,2⟩,⟨1767,[1, 2, 6, 10, 4, 12, 9, 8, 11, 7, 5, 13, 14, 0, 3],[13, 0, 1, 14, 4, 10, 2, 9, 7, 6, 3, 8, 5, 11, 12]⟩),
  (⟨12,64,614,1,2⟩,⟨1380,[6, 12, 4, 0, 3, 7, 11, 13, 14, 1, 2, 5, 9, 8, 10],[3, 9, 10, 4, 2, 11, 0, 5, 13, 12, 14, 6, 1, 7, 8]⟩),
  (⟨12,32,614,1,2⟩,⟨1767,[2, 1, 6, 8, 4, 12, 5, 10, 3, 0, 9, 13, 14, 7, 11],[9, 1, 0, 8, 4, 6, 2, 13, 3, 10, 7, 14, 5, 11, 12]⟩),
  (⟨12,4,614,1,2⟩,⟨1767,[5, 9, 6, 10, 4, 12, 2, 8, 0, 3, 1, 13, 14, 11, 7],[8, 10, 6, 9, 4, 0, 2, 14, 7, 1, 3, 13, 5, 11, 12]⟩),
  (⟨12,2,614,1,2⟩,⟨1767,[9, 5, 6, 8, 4, 12, 1, 10, 7, 11, 2, 13, 14, 3, 0],[14, 6, 10, 13, 4, 1, 2, 8, 3, 0, 7, 9, 5, 11, 12]⟩)]
def path7_492 : List (Audit64.Path (Codec64.parse key7_492).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_492 : Quick64.row (Codec64.parse key7_492).rows (cert7_492.map Prod.fst) path7_492 = true := by decide
theorem pass7_492 : test key7_492 keys8 cert7_492 = true := by decide +kernel
theorem row7_492 : ready key7_492 keys8 := bundle _ _ cert7_492 path7_492 audit7_492 pass7_492
def key7_350 : Key := [0, 0, 4, 1, 1, 1, 132, 1, 132, 134, 1, 4, 0, 5, 0, 7, 11, 0, 4, 10, 0, 5, 8, 9, 0, 6, 12, 13, 1, 11]
def cert7_350 : List (Raw64.Move × Ticket) := [
  (⟨6,4096,0,0,0⟩,⟨70,[7, 11, 10, 2, 0, 6, 12, 4, 5, 9, 8, 3, 1],[4, 12, 3, 11, 7, 8, 5, 0, 10, 9, 2, 1, 6]⟩),
  (⟨6,8,0,0,0⟩,⟨724,[1, 12, 6, 0, 10, 4, 5, 7, 3, 2, 9, 11, 8],[3, 0, 9, 8, 5, 6, 2, 7, 12, 10, 4, 11, 1]⟩),
  (⟨6,0,0,0,1⟩,⟨136,[6, 7, 0, 4, 5, 2, 8, 10, 1, 11, 13, 9, 12, 3],[2, 8, 5, 13, 3, 4, 0, 1, 6, 11, 7, 9, 12, 10]⟩)]
def path7_350 : List (Audit64.Path (Codec64.parse key7_350).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_350 : Quick64.row (Codec64.parse key7_350).rows (cert7_350.map Prod.fst) path7_350 = true := by decide
theorem pass7_350 : test key7_350 keys8 cert7_350 = true := by decide +kernel
theorem row7_350 : ready key7_350 keys8 := bundle _ _ cert7_350 path7_350 audit7_350 pass7_350
def key7_801 : Key := [1, 1, 0, 1, 6, 1, 6, 133, 1, 0, 1, 133, 134, 0, 9, 0, 10, 11, 0, 9, 10, 12, 0, 4, 5, 12, 0, 6, 10, 13]
def cert7_801 : List (Raw64.Move × Ticket) := [
  (⟨5,128,0,0,0⟩,⟨843,[8, 0, 1, 12, 11, 6, 7, 2, 3, 4, 10, 9, 5],[1, 2, 7, 8, 9, 12, 5, 6, 0, 11, 10, 4, 3]⟩),
  (⟨5,0,0,0,1⟩,⟨1019,[9, 7, 5, 11, 8, 0, 1, 2, 6, 13, 3, 4, 10, 12],[5, 6, 7, 10, 11, 2, 8, 1, 4, 0, 12, 3, 13, 9]⟩)]
def path7_801 : List (Audit64.Path (Codec64.parse key7_801).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_801 : Quick64.row (Codec64.parse key7_801).rows (cert7_801.map Prod.fst) path7_801 = true := by decide
theorem pass7_801 : test key7_801 keys8 cert7_801 = true := by decide +kernel
theorem row7_801 : ready key7_801 keys8 := bundle _ _ cert7_801 path7_801 audit7_801 pass7_801
def key7_704 : Key := [1, 0, 1, 0, 5, 0, 0, 8, 0, 8, 9, 1, 5, 0, 4, 6, 7, 0, 5, 6, 8, 1, 7, 132, 137, 1, 10, 140, 1, 9, 140, 141]
def cert7_704 : List (Raw64.Move × Ticket) := [
  (⟨2,1,0,0,0⟩,⟨1213,[10, 5, 6, 1, 11, 12, 2, 9, 4, 3, 8, 0, 7],[11, 3, 6, 9, 8, 1, 2, 12, 10, 7, 0, 4, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨1342,[10, 2, 7, 0, 13, 5, 6, 3, 9, 11, 12, 1, 4, 8],[3, 11, 1, 7, 12, 5, 6, 2, 13, 8, 0, 9, 10, 4]⟩)]
def path7_704 : List (Audit64.Path (Codec64.parse key7_704).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_704 : Quick64.row (Codec64.parse key7_704).rows (cert7_704.map Prod.fst) path7_704 = true := by decide
theorem pass7_704 : test key7_704 keys8 cert7_704 = true := by decide +kernel
theorem row7_704 : ready key7_704 keys8 := bundle _ _ cert7_704 path7_704 audit7_704 pass7_704
def key7_400 : Key := [0, 1, 0, 0, 1, 4, 1, 6, 0, 6, 0, 4, 7, 1, 7, 131, 135, 1, 4, 10, 138, 1, 131, 135, 138, 139, 0, 5, 10, 11, 0, 6, 7, 14]
def cert7_400 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨845,[9, 1, 4, 3, 11, 10, 12, 5, 13, 8, 7, 6, 2, 0],[13, 1, 12, 3, 2, 7, 11, 10, 9, 0, 5, 4, 6, 8]⟩)]
def path7_400 : List (Audit64.Path (Codec64.parse key7_400).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_400 : Quick64.row (Codec64.parse key7_400).rows (cert7_400.map Prod.fst) path7_400 = true := by decide
theorem pass7_400 : test key7_400 keys8 cert7_400 = true := by decide +kernel
theorem row7_400 : ready key7_400 keys8 := bundle _ _ cert7_400 path7_400 audit7_400 pass7_400
def key7_128 : Key := [0, 0, 1, 0, 5, 1, 4, 0, 4, 1, 9, 134, 0, 5, 9, 0, 4, 5, 1, 11, 136, 0, 6, 7, 1, 7, 14, 134, 136, 1, 12, 134, 136, 139, 141]
def cert7_128 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1324,[12, 5, 6, 3, 8, 7, 1, 0, 4, 9, 2, 13, 10, 11],[7, 6, 10, 3, 8, 1, 2, 5, 4, 9, 12, 13, 0, 11]⟩)]
def path7_128 : List (Audit64.Path (Codec64.parse key7_128).rows) := [⟨⟨11,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_128 : Quick64.row (Codec64.parse key7_128).rows (cert7_128.map Prod.fst) path7_128 = true := by decide
theorem pass7_128 : test key7_128 keys8 cert7_128 = true := by decide +kernel
theorem row7_128 : ready key7_128 keys8 := bundle _ _ cert7_128 path7_128 audit7_128 pass7_128
def key7_536 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 1, 4, 131, 132, 133, 0, 8, 9, 0, 7, 8, 1, 131, 0, 4, 11, 0, 4, 5, 12, 1, 13, 0, 6, 8, 10]
def cert7_536 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨750,[10, 13, 4, 2, 7, 5, 8, 12, 3, 11, 9, 6, 0, 1],[12, 13, 3, 8, 2, 5, 11, 4, 6, 10, 0, 9, 7, 1]⟩)]
def path7_536 : List (Audit64.Path (Codec64.parse key7_536).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_536 : Quick64.row (Codec64.parse key7_536).rows (cert7_536.map Prod.fst) path7_536 = true := by decide
theorem pass7_536 : test key7_536 keys8 cert7_536 = true := by decide +kernel
theorem row7_536 : ready key7_536 keys8 := bundle _ _ cert7_536 path7_536 audit7_536 pass7_536
def key7_129 : Key := [0, 0, 1, 0, 5, 1, 4, 132, 0, 4, 6, 7, 0, 4, 8, 1, 132, 134, 1, 132, 134, 137, 0, 5, 11, 0, 5, 12, 13, 1, 10, 1, 7, 132, 134, 137, 138]
def cert7_129 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1290,[12, 1, 11, 13, 0, 7, 8, 9, 10, 5, 2, 4, 6, 3],[4, 1, 10, 13, 11, 9, 12, 5, 6, 7, 8, 2, 0, 3]⟩)]
def path7_129 : List (Audit64.Path (Codec64.parse key7_129).rows) := [⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_129 : Quick64.row (Codec64.parse key7_129).rows (cert7_129.map Prod.fst) path7_129 = true := by decide
theorem pass7_129 : test key7_129 keys8 cert7_129 = true := by decide +kernel
theorem row7_129 : ready key7_129 keys8 := bundle _ _ cert7_129 path7_129 audit7_129 pass7_129
def key7_549 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 0, 0, 4, 5, 1, 4, 10, 0, 4, 9, 0, 7, 9, 0, 6, 9, 13, 0, 5, 8, 12]
def cert7_549 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨567,[11, 8, 0, 6, 5, 2, 3, 1, 4, 9, 10, 7, 12],[2, 7, 5, 6, 8, 4, 3, 11, 1, 9, 10, 0, 12]⟩)]
def path7_549 : List (Audit64.Path (Codec64.parse key7_549).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_549 : Quick64.row (Codec64.parse key7_549).rows (cert7_549.map Prod.fst) path7_549 = true := by decide
theorem pass7_549 : test key7_549 keys8 cert7_549 = true := by decide +kernel
theorem row7_549 : ready key7_549 keys8 := bundle _ _ cert7_549 path7_549 audit7_549 pass7_549
def key7_878 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 7, 13, 0, 6, 12, 14, 0, 5, 13, 0, 8, 12, 16]
def cert7_878 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨328,[7, 9, 2, 4, 6, 5, 11, 13, 10, 12, 8, 14, 1, 3, 0],[14, 12, 2, 13, 3, 5, 4, 0, 10, 1, 8, 6, 9, 7, 11]⟩)]
def path7_878 : List (Audit64.Path (Codec64.parse key7_878).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_878 : Quick64.row (Codec64.parse key7_878).rows (cert7_878.map Prod.fst) path7_878 = true := by decide
theorem pass7_878 : test key7_878 keys8 cert7_878 = true := by decide +kernel
theorem row7_878 : ready key7_878 keys8 := bundle _ _ cert7_878 path7_878 audit7_878 pass7_878
end Joined64
