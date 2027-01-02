import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_412 : Key := [0, 1, 0, 0, 6, 0, 6, 0, 7, 1, 9, 1, 9, 136, 1, 8, 136, 137, 1, 8, 136, 137, 138, 0, 4, 5, 1, 4, 1, 4, 0, 6, 7, 14]
def cert7_412 : List (Raw64.Move × Ticket) := [
  (⟨1,256,0,0,1⟩,⟨842,[3, 11, 12, 1, 5, 14, 8, 4, 9, 10, 13, 0, 2, 6, 7],[11, 3, 12, 0, 7, 4, 13, 14, 6, 8, 9, 1, 2, 10, 5]⟩),
  (⟨1,512,0,0,1⟩,⟨842,[3, 11, 12, 1, 5, 14, 9, 4, 8, 10, 13, 0, 2, 6, 7],[11, 3, 12, 0, 7, 4, 13, 14, 8, 6, 9, 1, 2, 10, 5]⟩),
  (⟨1,64,0,0,1⟩,⟨842,[2, 11, 12, 1, 4, 14, 6, 5, 7, 10, 13, 0, 3, 8, 9],[11, 3, 0, 12, 4, 7, 6, 8, 13, 14, 9, 1, 2, 10, 5]⟩),
  (⟨1,128,0,0,1⟩,⟨842,[2, 11, 12, 1, 4, 14, 7, 5, 6, 10, 13, 0, 3, 8, 9],[11, 3, 0, 12, 4, 7, 8, 6, 13, 14, 9, 1, 2, 10, 5]⟩),
  (⟨11,4096,962,0,1⟩,⟨51,[11, 10, 2, 3, 14, 12, 6, 7, 8, 9, 13, 0, 1, 4, 5],[11, 12, 2, 3, 13, 14, 6, 7, 8, 9, 1, 0, 5, 10, 4]⟩)]
