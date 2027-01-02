import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_420 : Key := [0, 1, 0, 1, 0, 6, 7, 0, 0, 4, 0, 4, 8, 9, 1, 6, 0, 4, 5, 6, 1, 10, 133, 1, 10, 133, 140, 1, 9, 140, 141, 1, 9, 140, 141, 142]
def cert7_420 : List (Raw64.Move × Ticket) := [
  (⟨1,4104,0,0,0⟩,⟨112,[6, 5, 0, 9, 12, 2, 1, 3, 8, 10, 11, 7, 13, 4],[2, 6, 5, 7, 13, 1, 0, 11, 8, 3, 9, 10, 4, 12]⟩),
  (⟨1,8200,0,0,0⟩,⟨112,[6, 5, 0, 9, 13, 2, 1, 3, 8, 10, 11, 7, 12, 4],[2, 6, 5, 7, 13, 1, 0, 11, 8, 3, 9, 10, 12, 4]⟩),
  (⟨8,5120,10,0,0⟩,⟨1632,[10, 12, 4, 9, 2, 11, 13, 8, 5, 6, 0, 7, 1, 3],[10, 12, 4, 13, 2, 8, 9, 11, 7, 3, 0, 5, 1, 6]⟩),
  (⟨8,6144,10,0,0⟩,⟨1632,[11, 12, 4, 9, 2, 10, 13, 8, 5, 6, 0, 7, 1, 3],[10, 12, 4, 13, 2, 8, 9, 11, 7, 3, 5, 0, 1, 6]⟩),
  (⟨8,9216,10,0,0⟩,⟨1632,[10, 13, 4, 9, 2, 11, 12, 8, 5, 6, 0, 7, 1, 3],[10, 12, 4, 13, 2, 8, 9, 11, 7, 3, 0, 5, 6, 1]⟩),
  (⟨8,10240,10,0,0⟩,⟨1632,[11, 13, 4, 9, 2, 10, 12, 8, 5, 6, 0, 7, 1, 3],[10, 12, 4, 13, 2, 8, 9, 11, 7, 3, 5, 0, 6, 1]⟩),
  (⟨1,4096,0,0,1⟩,⟨356,[5, 9, 13, 4, 10, 11, 14, 7, 3, 6, 0, 2, 1, 8, 12],[10, 12, 11, 8, 3, 0, 9, 7, 13, 1, 4, 5, 14, 2, 6]⟩),
  (⟨1,8192,0,0,1⟩,⟨356,[5, 9, 12, 4, 10, 11, 14, 7, 3, 6, 0, 2, 1, 8, 13],[10, 12, 11, 8, 3, 0, 9, 7, 13, 1, 4, 5, 2, 14, 6]⟩),
  (⟨1,8,0,0,1⟩,⟨971,[0, 12, 13, 8, 6, 5, 14, 9, 1, 3, 4, 2, 10, 11, 7],[0, 8, 11, 9, 10, 5, 4, 14, 3, 7, 12, 13, 1, 2, 6]⟩),
  (⟨8,1024,10,0,1⟩,⟨395,[4, 5, 12, 13, 14, 3, 0, 7, 11, 10, 9, 8, 6, 1, 2],[6, 13, 14, 5, 0, 1, 12, 7, 11, 10, 9, 8, 2, 3, 4]⟩),
  (⟨8,2048,10,0,1⟩,⟨395,[4, 5, 12, 13, 14, 3, 0, 7, 10, 11, 9, 8, 6, 1, 2],[6, 13, 14, 5, 0, 1, 12, 7, 11, 10, 8, 9, 2, 3, 4]⟩),
  (⟨8,4096,10,0,1⟩,⟨395,[9, 6, 10, 11, 14, 1, 7, 0, 13, 12, 4, 8, 5, 3, 2],[7, 5, 14, 13, 10, 12, 1, 6, 11, 0, 2, 3, 9, 8, 4]⟩),
  (⟨8,8192,10,0,1⟩,⟨395,[9, 6, 10, 11, 14, 1, 7, 0, 12, 13, 4, 8, 5, 3, 2],[7, 5, 14, 13, 10, 12, 1, 6, 11, 0, 2, 3, 8, 9, 4]⟩)]
