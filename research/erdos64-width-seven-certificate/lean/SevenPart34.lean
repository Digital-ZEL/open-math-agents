import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_384 : Key := [1, 1, 0, 5, 0, 1, 0, 4, 1, 7, 131, 134, 1, 7, 131, 134, 136, 1, 0, 9, 12, 0, 6, 8, 13, 0, 6, 7, 9]
def cert6_384 : List (Raw64.Move × Ticket) := [
  (⟨7,256,83,0,1⟩,⟨831,[4, 12, 0, 5, 11, 6, 2, 3, 7, 1, 9, 10, 8],[2, 9, 6, 7, 0, 3, 5, 8, 12, 10, 11, 4, 1]⟩),
  (⟨6,256,19,0,1⟩,⟨621,[0, 2, 3, 12, 10, 4, 9, 1, 5, 11, 7, 8, 6],[0, 7, 1, 2, 5, 8, 12, 10, 11, 6, 4, 9, 3]⟩),
  (⟨1,256,1,0,1⟩,⟨111,[9, 1, 0, 11, 2, 6, 7, 10, 4, 12, 8, 3, 5],[2, 1, 4, 11, 8, 12, 5, 6, 10, 0, 7, 3, 9]⟩),
  (⟨0,2,0,0,1⟩,⟨125,[11, 9, 12, 10, 5, 2, 6, 7, 0, 4, 3, 1, 8],[8, 11, 5, 10, 9, 4, 6, 7, 12, 1, 3, 0, 2]⟩),
  (⟨0,16,0,0,1⟩,⟨571,[2, 1, 11, 9, 5, 8, 3, 0, 10, 4, 12, 6, 7],[7, 1, 0, 6, 9, 4, 11, 12, 5, 3, 8, 2, 10]⟩),
  (⟨12,131,467,1,0⟩,⟨177,[2, 5, 4, 8, 3, 7, 9, 10, 0, 1, 6, 12, 11],[8, 9, 0, 4, 2, 1, 10, 5, 3, 6, 7, 12, 11]⟩),
  (⟨12,67,467,1,0⟩,⟨177,[2, 5, 4, 8, 3, 6, 9, 10, 0, 1, 7, 12, 11],[8, 9, 0, 4, 2, 1, 5, 10, 3, 6, 7, 12, 11]⟩),
  (⟨7,0,467,0,2⟩,⟨370,[9, 10, 0, 1, 12, 13, 7, 6, 11, 2, 5, 3, 4, 8],[2, 3, 9, 11, 12, 10, 7, 6, 13, 0, 1, 8, 4, 5]⟩),
  (⟨6,0,467,0,2⟩,⟨370,[9, 10, 0, 1, 12, 13, 6, 7, 11, 2, 5, 3, 4, 8],[2, 3, 9, 11, 12, 10, 6, 7, 13, 0, 1, 8, 4, 5]⟩),
  (⟨4,0,467,0,2⟩,⟨335,[3, 11, 12, 13, 9, 1, 10, 6, 7, 5, 4, 8, 2, 0],[13, 5, 12, 0, 10, 9, 7, 8, 11, 4, 6, 1, 2, 3]⟩),
  (⟨1,0,467,0,2⟩,⟨793,[12, 13, 11, 3, 6, 7, 5, 9, 10, 1, 2, 0, 4, 8],[11, 9, 10, 3, 12, 6, 4, 5, 13, 7, 8, 2, 0, 1]⟩),
  (⟨0,0,467,0,2⟩,⟨793,[12, 13, 11, 3, 6, 7, 2, 10, 9, 0, 5, 1, 8, 4],[9, 11, 6, 3, 13, 10, 4, 5, 12, 8, 7, 2, 0, 1]⟩),
  (⟨12,258,467,1,1⟩,⟨535,[5, 4, 8, 0, 10, 12, 1, 3, 6, 7, 13, 2, 9, 11],[3, 6, 11, 7, 1, 0, 8, 9, 2, 12, 4, 13, 5, 10]⟩),
  (⟨12,130,467,1,1⟩,⟨770,[7, 12, 0, 2, 5, 4, 3, 10, 13, 1, 8, 11, 9, 6],[2, 9, 3, 6, 5, 4, 13, 0, 10, 12, 7, 11, 1, 8]⟩),
  (⟨12,66,467,1,1⟩,⟨770,[6, 12, 0, 2, 5, 4, 3, 10, 13, 1, 8, 11, 9, 7],[2, 9, 3, 6, 5, 4, 0, 13, 10, 12, 7, 11, 1, 8]⟩),
  (⟨12,129,467,1,1⟩,⟨770,[7, 12, 1, 5, 2, 8, 3, 9, 13, 0, 4, 11, 10, 6],[9, 2, 4, 6, 10, 3, 13, 0, 5, 7, 12, 11, 1, 8]⟩),
  (⟨12,65,467,1,1⟩,⟨770,[6, 12, 1, 5, 2, 8, 3, 9, 13, 0, 4, 11, 10, 7],[9, 2, 4, 6, 10, 3, 0, 13, 5, 7, 12, 11, 1, 8]⟩),
  (⟨12,17,467,1,1⟩,⟨535,[2, 8, 4, 1, 9, 12, 0, 3, 6, 7, 13, 5, 10, 11],[6, 3, 0, 7, 2, 11, 8, 9, 1, 4, 12, 13, 5, 10]⟩),
  (⟨12,3,467,1,1⟩,⟨842,[13, 6, 7, 2, 5, 9, 10, 11, 3, 4, 8, 12, 0, 1],[12, 13, 3, 8, 9, 4, 1, 2, 10, 5, 6, 7, 11, 0]⟩),
  (⟨8,0,467,0,2⟩,⟨335,[3, 11, 12, 13, 10, 0, 9, 6, 7, 2, 8, 4, 5, 1],[5, 13, 9, 0, 11, 12, 7, 8, 10, 6, 4, 1, 2, 3]⟩)]
