import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_94 : Key := [1, 0, 0, 1, 0, 7, 1, 1, 5, 135, 1, 5, 135, 136, 1, 6, 135, 136, 137, 1, 6, 135, 136, 137, 138, 0, 6, 8, 9, 0, 4, 5, 8]
def cert5_94 : List (Raw64.Move × Ticket) := [
  (⟨0,288,0,0,0⟩,⟨413,[3, 6, 7, 5, 9, 1, 10, 0, 8, 2, 4, 11],[7, 5, 9, 0, 10, 3, 1, 2, 8, 4, 6, 11]⟩),
  (⟨0,544,0,0,0⟩,⟨413,[3, 6, 7, 5, 8, 1, 10, 0, 9, 2, 4, 11],[7, 5, 9, 0, 10, 3, 1, 2, 4, 8, 6, 11]⟩),
  (⟨3,256,1,0,1⟩,⟨0,[11, 3, 2, 1, 5, 10, 8, 4, 0, 6, 7, 9, 12],[8, 3, 2, 1, 7, 4, 9, 10, 6, 11, 5, 0, 12]⟩),
  (⟨3,512,1,0,1⟩,⟨0,[11, 3, 2, 1, 5, 10, 9, 4, 0, 6, 7, 8, 12],[8, 3, 2, 1, 7, 4, 9, 10, 11, 6, 5, 0, 12]⟩),
  (⟨3,64,1,0,1⟩,⟨0,[10, 3, 1, 2, 0, 11, 6, 4, 5, 8, 9, 7, 12],[4, 2, 3, 1, 7, 8, 6, 11, 9, 10, 0, 5, 12]⟩),
  (⟨3,128,1,0,1⟩,⟨0,[10, 3, 1, 2, 0, 11, 7, 4, 5, 8, 9, 6, 12],[4, 2, 3, 1, 7, 8, 11, 6, 9, 10, 0, 5, 12]⟩),
  (⟨0,256,0,0,1⟩,⟨406,[8, 3, 9, 10, 1, 12, 6, 7, 5, 11, 0, 4, 2],[10, 4, 12, 1, 11, 8, 6, 7, 0, 2, 3, 9, 5]⟩),
  (⟨0,512,0,0,1⟩,⟨406,[9, 3, 8, 10, 1, 12, 6, 7, 5, 11, 0, 4, 2],[10, 4, 12, 1, 11, 8, 6, 7, 2, 0, 3, 9, 5]⟩),
  (⟨0,32,0,0,1⟩,⟨449,[5, 8, 9, 10, 3, 0, 12, 11, 1, 4, 2, 6, 7],[5, 8, 10, 4, 9, 0, 11, 12, 1, 2, 3, 7, 6]⟩),
  (⟨12,552,1001,1,0⟩,⟨291,[4, 3, 8, 11, 10, 0, 9, 5, 12, 2, 1, 6, 7],[5, 10, 9, 1, 0, 7, 11, 12, 2, 6, 4, 3, 8]⟩),
  (⟨12,296,1001,1,0⟩,⟨291,[4, 3, 9, 11, 10, 0, 8, 5, 12, 2, 1, 6, 7],[5, 10, 9, 1, 0, 7, 11, 12, 6, 2, 4, 3, 8]⟩),
  (⟨12,168,1001,1,0⟩,⟨261,[4, 7, 0, 8, 9, 5, 12, 1, 2, 11, 10, 3, 6],[2, 7, 8, 11, 0, 5, 12, 1, 3, 4, 10, 9, 6]⟩),
  (⟨12,104,1001,1,0⟩,⟨261,[4, 6, 0, 8, 9, 5, 12, 1, 2, 11, 10, 3, 7],[2, 7, 8, 11, 0, 5, 1, 12, 3, 4, 10, 9, 6]⟩),
  (⟨12,545,1001,1,0⟩,⟨358,[5, 10, 2, 4, 6, 7, 3, 11, 8, 1, 12, 9, 0],[12, 9, 2, 6, 3, 0, 4, 5, 8, 11, 1, 7, 10]⟩),
  (⟨12,289,1001,1,0⟩,⟨358,[5, 10, 2, 4, 6, 7, 3, 11, 9, 1, 12, 8, 0],[12, 9, 2, 6, 3, 0, 4, 5, 11, 8, 1, 7, 10]⟩),
  (⟨12,161,1001,1,0⟩,⟨358,[0, 11, 1, 4, 8, 9, 3, 10, 6, 2, 12, 7, 5],[0, 2, 9, 6, 3, 12, 8, 11, 4, 5, 7, 1, 10]⟩),
  (⟨12,97,1001,1,0⟩,⟨358,[0, 11, 1, 4, 8, 9, 3, 10, 7, 2, 12, 6, 5],[0, 2, 9, 6, 3, 12, 11, 8, 4, 5, 7, 1, 10]⟩),
  (⟨12,521,1001,1,0⟩,⟨261,[4, 9, 5, 6, 7, 0, 12, 2, 1, 10, 11, 3, 8],[5, 8, 7, 11, 0, 2, 3, 4, 12, 1, 9, 10, 6]⟩),
  (⟨12,265,1001,1,0⟩,⟨261,[4, 8, 5, 6, 7, 0, 12, 2, 1, 10, 11, 3, 9],[5, 8, 7, 11, 0, 2, 3, 4, 1, 12, 9, 10, 6]⟩),
  (⟨12,137,1001,1,0⟩,⟨291,[4, 3, 6, 10, 11, 5, 7, 0, 12, 1, 2, 8, 9],[7, 9, 10, 1, 0, 5, 2, 6, 11, 12, 3, 4, 8]⟩),
  (⟨12,73,1001,1,0⟩,⟨291,[4, 3, 7, 10, 11, 5, 6, 0, 12, 1, 2, 8, 9],[7, 9, 10, 1, 0, 5, 6, 2, 11, 12, 3, 4, 8]⟩),
  (⟨12,41,1001,1,0⟩,⟨87,[1, 2, 6, 7, 8, 9, 3, 0, 5, 4, 12, 10, 11],[7, 0, 1, 6, 9, 8, 2, 3, 4, 5, 11, 12, 10]⟩)]
