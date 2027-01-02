import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_26 : Key := [0, 0, 1, 5, 1, 4, 0, 5, 0, 4, 1, 0, 4, 5, 10, 1, 9, 1, 9, 138, 1, 8, 138, 139, 1, 8, 138, 139, 140]
def cert5_26 : List (Raw64.Move × Ticket) := [
  (⟨2,264,0,0,0⟩,⟨293,[9, 0, 2, 5, 1, 3, 8, 7, 10, 11, 4, 6],[1, 4, 2, 5, 10, 3, 11, 7, 6, 0, 8, 9]⟩),
  (⟨2,520,0,0,0⟩,⟨293,[8, 0, 2, 5, 1, 3, 9, 7, 10, 11, 4, 6],[1, 4, 2, 5, 10, 3, 11, 7, 0, 6, 8, 9]⟩),
  (⟨6,256,12,0,1⟩,⟨0,[1, 6, 5, 4, 3, 0, 8, 7, 2, 10, 11, 9, 12],[5, 0, 8, 4, 3, 2, 1, 7, 6, 11, 9, 10, 12]⟩),
  (⟨6,512,12,0,1⟩,⟨0,[1, 6, 5, 4, 3, 0, 9, 7, 2, 10, 11, 8, 12],[5, 0, 8, 4, 3, 2, 1, 7, 11, 6, 9, 10, 12]⟩),
  (⟨6,1024,12,0,1⟩,⟨0,[0, 6, 4, 5, 2, 1, 10, 7, 3, 8, 9, 11, 12],[0, 5, 4, 8, 2, 3, 1, 7, 9, 10, 6, 11, 12]⟩),
  (⟨6,2048,12,0,1⟩,⟨0,[0, 6, 4, 5, 2, 1, 11, 7, 3, 8, 9, 10, 12],[0, 5, 4, 8, 2, 3, 1, 7, 9, 10, 11, 6, 12]⟩),
  (⟨3,1024,4,0,1⟩,⟨32,[3, 7, 0, 5, 4, 6, 11, 8, 9, 10, 2, 12, 1],[2, 12, 10, 0, 4, 3, 5, 1, 7, 8, 9, 6, 11]⟩),
  (⟨3,2048,4,0,1⟩,⟨32,[3, 7, 0, 5, 4, 6, 10, 8, 9, 11, 2, 12, 1],[2, 12, 10, 0, 4, 3, 5, 1, 7, 8, 6, 9, 11]⟩),
  (⟨2,256,0,0,1⟩,⟨377,[9, 12, 5, 0, 4, 1, 10, 11, 2, 7, 8, 6, 3],[3, 5, 8, 12, 4, 2, 11, 9, 10, 0, 6, 7, 1]⟩),
  (⟨2,512,0,0,1⟩,⟨377,[8, 12, 5, 0, 4, 1, 10, 11, 2, 7, 9, 6, 3],[3, 5, 8, 12, 4, 2, 11, 9, 0, 10, 6, 7, 1]⟩),
  (⟨2,8,0,0,1⟩,⟨70,[0, 2, 8, 9, 4, 3, 12, 6, 10, 11, 7, 5, 1],[0, 12, 1, 5, 4, 11, 7, 10, 2, 3, 8, 9, 6]⟩),
  (⟨12,2120,3916,1,0⟩,⟨261,[7, 11, 2, 8, 9, 3, 12, 4, 5, 1, 0, 6, 10],[10, 9, 2, 5, 7, 8, 11, 0, 3, 4, 12, 1, 6]⟩),
  (⟨12,1096,3916,1,0⟩,⟨261,[7, 10, 2, 8, 9, 3, 12, 4, 5, 1, 0, 6, 11],[10, 9, 2, 5, 7, 8, 11, 0, 3, 4, 1, 12, 6]⟩),
  (⟨12,584,3916,1,0⟩,⟨291,[7, 6, 8, 1, 0, 2, 9, 3, 12, 5, 4, 10, 11],[4, 3, 5, 7, 10, 9, 1, 0, 2, 6, 11, 12, 8]⟩),
  (⟨12,328,3916,1,0⟩,⟨291,[7, 6, 9, 1, 0, 2, 8, 3, 12, 5, 4, 10, 11],[4, 3, 5, 7, 10, 9, 1, 0, 6, 2, 11, 12, 8]⟩),
  (⟨12,2116,3916,1,0⟩,⟨291,[7, 6, 10, 0, 1, 3, 11, 2, 12, 4, 5, 8, 9],[3, 4, 7, 5, 9, 10, 1, 0, 11, 12, 2, 6, 8]⟩),
  (⟨12,1092,3916,1,0⟩,⟨291,[7, 6, 11, 0, 1, 3, 10, 2, 12, 4, 5, 8, 9],[3, 4, 7, 5, 9, 10, 1, 0, 11, 12, 6, 2, 8]⟩),
  (⟨12,580,3916,1,0⟩,⟨261,[7, 9, 3, 10, 11, 2, 12, 5, 4, 0, 1, 6, 8],[9, 10, 5, 2, 8, 7, 11, 0, 12, 1, 3, 4, 6]⟩),
  (⟨12,324,3916,1,0⟩,⟨261,[7, 8, 3, 10, 11, 2, 12, 5, 4, 0, 1, 6, 9],[9, 10, 5, 2, 8, 7, 11, 0, 1, 12, 3, 4, 6]⟩),
  (⟨12,2060,3916,1,0⟩,⟨358,[2, 1, 4, 7, 8, 9, 6, 0, 10, 5, 12, 11, 3],[7, 1, 0, 12, 2, 9, 6, 3, 4, 5, 8, 11, 10]⟩),
  (⟨12,1036,3916,1,0⟩,⟨358,[2, 1, 4, 7, 8, 9, 6, 0, 11, 5, 12, 10, 3],[7, 1, 0, 12, 2, 9, 6, 3, 4, 5, 11, 8, 10]⟩),
  (⟨12,524,3916,1,0⟩,⟨358,[3, 0, 5, 7, 10, 11, 6, 1, 8, 4, 12, 9, 2],[1, 7, 12, 0, 9, 2, 6, 3, 8, 11, 4, 5, 10]⟩),
  (⟨12,268,3916,1,0⟩,⟨358,[3, 0, 5, 7, 10, 11, 6, 1, 9, 4, 12, 8, 2],[1, 7, 12, 0, 9, 2, 6, 3, 11, 8, 4, 5, 10]⟩),
  (⟨12,76,3916,1,0⟩,⟨109,[4, 5, 8, 9, 10, 11, 6, 2, 3, 7, 12, 0, 1],[11, 12, 7, 8, 0, 1, 6, 9, 2, 3, 4, 5, 10]⟩)]