def path6_384 : List (Audit64.Path (Codec64.parse key6_384).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_384 : Quick64.row (Codec64.parse key6_384).rows (cert6_384.map Prod.fst) path6_384 = true := by decide
theorem pass6_384 : test key6_384 keys7 cert6_384 = true := by decide +kernel
theorem row6_384 : ready key6_384 keys7 := bundle _ _ cert6_384 path6_384 audit6_384 pass6_384
def key6_258 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 0, 4, 0, 4, 9, 0, 7, 8, 10, 0, 5, 6, 9, 0, 4, 1, 13, 1, 13]
def cert6_258 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,14,0,1⟩,⟨702,[10, 7, 12, 4, 0, 11, 5, 9, 1, 2, 3, 6, 8],[4, 8, 9, 10, 3, 6, 11, 1, 12, 7, 0, 5, 2]⟩),
  (⟨4,2048,14,0,1⟩,⟨702,[11, 7, 12, 4, 0, 10, 5, 9, 1, 2, 3, 6, 8],[4, 8, 9, 10, 3, 6, 11, 1, 12, 7, 5, 0, 2]⟩),
  (⟨3,1024,6,0,1⟩,⟨929,[1, 2, 12, 3, 9, 6, 10, 8, 5, 11, 4, 0, 7],[11, 0, 1, 3, 10, 8, 5, 12, 7, 4, 6, 9, 2]⟩),
  (⟨3,2048,6,0,1⟩,⟨929,[1, 2, 12, 3, 9, 6, 11, 8, 5, 10, 4, 0, 7],[11, 0, 1, 3, 10, 8, 5, 12, 7, 4, 9, 6, 2]⟩),
  (⟨2,1024,2,0,1⟩,⟨933,[1, 11, 10, 7, 0, 12, 9, 8, 5, 2, 6, 3, 4],[4, 0, 9, 11, 12, 8, 10, 3, 7, 6, 2, 1, 5]⟩),
  (⟨2,2048,2,0,1⟩,⟨933,[1, 10, 11, 7, 0, 12, 9, 8, 5, 2, 6, 3, 4],[4, 0, 9, 11, 12, 8, 10, 3, 7, 6, 1, 2, 5]⟩),
  (⟨1,1024,0,0,1⟩,⟨156,[1, 0, 2, 11, 3, 4, 9, 8, 12, 6, 7, 10, 5],[1, 0, 2, 4, 5, 12, 9, 10, 7, 6, 11, 3, 8]⟩),
  (⟨1,2048,0,0,1⟩,⟨156,[1, 0, 2, 10, 3, 4, 9, 8, 12, 6, 7, 11, 5],[1, 0, 2, 4, 5, 12, 9, 10, 7, 6, 3, 11, 8]⟩),
  (⟨10,2048,30,0,1⟩,⟨145,[7, 8, 11, 12, 0, 9, 10, 1, 2, 3, 4, 5, 6],[4, 7, 8, 9, 10, 11, 12, 0, 1, 5, 6, 2, 3]⟩),
  (⟨4,0,3102,0,2⟩,⟨77,[4, 0, 5, 7, 1, 2, 10, 11, 12, 13, 3, 8, 9, 6],[1, 4, 5, 10, 0, 2, 13, 3, 11, 12, 6, 7, 8, 9]⟩),
  (⟨3,0,3102,0,2⟩,⟨77,[3, 0, 5, 7, 1, 2, 10, 11, 12, 13, 4, 8, 9, 6],[1, 4, 5, 0, 10, 2, 13, 3, 11, 12, 6, 7, 8, 9]⟩),
  (⟨2,0,3102,0,2⟩,⟨77,[2, 0, 6, 8, 3, 4, 10, 11, 12, 13, 1, 7, 9, 5],[1, 10, 0, 4, 5, 13, 2, 11, 3, 12, 6, 7, 8, 9]⟩),
  (⟨1,0,3102,0,2⟩,⟨77,[1, 0, 6, 8, 3, 4, 10, 11, 12, 13, 2, 7, 9, 5],[1, 0, 10, 4, 5, 13, 2, 11, 3, 12, 6, 7, 8, 9]⟩),
  (⟨11,0,3102,0,2⟩,⟨78,[11, 5, 6, 9, 1, 2, 3, 4, 12, 13, 10, 7, 8, 0],[13, 4, 5, 6, 7, 1, 2, 11, 12, 3, 10, 0, 8, 9]⟩),
  (⟨10,0,3102,0,2⟩,⟨78,[10, 5, 6, 9, 1, 2, 3, 4, 12, 13, 11, 7, 8, 0],[13, 4, 5, 6, 7, 1, 2, 11, 12, 3, 0, 10, 8, 9]⟩)]
