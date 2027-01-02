import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_821 : Key := [1, 1, 1, 0, 0, 6, 0, 5, 0, 8, 0, 9, 1, 11, 1, 10, 138, 0, 4, 8, 9, 1, 7, 138, 139, 1, 7, 138, 139, 141, 0, 7, 10, 11]
def cert7_821 : List (Raw64.Move × Ticket) := [
  (⟨1,516,1,0,0⟩,⟨1617,[11, 12, 1, 13, 10, 2, 4, 7, 9, 5, 8, 6, 3, 0],[13, 2, 5, 12, 6, 9, 11, 7, 10, 8, 4, 0, 1, 3]⟩),
  (⟨0,2304,0,0,0⟩,⟨145,[7, 4, 5, 1, 0, 9, 11, 13, 12, 8, 2, 6, 3, 10],[4, 3, 10, 12, 1, 2, 11, 0, 9, 5, 13, 6, 8, 7]⟩),
  (⟨0,2560,0,0,0⟩,⟨145,[6, 5, 4, 2, 0, 8, 11, 13, 12, 9, 1, 7, 3, 10],[4, 10, 3, 12, 2, 1, 0, 11, 5, 9, 13, 6, 8, 7]⟩),
  (⟨0,4352,0,0,0⟩,⟨145,[7, 4, 5, 1, 0, 9, 12, 13, 11, 8, 2, 6, 3, 10],[4, 3, 10, 12, 1, 2, 11, 0, 9, 5, 13, 8, 6, 7]⟩),
  (⟨0,4608,0,0,0⟩,⟨145,[6, 5, 4, 2, 0, 8, 12, 13, 11, 9, 1, 7, 3, 10],[4, 10, 3, 12, 2, 1, 0, 11, 5, 9, 13, 8, 6, 7]⟩),
  (⟨2,256,3,0,1⟩,⟨1681,[1, 0, 6, 13, 9, 5, 4, 2, 7, 10, 8, 3, 14, 11, 12],[1, 0, 7, 11, 6, 5, 2, 8, 10, 4, 9, 13, 14, 3, 12]⟩),
  (⟨1,512,1,0,1⟩,⟨1729,[11, 12, 3, 5, 0, 4, 1, 13, 9, 7, 14, 8, 6, 2, 10],[4, 6, 13, 2, 5, 3, 12, 9, 11, 8, 14, 0, 1, 7, 10]⟩),
  (⟨1,4,1,0,1⟩,⟨1141,[8, 3, 1, 14, 7, 6, 5, 13, 2, 4, 10, 11, 12, 9, 0],[14, 2, 8, 1, 9, 6, 5, 4, 0, 13, 10, 11, 12, 7, 3]⟩),
  (⟨0,256,0,0,1⟩,⟨1610,[2, 11, 12, 1, 6, 3, 5, 14, 7, 4, 8, 0, 10, 13, 9],[11, 3, 0, 5, 9, 6, 4, 8, 10, 14, 12, 1, 2, 13, 7]⟩),
  (⟨0,512,0,0,1⟩,⟨1610,[1, 11, 12, 2, 7, 3, 4, 14, 6, 5, 9, 0, 10, 13, 8],[11, 0, 3, 5, 6, 9, 8, 4, 14, 10, 12, 1, 2, 13, 7]⟩),
  (⟨0,2048,0,0,1⟩,⟨515,[13, 6, 7, 1, 2, 14, 3, 12, 0, 11, 4, 5, 10, 8, 9],[8, 3, 4, 6, 10, 11, 1, 2, 13, 14, 12, 9, 7, 0, 5]⟩),
  (⟨0,4096,0,0,1⟩,⟨515,[13, 6, 7, 1, 2, 14, 3, 11, 0, 12, 4, 5, 10, 8, 9],[8, 3, 4, 6, 10, 11, 1, 2, 13, 14, 12, 7, 9, 0, 5]⟩),
  (⟨14,4612,6919,1,0⟩,⟨374,[6, 3, 11, 4, 7, 2, 8, 5, 13, 0, 12, 10, 14, 1, 9],[9, 13, 5, 1, 3, 7, 0, 4, 6, 14, 11, 2, 10, 8, 12]⟩),
  (⟨14,2564,6919,1,0⟩,⟨374,[6, 3, 12, 4, 7, 2, 8, 5, 13, 0, 11, 10, 14, 1, 9],[9, 13, 5, 1, 3, 7, 0, 4, 6, 14, 11, 10, 2, 8, 12]⟩),
  (⟨14,4356,6919,1,0⟩,⟨993,[7, 1, 11, 9, 14, 5, 10, 8, 6, 3, 2, 13, 12, 4, 0],[14, 1, 10, 9, 13, 5, 8, 0, 7, 3, 6, 2, 12, 11, 4]⟩),
  (⟨14,2308,6919,1,0⟩,⟨993,[7, 1, 12, 9, 14, 5, 10, 8, 6, 3, 2, 13, 11, 4, 0],[14, 1, 10, 9, 13, 5, 8, 0, 7, 3, 6, 12, 2, 11, 4]⟩),
  (⟨14,4610,6919,1,0⟩,⟨993,[6, 2, 11, 8, 14, 4, 10, 9, 7, 3, 1, 13, 12, 5, 0],[14, 10, 1, 9, 5, 13, 0, 8, 3, 7, 6, 2, 12, 11, 4]⟩),
  (⟨14,2562,6919,1,0⟩,⟨993,[6, 2, 12, 8, 14, 4, 10, 9, 7, 3, 1, 13, 11, 5, 0],[14, 10, 1, 9, 5, 13, 0, 8, 3, 7, 6, 12, 2, 11, 4]⟩),
  (⟨14,4354,6919,1,0⟩,⟨374,[7, 3, 11, 5, 6, 1, 9, 4, 13, 0, 12, 10, 14, 2, 8],[9, 5, 13, 1, 7, 3, 4, 0, 14, 6, 11, 2, 10, 8, 12]⟩),
  (⟨14,2306,6919,1,0⟩,⟨374,[7, 3, 12, 5, 6, 1, 9, 4, 13, 0, 11, 10, 14, 2, 8],[9, 5, 13, 1, 7, 3, 4, 0, 14, 6, 11, 10, 2, 8, 12]⟩)]
