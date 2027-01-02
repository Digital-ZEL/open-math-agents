import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_411 : Key := [0, 1, 0, 0, 6, 0, 6, 0, 7, 1, 8, 1, 8, 136, 1, 9, 136, 137, 1, 9, 136, 137, 138, 0, 4, 5, 1, 4, 1, 4, 0, 6, 7, 14]
def cert7_411 : List (Raw64.Move × Ticket) := [
  (⟨1,256,0,0,1⟩,⟨842,[2, 11, 12, 1, 4, 14, 8, 5, 9, 10, 13, 0, 3, 6, 7],[11, 3, 0, 12, 4, 7, 13, 14, 6, 8, 9, 1, 2, 10, 5]⟩),
  (⟨1,512,0,0,1⟩,⟨842,[2, 11, 12, 1, 4, 14, 9, 5, 8, 10, 13, 0, 3, 6, 7],[11, 3, 0, 12, 4, 7, 13, 14, 8, 6, 9, 1, 2, 10, 5]⟩),
  (⟨1,64,0,0,1⟩,⟨842,[3, 11, 12, 1, 5, 14, 6, 4, 7, 10, 13, 0, 2, 8, 9],[11, 3, 12, 0, 7, 4, 6, 8, 13, 14, 9, 1, 2, 10, 5]⟩),
  (⟨1,128,0,0,1⟩,⟨842,[3, 11, 12, 1, 5, 14, 7, 4, 6, 10, 13, 0, 2, 8, 9],[11, 3, 12, 0, 7, 4, 8, 6, 13, 14, 9, 1, 2, 10, 5]⟩),
  (⟨11,4096,962,0,1⟩,⟨50,[11, 10, 2, 3, 14, 12, 6, 7, 8, 9, 13, 0, 1, 4, 5],[11, 12, 2, 3, 13, 14, 6, 7, 8, 9, 1, 0, 5, 10, 4]⟩)]