def path5_26 : List (Audit64.Path (Codec64.parse key5_26).rows) := [⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_26 : Quick64.row (Codec64.parse key5_26).rows (cert5_26.map Prod.fst) path5_26 = true := by decide
theorem pass5_26 : test key5_26 keys6 cert5_26 = true := by decide +kernel
theorem row5_26 : ready key5_26 keys6 := bundle _ _ cert5_26 path5_26 audit5_26 pass5_26
def key5_78 : Key := [0, 1, 1, 131, 0, 4, 1, 4, 131, 132, 1, 1, 0, 4, 5, 6, 0, 7, 9, 0, 7, 10, 12]
def cert5_78 : List (Raw64.Move × Ticket) := [
  (⟨4,96,6,0,0⟩,⟨415,[1, 2, 4, 7, 0, 8, 9, 5, 6, 3],[4, 0, 1, 9, 2, 7, 8, 3, 5, 6]⟩),
  (⟨2,96,2,0,0⟩,⟨16,[3, 7, 8, 9, 5, 6, 1, 4, 2, 0],[9, 6, 8, 0, 7, 4, 5, 1, 2, 3]⟩),
  (⟨1,96,0,0,0⟩,⟨382,[5, 6, 1, 0, 7, 8, 9, 4, 3, 2],[3, 2, 9, 8, 7, 0, 1, 4, 5, 6]⟩),
  (⟨4,32,6,0,1⟩,⟨380,[5, 10, 8, 6, 1, 2, 7, 3, 4, 0, 9],[9, 4, 5, 7, 8, 0, 3, 6, 2, 10, 1]⟩),
  (⟨4,64,6,0,1⟩,⟨380,[6, 10, 9, 5, 1, 2, 7, 3, 4, 0, 8],[9, 4, 5, 7, 8, 3, 0, 6, 10, 2, 1]⟩),
  (⟨2,32,2,0,1⟩,⟨160,[8, 3, 0, 9, 6, 4, 5, 2, 1, 10, 7],[2, 8, 7, 1, 5, 6, 4, 10, 0, 3, 9]⟩),
  (⟨2,64,2,0,1⟩,⟨160,[9, 3, 0, 8, 5, 4, 6, 2, 1, 10, 7],[2, 8, 7, 1, 5, 4, 6, 10, 3, 0, 9]⟩),
  (⟨1,32,0,0,1⟩,⟨396,[5, 6, 4, 0, 9, 3, 8, 1, 7, 10, 2],[3, 7, 10, 5, 2, 0, 1, 8, 6, 4, 9]⟩),
  (⟨1,64,0,0,1⟩,⟨396,[6, 5, 4, 0, 8, 3, 9, 1, 7, 10, 2],[3, 7, 10, 5, 2, 1, 0, 8, 4, 6, 9]⟩),
  (⟨10,112,118,1,0⟩,⟨307,[4, 3, 10, 5, 6, 0, 7, 8, 9, 1, 2],[5, 9, 10, 1, 0, 3, 4, 6, 7, 8, 2]⟩),
  (⟨6,0,118,0,2⟩,⟨163,[6, 9, 3, 5, 0, 10, 11, 8, 4, 1, 2, 7],[4, 9, 10, 2, 8, 3, 0, 11, 7, 1, 5, 6]⟩),
  (⟨5,0,118,0,2⟩,⟨163,[5, 8, 3, 6, 0, 10, 11, 9, 4, 1, 2, 7],[4, 9, 10, 2, 8, 0, 3, 11, 1, 7, 5, 6]⟩),
  (⟨4,0,118,0,2⟩,⟨238,[0, 5, 6, 3, 10, 11, 1, 2, 8, 9, 4, 7],[0, 6, 7, 3, 10, 1, 2, 11, 8, 9, 4, 5]⟩),
  (⟨2,0,118,0,2⟩,⟨253,[7, 5, 6, 4, 3, 8, 9, 2, 0, 1, 10, 11],[8, 9, 7, 4, 3, 1, 2, 0, 5, 6, 10, 11]⟩),
  (⟨1,0,118,0,2⟩,⟨253,[7, 5, 6, 4, 3, 8, 9, 1, 0, 2, 10, 11],[8, 7, 9, 4, 3, 1, 2, 0, 5, 6, 10, 11]⟩),
  (⟨10,96,118,1,1⟩,⟨313,[11, 8, 9, 7, 4, 3, 5, 6, 10, 1, 2, 0],[11, 9, 10, 5, 4, 6, 7, 3, 1, 2, 8, 0]⟩),
  (⟨10,80,118,1,1⟩,⟨10,[7, 10, 3, 6, 0, 5, 8, 9, 1, 2, 11, 4],[4, 8, 9, 2, 11, 5, 3, 0, 6, 7, 1, 10]⟩),
  (⟨10,48,118,1,1⟩,⟨10,[7, 10, 3, 5, 0, 6, 9, 8, 1, 2, 11, 4],[4, 8, 9, 2, 11, 3, 5, 0, 7, 6, 1, 10]⟩),
  (⟨10,20,118,1,1⟩,⟨343,[4, 7, 5, 6, 1, 11, 10, 3, 2, 8, 9, 0],[11, 4, 8, 7, 0, 2, 3, 1, 9, 10, 6, 5]⟩),
  (⟨10,18,118,1,1⟩,⟨343,[4, 7, 5, 6, 2, 11, 10, 3, 1, 8, 9, 0],[11, 8, 4, 7, 0, 2, 3, 1, 9, 10, 6, 5]⟩),
  (⟨10,64,118,1,2⟩,⟨439,[1, 2, 11, 12, 9, 10, 0, 5, 7, 6, 8, 3, 4],[6, 0, 1, 11, 12, 7, 9, 8, 10, 4, 5, 2, 3]⟩),
  (⟨10,32,118,1,2⟩,⟨439,[1, 2, 11, 12, 8, 10, 0, 6, 7, 5, 9, 3, 4],[6, 0, 1, 11, 12, 9, 7, 8, 4, 10, 5, 2, 3]⟩),
  (⟨10,16,118,1,2⟩,⟨440,[1, 2, 11, 12, 3, 0, 4, 7, 8, 9, 10, 5, 6],[5, 0, 1, 4, 6, 11, 12, 7, 8, 9, 10, 2, 3]⟩),
  (⟨10,4,118,1,2⟩,⟨457,[5, 6, 2, 4, 3, 8, 9, 11, 12, 10, 7, 0, 1],[11, 12, 2, 4, 3, 0, 1, 10, 5, 6, 9, 7, 8]⟩),
  (⟨10,2,118,1,2⟩,⟨457,[5, 6, 1, 4, 3, 8, 9, 11, 12, 10, 7, 0, 2],[11, 2, 12, 4, 3, 0, 1, 10, 5, 6, 9, 7, 8]⟩)]
def path5_78 : List (Audit64.Path (Codec64.parse key5_78).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_78 : Quick64.row (Codec64.parse key5_78).rows (cert5_78.map Prod.fst) path5_78 = true := by decide
theorem pass5_78 : test key5_78 keys6 cert5_78 = true := by decide +kernel
theorem row5_78 : ready key5_78 keys6 := bundle _ _ cert5_78 path5_78 audit5_78 pass5_78
def key5_11 : Key := [0, 0, 0, 5, 1, 4, 0, 5, 6, 0, 5, 7, 1, 4, 1, 4, 1, 8, 133, 136, 137, 1, 6, 138, 1, 9]
def cert5_11 : List (Raw64.Move × Ticket) := [
  (⟨3,512,0,0,0⟩,⟨302,[9, 5, 2, 0, 1, 6, 7, 10, 8, 3, 4],[3, 4, 2, 9, 10, 1, 5, 6, 8, 0, 7]⟩),
  (⟨3,1024,0,0,0⟩,⟨296,[9, 4, 3, 5, 0, 8, 1, 2, 6, 7, 10],[4, 6, 7, 2, 1, 3, 8, 9, 5, 0, 10]⟩),
  (⟨3,64,0,0,0⟩,⟨231,[2, 8, 9, 5, 0, 7, 6, 3, 1, 4, 10],[4, 8, 0, 7, 9, 3, 6, 5, 1, 2, 10]⟩),
  (⟨3,128,0,0,0⟩,⟨231,[2, 8, 9, 5, 0, 6, 7, 3, 1, 4, 10],[4, 8, 0, 7, 9, 3, 5, 6, 1, 2, 10]⟩),
  (⟨3,0,0,0,1⟩,⟨390,[6, 7, 9, 5, 4, 1, 3, 0, 10, 8, 11, 2],[7, 5, 11, 6, 4, 3, 0, 1, 9, 2, 8, 10]⟩)]
def path5_11 : List (Audit64.Path (Codec64.parse key5_11).rows) := []
theorem audit5_11 : Quick64.row (Codec64.parse key5_11).rows (cert5_11.map Prod.fst) path5_11 = true := by decide
theorem pass5_11 : test key5_11 keys6 cert5_11 = true := by decide +kernel
theorem row5_11 : ready key5_11 keys6 := bundle _ _ cert5_11 path5_11 audit5_11 pass5_11
def key5_154 : Key := [1, 1, 130, 1, 1, 0, 6, 7, 1, 0, 7, 0, 6, 10, 0, 9, 10, 11, 0, 4, 5, 8]
def cert5_154 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨208,[2, 3, 4, 10, 8, 0, 1, 5, 6, 7, 9],[5, 6, 0, 1, 2, 7, 8, 9, 4, 10, 3]⟩)]
def path5_154 : List (Audit64.Path (Codec64.parse key5_154).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_154 : Quick64.row (Codec64.parse key5_154).rows (cert5_154.map Prod.fst) path5_154 = true := by decide
theorem pass5_154 : test key5_154 keys6 cert5_154 = true := by decide +kernel
theorem row5_154 : ready key5_154 keys6 := bundle _ _ cert5_154 path5_154 audit5_154 pass5_154
def key5_107 : Key := [1, 0, 1, 0, 4, 1, 5, 132, 0, 5, 6, 7, 0, 7, 1, 10, 0, 5, 10, 11]
def cert5_107 : List (Raw64.Move × Ticket) := [
  (⟨7,4,0,0,0⟩,⟨230,[3, 4, 0, 2, 5, 6, 1, 7, 8],[2, 6, 3, 0, 1, 4, 5, 7, 8]⟩),
  (⟨7,0,0,0,1⟩,⟨266,[1, 4, 3, 7, 9, 0, 6, 8, 2, 5],[5, 0, 8, 2, 1, 9, 6, 3, 7, 4]⟩)]
def path5_107 : List (Audit64.Path (Codec64.parse key5_107).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_107 : Quick64.row (Codec64.parse key5_107).rows (cert5_107.map Prod.fst) path5_107 = true := by decide
theorem pass5_107 : test key5_107 keys6 cert5_107 = true := by decide +kernel
theorem row5_107 : ready key5_107 keys6 := bundle _ _ cert5_107 path5_107 audit5_107 pass5_107
def key5_70 : Key := [0, 1, 1, 1, 4, 132, 0, 5, 7, 0, 4, 1, 9, 132, 0, 4, 0, 6, 8, 9, 1, 11, 132, 133, 136, 1, 11, 132, 133, 136, 139]
def cert5_70 : List (Raw64.Move × Ticket) := [
  (⟨3,2,0,0,0⟩,⟨202,[0, 2, 7, 6, 1, 5, 4, 9, 10, 8, 3],[0, 4, 1, 10, 6, 5, 3, 2, 9, 7, 8]⟩),
  (⟨3,0,0,0,1⟩,⟨98,[3, 5, 6, 1, 4, 0, 11, 9, 10, 8, 2, 7],[5, 3, 10, 0, 4, 1, 2, 11, 9, 7, 8, 6]⟩)]
def path5_70 : List (Audit64.Path (Codec64.parse key5_70).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_70 : Quick64.row (Codec64.parse key5_70).rows (cert5_70.map Prod.fst) path5_70 = true := by decide
theorem pass5_70 : test key5_70 keys6 cert5_70 = true := by decide +kernel
theorem row5_70 : ready key5_70 keys6 := bundle _ _ cert5_70 path5_70 audit5_70 pass5_70
def key5_52 : Key := [0, 0, 4, 1, 5, 1, 5, 132, 0, 6, 0, 7, 8, 0, 4, 8, 9, 1, 4]
def cert5_52 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨139,[1, 0, 2, 5, 4, 6, 7, 8, 3],[1, 0, 2, 8, 4, 3, 5, 6, 7]⟩)]
def path5_52 : List (Audit64.Path (Codec64.parse key5_52).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_52 : Quick64.row (Codec64.parse key5_52).rows (cert5_52.map Prod.fst) path5_52 = true := by decide
theorem pass5_52 : test key5_52 keys6 cert5_52 = true := by decide +kernel
theorem row5_52 : ready key5_52 keys6 := bundle _ _ cert5_52 path5_52 audit5_52 pass5_52
def key5_135 : Key := [1, 1, 1, 130, 0, 0, 6, 7, 0, 4, 7, 0, 7, 8, 0, 4, 5, 6, 1, 9, 130, 132, 1, 10, 130, 132, 138]
def cert5_135 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨68,[5, 4, 10, 2, 0, 8, 3, 6, 9, 7, 1],[4, 10, 3, 6, 1, 0, 7, 9, 5, 8, 2]⟩)]
def path5_135 : List (Audit64.Path (Codec64.parse key5_135).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit5_135 : Quick64.row (Codec64.parse key5_135).rows (cert5_135.map Prod.fst) path5_135 = true := by decide
theorem pass5_135 : test key5_135 keys6 cert5_135 = true := by decide +kernel
theorem row5_135 : ready key5_135 keys6 := bundle _ _ cert5_135 path5_135 audit5_135 pass5_135
def key5_39 : Key := [0, 0, 4, 1, 0, 4, 5, 1, 5, 132, 1, 4, 132, 134, 0, 6, 7, 0, 8, 9, 10]
def cert5_39 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨230,[4, 2, 8, 5, 7, 1, 6, 0, 3],[7, 5, 1, 8, 0, 3, 6, 4, 2]⟩)]
def path5_39 : List (Audit64.Path (Codec64.parse key5_39).rows) := []
theorem audit5_39 : Quick64.row (Codec64.parse key5_39).rows (cert5_39.map Prod.fst) path5_39 = true := by decide
theorem pass5_39 : test key5_39 keys6 cert5_39 = true := by decide +kernel
theorem row5_39 : ready key5_39 keys6 := bundle _ _ cert5_39 path5_39 audit5_39 pass5_39
def key5_104 : Key := [1, 0, 0, 5, 0, 4, 1, 130, 1, 5, 7, 130, 134, 1, 6, 7, 130, 134, 135, 0, 4, 8, 0, 5, 6, 11]
def cert5_104 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨95,[3, 7, 4, 1, 2, 9, 8, 0, 5, 6],[7, 3, 4, 0, 2, 8, 9, 1, 6, 5]⟩)]
def path5_104 : List (Audit64.Path (Codec64.parse key5_104).rows) := []
theorem audit5_104 : Quick64.row (Codec64.parse key5_104).rows (cert5_104.map Prod.fst) path5_104 = true := by decide
theorem pass5_104 : test key5_104 keys6 cert5_104 = true := by decide +kernel
theorem row5_104 : ready key5_104 keys6 := bundle _ _ cert5_104 path5_104 audit5_104 pass5_104
end Joined64