def path7_821 : List (Audit64.Path (Codec64.parse key7_821).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_821 : Quick64.row (Codec64.parse key7_821).rows (cert7_821.map Prod.fst) path7_821 = true := by decide
theorem pass7_821 : test key7_821 keys8 cert7_821 = true := by decide +kernel
theorem row7_821 : ready key7_821 keys8 := bundle _ _ cert7_821 path7_821 audit7_821 pass7_821
def key7_255 : Key := [0, 0, 4, 0, 0, 6, 0, 5, 1, 1, 8, 1, 7, 0, 6, 8, 9, 1, 4, 137, 1, 6, 0, 4, 5, 7]
def cert7_255 : List (Raw64.Move × Ticket) := [
  (⟨6,128,32,0,1⟩,⟨1723,[7, 9, 6, 12, 3, 8, 10, 0, 1, 11, 4, 2, 5],[7, 8, 11, 4, 10, 12, 2, 0, 5, 1, 6, 9, 3]⟩),
  (⟨7,0,1760,0,2⟩,⟨868,[0, 12, 13, 7, 3, 6, 4, 8, 10, 5, 9, 1, 2, 11],[0, 11, 12, 4, 6, 9, 5, 3, 7, 10, 8, 13, 1, 2]⟩),
  (⟨6,0,1760,0,2⟩,⟨868,[0, 12, 13, 6, 4, 7, 3, 2, 5, 10, 9, 11, 8, 1],[0, 13, 7, 6, 4, 8, 3, 5, 12, 10, 9, 11, 1, 2]⟩),
  (⟨5,0,1760,0,2⟩,⟨1338,[7, 2, 6, 4, 5, 11, 9, 12, 13, 0, 3, 1, 8, 10],[9, 11, 1, 10, 3, 4, 2, 0, 12, 6, 13, 5, 7, 8]⟩),
  (⟨12,1152,1760,1,1⟩,⟨1332,[5, 2, 7, 11, 9, 12, 13, 4, 3, 1, 0, 10, 6, 8],[10, 9, 1, 8, 7, 0, 12, 2, 13, 4, 11, 3, 5, 6]⟩),
  (⟨12,640,1760,1,1⟩,⟨866,[11, 13, 7, 3, 9, 10, 6, 0, 12, 5, 8, 2, 4, 1],[7, 13, 11, 3, 12, 9, 6, 2, 10, 4, 5, 0, 8, 1]⟩),
  (⟨12,576,1760,1,1⟩,⟨866,[1, 13, 6, 4, 9, 5, 7, 0, 12, 10, 2, 8, 3, 11],[7, 0, 10, 12, 3, 5, 2, 6, 11, 4, 9, 13, 8, 1]⟩),
  (⟨12,1056,1760,1,1⟩,⟨664,[2, 8, 6, 7, 5, 10, 13, 9, 0, 3, 4, 1, 11, 12],[8, 11, 0, 9, 10, 4, 2, 3, 1, 7, 5, 12, 13, 6]⟩),
  (⟨12,96,1760,1,1⟩,⟨1332,[10, 8, 6, 1, 9, 12, 13, 3, 4, 11, 0, 5, 7, 2],[10, 3, 13, 7, 8, 11, 2, 12, 1, 4, 0, 9, 5, 6]⟩),
  (⟨10,0,1760,0,2⟩,⟨1338,[6, 8, 7, 3, 10, 1, 9, 12, 13, 0, 4, 11, 2, 5],[9, 5, 12, 3, 10, 13, 0, 2, 1, 6, 4, 11, 7, 8]⟩),
  (⟨9,0,1760,0,2⟩,⟨1496,[12, 13, 2, 8, 9, 1, 11, 5, 10, 3, 4, 0, 6, 7],[11, 5, 2, 9, 10, 7, 12, 13, 3, 4, 8, 6, 0, 1]⟩),
  (⟨12,1024,1760,1,2⟩,⟨811,[2, 5, 3, 6, 13, 14, 12, 4, 0, 10, 9, 1, 11, 7, 8],[8, 11, 0, 2, 7, 1, 3, 13, 14, 10, 9, 12, 6, 4, 5]⟩),
  (⟨12,512,1760,1,2⟩,⟨34,[0, 12, 2, 8, 1, 11, 3, 4, 9, 13, 14, 5, 10, 6, 7],[0, 4, 2, 6, 7, 11, 13, 14, 3, 8, 12, 5, 1, 9, 10]⟩),
  (⟨12,128,1760,1,2⟩,⟨1252,[10, 11, 3, 6, 4, 13, 14, 8, 5, 1, 9, 12, 2, 0, 7],[13, 9, 12, 2, 4, 8, 3, 14, 7, 10, 0, 1, 11, 5, 6]⟩),
  (⟨12,64,1760,1,2⟩,⟨1252,[5, 1, 4, 7, 3, 13, 14, 2, 10, 11, 9, 12, 8, 0, 6],[13, 1, 7, 4, 2, 0, 14, 3, 12, 10, 8, 9, 11, 5, 6]⟩),
  (⟨12,32,1760,1,2⟩,⟨811,[8, 10, 4, 7, 13, 14, 12, 3, 0, 5, 9, 11, 1, 6, 2],[8, 12, 14, 7, 2, 9, 13, 3, 0, 10, 1, 11, 6, 4, 5]⟩)]
def path7_255 : List (Audit64.Path (Codec64.parse key7_255).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_255 : Quick64.row (Codec64.parse key7_255).rows (cert7_255.map Prod.fst) path7_255 = true := by decide
theorem pass7_255 : test key7_255 keys8 cert7_255 = true := by decide +kernel
theorem row7_255 : ready key7_255 keys8 := bundle _ _ cert7_255 path7_255 audit7_255 pass7_255
def key7_296 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 1, 134, 1, 5, 1, 4, 0, 8, 9, 0, 7, 12, 0, 6, 7, 13, 1, 7, 134, 135]
def cert7_296 : List (Raw64.Move × Ticket) := [
  (⟨7,0,2288,0,2⟩,⟨245,[9, 7, 11, 2, 8, 3, 0, 4, 5, 1, 6, 10, 12, 13],[6, 9, 3, 5, 7, 8, 10, 1, 4, 0, 11, 2, 12, 13]⟩),
  (⟨6,0,2288,0,2⟩,⟨245,[9, 6, 11, 2, 8, 3, 1, 4, 5, 0, 7, 10, 12, 13],[9, 6, 3, 5, 7, 8, 1, 10, 4, 0, 11, 2, 12, 13]⟩),
  (⟨5,0,2288,0,2⟩,⟨863,[8, 12, 13, 5, 4, 6, 7, 10, 0, 1, 11, 3, 9, 2],[8, 9, 13, 11, 4, 3, 5, 6, 0, 12, 7, 10, 1, 2]⟩),
  (⟨4,0,2288,0,2⟩,⟨863,[8, 12, 13, 4, 5, 6, 7, 10, 0, 1, 11, 3, 9, 2],[8, 9, 13, 11, 3, 4, 5, 6, 0, 12, 7, 10, 1, 2]⟩),
  (⟨12,192,2288,1,1⟩,⟨1067,[12, 6, 7, 9, 0, 1, 8, 2, 4, 5, 10, 3, 11, 13],[4, 5, 7, 11, 8, 9, 1, 2, 6, 3, 10, 12, 0, 13]⟩),
  (⟨12,2080,2288,1,1⟩,⟨1762,[6, 7, 4, 2, 3, 13, 10, 0, 1, 9, 5, 11, 8, 12],[7, 8, 3, 4, 2, 10, 0, 1, 12, 9, 6, 11, 13, 5]⟩),
  (⟨12,2064,2288,1,1⟩,⟨1762,[6, 7, 5, 2, 3, 13, 10, 0, 1, 9, 4, 11, 8, 12],[7, 8, 3, 4, 10, 2, 0, 1, 12, 9, 6, 11, 13, 5]⟩),
  (⟨11,0,2288,0,2⟩,⟨926,[3, 6, 7, 8, 10, 12, 13, 4, 5, 9, 11, 0, 1, 2],[11, 12, 13, 0, 7, 8, 1, 2, 3, 9, 4, 10, 5, 6]⟩),
  (⟨12,2048,2288,1,2⟩,⟨796,[10, 11, 9, 8, 13, 14, 6, 7, 2, 3, 0, 1, 12, 4, 5],[10, 11, 8, 9, 13, 14, 6, 7, 3, 2, 0, 1, 12, 4, 5]⟩),
  (⟨12,128,2288,1,2⟩,⟨2,[1, 10, 8, 12, 6, 11, 2, 7, 0, 4, 5, 13, 14, 9, 3],[8, 0, 6, 14, 9, 10, 4, 7, 2, 13, 1, 5, 3, 11, 12]⟩),
  (⟨12,64,2288,1,2⟩,⟨2,[0, 10, 8, 12, 7, 11, 2, 6, 1, 4, 5, 13, 14, 9, 3],[0, 8, 6, 14, 9, 10, 7, 4, 2, 13, 1, 5, 3, 11, 12]⟩),
  (⟨12,32,2288,1,2⟩,⟨916,[3, 5, 11, 10, 6, 7, 13, 14, 2, 4, 0, 1, 8, 12, 9],[10, 11, 8, 0, 9, 1, 4, 5, 12, 14, 3, 2, 13, 6, 7]⟩),
  (⟨12,16,2288,1,2⟩,⟨916,[3, 4, 11, 10, 6, 7, 13, 14, 2, 5, 0, 1, 8, 12, 9],[10, 11, 8, 0, 1, 9, 4, 5, 12, 14, 3, 2, 13, 6, 7]⟩)]
def path7_296 : List (Audit64.Path (Codec64.parse key7_296).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_296 : Quick64.row (Codec64.parse key7_296).rows (cert7_296.map Prod.fst) path7_296 = true := by decide
theorem pass7_296 : test key7_296 keys8 cert7_296 = true := by decide +kernel
theorem row7_296 : ready key7_296 keys8 := bundle _ _ cert7_296 path7_296 audit7_296 pass7_296
def key7_484 : Key := [0, 1, 1, 0, 4, 0, 6, 0, 8, 0, 4, 5, 0, 4, 8, 9, 0, 5, 9, 1, 7, 132, 1, 7, 132, 139, 1, 10, 1, 12]
def cert7_484 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,0⟩,⟨945,[7, 9, 10, 0, 5, 2, 11, 4, 3, 8, 1, 6, 12],[3, 10, 5, 8, 7, 4, 11, 0, 9, 1, 2, 6, 12]⟩),
  (⟨1,0,0,0,1⟩,⟨287,[7, 3, 2, 12, 4, 0, 13, 9, 10, 1, 6, 5, 8, 11],[5, 9, 2, 1, 4, 11, 10, 0, 12, 7, 8, 13, 3, 6]⟩)]