def path7_411 : List (Audit64.Path (Codec64.parse key7_411).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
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
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_411 : Quick64.row (Codec64.parse key7_411).rows (cert7_411.map Prod.fst) path7_411 = true := by decide
theorem pass7_411 : test key7_411 keys8 cert7_411 = true := by decide +kernel
theorem row7_411 : ready key7_411 keys8 := bundle _ _ cert7_411 path7_411 audit7_411 pass7_411
def key7_373 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 4, 5, 1, 1, 0, 9, 10, 11, 0, 6, 0, 7, 13, 0, 8, 13, 14, 1, 5, 132, 133, 134, 1, 4, 132, 133, 134, 142]
def cert7_373 : List (Raw64.Move × Ticket) := [
  (⟨7,12288,92,0,0⟩,⟨1875,[2, 3, 4, 12, 13, 5, 0, 1, 6, 7, 9, 10, 11, 8],[6, 7, 0, 1, 2, 5, 8, 9, 13, 10, 11, 12, 3, 4]⟩),
  (⟨6,12288,28,0,0⟩,⟨210,[6, 9, 10, 11, 2, 3, 4, 7, 8, 5, 12, 13, 0, 1],[12, 13, 4, 5, 6, 9, 0, 7, 8, 1, 2, 3, 10, 11]⟩),
  (⟨6,4224,28,0,0⟩,⟨763,[1, 13, 8, 12, 2, 3, 4, 9, 10, 11, 6, 5, 0, 7],[12, 0, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 3, 1]⟩),
  (⟨6,8320,28,0,0⟩,⟨763,[0, 12, 8, 13, 2, 3, 4, 9, 10, 11, 6, 5, 1, 7],[0, 12, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 1, 3]⟩),
  (⟨7,4096,92,0,1⟩,⟨1031,[7, 14, 9, 10, 11, 2, 3, 4, 1, 5, 8, 6, 0, 12, 13],[12, 8, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 13, 14, 1]⟩),
  (⟨7,8192,92,0,1⟩,⟨1031,[7, 14, 9, 10, 11, 2, 3, 4, 0, 5, 8, 6, 1, 13, 12],[8, 12, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 14, 13, 1]⟩),
  (⟨6,4096,28,0,1⟩,⟨291,[6, 5, 7, 13, 0, 14, 8, 1, 2, 3, 4, 9, 10, 11, 12],[4, 7, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 14, 3, 5]⟩),
  (⟨6,8192,28,0,1⟩,⟨291,[6, 5, 7, 12, 1, 14, 8, 0, 2, 3, 4, 9, 10, 11, 13],[7, 4, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 3, 14, 5]⟩),
  (⟨6,128,28,0,1⟩,⟨1259,[7, 0, 1, 2, 3, 4, 12, 13, 5, 6, 14, 8, 9, 10, 11],[1, 2, 3, 4, 5, 8, 9, 0, 11, 12, 13, 14, 6, 7, 10]⟩),
  (⟨4,64,12,0,1⟩,⟨1239,[7, 9, 10, 6, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 3, 0, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨4,128,12,0,1⟩,⟨1239,[6, 9, 10, 7, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 0, 3, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨3,64,4,0,1⟩,⟨1645,[4, 2, 3, 8, 14, 0, 1, 12, 13, 10, 6, 7, 11, 9, 5],[5, 6, 1, 2, 0, 14, 10, 11, 3, 13, 9, 12, 7, 8, 4]⟩),
  (⟨3,128,4,0,1⟩,⟨1645,[4, 2, 3, 8, 14, 0, 1, 12, 13, 10, 7, 6, 11, 9, 5],[5, 6, 1, 2, 0, 14, 11, 10, 3, 13, 9, 12, 7, 8, 4]⟩),
  (⟨2,64,0,0,1⟩,⟨438,[0, 1, 10, 11, 2, 8, 6, 3, 4, 12, 13, 5, 9, 7, 14],[0, 1, 4, 7, 8, 11, 6, 13, 5, 12, 2, 3, 9, 10, 14]⟩),
  (⟨2,128,0,0,1⟩,⟨438,[0, 1, 10, 11, 2, 8, 7, 3, 4, 12, 13, 5, 9, 6, 14],[0, 1, 4, 7, 8, 11, 13, 6, 5, 12, 2, 3, 9, 10, 14]⟩),
  (⟨14,12416,12508,1,0⟩,⟨451,[0, 1, 9, 10, 11, 7, 2, 3, 4, 14, 5, 8, 6, 12, 13],[0, 1, 6, 7, 8, 10, 12, 5, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12352,12508,1,0⟩,⟨451,[0, 1, 9, 10, 11, 6, 2, 3, 4, 14, 5, 8, 7, 12, 13],[0, 1, 6, 7, 8, 10, 5, 12, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12304,12508,1,0⟩,⟨919,[14, 2, 3, 11, 8, 0, 1, 5, 6, 7, 4, 9, 10, 12, 13],[5, 6, 1, 2, 10, 7, 8, 9, 4, 11, 12, 3, 13, 14, 0]⟩),
  (⟨14,8336,12508,1,0⟩,⟨1170,[4, 1, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 13, 12, 0],[14, 1, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4240,12508,1,0⟩,⟨1170,[4, 0, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 12, 13, 1],[1, 14, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,8272,12508,1,0⟩,⟨1170,[4, 1, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 13, 12, 0],[14, 1, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4176,12508,1,0⟩,⟨1170,[4, 0, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 12, 13, 1],[1, 14, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,12296,12508,1,0⟩,⟨919,[14, 2, 4, 10, 8, 0, 1, 5, 6, 7, 3, 9, 11, 12, 13],[5, 6, 1, 10, 2, 7, 8, 9, 4, 11, 3, 12, 13, 14, 0]⟩),
  (⟨14,8328,12508,1,0⟩,⟨1170,[3, 1, 10, 5, 8, 14, 2, 4, 6, 9, 11, 7, 13, 12, 0],[14, 1, 6, 0, 7, 3, 8, 11, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4232,12508,1,0⟩,⟨1170,[3, 0, 10, 5, 8, 14, 2, 4, 6, 9, 11, 7, 12, 13, 1],[1, 14, 6, 0, 7, 3, 8, 11, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8264,12508,1,0⟩,⟨1170,[3, 1, 10, 5, 8, 14, 2, 4, 7, 9, 11, 6, 13, 12, 0],[14, 1, 6, 0, 7, 3, 11, 8, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4168,12508,1,0⟩,⟨1170,[3, 0, 10, 5, 8, 14, 2, 4, 7, 9, 11, 6, 12, 13, 1],[1, 14, 6, 0, 7, 3, 11, 8, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8216,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 9, 0, 13, 12, 2, 5, 10, 11, 1],[7, 14, 10, 1, 2, 11, 3, 4, 5, 6, 12, 13, 9, 8, 0]⟩),
  (⟨14,4120,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 9, 1, 12, 13, 2, 5, 10, 11, 0],[14, 7, 10, 1, 2, 11, 3, 4, 5, 6, 12, 13, 8, 9, 0]⟩),
  (⟨14,152,12508,1,0⟩,⟨1769,[3, 4, 2, 0, 1, 14, 6, 8, 9, 5, 10, 11, 7, 12, 13],[3, 4, 2, 0, 1, 9, 6, 12, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,88,12508,1,0⟩,⟨1769,[3, 4, 2, 0, 1, 14, 7, 8, 9, 5, 10, 11, 6, 12, 13],[3, 4, 2, 0, 1, 9, 12, 6, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,12292,12508,1,0⟩,⟨919,[14, 3, 4, 9, 8, 0, 1, 5, 6, 7, 2, 10, 11, 12, 13],[5, 6, 10, 1, 2, 7, 8, 9, 4, 3, 11, 12, 13, 14, 0]⟩),
  (⟨14,8324,12508,1,0⟩,⟨1170,[2, 1, 9, 5, 8, 14, 3, 4, 6, 10, 11, 7, 13, 12, 0],[14, 1, 0, 6, 7, 3, 8, 11, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4228,12508,1,0⟩,⟨1170,[2, 0, 9, 5, 8, 14, 3, 4, 6, 10, 11, 7, 12, 13, 1],[1, 14, 0, 6, 7, 3, 8, 11, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8260,12508,1,0⟩,⟨1170,[2, 1, 9, 5, 8, 14, 3, 4, 7, 10, 11, 6, 13, 12, 0],[14, 1, 0, 6, 7, 3, 11, 8, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4164,12508,1,0⟩,⟨1170,[2, 0, 9, 5, 8, 14, 3, 4, 7, 10, 11, 6, 12, 13, 1],[1, 14, 0, 6, 7, 3, 11, 8, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8212,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 10, 0, 13, 12, 3, 5, 9, 11, 1],[7, 14, 1, 10, 2, 11, 3, 4, 5, 12, 6, 13, 9, 8, 0]⟩),
  (⟨14,4116,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 10, 1, 12, 13, 3, 5, 9, 11, 0],[14, 7, 1, 10, 2, 11, 3, 4, 5, 12, 6, 13, 8, 9, 0]⟩),
  (⟨14,148,12508,1,0⟩,⟨1769,[2, 4, 3, 0, 1, 14, 6, 8, 10, 5, 9, 11, 7, 12, 13],[3, 4, 0, 2, 1, 9, 6, 12, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,84,12508,1,0⟩,⟨1769,[2, 4, 3, 0, 1, 14, 7, 8, 10, 5, 9, 11, 6, 12, 13],[3, 4, 0, 2, 1, 9, 12, 6, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,8204,12508,1,0⟩,⟨1073,[14, 2, 3, 6, 7, 8, 11, 0, 13, 12, 4, 5, 9, 10, 1],[7, 14, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 9, 8, 0]⟩),
  (⟨14,4108,12508,1,0⟩,⟨1073,[14, 2, 3, 6, 7, 8, 11, 1, 12, 13, 4, 5, 9, 10, 0],[14, 7, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 8, 9, 0]⟩),
  (⟨14,140,12508,1,0⟩,⟨1769,[2, 3, 4, 0, 1, 14, 6, 8, 11, 5, 9, 10, 7, 12, 13],[3, 4, 0, 1, 2, 9, 6, 12, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,76,12508,1,0⟩,⟨1769,[2, 3, 4, 0, 1, 14, 7, 8, 11, 5, 9, 10, 6, 12, 13],[3, 4, 0, 1, 2, 9, 12, 6, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,28,12508,1,0⟩,⟨445,[0, 1, 9, 10, 11, 5, 8, 6, 7, 14, 2, 3, 4, 12, 13],[0, 1, 10, 11, 12, 5, 7, 8, 6, 2, 3, 4, 13, 14, 9]⟩)]
def path7_373 : List (Audit64.Path (Codec64.parse key7_373).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_373 : Quick64.row (Codec64.parse key7_373).rows (cert7_373.map Prod.fst) path7_373 = true := by decide
theorem pass7_373 : test key7_373 keys8 cert7_373 = true := by decide +kernel
theorem row7_373 : ready key7_373 keys8 := bundle _ _ cert7_373 path7_373 audit7_373 pass7_373
def key7_815 : Key := [1, 1, 0, 4, 1, 130, 0, 6, 0, 0, 6, 9, 1, 10, 133, 0, 7, 9, 1, 0, 8, 12, 13, 0, 5, 8, 9]
def cert7_815 : List (Raw64.Move × Ticket) := [
  (⟨7,512,11,0,1⟩,⟨1093,[0, 10, 11, 6, 12, 8, 7, 3, 5, 9, 1, 4, 2],[0, 10, 12, 7, 11, 8, 3, 6, 5, 9, 1, 2, 4]⟩),
  (⟨7,0,651,0,2⟩,⟨1576,[3, 12, 13, 7, 6, 5, 2, 9, 0, 4, 11, 10, 8, 1],[8, 13, 6, 0, 9, 5, 4, 3, 12, 7, 11, 10, 1, 2]⟩),
  (⟨3,0,651,0,2⟩,⟨1576,[7, 12, 13, 3, 8, 5, 10, 0, 9, 4, 11, 2, 6, 1],[7, 13, 11, 3, 9, 5, 12, 0, 4, 8, 6, 10, 1, 2]⟩),
  (⟨1,0,651,0,2⟩,⟨1798,[0, 3, 7, 9, 4, 5, 12, 13, 11, 2, 6, 8, 10, 1],[0, 13, 9, 1, 4, 5, 10, 2, 11, 3, 12, 8, 6, 7]⟩),
  (⟨0,0,651,0,2⟩,⟨1576,[9, 12, 13, 0, 2, 4, 6, 3, 7, 5, 11, 8, 10, 1],[3, 13, 4, 7, 5, 9, 6, 8, 11, 0, 12, 10, 1, 2]⟩),
  (⟨12,514,651,1,1⟩,⟨1777,[0, 9, 3, 6, 13, 11, 5, 4, 1, 2, 7, 8, 10, 12],[0, 8, 9, 2, 7, 6, 3, 10, 11, 1, 12, 5, 13, 4]⟩),
  (⟨12,130,651,1,1⟩,⟨1777,[3, 7, 0, 10, 13, 11, 4, 5, 1, 8, 9, 2, 6, 12],[2, 8, 11, 0, 6, 7, 12, 1, 9, 10, 3, 5, 13, 4]⟩),
  (⟨12,10,651,1,1⟩,⟨1777,[7, 3, 9, 2, 13, 11, 4, 5, 1, 6, 0, 10, 8, 12],[10, 8, 3, 1, 6, 7, 9, 0, 12, 2, 11, 5, 13, 4]⟩),
  (⟨12,3,651,1,1⟩,⟨1777,[9, 0, 7, 8, 13, 11, 5, 4, 1, 10, 3, 6, 2, 12],[1, 8, 12, 10, 7, 6, 11, 2, 3, 0, 9, 5, 13, 4]⟩),
  (⟨9,0,651,0,2⟩,⟨1576,[0, 12, 13, 9, 10, 4, 8, 7, 3, 5, 11, 6, 2, 1],[0, 13, 12, 8, 5, 9, 11, 7, 6, 3, 4, 10, 1, 2]⟩),
  (⟨12,512,651,1,2⟩,⟨1767,[7, 0, 1, 4, 11, 12, 9, 5, 2, 8, 3, 13, 14, 10, 6],[1, 2, 8, 10, 3, 7, 14, 0, 9, 6, 13, 4, 5, 11, 12]⟩),
  (⟨12,128,651,1,2⟩,⟨1767,[9, 3, 1, 5, 11, 12, 7, 4, 8, 2, 0, 13, 14, 6, 10],[10, 2, 9, 1, 7, 3, 13, 6, 8, 0, 14, 4, 5, 11, 12]⟩),
  (⟨12,8,651,1,2⟩,⟨1767,[0, 7, 1, 5, 11, 12, 3, 4, 6, 10, 9, 13, 14, 8, 2],[0, 2, 14, 6, 7, 3, 8, 1, 13, 10, 9, 4, 5, 11, 12]⟩),
  (⟨12,2,651,1,2⟩,⟨1393,[1, 12, 11, 2, 6, 8, 10, 13, 14, 0, 3, 7, 9, 4, 5],[9, 0, 3, 10, 13, 14, 4, 11, 5, 12, 6, 2, 1, 7, 8]⟩),
  (⟨12,1,651,1,2⟩,⟨1767,[3, 9, 1, 4, 11, 12, 0, 5, 10, 6, 7, 13, 14, 2, 8],[6, 2, 13, 0, 3, 7, 9, 10, 14, 1, 8, 4, 5, 11, 12]⟩)]
def path7_815 : List (Audit64.Path (Codec64.parse key7_815).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_815 : Quick64.row (Codec64.parse key7_815).rows (cert7_815.map Prod.fst) path7_815 = true := by decide
theorem pass7_815 : test key7_815 keys8 cert7_815 = true := by decide +kernel
theorem row7_815 : ready key7_815 keys8 := bundle _ _ cert7_815 path7_815 audit7_815 pass7_815
def key7_140 : Key := [0, 0, 1, 0, 6, 0, 5, 0, 4, 8, 0, 4, 5, 1, 9, 1, 8, 137, 1, 7, 1, 4, 137, 138, 1, 5, 137, 138, 140, 0, 7, 10, 13]
def cert7_140 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨561,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_140 : List (Audit64.Path (Codec64.parse key7_140).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_140 : Quick64.row (Codec64.parse key7_140).rows (cert7_140.map Prod.fst) path7_140 = true := by decide
theorem pass7_140 : test key7_140 keys8 cert7_140 = true := by decide +kernel
theorem row7_140 : ready key7_140 keys8 := bundle _ _ cert7_140 path7_140 audit7_140 pass7_140
def key7_706 : Key := [1, 0, 1, 0, 5, 0, 5, 6, 1, 130, 1, 130, 135, 1, 130, 135, 136, 0, 9, 10, 11, 1, 5, 7, 0, 8, 0, 7, 14, 0, 4, 14, 15]
def cert7_706 : List (Raw64.Move × Ticket) := [
  (⟨9,128,0,0,0⟩,⟨1679,[5, 6, 11, 3, 1, 2, 10, 7, 4, 8, 9, 0, 12],[11, 4, 5, 3, 8, 0, 1, 7, 9, 10, 6, 2, 12]⟩),
  (⟨9,64,0,0,0⟩,⟨1679,[5, 7, 11, 3, 1, 2, 10, 6, 4, 8, 9, 0, 12],[11, 4, 5, 3, 8, 0, 7, 1, 9, 10, 6, 2, 12]⟩),
  (⟨9,32,0,0,0⟩,⟨1679,[6, 7, 11, 3, 1, 2, 10, 5, 4, 8, 9, 0, 12],[11, 4, 5, 3, 8, 7, 0, 1, 9, 10, 6, 2, 12]⟩),
  (⟨9,0,0,0,1⟩,⟨268,[4, 9, 0, 1, 5, 6, 7, 10, 11, 2, 8, 12, 3, 13],[2, 3, 9, 12, 0, 4, 5, 6, 10, 1, 7, 8, 11, 13]⟩)]
def path7_706 : List (Audit64.Path (Codec64.parse key7_706).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_706 : Quick64.row (Codec64.parse key7_706).rows (cert7_706.map Prod.fst) path7_706 = true := by decide
theorem pass7_706 : test key7_706 keys8 cert7_706 = true := by decide +kernel
theorem row7_706 : ready key7_706 keys8 := bundle _ _ cert7_706 path7_706 audit7_706 pass7_706
def key7_533 : Key := [0, 1, 1, 131, 1, 4, 0, 0, 0, 8, 9, 0, 4, 8, 1, 4, 10, 0, 8, 11, 1, 13, 131, 132, 0, 5, 6, 9, 1, 9, 131, 132, 138, 140]
def cert7_533 : List (Raw64.Move × Ticket) := [
  (⟨8,1024,0,0,0⟩,⟨414,[6, 5, 9, 0, 1, 2, 7, 11, 8, 10, 4, 3, 12],[3, 4, 5, 11, 10, 1, 0, 6, 8, 2, 9, 7, 12]⟩),
  (⟨8,8,0,0,0⟩,⟨1373,[10, 9, 11, 12, 7, 6, 4, 3, 1, 2, 0, 8, 5],[10, 8, 9, 7, 6, 12, 5, 4, 11, 1, 0, 2, 3]⟩),
  (⟨8,0,0,0,1⟩,⟨1268,[3, 7, 13, 5, 10, 8, 6, 11, 0, 12, 1, 2, 4, 9],[8, 10, 11, 0, 12, 3, 6, 1, 5, 13, 4, 7, 9, 2]⟩)]
def path7_533 : List (Audit64.Path (Codec64.parse key7_533).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_533 : Quick64.row (Codec64.parse key7_533).rows (cert7_533.map Prod.fst) path7_533 = true := by decide
theorem pass7_533 : test key7_533 keys8 cert7_533 = true := by decide +kernel
theorem row7_533 : ready key7_533 keys8 := bundle _ _ cert7_533 path7_533 audit7_533 pass7_533
def key7_252 : Key := [0, 0, 4, 0, 0, 6, 0, 1, 4, 5, 0, 5, 6, 8, 0, 4, 7, 8, 1, 6, 1, 7, 138, 1, 8, 138, 139]
def cert7_252 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨731,[5, 10, 2, 3, 4, 8, 9, 11, 0, 1, 6, 7],[8, 9, 2, 3, 4, 0, 10, 11, 5, 6, 1, 7]⟩)]
def path7_252 : List (Audit64.Path (Codec64.parse key7_252).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_252 : Quick64.row (Codec64.parse key7_252).rows (cert7_252.map Prod.fst) path7_252 = true := by decide
theorem pass7_252 : test key7_252 keys8 cert7_252 = true := by decide +kernel
theorem row7_252 : ready key7_252 keys8 := bundle _ _ cert7_252 path7_252 audit7_252 pass7_252
def key7_929 : Key := [1, 1, 130, 1, 0, 6, 0, 0, 1, 7, 8, 130, 131, 0, 4, 5, 0, 9, 11, 1, 8, 130, 131, 1, 130, 131, 0, 8, 9, 12, 0, 7, 9, 14]
def cert7_929 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨240,[7, 3, 6, 0, 1, 4, 12, 5, 11, 8, 9, 10, 2, 13],[3, 4, 12, 1, 5, 7, 2, 0, 9, 10, 11, 8, 6, 13]⟩)]
def path7_929 : List (Audit64.Path (Codec64.parse key7_929).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_929 : Quick64.row (Codec64.parse key7_929).rows (cert7_929.map Prod.fst) path7_929 = true := by decide
theorem pass7_929 : test key7_929 keys8 cert7_929 = true := by decide +kernel
theorem row7_929 : ready key7_929 keys8 := bundle _ _ cert7_929 path7_929 audit7_929 pass7_929
def key7_609 : Key := [1, 0, 0, 0, 5, 6, 1, 130, 0, 5, 7, 8, 0, 6, 8, 1, 6, 1, 130, 0, 4, 10, 0, 5, 12, 13]
def cert7_609 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨537,[3, 5, 1, 0, 2, 4, 9, 8, 6, 10, 7, 11],[3, 2, 4, 0, 5, 1, 8, 10, 7, 6, 9, 11]⟩)]
def path7_609 : List (Audit64.Path (Codec64.parse key7_609).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_609 : Quick64.row (Codec64.parse key7_609).rows (cert7_609.map Prod.fst) path7_609 = true := by decide
theorem pass7_609 : test key7_609 keys8 cert7_609 = true := by decide +kernel
theorem row7_609 : ready key7_609 keys8 := bundle _ _ cert7_609 path7_609 audit7_609 pass7_609
def key7_192 : Key := [0, 0, 1, 1, 132, 1, 5, 132, 133, 0, 0, 4, 9, 1, 132, 133, 134, 0, 9, 10, 11, 1, 9, 0, 5, 6, 7, 0, 4, 5, 11, 1, 4, 132, 133, 134, 137]
def cert7_192 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨1176,[13, 0, 7, 11, 4, 5, 8, 10, 1, 9, 12, 2, 3, 6],[1, 8, 11, 12, 4, 5, 13, 2, 6, 9, 7, 3, 10, 0]⟩)]
def path7_192 : List (Audit64.Path (Codec64.parse key7_192).rows) := [⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_192 : Quick64.row (Codec64.parse key7_192).rows (cert7_192.map Prod.fst) path7_192 = true := by decide
theorem pass7_192 : test key7_192 keys8 cert7_192 = true := by decide +kernel
theorem row7_192 : ready key7_192 keys8 := bundle _ _ cert7_192 path7_192 audit7_192 pass7_192
def key7_657 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 10, 0, 6, 11, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 14, 0, 13, 15, 16]
def cert7_657 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 6, 11, 7, 5, 3, 10, 4, 8, 12, 13, 1, 0, 2],[12, 11, 13, 5, 7, 4, 1, 3, 8, 0, 6, 2, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 11, 1, 10, 12, 6, 2, 9, 3, 14, 0, 13, 4, 7, 5],[10, 2, 6, 8, 12, 14, 5, 13, 0, 7, 3, 1, 4, 11, 9]⟩)]
def path7_657 : List (Audit64.Path (Codec64.parse key7_657).rows) := []
theorem audit7_657 : Quick64.row (Codec64.parse key7_657).rows (cert7_657.map Prod.fst) path7_657 = true := by decide
theorem pass7_657 : test key7_657 keys8 cert7_657 = true := by decide +kernel
theorem row7_657 : ready key7_657 keys8 := bundle _ _ cert7_657 path7_657 audit7_657 pass7_657
def key7_922 : Key := [1, 1, 130, 0, 4, 5, 0, 1, 130, 131, 0, 0, 8, 9, 0, 4, 7, 10, 1, 130, 131, 134, 0, 7, 12, 0, 6, 9, 13, 1, 9, 130, 131, 134, 138, 1, 7]
def cert7_922 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨927,[10, 1, 8, 6, 2, 9, 12, 13, 0, 3, 11, 4, 5, 7],[8, 1, 4, 9, 11, 12, 3, 13, 2, 5, 0, 10, 6, 7]⟩)]
def path7_922 : List (Audit64.Path (Codec64.parse key7_922).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_922 : Quick64.row (Codec64.parse key7_922).rows (cert7_922.map Prod.fst) path7_922 = true := by decide
theorem pass7_922 : test key7_922 keys8 cert7_922 = true := by decide +kernel
theorem row7_922 : ready key7_922 keys8 := bundle _ _ cert7_922 path7_922 audit7_922 pass7_922
end Joined64
