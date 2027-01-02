import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_414 : Key := [0, 1, 0, 0, 6, 0, 7, 0, 6, 1, 9, 1, 9, 136, 1, 8, 136, 137, 1, 8, 136, 137, 138, 0, 4, 5, 1, 4, 1, 4, 0, 6, 7, 14]
def cert7_414 : List (Raw64.Move × Ticket) := [
  (⟨1,256,0,0,1⟩,⟨842,[2, 11, 12, 1, 5, 14, 8, 4, 9, 10, 13, 0, 3, 6, 7],[11, 3, 0, 12, 7, 4, 13, 14, 6, 8, 9, 1, 2, 10, 5]⟩),
  (⟨1,512,0,0,1⟩,⟨842,[2, 11, 12, 1, 5, 14, 9, 4, 8, 10, 13, 0, 3, 6, 7],[11, 3, 0, 12, 7, 4, 13, 14, 8, 6, 9, 1, 2, 10, 5]⟩),
  (⟨1,64,0,0,1⟩,⟨842,[3, 11, 12, 1, 4, 14, 6, 5, 7, 10, 13, 0, 2, 8, 9],[11, 3, 12, 0, 4, 7, 6, 8, 13, 14, 9, 1, 2, 10, 5]⟩),
  (⟨1,128,0,0,1⟩,⟨842,[3, 11, 12, 1, 4, 14, 7, 5, 6, 10, 13, 0, 2, 8, 9],[11, 3, 12, 0, 4, 7, 8, 6, 13, 14, 9, 1, 2, 10, 5]⟩),
  (⟨11,4096,962,0,1⟩,⟨52,[11, 10, 2, 3, 14, 12, 6, 7, 8, 9, 13, 0, 1, 4, 5],[11, 12, 2, 3, 13, 14, 6, 7, 8, 9, 1, 0, 5, 10, 4]⟩)]