def path5_94 : List (Audit64.Path (Codec64.parse key5_94).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_94 : Quick64.row (Codec64.parse key5_94).rows (cert5_94.map Prod.fst) path5_94 = true := by decide
theorem pass5_94 : test key5_94 keys6 cert5_94 = true := by decide +kernel
theorem row5_94 : ready key5_94 keys6 := bundle _ _ cert5_94 path5_94 audit5_94 pass5_94
def key5_130 : Key := [1, 1, 1, 1, 0, 0, 4, 0, 5, 9, 0, 6, 8, 9, 0, 7, 8, 10, 1, 8, 132, 133]
def cert5_130 : List (Raw64.Move × Ticket) := [
  (⟨2,8,3,0,1⟩,⟨46,[6, 7, 4, 3, 0, 8, 1, 9, 5, 10, 2],[4, 6, 10, 3, 2, 8, 0, 1, 5, 7, 9]⟩),
  (⟨1,512,1,0,1⟩,⟨327,[10, 5, 2, 1, 4, 6, 8, 9, 0, 3, 7],[8, 3, 2, 9, 4, 1, 5, 10, 6, 7, 0]⟩),
  (⟨1,4,1,0,1⟩,⟨143,[8, 4, 6, 5, 0, 1, 9, 2, 3, 7, 10],[4, 5, 7, 8, 1, 3, 2, 9, 0, 6, 10]⟩),
  (⟨0,512,0,0,1⟩,⟨123,[5, 7, 8, 2, 0, 3, 10, 6, 1, 4, 9],[4, 8, 3, 5, 9, 0, 7, 1, 2, 10, 6]⟩),
  (⟨0,8,0,0,1⟩,⟨376,[2, 10, 4, 9, 3, 5, 6, 8, 7, 1, 0],[10, 9, 0, 4, 2, 5, 6, 8, 7, 3, 1]⟩),
  (⟨3,0,527,0,2⟩,⟨104,[4, 6, 1, 9, 5, 7, 0, 2, 3, 8, 10, 11],[6, 2, 7, 8, 0, 4, 1, 5, 9, 3, 10, 11]⟩),
  (⟨2,0,527,0,2⟩,⟨104,[4, 5, 0, 9, 6, 8, 1, 3, 2, 7, 10, 11],[2, 6, 8, 7, 0, 1, 4, 9, 5, 3, 10, 11]⟩),
  (⟨1,0,527,0,2⟩,⟨92,[5, 8, 0, 3, 4, 7, 2, 9, 1, 6, 10, 11],[2, 8, 6, 3, 4, 0, 9, 5, 1, 7, 10, 11]⟩),
  (⟨0,0,527,0,2⟩,⟨92,[6, 7, 1, 2, 4, 8, 3, 9, 0, 5, 10, 11],[8, 2, 3, 6, 4, 9, 0, 1, 5, 7, 10, 11]⟩),
  (⟨10,12,527,1,1⟩,⟨130,[5, 6, 4, 9, 0, 1, 10, 7, 8, 11, 2, 3],[4, 5, 10, 11, 2, 0, 1, 7, 8, 3, 6, 9]⟩),
  (⟨10,514,527,1,1⟩,⟨133,[5, 7, 8, 3, 0, 2, 10, 4, 6, 11, 1, 9],[4, 10, 5, 3, 7, 0, 8, 1, 2, 11, 6, 9]⟩),
  (⟨10,6,527,1,1⟩,⟨136,[4, 8, 5, 0, 3, 9, 10, 6, 7, 11, 1, 2],[3, 10, 11, 4, 0, 2, 7, 8, 1, 5, 6, 9]⟩),
  (⟨10,513,527,1,1⟩,⟨133,[6, 8, 7, 2, 1, 3, 10, 4, 5, 11, 0, 9],[10, 4, 3, 5, 7, 8, 0, 2, 1, 11, 6, 9]⟩),
  (⟨10,9,527,1,1⟩,⟨136,[4, 7, 6, 1, 2, 9, 10, 5, 8, 11, 0, 3],[10, 3, 4, 11, 0, 7, 2, 1, 8, 5, 6, 9]⟩),
  (⟨9,0,527,0,2⟩,⟨89,[7, 8, 2, 3, 5, 6, 0, 1, 9, 4, 10, 11],[6, 7, 2, 3, 9, 4, 5, 0, 1, 8, 10, 11]⟩),
  (⟨10,512,527,1,2⟩,⟨77,[10, 4, 11, 12, 7, 8, 0, 1, 2, 3, 5, 6, 9],[6, 7, 8, 9, 1, 10, 11, 4, 5, 12, 0, 2, 3]⟩),
  (⟨10,8,527,1,2⟩,⟨83,[10, 8, 11, 12, 4, 6, 0, 2, 1, 9, 5, 7, 3],[6, 8, 7, 12, 4, 10, 5, 11, 1, 9, 0, 2, 3]⟩),
  (⟨10,4,527,1,2⟩,⟨83,[10, 7, 11, 12, 4, 5, 1, 3, 0, 9, 6, 8, 2],[8, 6, 12, 7, 4, 5, 10, 1, 11, 9, 0, 2, 3]⟩),
  (⟨10,2,527,1,2⟩,⟨80,[10, 6, 11, 12, 5, 8, 2, 9, 0, 3, 4, 7, 1],[8, 12, 6, 9, 10, 4, 1, 11, 5, 7, 0, 2, 3]⟩),
  (⟨10,1,527,1,2⟩,⟨80,[10, 5, 11, 12, 6, 7, 3, 9, 1, 2, 4, 8, 0],[12, 8, 9, 6, 10, 1, 4, 5, 11, 7, 0, 2, 3]⟩)]
def path5_130 : List (Audit64.Path (Codec64.parse key5_130).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_130 : Quick64.row (Codec64.parse key5_130).rows (cert5_130.map Prod.fst) path5_130 = true := by decide
theorem pass5_130 : test key5_130 keys6 cert5_130 = true := by decide +kernel
theorem row5_130 : ready key5_130 keys6 := bundle _ _ cert5_130 path5_130 audit5_130 pass5_130
def key5_131 : Key := [1, 1, 1, 1, 1, 0, 5, 0, 4, 1, 9, 10, 0, 6, 0, 7, 9, 12, 0, 8, 10, 12]
def cert5_131 : List (Raw64.Move × Ticket) := [
  (⟨7,4,0,0,0⟩,⟨400,[0, 1, 3, 4, 2, 7, 8, 5, 6, 9, 10],[0, 1, 4, 2, 3, 7, 8, 5, 6, 9, 10]⟩),
  (⟨7,2,0,0,0⟩,⟨119,[5, 7, 8, 10, 0, 3, 2, 4, 1, 6, 9],[4, 8, 6, 5, 7, 0, 9, 1, 2, 10, 3]⟩),
  (⟨7,1,0,0,0⟩,⟨119,[6, 7, 8, 9, 1, 4, 2, 3, 0, 5, 10],[8, 4, 6, 7, 5, 9, 0, 1, 2, 3, 10]⟩),
  (⟨7,0,0,0,1⟩,⟨26,[5, 6, 7, 8, 9, 10, 0, 1, 2, 3, 4, 11],[6, 7, 8, 9, 10, 0, 1, 2, 3, 4, 5, 11]⟩)]
def path5_131 : List (Audit64.Path (Codec64.parse key5_131).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_131 : Quick64.row (Codec64.parse key5_131).rows (cert5_131.map Prod.fst) path5_131 = true := by decide
theorem pass5_131 : test key5_131 keys6 cert5_131 = true := by decide +kernel
theorem row5_131 : ready key5_131 keys6 := bundle _ _ cert5_131 path5_131 audit5_131 pass5_131
def key5_148 : Key := [1, 1, 130, 0, 4, 5, 1, 0, 0, 7, 0, 8, 1, 8, 1, 8, 9, 1, 10, 130, 131, 133, 138, 0, 6, 9, 10]
def cert5_148 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨438,[3, 9, 7, 8, 0, 1, 5, 2, 10, 6, 4],[4, 5, 7, 0, 10, 6, 9, 2, 3, 1, 8]⟩),
  (⟨8,8,0,0,0⟩,⟨2,[8, 2, 6, 4, 10, 5, 7, 0, 1, 3, 9],[7, 8, 1, 9, 3, 5, 2, 6, 0, 10, 4]⟩),
  (⟨8,2,0,0,0⟩,⟨31,[8, 10, 5, 2, 6, 3, 9, 0, 7, 4, 1],[7, 10, 3, 5, 9, 2, 4, 8, 0, 6, 1]⟩),
  (⟨8,1,0,0,0⟩,⟨31,[8, 10, 5, 2, 6, 3, 9, 1, 7, 4, 0],[10, 7, 3, 5, 9, 2, 4, 8, 0, 6, 1]⟩),
  (⟨8,0,0,0,1⟩,⟨45,[2, 6, 4, 3, 7, 11, 9, 8, 5, 0, 1, 10],[9, 10, 0, 3, 2, 8, 1, 4, 7, 6, 11, 5]⟩)]
def path5_148 : List (Audit64.Path (Codec64.parse key5_148).rows) := []
theorem audit5_148 : Quick64.row (Codec64.parse key5_148).rows (cert5_148.map Prod.fst) path5_148 = true := by decide
theorem pass5_148 : test key5_148 keys6 cert5_148 = true := by decide +kernel
theorem row5_148 : ready key5_148 keys6 := bundle _ _ cert5_148 path5_148 audit5_148 pass5_148
def key5_92 : Key := [0, 1, 4, 1, 131, 1, 0, 4, 6, 0, 1, 9, 1, 9, 0, 4, 7, 0, 6, 9, 12, 1, 8, 131, 132]
def cert5_92 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨404,[3, 11, 1, 10, 6, 7, 0, 4, 2, 8, 5, 9],[6, 2, 8, 0, 7, 10, 4, 5, 9, 11, 3, 1]⟩)]
def path5_92 : List (Audit64.Path (Codec64.parse key5_92).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_92 : Quick64.row (Codec64.parse key5_92).rows (cert5_92.map Prod.fst) path5_92 = true := by decide
theorem pass5_92 : test key5_92 keys6 cert5_92 = true := by decide +kernel
theorem row5_92 : ready key5_92 keys6 := bundle _ _ cert5_92 path5_92 audit5_92 pass5_92
def key5_18 : Key := [0, 0, 1, 1, 4, 132, 1, 4, 132, 133, 1, 1, 0, 5, 10, 0, 4, 6, 11, 0, 5, 8, 9, 1, 5, 132, 133, 134, 136]
def cert5_18 : List (Raw64.Move × Ticket) := [
  (⟨4,32,0,0,0⟩,⟨303,[2, 9, 8, 1, 0, 5, 6, 3, 4, 10, 7],[4, 3, 0, 7, 8, 5, 6, 10, 2, 1, 9]⟩),
  (⟨4,64,0,0,0⟩,⟨99,[1, 4, 6, 2, 8, 9, 3, 5, 7, 10, 0],[10, 0, 3, 6, 1, 7, 2, 8, 4, 5, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨294,[3, 4, 8, 9, 7, 11, 10, 1, 2, 5, 6, 0],[11, 7, 8, 0, 1, 9, 10, 4, 2, 3, 6, 5]⟩)]
def path5_18 : List (Audit64.Path (Codec64.parse key5_18).rows) := []
theorem audit5_18 : Quick64.row (Codec64.parse key5_18).rows (cert5_18.map Prod.fst) path5_18 = true := by decide
theorem pass5_18 : test key5_18 keys6 cert5_18 = true := by decide +kernel
theorem row5_18 : ready key5_18 keys6 := bundle _ _ cert5_18 path5_18 audit5_18 pass5_18
def key5_136 : Key := [1, 1, 1, 130, 0, 5, 6, 0, 7, 0, 4, 1, 130, 132, 1, 8, 1, 130, 132, 136, 0, 6, 9, 12, 0, 8, 9, 10]
def cert5_136 : List (Raw64.Move × Ticket) := [
  (⟨2,2,0,0,0⟩,⟨57,[9, 3, 6, 5, 10, 8, 4, 7, 2, 1, 0],[10, 9, 8, 1, 6, 3, 2, 7, 5, 0, 4]⟩),
  (⟨2,0,0,0,1⟩,⟨72,[2, 4, 6, 8, 7, 11, 0, 1, 9, 10, 3, 5],[6, 7, 0, 10, 1, 11, 2, 4, 3, 8, 9, 5]⟩)]
def path5_136 : List (Audit64.Path (Codec64.parse key5_136).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_136 : Quick64.row (Codec64.parse key5_136).rows (cert5_136.map Prod.fst) path5_136 = true := by decide
theorem pass5_136 : test key5_136 keys6 cert5_136 = true := by decide +kernel
theorem row5_136 : ready key5_136 keys6 := bundle _ _ cert5_136 path5_136 audit5_136 pass5_136
def key5_98 : Key := [1, 0, 0, 1, 6, 1, 5, 133, 0, 1, 6, 133, 134, 1, 5, 133, 134, 136, 1, 9, 133, 134, 136, 137, 1, 9, 133, 134, 136, 137, 138, 0, 4, 10, 11, 0, 5, 6, 9]
def cert5_98 : List (Raw64.Move × Ticket) := [
  (⟨6,1,0,0,0⟩,⟨423,[8, 9, 11, 7, 4, 5, 2, 10, 3, 1, 0, 6],[10, 9, 6, 8, 4, 5, 11, 3, 0, 1, 7, 2]⟩),
  (⟨6,0,0,0,1⟩,⟨237,[11, 7, 3, 5, 1, 12, 0, 10, 2, 6, 8, 9, 4],[6, 4, 8, 2, 12, 3, 9, 1, 10, 11, 7, 0, 5]⟩)]
def path5_98 : List (Audit64.Path (Codec64.parse key5_98).rows) := []
theorem audit5_98 : Quick64.row (Codec64.parse key5_98).rows (cert5_98.map Prod.fst) path5_98 = true := by decide
theorem pass5_98 : test key5_98 keys6 cert5_98 = true := by decide +kernel
theorem row5_98 : ready key5_98 keys6 := bundle _ _ cert5_98 path5_98 audit5_98 pass5_98
def key5_162 : Key := [1, 1, 130, 1, 130, 131, 0, 5, 0, 4, 7, 0, 6, 7, 8, 1, 130, 131, 132, 0, 10, 1, 130, 131, 132, 136, 1, 11, 0, 10, 11, 12]
def cert5_162 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨156,[3, 4, 5, 0, 1, 2, 9, 11, 8, 6, 7, 10],[3, 4, 5, 0, 1, 2, 9, 10, 8, 6, 11, 7]⟩)]
def path5_162 : List (Audit64.Path (Codec64.parse key5_162).rows) := [⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_162 : Quick64.row (Codec64.parse key5_162).rows (cert5_162.map Prod.fst) path5_162 = true := by decide
theorem pass5_162 : test key5_162 keys6 cert5_162 = true := by decide +kernel
theorem row5_162 : ready key5_162 keys6 := bundle _ _ cert5_162 path5_162 audit5_162 pass5_162
end Joined64