def path7_420 : List (Audit64.Path (Codec64.parse key7_420).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_420 : Quick64.row (Codec64.parse key7_420).rows (cert7_420.map Prod.fst) path7_420 = true := by decide
theorem pass7_420 : test key7_420 keys8 cert7_420 = true := by decide +kernel
theorem row7_420 : ready key7_420 keys8 := bundle _ _ cert7_420 path7_420 audit7_420 pass7_420
def key7_328 : Key := [0, 0, 4, 1, 0, 4, 5, 1, 4, 132, 1, 5, 132, 134, 0, 6, 1, 132, 134, 135, 0, 7, 10, 1, 1, 0, 10, 11, 1, 12, 132, 134, 135, 137, 0, 13, 14, 15]
def cert7_328 : List (Raw64.Move × Ticket) := [
  (⟨9,5120,180,0,0⟩,⟨1004,[13, 4, 5, 7, 10, 9, 0, 1, 12, 11, 8, 6, 3, 2],[6, 7, 13, 12, 1, 2, 11, 3, 10, 5, 4, 9, 8, 0]⟩),
  (⟨2,512,0,0,1⟩,⟨1368,[9, 2, 3, 10, 0, 1, 7, 13, 11, 8, 4, 5, 6, 12, 14],[4, 5, 1, 2, 10, 11, 12, 6, 9, 0, 3, 8, 13, 7, 14]⟩),
  (⟨2,1024,0,0,1⟩,⟨1368,[10, 2, 3, 9, 0, 1, 7, 13, 11, 8, 4, 5, 6, 12, 14],[4, 5, 1, 2, 10, 11, 12, 6, 9, 3, 0, 8, 13, 7, 14]⟩),
  (⟨14,5248,5812,1,0⟩,⟨1682,[2, 9, 0, 1, 4, 5, 11, 14, 13, 10, 12, 6, 7, 8, 3],[2, 3, 0, 14, 4, 5, 11, 12, 13, 1, 9, 6, 10, 8, 7]⟩),
  (⟨14,4736,5812,1,0⟩,⟨1682,[2, 10, 0, 1, 4, 5, 11, 14, 13, 9, 12, 6, 7, 8, 3],[2, 3, 0, 14, 4, 5, 11, 12, 13, 9, 1, 6, 10, 8, 7]⟩),
  (⟨14,5152,5812,1,0⟩,⟨1345,[2, 8, 10, 9, 3, 14, 6, 7, 0, 11, 4, 1, 5, 12, 13],[8, 11, 0, 4, 10, 12, 6, 7, 1, 3, 2, 9, 13, 14, 5]⟩),
  (⟨14,4640,5812,1,0⟩,⟨1345,[2, 8, 9, 10, 3, 14, 6, 7, 0, 11, 4, 1, 5, 12, 13],[8, 11, 0, 4, 10, 12, 6, 7, 1, 2, 3, 9, 13, 14, 5]⟩),
  (⟨14,5136,5812,1,0⟩,⟨1345,[2, 8, 10, 9, 3, 14, 6, 7, 1, 11, 5, 0, 4, 12, 13],[11, 8, 0, 4, 12, 10, 6, 7, 1, 3, 2, 9, 13, 14, 5]⟩),
  (⟨14,4624,5812,1,0⟩,⟨1345,[2, 8, 9, 10, 3, 14, 6, 7, 1, 11, 5, 0, 4, 12, 13],[11, 8, 0, 4, 12, 10, 6, 7, 1, 2, 3, 9, 13, 14, 5]⟩),
  (⟨14,4144,5812,1,0⟩,⟨1765,[12, 4, 5, 13, 14, 6, 2, 0, 1, 7, 8, 3, 9, 10, 11],[7, 8, 6, 11, 1, 2, 5, 9, 10, 12, 13, 14, 0, 3, 4]⟩),
  (⟨14,1072,5812,1,0⟩,⟨1626,[7, 12, 6, 13, 11, 14, 2, 9, 0, 1, 3, 4, 5, 10, 8],[8, 9, 6, 10, 11, 12, 2, 0, 14, 7, 13, 4, 1, 3, 5]⟩),
  (⟨14,560,5812,1,0⟩,⟨1626,[7, 12, 6, 13, 11, 14, 2, 10, 0, 1, 3, 4, 5, 9, 8],[8, 9, 6, 10, 11, 12, 2, 0, 14, 13, 7, 4, 1, 3, 5]⟩),
  (⟨14,5124,5812,1,0⟩,⟨1618,[4, 5, 13, 14, 8, 2, 6, 0, 1, 3, 11, 9, 10, 12, 7],[7, 8, 5, 9, 0, 1, 6, 14, 4, 11, 12, 10, 13, 2, 3]⟩),
  (⟨14,4612,5812,1,0⟩,⟨1618,[4, 5, 13, 14, 8, 2, 6, 0, 1, 3, 11, 10, 9, 12, 7],[7, 8, 5, 9, 0, 1, 6, 14, 4, 12, 11, 10, 13, 2, 3]⟩),
  (⟨14,4228,5812,1,0⟩,⟨491,[13, 11, 3, 7, 2, 9, 10, 12, 6, 8, 0, 1, 14, 4, 5],[10, 11, 4, 2, 13, 14, 8, 3, 9, 5, 6, 1, 7, 0, 12]⟩),
  (⟨14,1156,5812,1,0⟩,⟨1083,[14, 2, 4, 5, 0, 1, 12, 10, 11, 8, 6, 9, 3, 13, 7],[4, 5, 1, 12, 2, 3, 10, 14, 9, 11, 7, 8, 6, 13, 0]⟩),
  (⟨14,644,5812,1,0⟩,⟨1083,[14, 2, 4, 5, 0, 1, 12, 9, 11, 8, 6, 10, 3, 13, 7],[4, 5, 1, 12, 2, 3, 10, 14, 9, 7, 11, 8, 6, 13, 0]⟩),
  (⟨10,4096,692,0,1⟩,⟨100,[8, 10, 3, 13, 11, 12, 9, 4, 5, 7, 6, 2, 0, 1, 14],[12, 13, 11, 2, 7, 8, 10, 9, 0, 6, 1, 4, 5, 3, 14]⟩),
  (⟨9,1024,180,0,1⟩,⟨318,[9, 8, 4, 5, 6, 0, 1, 14, 13, 7, 3, 2, 12, 10, 11],[5, 6, 11, 10, 2, 3, 4, 9, 1, 0, 13, 14, 12, 8, 7]⟩),
  (⟨9,4096,180,0,1⟩,⟨535,[0, 1, 3, 2, 13, 10, 6, 14, 11, 8, 7, 12, 9, 4, 5],[0, 1, 3, 2, 13, 14, 6, 10, 9, 12, 5, 8, 11, 4, 7]⟩)]
def path7_328 : List (Audit64.Path (Codec64.parse key7_328).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_328 : Quick64.row (Codec64.parse key7_328).rows (cert7_328.map Prod.fst) path7_328 = true := by decide
theorem pass7_328 : test key7_328 keys8 cert7_328 = true := by decide +kernel
theorem row7_328 : ready key7_328 keys8 := bundle _ _ cert7_328 path7_328 audit7_328 pass7_328
def key7_210 : Key := [0, 0, 1, 4, 1, 1, 133, 0, 5, 7, 8, 1, 133, 134, 1, 133, 134, 0, 5, 10, 0, 5, 11, 0, 4, 13, 0, 4, 12, 14]
def cert7_210 : List (Raw64.Move × Ticket) := [
  (⟨6,128,28,0,1⟩,⟨14,[0, 8, 5, 6, 9, 11, 3, 4, 12, 10, 1, 2, 7],[0, 10, 11, 6, 7, 2, 3, 12, 1, 4, 9, 5, 8]⟩),
  (⟨7,0,220,0,2⟩,⟨285,[0, 9, 12, 13, 5, 11, 7, 3, 4, 6, 2, 8, 10, 1],[0, 13, 10, 7, 8, 4, 9, 6, 11, 1, 12, 5, 2, 3]⟩),
  (⟨6,0,220,0,2⟩,⟨285,[0, 8, 12, 13, 5, 10, 6, 3, 4, 7, 2, 9, 11, 1],[0, 13, 10, 7, 8, 4, 6, 9, 1, 11, 5, 12, 2, 3]⟩),
  (⟨4,0,220,0,2⟩,⟨1296,[2, 1, 12, 13, 5, 6, 7, 0, 4, 8, 9, 3, 10, 11],[7, 1, 0, 11, 8, 4, 5, 6, 9, 10, 12, 13, 2, 3]⟩),
  (⟨3,0,220,0,2⟩,⟨1296,[2, 1, 12, 13, 5, 6, 7, 0, 3, 8, 9, 4, 10, 11],[7, 1, 0, 8, 11, 4, 5, 6, 9, 10, 12, 13, 2, 3]⟩),
  (⟨2,0,220,0,2⟩,⟨855,[1, 12, 13, 5, 8, 9, 10, 11, 3, 4, 0, 2, 6, 7],[10, 0, 11, 8, 9, 3, 12, 13, 4, 5, 6, 7, 1, 2]⟩),
  (⟨12,144,220,1,1⟩,⟨325,[12, 10, 2, 6, 13, 11, 5, 9, 1, 7, 8, 0, 3, 4],[11, 8, 2, 12, 13, 6, 3, 9, 10, 7, 1, 5, 0, 4]⟩),
  (⟨12,80,220,1,1⟩,⟨325,[12, 11, 2, 7, 13, 10, 5, 8, 1, 6, 9, 0, 3, 4],[11, 8, 2, 12, 13, 6, 9, 3, 7, 10, 5, 1, 0, 4]⟩),
  (⟨12,136,220,1,1⟩,⟨325,[12, 10, 2, 6, 13, 11, 5, 9, 1, 7, 8, 0, 4, 3],[11, 8, 2, 13, 12, 6, 3, 9, 10, 7, 1, 5, 0, 4]⟩),
  (⟨12,72,220,1,1⟩,⟨325,[12, 11, 2, 7, 13, 10, 5, 8, 1, 6, 9, 0, 4, 3],[11, 8, 2, 13, 12, 6, 9, 3, 7, 10, 5, 1, 0, 4]⟩),
  (⟨12,128,220,1,2⟩,⟨1881,[6, 3, 4, 2, 7, 5, 11, 9, 10, 1, 12, 13, 14, 0, 8],[13, 9, 3, 1, 2, 5, 0, 4, 14, 7, 8, 6, 10, 11, 12]⟩),
  (⟨12,64,220,1,2⟩,⟨1881,[7, 3, 4, 2, 6, 5, 10, 8, 11, 1, 12, 13, 14, 0, 9],[13, 9, 3, 1, 2, 5, 4, 0, 7, 14, 6, 8, 10, 11, 12]⟩),
  (⟨12,16,220,1,2⟩,⟨131,[5, 0, 1, 6, 7, 2, 8, 9, 12, 3, 10, 11, 13, 14, 4],[1, 2, 5, 9, 14, 0, 3, 4, 6, 7, 10, 11, 8, 12, 13]⟩),
  (⟨12,8,220,1,2⟩,⟨131,[5, 0, 1, 6, 7, 2, 8, 9, 12, 4, 10, 11, 13, 14, 3],[1, 2, 5, 14, 9, 0, 3, 4, 6, 7, 10, 11, 8, 12, 13]⟩),
  (⟨12,4,220,1,2⟩,⟨1500,[13, 14, 1, 8, 9, 2, 0, 3, 4, 5, 12, 6, 7, 10, 11],[6, 2, 5, 7, 8, 9, 11, 12, 3, 4, 13, 14, 10, 0, 1]⟩)]
def path7_210 : List (Audit64.Path (Codec64.parse key7_210).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_210 : Quick64.row (Codec64.parse key7_210).rows (cert7_210.map Prod.fst) path7_210 = true := by decide
theorem pass7_210 : test key7_210 keys8 cert7_210 = true := by decide +kernel
theorem row7_210 : ready key7_210 keys8 := bundle _ _ cert7_210 path7_210 audit7_210 pass7_210
def key7_273 : Key := [0, 0, 4, 0, 1, 5, 1, 133, 0, 4, 6, 0, 6, 0, 6, 9, 0, 5, 8, 11, 1, 10, 133, 134, 1, 10, 133, 134, 1, 4]
def cert7_273 : List (Raw64.Move × Ticket) := [
  (⟨4,2048,8,0,1⟩,⟨224,[8, 0, 5, 9, 10, 7, 3, 2, 1, 4, 12, 11, 6],[1, 8, 7, 6, 9, 2, 12, 5, 0, 3, 4, 11, 10]⟩),
  (⟨9,1024,24,0,1⟩,⟨1095,[10, 2, 0, 9, 1, 12, 5, 8, 4, 3, 6, 11, 7],[2, 4, 1, 9, 8, 6, 10, 12, 7, 3, 0, 11, 5]⟩),
  (⟨4,0,3608,0,2⟩,⟨248,[7, 6, 3, 0, 8, 5, 9, 10, 2, 1, 4, 11, 12, 13],[3, 9, 8, 2, 10, 5, 1, 0, 4, 6, 7, 11, 12, 13]⟩),
  (⟨3,0,3608,0,2⟩,⟨316,[3, 2, 4, 11, 5, 7, 12, 13, 0, 8, 1, 9, 10, 6],[8, 10, 1, 0, 2, 4, 13, 5, 9, 11, 12, 3, 6, 7]⟩),
  (⟨11,0,3608,0,2⟩,⟨248,[5, 6, 3, 8, 0, 7, 9, 10, 2, 1, 11, 4, 12, 13],[4, 9, 8, 2, 11, 0, 1, 5, 3, 6, 7, 10, 12, 13]⟩),
  (⟨10,0,3608,0,2⟩,⟨427,[5, 7, 1, 0, 8, 9, 6, 4, 11, 2, 10, 3, 12, 13],[3, 2, 9, 11, 7, 0, 6, 1, 4, 5, 10, 8, 12, 13]⟩),
  (⟨9,0,3608,0,2⟩,⟨427,[5, 7, 1, 0, 8, 10, 6, 4, 11, 2, 9, 3, 12, 13],[3, 2, 9, 11, 7, 0, 6, 1, 4, 10, 5, 8, 12, 13]⟩),
  (⟨12,2048,3608,1,2⟩,⟨1020,[8, 4, 5, 12, 11, 1, 7, 6, 0, 13, 14, 3, 9, 10, 2],[8, 5, 14, 11, 1, 2, 7, 6, 0, 12, 13, 4, 3, 9, 10]⟩),
  (⟨12,1024,3608,1,2⟩,⟨1774,[4, 11, 9, 2, 5, 7, 6, 3, 10, 1, 13, 14, 0, 8, 12],[12, 9, 3, 7, 0, 4, 6, 5, 13, 2, 8, 1, 14, 10, 11]⟩),
  (⟨12,512,3608,1,2⟩,⟨1774,[4, 11, 10, 2, 5, 7, 6, 3, 9, 1, 13, 14, 0, 8, 12],[12, 9, 3, 7, 0, 4, 6, 5, 13, 8, 2, 1, 14, 10, 11]⟩),
  (⟨12,16,3608,1,2⟩,⟨1020,[0, 11, 7, 12, 4, 1, 5, 6, 8, 13, 14, 3, 9, 10, 2],[0, 5, 14, 11, 4, 6, 7, 2, 8, 12, 13, 1, 3, 9, 10]⟩),
  (⟨12,8,3608,1,2⟩,⟨1691,[9, 10, 5, 7, 3, 12, 4, 11, 2, 6, 13, 14, 1, 0, 8],[13, 12, 8, 4, 6, 2, 9, 3, 14, 0, 1, 7, 5, 10, 11]⟩)]
def path7_273 : List (Audit64.Path (Codec64.parse key7_273).rows) := [⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_273 : Quick64.row (Codec64.parse key7_273).rows (cert7_273.map Prod.fst) path7_273 = true := by decide
theorem pass7_273 : test key7_273 keys8 cert7_273 = true := by decide +kernel
theorem row7_273 : ready key7_273 keys8 := bundle _ _ cert7_273 path7_273 audit7_273 pass7_273
def key7_291 : Key := [0, 0, 4, 0, 4, 1, 1, 133, 0, 4, 5, 0, 6, 7, 8, 1, 1, 9, 133, 134, 137, 0, 1, 13, 1, 6, 13, 133, 134, 138, 0, 5, 11, 13]
def cert7_291 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1554,[13, 10, 9, 7, 12, 3, 4, 11, 8, 0, 5, 2, 6, 1],[9, 13, 11, 5, 6, 10, 12, 3, 8, 2, 1, 7, 4, 0]⟩)]
def path7_291 : List (Audit64.Path (Codec64.parse key7_291).rows) := [⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_291 : Quick64.row (Codec64.parse key7_291).rows (cert7_291.map Prod.fst) path7_291 = true := by decide
theorem pass7_291 : test key7_291 keys8 cert7_291 = true := by decide +kernel
theorem row7_291 : ready key7_291 keys8 := bundle _ _ cert7_291 path7_291 audit7_291 pass7_291
def key7_740 : Key := [1, 0, 1, 130, 1, 5, 132, 0, 0, 6, 1, 5, 132, 133, 0, 4, 8, 0, 10, 1, 8, 130, 132, 133, 136, 1, 12, 0, 8, 9, 12, 0, 5, 9, 11]
def cert7_740 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨865,[12, 3, 0, 7, 10, 9, 13, 2, 4, 8, 5, 1, 11, 6],[2, 11, 7, 1, 8, 10, 13, 3, 9, 5, 4, 12, 0, 6]⟩)]
def path7_740 : List (Audit64.Path (Codec64.parse key7_740).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_740 : Quick64.row (Codec64.parse key7_740).rows (cert7_740.map Prod.fst) path7_740 = true := by decide
theorem pass7_740 : test key7_740 keys8 cert7_740 = true := by decide +kernel
theorem row7_740 : ready key7_740 keys8 := bundle _ _ cert7_740 path7_740 audit7_740 pass7_740
def key7_269 : Key := [0, 0, 4, 0, 1, 1, 133, 1, 133, 134, 1, 133, 134, 135, 1, 6, 1, 4, 6, 133, 134, 135, 136, 1, 5, 6, 133, 134, 135, 136, 138, 0, 0, 7, 8, 14, 0, 9, 10, 14, 0, 4, 5, 14]
def cert7_269 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨1273,[9, 0, 7, 1, 2, 8, 11, 12, 10, 13, 3, 4, 5, 6],[1, 3, 4, 10, 11, 12, 13, 2, 5, 0, 8, 6, 7, 9]⟩),
  (⟨8,0,0,0,1⟩,⟨1167,[9, 10, 1, 11, 12, 8, 7, 14, 2, 0, 3, 4, 5, 6, 13],[9, 2, 8, 10, 11, 12, 13, 6, 5, 0, 1, 3, 4, 14, 7]⟩)]