def path6_258 : List (Audit64.Path (Codec64.parse key6_258).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_258 : Quick64.row (Codec64.parse key6_258).rows (cert6_258.map Prod.fst) path6_258 = true := by decide
theorem pass6_258 : test key6_258 keys7 cert6_258 = true := by decide +kernel
theorem row6_258 : ready key6_258 keys7 := bundle _ _ cert6_258 path6_258 audit6_258 pass6_258
def key6_68 : Key := [0, 0, 1, 1, 5, 0, 4, 6, 1, 4, 133, 0, 4, 5, 0, 5, 10, 1, 11, 133, 135, 0, 7, 8, 1, 13]
def cert6_68 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨255,[7, 1, 4, 0, 3, 10, 11, 5, 9, 8, 2, 6],[3, 1, 10, 4, 2, 7, 11, 0, 9, 8, 5, 6]⟩)]
def path6_68 : List (Audit64.Path (Codec64.parse key6_68).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_68 : Quick64.row (Codec64.parse key6_68).rows (cert6_68.map Prod.fst) path6_68 = true := by decide
theorem pass6_68 : test key6_68 keys7 cert6_68 = true := by decide +kernel
theorem row6_68 : ready key6_68 keys7 := bundle _ _ cert6_68 path6_68 audit6_68 pass6_68
def key6_277 : Key := [0, 1, 4, 1, 0, 0, 7, 1, 1, 4, 131, 1, 4, 131, 136, 1, 8, 131, 136, 137, 1, 7, 131, 136, 137, 138, 0, 5, 9, 0, 6, 14, 0, 7, 8, 15]
def cert6_277 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨298,[3, 4, 12, 1, 5, 11, 0, 2, 6, 7, 8, 9, 10],[6, 3, 7, 0, 1, 4, 8, 9, 10, 11, 12, 5, 2]⟩),
  (⟨1,0,0,0,1⟩,⟨354,[3, 4, 6, 7, 10, 0, 5, 8, 9, 13, 2, 11, 1, 12],[5, 12, 10, 0, 1, 6, 2, 3, 7, 8, 4, 11, 13, 9]⟩)]