def path7_484 : List (Audit64.Path (Codec64.parse key7_484).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_484 : Quick64.row (Codec64.parse key7_484).rows (cert7_484.map Prod.fst) path7_484 = true := by decide
theorem pass7_484 : test key7_484 keys8 cert7_484 = true := by decide +kernel
theorem row7_484 : ready key7_484 keys8 := bundle _ _ cert7_484 path7_484 audit7_484 pass7_484
def key7_918 : Key := [1, 1, 130, 0, 1, 130, 131, 0, 6, 7, 0, 0, 9, 0, 8, 9, 1, 9, 0, 6, 10, 1, 6, 130, 131, 133, 1, 11, 13, 0, 4, 5, 10]
def cert7_918 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨816,[7, 13, 11, 6, 8, 10, 4, 0, 1, 2, 12, 9, 3, 5],[7, 8, 9, 12, 6, 13, 3, 0, 4, 11, 5, 2, 10, 1]⟩)]
def path7_918 : List (Audit64.Path (Codec64.parse key7_918).rows) := [⟨⟨11,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_918 : Quick64.row (Codec64.parse key7_918).rows (cert7_918.map Prod.fst) path7_918 = true := by decide
theorem pass7_918 : test key7_918 keys8 cert7_918 = true := by decide +kernel
theorem row7_918 : ready key7_918 keys8 := bundle _ _ cert7_918 path7_918 audit7_918 pass7_918
def key7_829 : Key := [1, 1, 1, 1, 132, 0, 0, 7, 0, 6, 9, 0, 8, 0, 5, 8, 1, 8, 11, 132, 1, 11, 0, 9, 10, 0, 4, 12, 15]
def cert7_829 : List (Raw64.Move × Ticket) := [
  (⟨9,1,0,0,0⟩,⟨1199,[0, 7, 9, 10, 11, 4, 5, 6, 12, 1, 8, 2, 3],[0, 9, 11, 12, 5, 6, 7, 1, 10, 2, 3, 4, 8]⟩),
  (⟨9,0,0,0,1⟩,⟨208,[8, 5, 6, 11, 1, 10, 13, 7, 9, 4, 2, 3, 0, 12],[12, 4, 10, 11, 9, 1, 2, 7, 0, 8, 5, 3, 13, 6]⟩)]
def path7_829 : List (Audit64.Path (Codec64.parse key7_829).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_829 : Quick64.row (Codec64.parse key7_829).rows (cert7_829.map Prod.fst) path7_829 = true := by decide
theorem pass7_829 : test key7_829 keys8 cert7_829 = true := by decide +kernel
theorem row7_829 : ready key7_829 keys8 := bundle _ _ cert7_829 path7_829 audit7_829 pass7_829
def key7_559 : Key := [0, 1, 4, 0, 0, 1, 6, 1, 7, 134, 0, 5, 0, 4, 6, 7, 0, 7, 10, 0, 6, 10, 12, 1, 4]
def cert7_559 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1210,[10, 8, 9, 1, 4, 5, 11, 2, 3, 6, 0, 7],[10, 3, 7, 8, 4, 5, 9, 11, 1, 2, 0, 6]⟩)]
def path7_559 : List (Audit64.Path (Codec64.parse key7_559).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_559 : Quick64.row (Codec64.parse key7_559).rows (cert7_559.map Prod.fst) path7_559 = true := by decide
theorem pass7_559 : test key7_559 keys8 cert7_559 = true := by decide +kernel
theorem row7_559 : ready key7_559 keys8 := bundle _ _ cert7_559 path7_559 audit7_559 pass7_559
def key7_228 : Key := [0, 0, 1, 5, 1, 132, 1, 4, 132, 133, 1, 4, 132, 133, 134, 0, 6, 0, 4, 10, 0, 7, 10, 11, 0, 5, 0, 5, 13, 1, 14, 1, 13]
def cert7_228 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨829,[1, 3, 8, 7, 11, 12, 6, 9, 10, 0, 2, 13, 4, 5],[9, 0, 10, 1, 12, 13, 6, 3, 2, 7, 8, 4, 5, 11]⟩)]
def path7_228 : List (Audit64.Path (Codec64.parse key7_228).rows) := [⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_228 : Quick64.row (Codec64.parse key7_228).rows (cert7_228.map Prod.fst) path7_228 = true := by decide
theorem pass7_228 : test key7_228 keys8 cert7_228 = true := by decide +kernel
theorem row7_228 : ready key7_228 keys8 := bundle _ _ cert7_228 path7_228 audit7_228 pass7_228
def key7_715 : Key := [1, 0, 1, 1, 130, 132, 1, 5, 0, 5, 0, 9, 0, 6, 1, 10, 130, 132, 133, 134, 0, 6, 7, 9, 0, 4, 10, 11, 0, 5, 7, 11]
def cert7_715 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨261,[6, 2, 4, 5, 7, 9, 12, 10, 11, 3, 8, 1, 0],[12, 11, 1, 9, 2, 3, 0, 4, 10, 5, 7, 8, 6]⟩)]
def path7_715 : List (Audit64.Path (Codec64.parse key7_715).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_715 : Quick64.row (Codec64.parse key7_715).rows (cert7_715.map Prod.fst) path7_715 = true := by decide
theorem pass7_715 : test key7_715 keys8 cert7_715 = true := by decide +kernel
theorem row7_715 : ready key7_715 keys8 := bundle _ _ cert7_715 path7_715 audit7_715 pass7_715
def key7_233 : Key := [0, 0, 4, 0, 0, 0, 6, 0, 6, 8, 1, 8, 1, 9, 136, 1, 5, 7, 136, 137, 1, 4, 7, 136, 137, 138, 0, 4, 5, 6, 1, 7]
def cert7_233 : List (Raw64.Move × Ticket) := [
  (⟨8,2048,0,0,0⟩,⟨195,[2, 8, 3, 1, 4, 5, 0, 9, 11, 10, 6, 7],[6, 3, 0, 2, 4, 5, 10, 11, 1, 7, 9, 8]⟩),
  (⟨8,0,0,0,1⟩,⟨1194,[11, 8, 3, 1, 9, 4, 5, 12, 10, 2, 0, 6, 7],[10, 3, 9, 2, 5, 6, 11, 12, 1, 4, 8, 0, 7]⟩)]
def path7_233 : List (Audit64.Path (Codec64.parse key7_233).rows) := []
theorem audit7_233 : Quick64.row (Codec64.parse key7_233).rows (cert7_233.map Prod.fst) path7_233 = true := by decide
theorem pass7_233 : test key7_233 keys8 cert7_233 = true := by decide +kernel
theorem row7_233 : ready key7_233 keys8 := bundle _ _ cert7_233 path7_233 audit7_233 pass7_233
def key7_708 : Key := [1, 0, 1, 0, 5, 1, 130, 1, 130, 134, 0, 7, 0, 8, 0, 6, 8, 10, 0, 9, 10, 11, 0, 4, 7, 11, 1, 5, 130, 134, 135, 1, 5, 130, 134, 135, 141]
def cert7_708 : List (Raw64.Move × Ticket) := [
  (⟨4,4,0,0,0⟩,⟨1017,[9, 5, 1, 10, 8, 3, 6, 7, 4, 2, 0, 11, 12],[10, 2, 9, 5, 8, 1, 6, 7, 4, 0, 3, 11, 12]⟩),
  (⟨4,0,0,0,1⟩,⟨403,[3, 1, 8, 9, 4, 0, 11, 12, 7, 13, 10, 2, 5, 6],[5, 1, 11, 0, 4, 12, 13, 8, 2, 3, 10, 6, 7, 9]⟩)]
def path7_708 : List (Audit64.Path (Codec64.parse key7_708).rows) := []
theorem audit7_708 : Quick64.row (Codec64.parse key7_708).rows (cert7_708.map Prod.fst) path7_708 = true := by decide
theorem pass7_708 : test key7_708 keys8 cert7_708 = true := by decide +kernel
theorem row7_708 : ready key7_708 keys8 := bundle _ _ cert7_708 path7_708 audit7_708 pass7_708
def key7_173 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 4, 7, 0, 5, 6, 10, 1, 5, 132, 133, 135, 1, 4, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_173 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨527,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_173 : List (Audit64.Path (Codec64.parse key7_173).rows) := []
theorem audit7_173 : Quick64.row (Codec64.parse key7_173).rows (cert7_173.map Prod.fst) path7_173 = true := by decide
theorem pass7_173 : test key7_173 keys8 cert7_173 = true := by decide +kernel
theorem row7_173 : ready key7_173 keys8 := bundle _ _ cert7_173 path7_173 audit7_173 pass7_173
end Joined64