def path7_269 : List (Audit64.Path (Codec64.parse key7_269).rows) := []
theorem audit7_269 : Quick64.row (Codec64.parse key7_269).rows (cert7_269.map Prod.fst) path7_269 = true := by decide
theorem pass7_269 : test key7_269 keys8 cert7_269 = true := by decide +kernel
theorem row7_269 : ready key7_269 keys8 := bundle _ _ cert7_269 path7_269 audit7_269 pass7_269
def key7_770 : Key := [1, 0, 4, 1, 130, 0, 0, 6, 1, 130, 132, 0, 4, 0, 7, 9, 1, 5, 1, 5, 7, 130, 132, 135, 1, 130, 132, 135, 139, 0, 7, 8, 10, 0, 8, 11, 14, 1, 10, 130, 132, 135, 139, 140]
def cert7_770 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨460,[12, 7, 11, 6, 10, 1, 0, 5, 4, 8, 9, 13, 2, 3],[6, 5, 12, 13, 8, 7, 3, 1, 9, 10, 4, 2, 0, 11]⟩),
  (⟨0,0,0,0,1⟩,⟨171,[6, 3, 7, 4, 10, 5, 2, 0, 14, 11, 13, 12, 8, 1, 9],[7, 13, 6, 1, 3, 5, 0, 2, 12, 14, 4, 9, 11, 10, 8]⟩)]