def path7_412 : List (Audit64.Path (Codec64.parse key7_412).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_412 : Quick64.row (Codec64.parse key7_412).rows (cert7_412.map Prod.fst) path7_412 = true := by decide
theorem pass7_412 : test key7_412 keys8 cert7_412 = true := by decide +kernel
theorem row7_412 : ready key7_412 keys8 := bundle _ _ cert7_412 path7_412 audit7_412 pass7_412
def key7_374 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 4, 5, 1, 1, 0, 9, 10, 11, 0, 7, 0, 6, 13, 0, 8, 13, 14, 1, 4, 132, 133, 134, 1, 5, 132, 133, 134, 142]
def cert7_374 : List (Raw64.Move × Ticket) := [
  (⟨7,12288,92,0,0⟩,⟨1874,[2, 3, 4, 12, 13, 5, 0, 1, 6, 7, 9, 10, 11, 8],[6, 7, 0, 1, 2, 5, 8, 9, 13, 10, 11, 12, 3, 4]⟩),
  (⟨6,12288,28,0,0⟩,⟨211,[6, 9, 10, 11, 2, 3, 4, 7, 8, 5, 12, 13, 0, 1],[12, 13, 4, 5, 6, 9, 0, 7, 8, 1, 2, 3, 10, 11]⟩),
  (⟨6,4224,28,0,0⟩,⟨764,[0, 13, 8, 12, 2, 3, 4, 9, 10, 11, 6, 5, 1, 7],[0, 12, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 3, 1]⟩),
  (⟨6,8320,28,0,0⟩,⟨764,[1, 12, 8, 13, 2, 3, 4, 9, 10, 11, 6, 5, 0, 7],[12, 0, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 1, 3]⟩),
  (⟨7,4096,92,0,1⟩,⟨1032,[7, 14, 9, 10, 11, 2, 3, 4, 0, 5, 8, 6, 1, 12, 13],[8, 12, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 13, 14, 1]⟩),
  (⟨7,8192,92,0,1⟩,⟨1032,[7, 14, 9, 10, 11, 2, 3, 4, 1, 5, 8, 6, 0, 13, 12],[12, 8, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 14, 13, 1]⟩),
  (⟨6,4096,28,0,1⟩,⟨292,[6, 5, 7, 13, 1, 14, 8, 0, 2, 3, 4, 9, 10, 11, 12],[7, 4, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 14, 3, 5]⟩),
  (⟨6,8192,28,0,1⟩,⟨292,[6, 5, 7, 12, 0, 14, 8, 1, 2, 3, 4, 9, 10, 11, 13],[4, 7, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 3, 14, 5]⟩),
  (⟨6,128,28,0,1⟩,⟨1258,[7, 0, 1, 2, 3, 4, 12, 13, 5, 6, 14, 8, 9, 10, 11],[1, 2, 3, 4, 5, 8, 9, 0, 11, 12, 13, 14, 6, 7, 10]⟩),
  (⟨4,64,12,0,1⟩,⟨1240,[7, 9, 10, 6, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 3, 0, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨4,128,12,0,1⟩,⟨1240,[6, 9, 10, 7, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 0, 3, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨3,64,4,0,1⟩,⟨1644,[4, 2, 3, 8, 14, 0, 1, 12, 13, 9, 6, 7, 11, 10, 5],[5, 6, 1, 2, 0, 14, 10, 11, 3, 9, 13, 12, 7, 8, 4]⟩),
  (⟨3,128,4,0,1⟩,⟨1644,[4, 2, 3, 8, 14, 0, 1, 12, 13, 9, 7, 6, 11, 10, 5],[5, 6, 1, 2, 0, 14, 11, 10, 3, 9, 13, 12, 7, 8, 4]⟩),
  (⟨2,64,0,0,1⟩,⟨437,[0, 1, 9, 11, 2, 8, 6, 3, 4, 12, 13, 5, 10, 7, 14],[0, 1, 4, 7, 8, 11, 6, 13, 5, 2, 12, 3, 9, 10, 14]⟩),
  (⟨2,128,0,0,1⟩,⟨437,[0, 1, 9, 11, 2, 8, 7, 3, 4, 12, 13, 5, 10, 6, 14],[0, 1, 4, 7, 8, 11, 13, 6, 5, 2, 12, 3, 9, 10, 14]⟩),
  (⟨14,12416,12508,1,0⟩,⟨452,[0, 1, 9, 10, 11, 7, 2, 3, 4, 14, 5, 8, 6, 12, 13],[0, 1, 6, 7, 8, 10, 12, 5, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12352,12508,1,0⟩,⟨452,[0, 1, 9, 10, 11, 6, 2, 3, 4, 14, 5, 8, 7, 12, 13],[0, 1, 6, 7, 8, 10, 5, 12, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12304,12508,1,0⟩,⟨920,[14, 2, 3, 11, 8, 0, 1, 5, 6, 7, 4, 9, 10, 12, 13],[5, 6, 1, 2, 10, 7, 8, 9, 4, 11, 12, 3, 13, 14, 0]⟩),
  (⟨14,8336,12508,1,0⟩,⟨1171,[4, 0, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 13, 12, 1],[1, 14, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4240,12508,1,0⟩,⟨1171,[4, 1, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 12, 13, 0],[14, 1, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,8272,12508,1,0⟩,⟨1171,[4, 0, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 13, 12, 1],[1, 14, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4176,12508,1,0⟩,⟨1171,[4, 1, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 12, 13, 0],[14, 1, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,12296,12508,1,0⟩,⟨918,[14, 2, 4, 9, 8, 0, 1, 5, 6, 7, 3, 10, 11, 12, 13],[5, 6, 1, 10, 2, 7, 8, 9, 4, 3, 11, 12, 13, 14, 0]⟩),
  (⟨14,8328,12508,1,0⟩,⟨1170,[3, 0, 9, 5, 8, 14, 2, 4, 6, 10, 11, 7, 13, 12, 1],[1, 14, 6, 0, 7, 3, 8, 11, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4232,12508,1,0⟩,⟨1170,[3, 1, 9, 5, 8, 14, 2, 4, 6, 10, 11, 7, 12, 13, 0],[14, 1, 6, 0, 7, 3, 8, 11, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8264,12508,1,0⟩,⟨1170,[3, 0, 9, 5, 8, 14, 2, 4, 7, 10, 11, 6, 13, 12, 1],[1, 14, 6, 0, 7, 3, 11, 8, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4168,12508,1,0⟩,⟨1170,[3, 1, 9, 5, 8, 14, 2, 4, 7, 10, 11, 6, 12, 13, 0],[14, 1, 6, 0, 7, 3, 11, 8, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8216,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 10, 1, 13, 12, 2, 5, 9, 11, 0],[14, 7, 10, 1, 2, 11, 3, 4, 5, 12, 6, 13, 9, 8, 0]⟩),
  (⟨14,4120,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 10, 0, 12, 13, 2, 5, 9, 11, 1],[7, 14, 10, 1, 2, 11, 3, 4, 5, 12, 6, 13, 8, 9, 0]⟩),
  (⟨14,152,12508,1,0⟩,⟨1768,[3, 4, 2, 0, 1, 14, 6, 8, 10, 5, 9, 11, 7, 12, 13],[3, 4, 2, 0, 1, 9, 6, 12, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,88,12508,1,0⟩,⟨1768,[3, 4, 2, 0, 1, 14, 7, 8, 10, 5, 9, 11, 6, 12, 13],[3, 4, 2, 0, 1, 9, 12, 6, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,12292,12508,1,0⟩,⟨918,[14, 3, 4, 10, 8, 0, 1, 5, 6, 7, 2, 9, 11, 12, 13],[5, 6, 10, 1, 2, 7, 8, 9, 4, 11, 3, 12, 13, 14, 0]⟩),
  (⟨14,8324,12508,1,0⟩,⟨1170,[2, 0, 10, 5, 8, 14, 3, 4, 6, 9, 11, 7, 13, 12, 1],[1, 14, 0, 6, 7, 3, 8, 11, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4228,12508,1,0⟩,⟨1170,[2, 1, 10, 5, 8, 14, 3, 4, 6, 9, 11, 7, 12, 13, 0],[14, 1, 0, 6, 7, 3, 8, 11, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8260,12508,1,0⟩,⟨1170,[2, 0, 10, 5, 8, 14, 3, 4, 7, 9, 11, 6, 13, 12, 1],[1, 14, 0, 6, 7, 3, 11, 8, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4164,12508,1,0⟩,⟨1170,[2, 1, 10, 5, 8, 14, 3, 4, 7, 9, 11, 6, 12, 13, 0],[14, 1, 0, 6, 7, 3, 11, 8, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8212,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 9, 1, 13, 12, 3, 5, 10, 11, 0],[14, 7, 1, 10, 2, 11, 3, 4, 5, 6, 12, 13, 9, 8, 0]⟩),
  (⟨14,4116,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 9, 0, 12, 13, 3, 5, 10, 11, 1],[7, 14, 1, 10, 2, 11, 3, 4, 5, 6, 12, 13, 8, 9, 0]⟩),
  (⟨14,148,12508,1,0⟩,⟨1768,[2, 4, 3, 0, 1, 14, 6, 8, 9, 5, 10, 11, 7, 12, 13],[3, 4, 0, 2, 1, 9, 6, 12, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,84,12508,1,0⟩,⟨1768,[2, 4, 3, 0, 1, 14, 7, 8, 9, 5, 10, 11, 6, 12, 13],[3, 4, 0, 2, 1, 9, 12, 6, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,8204,12508,1,0⟩,⟨1074,[14, 2, 3, 6, 7, 8, 11, 1, 13, 12, 4, 5, 9, 10, 0],[14, 7, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 9, 8, 0]⟩),
  (⟨14,4108,12508,1,0⟩,⟨1074,[14, 2, 3, 6, 7, 8, 11, 0, 12, 13, 4, 5, 9, 10, 1],[7, 14, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 8, 9, 0]⟩),
  (⟨14,140,12508,1,0⟩,⟨1770,[2, 3, 4, 0, 1, 14, 6, 8, 11, 5, 9, 10, 7, 12, 13],[3, 4, 0, 1, 2, 9, 6, 12, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,76,12508,1,0⟩,⟨1770,[2, 3, 4, 0, 1, 14, 7, 8, 11, 5, 9, 10, 6, 12, 13],[3, 4, 0, 1, 2, 9, 12, 6, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,28,12508,1,0⟩,⟨446,[0, 1, 9, 10, 11, 5, 8, 6, 7, 14, 2, 3, 4, 12, 13],[0, 1, 10, 11, 12, 5, 7, 8, 6, 2, 3, 4, 13, 14, 9]⟩)]
def path7_374 : List (Audit64.Path (Codec64.parse key7_374).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_374 : Quick64.row (Codec64.parse key7_374).rows (cert7_374.map Prod.fst) path7_374 = true := by decide
theorem pass7_374 : test key7_374 keys8 cert7_374 = true := by decide +kernel
theorem row7_374 : ready key7_374 keys8 := bundle _ _ cert7_374 path7_374 audit7_374 pass7_374
def key7_8 : Key := [0, 0, 0, 1, 0, 4, 6, 0, 6, 8, 0, 5, 9, 1, 6, 0, 4, 7, 10, 1, 4, 133, 1, 5, 139, 1, 5, 139]
def cert7_8 : List (Raw64.Move × Ticket) := [
  (⟨3,128,0,0,1⟩,⟨108,[8, 2, 6, 5, 10, 11, 3, 7, 4, 1, 9, 12, 0],[12, 9, 1, 6, 8, 3, 2, 7, 0, 10, 4, 5, 11]⟩),
  (⟨10,2048,648,0,1⟩,⟨1146,[7, 1, 5, 9, 10, 12, 8, 0, 4, 3, 11, 6, 2],[7, 1, 12, 9, 8, 2, 11, 0, 6, 3, 4, 10, 5]⟩),
  (⟨7,0,3720,0,2⟩,⟨571,[7, 2, 5, 9, 12, 13, 4, 8, 6, 10, 11, 1, 3, 0],[13, 11, 1, 12, 6, 2, 8, 0, 7, 3, 9, 10, 4, 5]⟩),
  (⟨3,0,3720,0,2⟩,⟨1564,[7, 12, 13, 4, 1, 0, 9, 10, 11, 3, 5, 6, 2, 8],[5, 4, 12, 9, 3, 10, 11, 0, 13, 6, 7, 8, 1, 2]⟩),
  (⟨12,2056,3720,1,1⟩,⟨1882,[3, 9, 11, 7, 10, 1, 8, 12, 5, 4, 0, 6, 2, 13],[10, 5, 12, 0, 9, 8, 11, 3, 6, 1, 4, 2, 7, 13]⟩),
  (⟨12,1032,3720,1,1⟩,⟨1882,[3, 9, 10, 7, 11, 1, 8, 12, 5, 4, 0, 6, 2, 13],[10, 5, 12, 0, 9, 8, 11, 3, 6, 1, 2, 4, 7, 13]⟩),
  (⟨11,0,3720,0,2⟩,⟨357,[8, 1, 3, 0, 4, 10, 2, 12, 13, 5, 11, 6, 7, 9],[3, 1, 6, 2, 4, 9, 11, 12, 0, 13, 5, 10, 7, 8]⟩),
  (⟨10,0,3720,0,2⟩,⟨357,[8, 1, 3, 0, 4, 11, 2, 12, 13, 5, 10, 6, 7, 9],[3, 1, 6, 2, 4, 9, 11, 12, 0, 13, 10, 5, 7, 8]⟩),
  (⟨9,0,3720,0,2⟩,⟨1728,[10, 11, 1, 9, 0, 4, 3, 2, 5, 7, 12, 13, 6, 8],[4, 2, 7, 6, 5, 8, 12, 9, 13, 3, 0, 1, 10, 11]⟩),
  (⟨12,2048,3720,1,2⟩,⟨705,[12, 3, 0, 1, 8, 6, 13, 14, 11, 4, 9, 7, 5, 10, 2],[2, 3, 14, 1, 9, 12, 5, 11, 4, 10, 13, 8, 0, 6, 7]⟩),
  (⟨12,1024,3720,1,2⟩,⟨705,[12, 3, 0, 1, 8, 6, 13, 14, 10, 4, 9, 7, 5, 11, 2],[2, 3, 14, 1, 9, 12, 5, 11, 4, 10, 8, 13, 0, 6, 7]⟩),
  (⟨12,512,3720,1,2⟩,⟨624,[2, 5, 9, 13, 14, 3, 10, 11, 6, 7, 0, 1, 4, 12, 8],[10, 11, 0, 5, 12, 1, 8, 9, 14, 2, 6, 7, 13, 3, 4]⟩),
  (⟨12,128,3720,1,2⟩,⟨516,[4, 0, 5, 7, 3, 10, 11, 8, 1, 9, 2, 12, 6, 13, 14],[1, 8, 10, 4, 0, 2, 12, 3, 7, 9, 5, 6, 11, 13, 14]⟩),
  (⟨12,8,3720,1,2⟩,⟨1678,[10, 11, 6, 5, 1, 4, 2, 12, 9, 13, 14, 8, 7, 3, 0],[14, 4, 6, 13, 5, 3, 2, 12, 11, 8, 0, 1, 7, 9, 10]⟩)]
def path7_8 : List (Audit64.Path (Codec64.parse key7_8).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_8 : Quick64.row (Codec64.parse key7_8).rows (cert7_8.map Prod.fst) path7_8 = true := by decide
theorem pass7_8 : test key7_8 keys8 cert7_8 = true := by decide +kernel
theorem row7_8 : ready key7_8 keys8 := bundle _ _ cert7_8 path7_8 audit7_8 pass7_8
def key7_4 : Key := [0, 0, 0, 0, 6, 1, 7, 1, 4, 0, 5, 6, 1, 6, 0, 4, 8, 10, 0, 4, 7, 1, 13, 1, 5, 140, 1, 5, 140, 141]
def cert7_4 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1220,[5, 6, 8, 1, 2, 7, 3, 9, 13, 11, 12, 10, 4, 0],[13, 3, 4, 6, 12, 0, 1, 5, 2, 7, 11, 9, 10, 8]⟩)]
def path7_4 : List (Audit64.Path (Codec64.parse key7_4).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_4 : Quick64.row (Codec64.parse key7_4).rows (cert7_4.map Prod.fst) path7_4 = true := by decide
theorem pass7_4 : test key7_4 keys8 cert7_4 = true := by decide +kernel
theorem row7_4 : ready key7_4 keys8 := bundle _ _ cert7_4 path7_4 audit7_4 pass7_4
def key7_523 : Key := [0, 1, 1, 131, 0, 4, 1, 4, 131, 132, 0, 0, 7, 9, 1, 9, 10, 0, 4, 9, 1, 12, 131, 132, 134, 1, 131, 132, 134, 0, 5, 6, 0, 7, 14, 15]
def cert7_523 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨1,[7, 3, 8, 11, 4, 9, 0, 5, 10, 1, 2, 6, 12],[6, 9, 10, 1, 4, 7, 11, 0, 2, 5, 8, 3, 12]⟩),
  (⟨7,0,0,0,1⟩,⟨385,[12, 8, 9, 13, 6, 1, 2, 4, 11, 10, 7, 3, 5, 0],[13, 5, 6, 11, 7, 12, 4, 10, 1, 2, 9, 8, 0, 3]⟩)]
def path7_523 : List (Audit64.Path (Codec64.parse key7_523).rows) := [⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_523 : Quick64.row (Codec64.parse key7_523).rows (cert7_523.map Prod.fst) path7_523 = true := by decide
theorem pass7_523 : test key7_523 keys8 cert7_523 = true := by decide +kernel
theorem row7_523 : ready key7_523 keys8 := bundle _ _ cert7_523 path7_523 audit7_523 pass7_523
def key7_201 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 1, 5, 0, 5, 1, 4, 132, 133, 134, 135, 0, 4, 9, 0, 4, 5, 10, 0, 10, 12, 1, 14, 0, 6, 7, 8]
def cert7_201 : List (Raw64.Move × Ticket) := [
  (⟨5,16,0,0,0⟩,⟨421,[8, 10, 9, 5, 4, 2, 3, 6, 11, 12, 7, 0, 1],[11, 12, 5, 6, 4, 3, 7, 10, 0, 2, 1, 8, 9]⟩),
  (⟨5,8,0,0,0⟩,⟨421,[8, 10, 9, 5, 3, 2, 4, 6, 11, 12, 7, 0, 1],[11, 12, 5, 4, 6, 3, 7, 10, 0, 2, 1, 8, 9]⟩),
  (⟨5,4,0,0,0⟩,⟨421,[8, 10, 9, 5, 2, 3, 4, 6, 11, 12, 7, 0, 1],[11, 12, 4, 5, 6, 3, 7, 10, 0, 2, 1, 8, 9]⟩),
  (⟨5,0,0,0,1⟩,⟨18,[12, 5, 10, 1, 6, 2, 3, 4, 0, 9, 8, 7, 11, 13],[8, 3, 5, 6, 7, 1, 4, 11, 10, 9, 2, 12, 0, 13]⟩)]
def path7_201 : List (Audit64.Path (Codec64.parse key7_201).rows) := [⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_201 : Quick64.row (Codec64.parse key7_201).rows (cert7_201.map Prod.fst) path7_201 = true := by decide
theorem pass7_201 : test key7_201 keys8 cert7_201 = true := by decide +kernel
theorem row7_201 : ready key7_201 keys8 := bundle _ _ cert7_201 path7_201 audit7_201 pass7_201
def key7_123 : Key := [0, 0, 1, 0, 4, 6, 0, 7, 0, 5, 1, 9, 132, 1, 8, 0, 4, 5, 11, 0, 5, 8, 9, 1, 4, 132]
def cert7_123 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨1523,[10, 11, 5, 6, 9, 8, 4, 7, 3, 1, 0, 2],[10, 9, 11, 8, 6, 2, 3, 7, 5, 4, 0, 1]⟩)]
def path7_123 : List (Audit64.Path (Codec64.parse key7_123).rows) := [⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_123 : Quick64.row (Codec64.parse key7_123).rows (cert7_123.map Prod.fst) path7_123 = true := by decide
theorem pass7_123 : test key7_123 keys8 cert7_123 = true := by decide +kernel
theorem row7_123 : ready key7_123 keys8 := bundle _ _ cert7_123 path7_123 audit7_123 pass7_123
def key7_711 : Key := [1, 0, 1, 1, 0, 6, 0, 5, 0, 5, 9, 0, 4, 8, 10, 1, 9, 0, 8, 0, 4, 7, 13, 1, 5, 130, 132, 138, 1, 13, 130, 132, 138, 141]
def cert7_711 : List (Raw64.Move × Ticket) := [
  (⟨0,8,0,0,0⟩,⟨78,[7, 10, 5, 8, 9, 4, 2, 12, 6, 1, 11, 0, 3],[11, 9, 6, 12, 5, 2, 8, 0, 3, 4, 1, 10, 7]⟩),
  (⟨0,0,0,0,1⟩,⟨1236,[13, 1, 6, 8, 2, 10, 0, 11, 12, 5, 7, 3, 4, 9],[6, 1, 4, 11, 12, 9, 2, 10, 3, 13, 5, 7, 8, 0]⟩)]
def path7_711 : List (Audit64.Path (Codec64.parse key7_711).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_711 : Quick64.row (Codec64.parse key7_711).rows (cert7_711.map Prod.fst) path7_711 = true := by decide
theorem pass7_711 : test key7_711 keys8 cert7_711 = true := by decide +kernel
theorem row7_711 : ready key7_711 keys8 := bundle _ _ cert7_711 path7_711 audit7_711 pass7_711
def key7_399 : Key := [0, 1, 0, 0, 0, 6, 7, 1, 6, 131, 1, 6, 131, 135, 0, 5, 10, 1, 4, 1, 4, 0, 7, 9, 11, 0, 4, 7, 8]
def cert7_399 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨138,[5, 0, 2, 8, 3, 11, 7, 10, 1, 9, 4, 6],[1, 8, 2, 4, 10, 0, 11, 6, 3, 9, 7, 5]⟩),
  (⟨5,512,0,0,0⟩,⟨138,[5, 0, 2, 9, 3, 11, 7, 10, 1, 8, 4, 6],[1, 8, 2, 4, 10, 0, 11, 6, 9, 3, 7, 5]⟩),
  (⟨5,0,0,0,1⟩,⟨258,[11, 5, 1, 0, 3, 7, 4, 8, 9, 6, 10, 2, 12],[3, 2, 11, 4, 6, 1, 9, 5, 7, 8, 10, 0, 12]⟩)]
def path7_399 : List (Audit64.Path (Codec64.parse key7_399).rows) := []
theorem audit7_399 : Quick64.row (Codec64.parse key7_399).rows (cert7_399.map Prod.fst) path7_399 = true := by decide
theorem pass7_399 : test key7_399 keys8 cert7_399 = true := by decide +kernel
theorem row7_399 : ready key7_399 keys8 := bundle _ _ cert7_399 path7_399 audit7_399 pass7_399
def key7_899 : Key := [1, 1, 130, 0, 0, 6, 1, 0, 4, 0, 9, 1, 7, 130, 131, 1, 7, 130, 131, 137, 1, 10, 131, 137, 138, 0, 9, 10, 0, 5, 6, 14, 0, 4, 6, 8]
def cert7_899 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨443,[6, 5, 2, 11, 12, 7, 8, 10, 3, 1, 13, 9, 0, 4],[12, 9, 2, 8, 13, 1, 0, 5, 6, 11, 7, 3, 4, 10]⟩)]
def path7_899 : List (Audit64.Path (Codec64.parse key7_899).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_899 : Quick64.row (Codec64.parse key7_899).rows (cert7_899.map Prod.fst) path7_899 = true := by decide
theorem pass7_899 : test key7_899 keys8 cert7_899 = true := by decide +kernel
theorem row7_899 : ready key7_899 keys8 := bundle _ _ cert7_899 path7_899 audit7_899 pass7_899
def key7_658 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 10, 0, 6, 11, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 13, 15, 0, 12, 14, 16]
def cert7_658 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 6, 11, 7, 5, 3, 10, 4, 8, 13, 12, 1, 0, 2],[12, 11, 13, 5, 7, 4, 1, 3, 8, 0, 6, 2, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 11, 1, 10, 13, 6, 2, 9, 3, 14, 0, 12, 4, 7, 5],[10, 2, 6, 8, 12, 14, 5, 13, 0, 7, 3, 1, 11, 4, 9]⟩)]
def path7_658 : List (Audit64.Path (Codec64.parse key7_658).rows) := []
theorem audit7_658 : Quick64.row (Codec64.parse key7_658).rows (cert7_658.map Prod.fst) path7_658 = true := by decide
theorem pass7_658 : test key7_658 keys8 cert7_658 = true := by decide +kernel
theorem row7_658 : ready key7_658 keys8 := bundle _ _ cert7_658 path7_658 audit7_658 pass7_658
def key7_928 : Key := [1, 1, 130, 1, 0, 0, 6, 7, 0, 4, 5, 7, 0, 7, 0, 5, 10, 0, 4, 10, 11, 1, 130, 131, 1, 130, 131, 0, 8, 13, 14]
def cert7_928 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨600,[5, 3, 2, 4, 1, 6, 12, 0, 7, 9, 10, 11, 8],[7, 4, 2, 1, 3, 0, 5, 8, 12, 9, 10, 11, 6]⟩)]
def path7_928 : List (Audit64.Path (Codec64.parse key7_928).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_928 : Quick64.row (Codec64.parse key7_928).rows (cert7_928.map Prod.fst) path7_928 = true := by decide
theorem pass7_928 : test key7_928 keys8 cert7_928 = true := by decide +kernel
theorem row7_928 : ready key7_928 keys8 := bundle _ _ cert7_928 path7_928 audit7_928 pass7_928
end Joined64