def path6_277 : List (Audit64.Path (Codec64.parse key6_277).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_277 : Quick64.row (Codec64.parse key6_277).rows (cert6_277.map Prod.fst) path6_277 = true := by decide
theorem pass6_277 : test key6_277 keys7 cert6_277 = true := by decide +kernel
theorem row6_277 : ready key6_277 keys7 := bundle _ _ cert6_277 path6_277 audit6_277 pass6_277
def key6_75 : Key := [0, 0, 1, 4, 0, 0, 4, 5, 7, 1, 132, 1, 7, 132, 135, 0, 5, 6, 1, 4, 132, 135, 136, 1, 5, 0, 7, 9, 11]
def cert6_75 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨623,[6, 10, 1, 11, 2, 4, 7, 5, 8, 9, 0, 3],[10, 2, 4, 11, 5, 7, 0, 6, 8, 9, 1, 3]⟩)]
def path6_75 : List (Audit64.Path (Codec64.parse key6_75).rows) := [⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_75 : Quick64.row (Codec64.parse key6_75).rows (cert6_75.map Prod.fst) path6_75 = true := by decide
theorem pass6_75 : test key6_75 keys7 cert6_75 = true := by decide +kernel
theorem row6_75 : ready key6_75 keys7 := bundle _ _ cert6_75 path6_75 audit6_75 pass6_75
def key6_327 : Key := [1, 0, 1, 0, 4, 0, 0, 5, 7, 0, 8, 9, 1, 7, 8, 132, 1, 5, 132, 137, 1, 10, 137, 138, 0, 5, 6, 8]
def cert6_327 : List (Raw64.Move × Ticket) := [
  (⟨7,1,0,0,0⟩,⟨626,[9, 7, 5, 0, 4, 1, 10, 6, 8, 3, 2],[3, 5, 10, 9, 4, 2, 7, 1, 8, 0, 6]⟩),
  (⟨7,0,0,0,1⟩,⟨681,[2, 6, 4, 7, 3, 0, 9, 11, 10, 5, 1, 8],[5, 10, 0, 4, 2, 9, 1, 3, 11, 6, 8, 7]⟩)]
def path6_327 : List (Audit64.Path (Codec64.parse key6_327).rows) := []
theorem audit6_327 : Quick64.row (Codec64.parse key6_327).rows (cert6_327.map Prod.fst) path6_327 = true := by decide
theorem pass6_327 : test key6_327 keys7 cert6_327 = true := by decide +kernel
theorem row6_327 : ready key6_327 keys7 := bundle _ _ cert6_327 path6_327 audit6_327 pass6_327
def key6_283 : Key := [0, 1, 4, 1, 4, 131, 0, 4, 0, 1, 8, 131, 132, 1, 8, 131, 132, 135, 1, 8, 131, 132, 135, 136, 0, 6, 0, 5, 12, 0, 7, 12, 13, 1, 7, 131, 132, 135, 136, 137]
def cert6_283 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨451,[10, 12, 8, 2, 1, 3, 5, 6, 7, 0, 9, 11, 4],[9, 4, 3, 5, 12, 6, 7, 8, 2, 10, 0, 11, 1]⟩)]
def path6_283 : List (Audit64.Path (Codec64.parse key6_283).rows) := []
theorem audit6_283 : Quick64.row (Codec64.parse key6_283).rows (cert6_283.map Prod.fst) path6_283 = true := by decide
theorem pass6_283 : test key6_283 keys7 cert6_283 = true := by decide +kernel
theorem row6_283 : ready key6_283 keys7 := bundle _ _ cert6_283 path6_283 audit6_283 pass6_283
end Joined64