def path7_414 : List (Audit64.Path (Codec64.parse key7_414).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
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
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_414 : Quick64.row (Codec64.parse key7_414).rows (cert7_414.map Prod.fst) path7_414 = true := by decide
theorem pass7_414 : test key7_414 keys8 cert7_414 = true := by decide +kernel
theorem row7_414 : ready key7_414 keys8 := bundle _ _ cert7_414 path7_414 audit7_414 pass7_414
def key7_375 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 4, 5, 1, 1, 0, 9, 10, 11, 0, 7, 0, 6, 13, 0, 8, 13, 14, 1, 5, 132, 133, 134, 1, 4, 132, 133, 134, 142]
def cert7_375 : List (Raw64.Move × Ticket) := [
  (⟨7,12288,92,0,0⟩,⟨1876,[2, 3, 4, 12, 13, 5, 0, 1, 6, 7, 9, 10, 11, 8],[6, 7, 0, 1, 2, 5, 8, 9, 13, 10, 11, 12, 3, 4]⟩),
  (⟨6,12288,28,0,0⟩,⟨212,[6, 9, 10, 11, 2, 3, 4, 7, 8, 5, 12, 13, 0, 1],[12, 13, 4, 5, 6, 9, 0, 7, 8, 1, 2, 3, 10, 11]⟩),
  (⟨6,4224,28,0,0⟩,⟨764,[1, 13, 8, 12, 2, 3, 4, 9, 10, 11, 6, 5, 0, 7],[12, 0, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 3, 1]⟩),
  (⟨6,8320,28,0,0⟩,⟨764,[0, 12, 8, 13, 2, 3, 4, 9, 10, 11, 6, 5, 1, 7],[0, 12, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 1, 3]⟩),
  (⟨7,4096,92,0,1⟩,⟨1032,[7, 14, 9, 10, 11, 2, 3, 4, 1, 5, 8, 6, 0, 12, 13],[12, 8, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 13, 14, 1]⟩),
  (⟨7,8192,92,0,1⟩,⟨1032,[7, 14, 9, 10, 11, 2, 3, 4, 0, 5, 8, 6, 1, 13, 12],[8, 12, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 14, 13, 1]⟩),
  (⟨6,4096,28,0,1⟩,⟨292,[6, 5, 7, 13, 0, 14, 8, 1, 2, 3, 4, 9, 10, 11, 12],[4, 7, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 14, 3, 5]⟩),
  (⟨6,8192,28,0,1⟩,⟨292,[6, 5, 7, 12, 1, 14, 8, 0, 2, 3, 4, 9, 10, 11, 13],[7, 4, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 3, 14, 5]⟩),
  (⟨6,128,28,0,1⟩,⟨1260,[7, 0, 1, 2, 3, 4, 12, 13, 5, 6, 14, 8, 9, 10, 11],[1, 2, 3, 4, 5, 8, 9, 0, 11, 12, 13, 14, 6, 7, 10]⟩),
  (⟨4,64,12,0,1⟩,⟨1241,[7, 9, 10, 6, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 3, 0, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨4,128,12,0,1⟩,⟨1241,[6, 9, 10, 7, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 0, 3, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨3,64,4,0,1⟩,⟨1645,[4, 2, 3, 8, 14, 0, 1, 12, 13, 9, 6, 7, 11, 10, 5],[5, 6, 1, 2, 0, 14, 10, 11, 3, 9, 13, 12, 7, 8, 4]⟩),
  (⟨3,128,4,0,1⟩,⟨1645,[4, 2, 3, 8, 14, 0, 1, 12, 13, 9, 7, 6, 11, 10, 5],[5, 6, 1, 2, 0, 14, 11, 10, 3, 9, 13, 12, 7, 8, 4]⟩),
  (⟨2,64,0,0,1⟩,⟨438,[0, 1, 9, 11, 2, 8, 6, 3, 4, 12, 13, 5, 10, 7, 14],[0, 1, 4, 7, 8, 11, 6, 13, 5, 2, 12, 3, 9, 10, 14]⟩),
  (⟨2,128,0,0,1⟩,⟨438,[0, 1, 9, 11, 2, 8, 7, 3, 4, 12, 13, 5, 10, 6, 14],[0, 1, 4, 7, 8, 11, 13, 6, 5, 2, 12, 3, 9, 10, 14]⟩),
  (⟨14,12416,12508,1,0⟩,⟨453,[0, 1, 9, 10, 11, 7, 2, 3, 4, 14, 5, 8, 6, 12, 13],[0, 1, 6, 7, 8, 10, 12, 5, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12352,12508,1,0⟩,⟨453,[0, 1, 9, 10, 11, 6, 2, 3, 4, 14, 5, 8, 7, 12, 13],[0, 1, 6, 7, 8, 10, 5, 12, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12304,12508,1,0⟩,⟨921,[14, 2, 3, 11, 8, 0, 1, 5, 6, 7, 4, 9, 10, 12, 13],[5, 6, 1, 2, 10, 7, 8, 9, 4, 11, 12, 3, 13, 14, 0]⟩),
  (⟨14,8336,12508,1,0⟩,⟨1171,[4, 1, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 13, 12, 0],[14, 1, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4240,12508,1,0⟩,⟨1171,[4, 0, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 12, 13, 1],[1, 14, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,8272,12508,1,0⟩,⟨1171,[4, 1, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 13, 12, 0],[14, 1, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4176,12508,1,0⟩,⟨1171,[4, 0, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 12, 13, 1],[1, 14, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,12296,12508,1,0⟩,⟨919,[14, 2, 4, 9, 8, 0, 1, 5, 6, 7, 3, 10, 11, 12, 13],[5, 6, 1, 10, 2, 7, 8, 9, 4, 3, 11, 12, 13, 14, 0]⟩),
  (⟨14,8328,12508,1,0⟩,⟨1170,[3, 1, 9, 5, 8, 14, 2, 4, 6, 10, 11, 7, 13, 12, 0],[14, 1, 6, 0, 7, 3, 8, 11, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4232,12508,1,0⟩,⟨1170,[3, 0, 9, 5, 8, 14, 2, 4, 6, 10, 11, 7, 12, 13, 1],[1, 14, 6, 0, 7, 3, 8, 11, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8264,12508,1,0⟩,⟨1170,[3, 1, 9, 5, 8, 14, 2, 4, 7, 10, 11, 6, 13, 12, 0],[14, 1, 6, 0, 7, 3, 11, 8, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4168,12508,1,0⟩,⟨1170,[3, 0, 9, 5, 8, 14, 2, 4, 7, 10, 11, 6, 12, 13, 1],[1, 14, 6, 0, 7, 3, 11, 8, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8216,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 10, 0, 13, 12, 2, 5, 9, 11, 1],[7, 14, 10, 1, 2, 11, 3, 4, 5, 12, 6, 13, 9, 8, 0]⟩),
  (⟨14,4120,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 10, 1, 12, 13, 2, 5, 9, 11, 0],[14, 7, 10, 1, 2, 11, 3, 4, 5, 12, 6, 13, 8, 9, 0]⟩),
  (⟨14,152,12508,1,0⟩,⟨1769,[3, 4, 2, 0, 1, 14, 6, 8, 10, 5, 9, 11, 7, 12, 13],[3, 4, 2, 0, 1, 9, 6, 12, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,88,12508,1,0⟩,⟨1769,[3, 4, 2, 0, 1, 14, 7, 8, 10, 5, 9, 11, 6, 12, 13],[3, 4, 2, 0, 1, 9, 12, 6, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,12292,12508,1,0⟩,⟨919,[14, 3, 4, 10, 8, 0, 1, 5, 6, 7, 2, 9, 11, 12, 13],[5, 6, 10, 1, 2, 7, 8, 9, 4, 11, 3, 12, 13, 14, 0]⟩),
  (⟨14,8324,12508,1,0⟩,⟨1170,[2, 1, 10, 5, 8, 14, 3, 4, 6, 9, 11, 7, 13, 12, 0],[14, 1, 0, 6, 7, 3, 8, 11, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4228,12508,1,0⟩,⟨1170,[2, 0, 10, 5, 8, 14, 3, 4, 6, 9, 11, 7, 12, 13, 1],[1, 14, 0, 6, 7, 3, 8, 11, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8260,12508,1,0⟩,⟨1170,[2, 1, 10, 5, 8, 14, 3, 4, 7, 9, 11, 6, 13, 12, 0],[14, 1, 0, 6, 7, 3, 11, 8, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4164,12508,1,0⟩,⟨1170,[2, 0, 10, 5, 8, 14, 3, 4, 7, 9, 11, 6, 12, 13, 1],[1, 14, 0, 6, 7, 3, 11, 8, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8212,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 9, 0, 13, 12, 3, 5, 10, 11, 1],[7, 14, 1, 10, 2, 11, 3, 4, 5, 6, 12, 13, 9, 8, 0]⟩),
  (⟨14,4116,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 9, 1, 12, 13, 3, 5, 10, 11, 0],[14, 7, 1, 10, 2, 11, 3, 4, 5, 6, 12, 13, 8, 9, 0]⟩),
  (⟨14,148,12508,1,0⟩,⟨1769,[2, 4, 3, 0, 1, 14, 6, 8, 9, 5, 10, 11, 7, 12, 13],[3, 4, 0, 2, 1, 9, 6, 12, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,84,12508,1,0⟩,⟨1769,[2, 4, 3, 0, 1, 14, 7, 8, 9, 5, 10, 11, 6, 12, 13],[3, 4, 0, 2, 1, 9, 12, 6, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,8204,12508,1,0⟩,⟨1074,[14, 2, 3, 6, 7, 8, 11, 0, 13, 12, 4, 5, 9, 10, 1],[7, 14, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 9, 8, 0]⟩),
  (⟨14,4108,12508,1,0⟩,⟨1074,[14, 2, 3, 6, 7, 8, 11, 1, 12, 13, 4, 5, 9, 10, 0],[14, 7, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 8, 9, 0]⟩),
  (⟨14,140,12508,1,0⟩,⟨1771,[2, 3, 4, 0, 1, 14, 6, 8, 11, 5, 9, 10, 7, 12, 13],[3, 4, 0, 1, 2, 9, 6, 12, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,76,12508,1,0⟩,⟨1771,[2, 3, 4, 0, 1, 14, 7, 8, 11, 5, 9, 10, 6, 12, 13],[3, 4, 0, 1, 2, 9, 12, 6, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,28,12508,1,0⟩,⟨447,[0, 1, 9, 10, 11, 5, 8, 6, 7, 14, 2, 3, 4, 12, 13],[0, 1, 10, 11, 12, 5, 7, 8, 6, 2, 3, 4, 13, 14, 9]⟩)]
def path7_375 : List (Audit64.Path (Codec64.parse key7_375).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_375 : Quick64.row (Codec64.parse key7_375).rows (cert7_375.map Prod.fst) path7_375 = true := by decide
theorem pass7_375 : test key7_375 keys8 cert7_375 = true := by decide +kernel
theorem row7_375 : ready key7_375 keys8 := bundle _ _ cert7_375 path7_375 audit7_375 pass7_375
def key7_32 : Key := [0, 0, 0, 1, 4, 1, 1, 0, 4, 6, 0, 4, 5, 10, 0, 6, 9, 0, 5, 8, 12, 1, 5, 133, 1, 6, 133]
def cert7_32 : List (Raw64.Move × Ticket) := [
  (⟨10,2048,56,0,1⟩,⟨1458,[12, 11, 6, 9, 0, 4, 1, 8, 5, 10, 3, 2, 7],[4, 6, 11, 10, 5, 8, 2, 12, 7, 3, 9, 1, 0]⟩),
  (⟨5,0,3128,0,2⟩,⟨1338,[10, 9, 11, 2, 5, 7, 3, 12, 13, 0, 1, 6, 8, 4],[9, 10, 3, 6, 13, 4, 11, 5, 12, 1, 0, 2, 7, 8]⟩),
  (⟨4,0,3128,0,2⟩,⟨1338,[11, 8, 10, 1, 4, 6, 3, 12, 13, 0, 2, 7, 9, 5],[9, 3, 10, 6, 4, 13, 5, 11, 1, 12, 2, 0, 7, 8]⟩),
  (⟨3,0,3128,0,2⟩,⟨1497,[12, 13, 8, 9, 3, 6, 7, 4, 5, 1, 2, 0, 10, 11],[11, 9, 10, 4, 7, 8, 5, 6, 2, 3, 12, 13, 0, 1]⟩),
  (⟨12,2080,3128,1,1⟩,⟨1332,[4, 8, 11, 6, 3, 12, 13, 1, 2, 7, 0, 5, 10, 9],[10, 7, 8, 4, 0, 11, 3, 9, 1, 13, 12, 2, 5, 6]⟩),
  (⟨12,1040,3128,1,1⟩,⟨1332,[5, 9, 10, 7, 3, 12, 13, 2, 1, 6, 0, 4, 11, 8],[10, 8, 7, 4, 11, 0, 9, 3, 13, 1, 2, 12, 5, 6]⟩),
  (⟨12,48,3128,1,1⟩,⟨665,[8, 9, 10, 11, 4, 5, 13, 3, 0, 1, 2, 6, 7, 12],[8, 9, 10, 7, 4, 5, 11, 12, 0, 1, 2, 3, 13, 6]⟩),
  (⟨12,2056,3128,1,1⟩,⟨866,[6, 13, 11, 2, 3, 5, 10, 0, 12, 4, 9, 8, 1, 7],[7, 12, 3, 4, 9, 5, 0, 13, 11, 10, 6, 2, 8, 1]⟩),
  (⟨12,1032,3128,1,1⟩,⟨866,[7, 13, 10, 1, 3, 4, 11, 0, 12, 5, 8, 9, 2, 6],[7, 3, 12, 4, 5, 9, 13, 0, 10, 11, 2, 6, 8, 1]⟩),
  (⟨11,0,3128,0,2⟩,⟨868,[0, 12, 13, 11, 2, 10, 1, 9, 5, 4, 3, 7, 8, 6],[0, 6, 4, 10, 9, 8, 13, 11, 12, 7, 5, 3, 1, 2]⟩),
  (⟨10,0,3128,0,2⟩,⟨868,[0, 12, 13, 10, 1, 11, 2, 8, 4, 5, 3, 6, 9, 7],[0, 4, 6, 10, 8, 9, 11, 13, 7, 12, 3, 5, 1, 2]⟩),
  (⟨12,2048,3128,1,2⟩,⟨1252,[5, 6, 2, 10, 1, 13, 14, 9, 4, 7, 3, 12, 8, 0, 11],[13, 4, 2, 10, 8, 0, 1, 9, 12, 7, 3, 14, 11, 5, 6]⟩),
  (⟨12,1024,3128,1,2⟩,⟨1252,[4, 7, 1, 11, 2, 13, 14, 8, 5, 6, 3, 12, 9, 0, 10],[13, 2, 4, 10, 0, 8, 9, 1, 7, 12, 14, 3, 11, 5, 6]⟩),
  (⟨12,32,3128,1,2⟩,⟨811,[8, 4, 2, 10, 13, 14, 12, 1, 0, 5, 3, 7, 6, 11, 9],[8, 7, 2, 10, 1, 9, 12, 11, 0, 14, 3, 13, 6, 4, 5]⟩),
  (⟨12,16,3128,1,2⟩,⟨811,[9, 5, 1, 11, 13, 14, 12, 2, 0, 4, 3, 6, 7, 10, 8],[8, 2, 7, 10, 9, 1, 11, 12, 14, 0, 13, 3, 6, 4, 5]⟩),
  (⟨12,8,3128,1,2⟩,⟨38,[0, 12, 8, 9, 6, 7, 1, 2, 3, 13, 14, 4, 5, 10, 11],[0, 6, 7, 8, 11, 12, 4, 5, 2, 3, 13, 14, 1, 9, 10]⟩)]
def path7_32 : List (Audit64.Path (Codec64.parse key7_32).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_32 : Quick64.row (Codec64.parse key7_32).rows (cert7_32.map Prod.fst) path7_32 = true := by decide
theorem pass7_32 : test key7_32 keys8 cert7_32 = true := by decide +kernel
theorem row7_32 : ready key7_32 keys8 := bundle _ _ cert7_32 path7_32 audit7_32 pass7_32
def key7_6 : Key := [0, 0, 0, 1, 0, 4, 5, 0, 4, 6, 8, 0, 1, 10, 133, 1, 10, 133, 137, 0, 4, 7, 10, 1, 5, 1, 6, 1, 5, 6]
def cert7_6 : List (Raw64.Move × Ticket) := [
  (⟨12,2048,0,0,0⟩,⟨1318,[3, 12, 11, 6, 2, 0, 7, 8, 9, 10, 1, 5, 4],[5, 10, 4, 0, 12, 11, 3, 6, 7, 8, 9, 2, 1]⟩),
  (⟨12,1024,0,0,0⟩,⟨1318,[3, 12, 10, 6, 1, 0, 7, 8, 9, 11, 2, 4, 5],[5, 4, 10, 0, 11, 12, 3, 6, 7, 8, 2, 9, 1]⟩),
  (⟨12,8,0,0,0⟩,⟨564,[9, 0, 4, 5, 12, 6, 7, 8, 1, 2, 3, 10, 11],[1, 8, 9, 10, 2, 3, 5, 6, 7, 0, 11, 12, 4]⟩),
  (⟨12,0,0,0,1⟩,⟨1557,[3, 13, 12, 7, 8, 6, 10, 11, 1, 2, 9, 4, 5, 0],[13, 8, 9, 0, 11, 12, 5, 3, 4, 10, 6, 7, 2, 1]⟩)]
def path7_6 : List (Audit64.Path (Codec64.parse key7_6).rows) := [⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_6 : Quick64.row (Codec64.parse key7_6).rows (cert7_6.map Prod.fst) path7_6 = true := by decide
theorem pass7_6 : test key7_6 keys8 cert7_6 = true := by decide +kernel
theorem row7_6 : ready key7_6 keys8 := bundle _ _ cert7_6 path7_6 audit7_6 pass7_6
def key7_525 : Key := [0, 1, 1, 131, 0, 5, 0, 6, 7, 1, 0, 0, 7, 8, 10, 0, 4, 9, 1, 4, 131, 132, 1, 1, 10, 12, 0, 4, 10, 14]
def cert7_525 : List (Raw64.Move × Ticket) := [
  (⟨11,32,0,0,0⟩,⟨684,[3, 4, 1, 2, 11, 8, 5, 9, 10, 0, 6, 7, 12],[9, 2, 3, 0, 1, 6, 10, 11, 5, 7, 8, 4, 12]⟩),
  (⟨11,0,0,0,1⟩,⟨1605,[13, 1, 2, 12, 6, 5, 11, 9, 0, 7, 8, 3, 4, 10],[8, 1, 2, 11, 12, 5, 4, 9, 10, 7, 13, 6, 3, 0]⟩)]
def path7_525 : List (Audit64.Path (Codec64.parse key7_525).rows) := [⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_525 : Quick64.row (Codec64.parse key7_525).rows (cert7_525.map Prod.fst) path7_525 = true := by decide
theorem pass7_525 : test key7_525 keys8 cert7_525 = true := by decide +kernel
theorem row7_525 : ready key7_525 keys8 := bundle _ _ cert7_525 path7_525 audit7_525 pass7_525
def key7_205 : Key := [0, 0, 1, 4, 0, 4, 5, 1, 0, 5, 0, 9, 1, 134, 0, 4, 11, 1, 10, 134, 137, 1, 10, 134, 137, 139, 0, 8, 9, 12, 1, 5, 7, 137]
def cert7_205 : List (Raw64.Move × Ticket) := [
  (⟨12,16,0,0,0⟩,⟨985,[12, 9, 10, 4, 6, 0, 3, 1, 5, 8, 11, 7, 2],[5, 7, 12, 6, 3, 8, 4, 11, 9, 1, 2, 10, 0]⟩),
  (⟨12,0,0,0,1⟩,⟨828,[12, 7, 8, 11, 1, 5, 9, 10, 4, 0, 3, 2, 6, 13],[9, 4, 11, 10, 8, 5, 12, 1, 2, 6, 7, 3, 0, 13]⟩)]
def path7_205 : List (Audit64.Path (Codec64.parse key7_205).rows) := [⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_205 : Quick64.row (Codec64.parse key7_205).rows (cert7_205.map Prod.fst) path7_205 = true := by decide
theorem pass7_205 : test key7_205 keys8 cert7_205 = true := by decide +kernel
theorem row7_205 : ready key7_205 keys8 := bundle _ _ cert7_205 path7_205 audit7_205 pass7_205
def key7_125 : Key := [0, 0, 1, 0, 5, 0, 4, 5, 0, 4, 7, 1, 1, 136, 0, 6, 8, 1, 7, 136, 137, 0, 4, 10, 11, 1, 9, 12, 136, 137, 1, 5]
def cert7_125 : List (Raw64.Move × Ticket) := [
  (⟨11,4,0,0,0⟩,⟨252,[5, 10, 12, 8, 11, 6, 7, 2, 0, 4, 1, 9, 3],[8, 10, 7, 12, 9, 0, 5, 6, 3, 11, 1, 4, 2]⟩),
  (⟨11,0,0,0,1⟩,⟨43,[10, 3, 11, 8, 1, 13, 2, 12, 9, 4, 0, 5, 6, 7],[10, 4, 6, 1, 9, 11, 12, 13, 3, 8, 0, 2, 7, 5]⟩)]
def path7_125 : List (Audit64.Path (Codec64.parse key7_125).rows) := [⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_125 : Quick64.row (Codec64.parse key7_125).rows (cert7_125.map Prod.fst) path7_125 = true := by decide
theorem pass7_125 : test key7_125 keys8 cert7_125 = true := by decide +kernel
theorem row7_125 : ready key7_125 keys8 := bundle _ _ cert7_125 path7_125 audit7_125 pass7_125
def key7_723 : Key := [1, 0, 1, 5, 1, 0, 7, 1, 132, 133, 0, 5, 1, 132, 133, 135, 0, 8, 1, 8, 135, 137, 0, 5, 11, 12, 0, 9, 10, 12, 0, 4, 7, 10]
def cert7_723 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨321,[6, 3, 7, 9, 10, 5, 11, 0, 13, 12, 1, 2, 8, 4],[7, 10, 11, 1, 13, 5, 0, 2, 12, 3, 4, 6, 9, 8]⟩)]
def path7_723 : List (Audit64.Path (Codec64.parse key7_723).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_723 : Quick64.row (Codec64.parse key7_723).rows (cert7_723.map Prod.fst) path7_723 = true := by decide
theorem pass7_723 : test key7_723 keys8 cert7_723 = true := by decide +kernel
theorem row7_723 : ready key7_723 keys8 := bundle _ _ cert7_723 path7_723 audit7_723 pass7_723
def key7_405 : Key := [0, 1, 0, 0, 5, 0, 4, 1, 8, 1, 0, 4, 7, 1, 6, 135, 1, 6, 135, 0, 4, 8, 0, 6, 10, 11, 1, 7, 14, 135, 138, 139]
def cert7_405 : List (Raw64.Move × Ticket) := [
  (⟨12,64,0,0,0⟩,⟨400,[7, 11, 4, 12, 2, 3, 1, 10, 6, 0, 5, 8, 9],[9, 6, 4, 5, 2, 10, 8, 0, 11, 12, 7, 1, 3]⟩),
  (⟨12,2,0,0,0⟩,⟨280,[10, 11, 5, 7, 8, 9, 4, 1, 3, 0, 12, 6, 2],[9, 7, 12, 8, 6, 2, 11, 3, 4, 5, 0, 1, 10]⟩),
  (⟨12,0,0,0,1⟩,⟨839,[12, 8, 9, 11, 0, 10, 6, 4, 1, 13, 7, 3, 5, 2],[4, 8, 13, 11, 7, 12, 6, 10, 1, 2, 5, 3, 0, 9]⟩)]
def path7_405 : List (Audit64.Path (Codec64.parse key7_405).rows) := []
theorem audit7_405 : Quick64.row (Codec64.parse key7_405).rows (cert7_405.map Prod.fst) path7_405 = true := by decide
theorem pass7_405 : test key7_405 keys8 cert7_405 = true := by decide +kernel
theorem row7_405 : ready key7_405 keys8 := bundle _ _ cert7_405 path7_405 audit7_405 pass7_405
def key7_927 : Key := [1, 1, 130, 0, 5, 0, 5, 0, 1, 130, 131, 0, 8, 9, 1, 6, 0, 6, 10, 0, 4, 12, 1, 7, 130, 135, 0, 7, 8, 13, 1, 8, 130, 131, 135, 140]
def cert7_927 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨58,[11, 2, 6, 10, 3, 5, 13, 9, 4, 0, 7, 8, 12, 1],[9, 13, 1, 4, 8, 5, 2, 10, 11, 7, 3, 0, 12, 6]⟩)]
def path7_927 : List (Audit64.Path (Codec64.parse key7_927).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_927 : Quick64.row (Codec64.parse key7_927).rows (cert7_927.map Prod.fst) path7_927 = true := by decide
theorem pass7_927 : test key7_927 keys8 cert7_927 = true := by decide +kernel
theorem row7_927 : ready key7_927 keys8 := bundle _ _ cert7_927 path7_927 audit7_927 pass7_927
def key7_659 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 11, 0, 6, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 14, 0, 13, 15, 16]
def cert7_659 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 7, 11, 6, 5, 3, 10, 4, 8, 12, 13, 1, 0, 2],[12, 11, 13, 5, 7, 4, 3, 1, 8, 0, 6, 2, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 11, 1, 10, 12, 7, 2, 9, 3, 14, 0, 13, 4, 6, 5],[10, 2, 6, 8, 12, 14, 13, 5, 0, 7, 3, 1, 4, 11, 9]⟩)]
def path7_659 : List (Audit64.Path (Codec64.parse key7_659).rows) := []
theorem audit7_659 : Quick64.row (Codec64.parse key7_659).rows (cert7_659.map Prod.fst) path7_659 = true := by decide
theorem pass7_659 : test key7_659 keys8 cert7_659 = true := by decide +kernel
theorem row7_659 : ready key7_659 keys8 := bundle _ _ cert7_659 path7_659 audit7_659 pass7_659
def key7_932 : Key := [1, 1, 130, 1, 1, 130, 131, 0, 1, 130, 131, 133, 1, 130, 131, 133, 135, 0, 4, 5, 8, 1, 130, 131, 133, 135, 136, 0, 7, 8, 0, 8, 13, 0, 12, 14, 0, 6, 7, 12, 0, 9, 10, 15]
def cert7_932 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1288,[14, 9, 8, 12, 10, 0, 1, 4, 5, 6, 3, 7, 11, 13, 2],[5, 6, 14, 10, 7, 8, 9, 11, 2, 1, 4, 12, 3, 13, 0]⟩)]
def path7_932 : List (Audit64.Path (Codec64.parse key7_932).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_932 : Quick64.row (Codec64.parse key7_932).rows (cert7_932.map Prod.fst) path7_932 = true := by decide
theorem pass7_932 : test key7_932 keys8 cert7_932 = true := by decide +kernel
theorem row7_932 : ready key7_932 keys8 := bundle _ _ cert7_932 path7_932 audit7_932 pass7_932
end Joined64