def path7_770 : List (Audit64.Path (Codec64.parse key7_770).rows) := []
theorem audit7_770 : Quick64.row (Codec64.parse key7_770).rows (cert7_770.map Prod.fst) path7_770 = true := by decide
theorem pass7_770 : test key7_770 keys8 cert7_770 = true := by decide +kernel
theorem row7_770 : ready key7_770 keys8 := bundle _ _ cert7_770 path7_770 audit7_770 pass7_770
def key7_275 : Key := [0, 0, 4, 0, 1, 6, 0, 0, 5, 6, 1, 4, 133, 0, 4, 5, 8, 1, 9, 136, 1, 8, 136, 138, 0, 6, 8, 10]
def cert7_275 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨441,[2, 10, 0, 7, 5, 9, 6, 4, 8, 3, 11, 1],[2, 11, 0, 9, 7, 4, 6, 3, 8, 5, 1, 10]⟩)]
def path7_275 : List (Audit64.Path (Codec64.parse key7_275).rows) := []
theorem audit7_275 : Quick64.row (Codec64.parse key7_275).rows (cert7_275.map Prod.fst) path7_275 = true := by decide
theorem pass7_275 : test key7_275 keys8 cert7_275 = true := by decide +kernel
theorem row7_275 : ready key7_275 keys8 := bundle _ _ cert7_275 path7_275 audit7_275 pass7_275
end Joined64
