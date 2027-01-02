import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_83 : Key := [0, 1, 4, 0, 0, 4, 0, 4, 6, 1, 1, 1, 7, 131, 1, 7, 131, 137, 1, 8, 1, 6, 0, 6, 9, 10]
def cert5_83 : List (Raw64.Move × Ticket) := [
  (⟨7,1536,98,0,0⟩,⟨284,[11, 5, 6, 8, 0, 2, 7, 3, 9, 4, 10, 1],[4, 11, 5, 7, 9, 1, 2, 6, 3, 8, 10, 0]⟩),
  (⟨6,768,34,0,0⟩,⟨444,[1, 7, 10, 6, 4, 3, 5, 9, 2, 0, 11, 8],[9, 0, 8, 5, 4, 6, 3, 1, 11, 7, 2, 10]⟩),
  (⟨6,640,34,0,0⟩,⟨444,[1, 8, 10, 6, 4, 3, 5, 9, 2, 0, 11, 7],[9, 0, 8, 5, 4, 6, 3, 11, 1, 7, 2, 10]⟩),
  (⟨5,768,2,0,0⟩,⟨445,[1, 9, 8, 0, 2, 5, 4, 3, 7, 10, 6, 11],[3, 0, 4, 7, 6, 5, 10, 8, 2, 1, 9, 11]⟩),
  (⟨5,576,2,0,0⟩,⟨107,[2, 3, 7, 8, 4, 11, 5, 0, 10, 1, 6, 9],[7, 9, 0, 1, 4, 6, 10, 2, 3, 11, 8, 5]⟩),
  (⟨5,640,2,0,0⟩,⟨445,[1, 9, 7, 0, 2, 5, 4, 3, 8, 10, 6, 11],[3, 0, 4, 7, 6, 5, 10, 2, 8, 1, 9, 11]⟩),
  (⟨1,1056,0,0,0⟩,⟨250,[1, 7, 8, 5, 11, 2, 6, 9, 0, 3, 10, 4],[8, 0, 5, 9, 11, 3, 6, 1, 2, 7, 10, 4]⟩),
  (⟨1,1088,0,0,0⟩,⟨250,[1, 7, 8, 6, 11, 2, 5, 9, 0, 3, 10, 4],[8, 0, 5, 9, 11, 6, 3, 1, 2, 7, 10, 4]⟩),
  (⟨8,1536,226,0,0⟩,⟨268,[8, 9, 2, 3, 4, 10, 11, 7, 1, 0, 5, 6],[9, 8, 2, 3, 4, 10, 11, 7, 0, 1, 5, 6]⟩),
  (⟨7,512,98,0,1⟩,⟨181,[7, 3, 12, 11, 0, 1, 8, 9, 5, 6, 2, 4, 10],[4, 5, 10, 1, 11, 8, 9, 0, 6, 7, 12, 3, 2]⟩),
  (⟨7,1024,98,0,1⟩,⟨355,[10, 2, 7, 9, 11, 0, 12, 1, 5, 6, 3, 4, 8],[5, 7, 1, 10, 11, 8, 9, 2, 12, 3, 0, 4, 6]⟩),
  (⟨6,256,34,0,1⟩,⟨200,[0, 12, 3, 8, 4, 9, 11, 10, 2, 6, 5, 7, 1],[0, 12, 8, 2, 4, 10, 9, 11, 3, 5, 7, 6, 1]⟩),
  (⟨6,512,34,0,1⟩,⟨339,[5, 6, 1, 0, 12, 4, 2, 3, 10, 7, 8, 11, 9],[3, 2, 6, 7, 5, 0, 1, 9, 10, 12, 8, 11, 4]⟩),
  (⟨6,128,34,0,1⟩,⟨200,[0, 12, 3, 7, 4, 9, 11, 10, 2, 6, 5, 8, 1],[0, 12, 8, 2, 4, 10, 9, 3, 11, 5, 7, 6, 1]⟩),
  (⟨5,256,2,0,1⟩,⟨361,[8, 5, 10, 3, 4, 6, 7, 2, 0, 11, 9, 1, 12],[8, 11, 7, 3, 4, 1, 5, 6, 0, 10, 2, 9, 12]⟩),
  (⟨5,512,2,0,1⟩,⟨366,[9, 5, 12, 10, 11, 0, 2, 4, 3, 7, 8, 6, 1],[5, 12, 6, 8, 7, 1, 11, 9, 10, 0, 3, 4, 2]⟩),
  (⟨5,64,2,0,1⟩,⟨424,[7, 8, 4, 1, 6, 11, 9, 3, 10, 2, 12, 0, 5],[11, 3, 9, 7, 2, 12, 4, 0, 1, 6, 8, 5, 10]⟩),
  (⟨5,128,2,0,1⟩,⟨361,[7, 5, 10, 3, 4, 6, 8, 2, 0, 11, 9, 1, 12],[8, 11, 7, 3, 4, 1, 5, 0, 6, 10, 2, 9, 12]⟩),
  (⟨1,1024,0,0,1⟩,⟨398,[9, 12, 10, 5, 6, 4, 1, 11, 0, 3, 7, 8, 2],[8, 6, 12, 9, 5, 3, 4, 10, 11, 0, 2, 7, 1]⟩),
  (⟨1,32,0,0,1⟩,⟨305,[10, 1, 2, 5, 6, 0, 7, 8, 12, 4, 11, 9, 3],[5, 1, 2, 12, 9, 3, 4, 6, 7, 11, 0, 10, 8]⟩),
  (⟨1,64,0,0,1⟩,⟨305,[10, 1, 2, 6, 5, 0, 7, 8, 12, 4, 11, 9, 3],[5, 1, 2, 12, 9, 4, 3, 6, 7, 11, 0, 10, 8]⟩),
  (⟨12,1792,2018,1,0⟩,⟨261,[4, 8, 1, 5, 6, 10, 12, 3, 11, 0, 2, 9, 7],[9, 2, 10, 7, 0, 3, 4, 12, 1, 11, 5, 8, 6]⟩),
  (⟨12,1664,2018,1,0⟩,⟨261,[4, 7, 1, 5, 6, 10, 12, 3, 11, 0, 2, 9, 8],[9, 2, 10, 7, 0, 3, 4, 1, 12, 11, 5, 8, 6]⟩),
  (⟨12,1600,2018,1,0⟩,⟨291,[4, 9, 5, 0, 2, 1, 6, 10, 12, 11, 3, 7, 8],[3, 5, 4, 10, 0, 2, 6, 11, 12, 1, 7, 9, 8]⟩),
  (⟨12,1568,2018,1,0⟩,⟨291,[4, 9, 6, 0, 2, 1, 5, 10, 12, 11, 3, 7, 8],[3, 5, 4, 10, 0, 6, 2, 11, 12, 1, 7, 9, 8]⟩),
  (⟨12,1538,2018,1,0⟩,⟨108,[3, 11, 5, 6, 7, 8, 9, 1, 10, 4, 12, 0, 2],[11, 7, 12, 0, 9, 2, 3, 4, 5, 6, 8, 1, 10]⟩),
  (⟨12,1282,2018,1,0⟩,⟨358,[1, 0, 3, 4, 5, 6, 9, 2, 7, 11, 12, 8, 10],[1, 0, 7, 2, 3, 4, 5, 8, 11, 6, 12, 9, 10]⟩),
  (⟨12,770,2018,1,0⟩,⟨291,[4, 9, 7, 2, 0, 10, 8, 1, 12, 3, 11, 5, 6],[4, 7, 3, 9, 0, 11, 12, 2, 6, 1, 5, 10, 8]⟩),
  (⟨12,1154,2018,1,0⟩,⟨358,[1, 0, 3, 4, 5, 6, 9, 2, 8, 11, 12, 7, 10],[1, 0, 7, 2, 3, 4, 5, 11, 8, 6, 12, 9, 10]⟩),
  (⟨12,642,2018,1,0⟩,⟨291,[4, 9, 8, 2, 0, 10, 7, 1, 12, 3, 11, 5, 6],[4, 7, 3, 9, 0, 11, 12, 6, 2, 1, 5, 10, 8]⟩),
  (⟨12,1090,2018,1,0⟩,⟨358,[10, 2, 11, 4, 7, 8, 9, 0, 5, 3, 12, 6, 1],[7, 12, 1, 9, 3, 8, 11, 4, 5, 6, 0, 2, 10]⟩),
  (⟨12,578,2018,1,0⟩,⟨261,[4, 6, 10, 7, 8, 1, 12, 11, 3, 2, 0, 9, 5],[10, 5, 9, 8, 0, 12, 1, 3, 4, 11, 2, 7, 6]⟩),
  (⟨12,1058,2018,1,0⟩,⟨358,[10, 2, 11, 4, 7, 8, 9, 0, 6, 3, 12, 5, 1],[7, 12, 1, 9, 3, 11, 8, 4, 5, 6, 0, 2, 10]⟩),
  (⟨12,546,2018,1,0⟩,⟨261,[4, 5, 10, 7, 8, 1, 12, 11, 3, 2, 0, 9, 6],[10, 5, 9, 8, 0, 1, 12, 3, 4, 11, 2, 7, 6]⟩),
  (⟨8,512,226,0,1⟩,⟨27,[11, 4, 2, 8, 0, 1, 3, 9, 5, 6, 10, 7, 12],[4, 5, 2, 6, 1, 8, 9, 11, 3, 7, 10, 0, 12]⟩),
  (⟨8,1024,226,0,1⟩,⟨326,[9, 11, 10, 3, 8, 2, 5, 6, 12, 4, 0, 7, 1],[10, 12, 5, 3, 9, 6, 7, 11, 4, 0, 2, 1, 8]⟩)]
def path5_83 : List (Audit64.Path (Codec64.parse key5_83).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_83 : Quick64.row (Codec64.parse key5_83).rows (cert5_83.map Prod.fst) path5_83 = true := by decide
theorem pass5_83 : test key5_83 keys6 cert5_83 = true := by decide +kernel
theorem row5_83 : ready key5_83 keys6 := bundle _ _ cert5_83 path5_83 audit5_83 pass5_83
def key5_44 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 6, 0, 5, 7, 9, 0, 4, 8, 9, 1, 5, 1, 4]
def cert5_44 : List (Raw64.Move × Ticket) := [
  (⟨4,256,12,0,1⟩,⟨51,[0, 4, 2, 6, 1, 7, 10, 8, 3, 9, 5],[0, 4, 2, 8, 1, 10, 3, 5, 7, 9, 6]⟩),
  (⟨3,512,4,0,1⟩,⟨375,[2, 10, 0, 9, 6, 8, 3, 7, 1, 4, 5],[2, 8, 0, 6, 9, 10, 4, 7, 5, 3, 1]⟩),
  (⟨2,256,0,0,1⟩,⟨374,[10, 9, 7, 8, 2, 6, 0, 3, 4, 5, 1],[6, 10, 4, 7, 8, 9, 5, 2, 3, 1, 0]⟩),
  (⟨2,512,0,0,1⟩,⟨374,[10, 8, 6, 9, 2, 7, 1, 4, 3, 5, 0],[10, 6, 4, 8, 7, 9, 2, 5, 1, 3, 0]⟩),
  (⟨4,0,796,0,2⟩,⟨103,[0, 5, 2, 9, 1, 6, 3, 8, 4, 7, 10, 11],[0, 4, 2, 6, 8, 1, 5, 9, 7, 3, 10, 11]⟩),
  (⟨3,0,796,0,2⟩,⟨103,[1, 5, 2, 8, 0, 7, 4, 9, 3, 6, 10, 11],[4, 0, 2, 8, 6, 1, 9, 5, 3, 7, 10, 11]⟩),
  (⟨2,0,796,0,2⟩,⟨92,[6, 7, 3, 4, 0, 1, 8, 9, 2, 5, 10, 11],[4, 5, 8, 2, 3, 9, 0, 1, 6, 7, 10, 11]⟩),
  (⟨10,272,796,1,1⟩,⟨133,[5, 6, 0, 9, 2, 3, 10, 1, 7, 11, 4, 8],[2, 7, 4, 5, 10, 0, 1, 8, 11, 3, 6, 9]⟩),
  (⟨10,520,796,1,1⟩,⟨133,[5, 7, 1, 8, 2, 4, 10, 0, 6, 11, 3, 9],[7, 2, 4, 10, 5, 0, 8, 1, 3, 11, 6, 9]⟩),
  (⟨10,24,796,1,1⟩,⟨136,[0, 1, 5, 2, 8, 9, 10, 6, 7, 11, 3, 4],[0, 1, 3, 10, 11, 2, 7, 8, 4, 5, 6, 9]⟩),
  (⟨10,516,796,1,1⟩,⟨135,[1, 6, 7, 4, 3, 8, 10, 0, 5, 11, 2, 9],[7, 0, 10, 4, 3, 8, 1, 2, 5, 11, 6, 9]⟩),
  (⟨10,260,796,1,1⟩,⟨135,[0, 7, 6, 3, 4, 9, 10, 1, 5, 11, 2, 8],[0, 7, 10, 3, 4, 8, 2, 1, 11, 5, 6, 9]⟩),
  (⟨9,0,796,0,2⟩,⟨104,[1, 7, 4, 8, 5, 6, 2, 3, 9, 0, 10, 11],[9, 0, 6, 7, 2, 4, 5, 1, 3, 8, 10, 11]⟩),
  (⟨8,0,796,0,2⟩,⟨104,[0, 6, 3, 9, 5, 7, 2, 4, 8, 1, 10, 11],[0, 9, 6, 2, 7, 4, 1, 5, 8, 3, 10, 11]⟩),
  (⟨10,512,796,1,2⟩,⟨83,[10, 0, 11, 12, 1, 7, 2, 3, 4, 8, 5, 6, 9],[1, 4, 6, 7, 8, 10, 11, 5, 9, 12, 0, 2, 3]⟩),
  (⟨10,256,796,1,2⟩,⟨83,[10, 1, 11, 12, 0, 6, 2, 4, 3, 9, 5, 7, 8],[4, 1, 6, 8, 7, 10, 5, 11, 12, 9, 0, 2, 3]⟩),
  (⟨10,16,796,1,2⟩,⟨82,[10, 7, 11, 12, 0, 5, 3, 8, 2, 9, 1, 6, 4],[4, 10, 8, 6, 12, 5, 11, 1, 7, 9, 0, 2, 3]⟩),
  (⟨10,8,796,1,2⟩,⟨82,[10, 6, 11, 12, 1, 5, 4, 9, 2, 8, 0, 7, 3],[10, 4, 8, 12, 6, 5, 1, 11, 9, 7, 0, 2, 3]⟩),
  (⟨10,4,796,1,2⟩,⟨80,[10, 5, 11, 12, 6, 7, 8, 9, 3, 4, 0, 1, 2],[10, 11, 12, 8, 9, 1, 4, 5, 6, 7, 0, 2, 3]⟩)]
def path5_44 : List (Audit64.Path (Codec64.parse key5_44).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_44 : Quick64.row (Codec64.parse key5_44).rows (cert5_44.map Prod.fst) path5_44 = true := by decide
theorem pass5_44 : test key5_44 keys6 cert5_44 = true := by decide +kernel
theorem row5_44 : ready key5_44 keys6 := bundle _ _ cert5_44 path5_44 audit5_44 pass5_44
def key5_43 : Key := [0, 0, 4, 1, 1, 4, 5, 0, 1, 8, 1, 8, 135, 0, 5, 6, 8, 0, 4, 1, 12, 135, 136, 1, 12, 135, 136, 139]
def cert5_43 : List (Raw64.Move × Ticket) := [
  (⟨3,32,0,0,0⟩,⟨443,[9, 10, 2, 5, 3, 4, 6, 1, 7, 0, 8],[9, 7, 2, 4, 5, 3, 6, 8, 10, 0, 1]⟩),
  (⟨3,64,0,0,0⟩,⟨443,[9, 10, 2, 6, 3, 4, 5, 1, 7, 0, 8],[9, 7, 2, 4, 5, 6, 3, 8, 10, 0, 1]⟩),
  (⟨3,0,0,0,1⟩,⟨22,[3, 8, 1, 11, 0, 4, 5, 6, 2, 9, 10, 7],[4, 2, 8, 0, 5, 6, 7, 11, 1, 9, 10, 3]⟩)]
def path5_43 : List (Audit64.Path (Codec64.parse key5_43).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_43 : Quick64.row (Codec64.parse key5_43).rows (cert5_43.map Prod.fst) path5_43 = true := by decide
theorem pass5_43 : test key5_43 keys6 cert5_43 = true := by decide +kernel
theorem row5_43 : ready key5_43 keys6 := bundle _ _ cert5_43 path5_43 audit5_43 pass5_43
def key5_87 : Key := [0, 1, 4, 0, 4, 1, 131, 0, 5, 1, 133, 0, 7, 8, 0, 4, 9, 10, 1, 8, 1, 6, 133, 1, 6, 133, 139]
def cert5_87 : List (Raw64.Move × Ticket) := [
  (⟨1,256,0,0,0⟩,⟨142,[4, 1, 6, 0, 8, 3, 9, 10, 2, 7, 5],[3, 1, 8, 5, 0, 10, 2, 9, 4, 6, 7]⟩),
  (⟨1,0,0,0,1⟩,⟨211,[6, 11, 1, 8, 7, 3, 4, 2, 0, 9, 10, 5],[8, 2, 7, 5, 6, 11, 0, 4, 3, 9, 10, 1]⟩)]
def path5_87 : List (Audit64.Path (Codec64.parse key5_87).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_87 : Quick64.row (Codec64.parse key5_87).rows (cert5_87.map Prod.fst) path5_87 = true := by decide
theorem pass5_87 : test key5_87 keys6 cert5_87 = true := by decide +kernel
theorem row5_87 : ready key5_87 keys6 := bundle _ _ cert5_87 path5_87 audit5_87 pass5_87
def key5_56 : Key := [0, 1, 0, 0, 6, 1, 7, 1, 4, 1, 4, 135, 1, 6, 1, 6, 135, 136, 0, 4, 12, 0, 5, 7, 13]
def cert5_56 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨101,[2, 10, 1, 7, 8, 9, 5, 6, 4, 0, 3],[9, 2, 0, 10, 8, 6, 7, 3, 4, 5, 1]⟩),
  (⟨8,0,0,0,1⟩,⟨385,[1, 11, 8, 10, 2, 3, 0, 5, 6, 9, 4, 7],[6, 0, 4, 5, 10, 7, 8, 11, 2, 9, 3, 1]⟩)]
def path5_56 : List (Audit64.Path (Codec64.parse key5_56).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_56 : Quick64.row (Codec64.parse key5_56).rows (cert5_56.map Prod.fst) path5_56 = true := by decide
theorem pass5_56 : test key5_56 keys6 cert5_56 = true := by decide +kernel
theorem row5_56 : ready key5_56 keys6 := bundle _ _ cert5_56 path5_56 audit5_56 pass5_56
def key5_128 : Key := [1, 1, 0, 5, 0, 4, 1, 6, 131, 0, 7, 8, 0, 9, 0, 6, 7, 1, 11, 131, 134, 1, 10, 138, 1, 10, 138]
def cert5_128 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨279,[3, 0, 1, 5, 7, 9, 10, 11, 6, 4, 2, 8],[1, 2, 10, 0, 9, 3, 8, 4, 11, 5, 6, 7]⟩)]
def path5_128 : List (Audit64.Path (Codec64.parse key5_128).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_128 : Quick64.row (Codec64.parse key5_128).rows (cert5_128.map Prod.fst) path5_128 = true := by decide
theorem pass5_128 : test key5_128 keys6 cert5_128 = true := by decide +kernel
theorem row5_128 : ready key5_128 keys6 := bundle _ _ cert5_128 path5_128 audit5_128 pass5_128
def key5_95 : Key := [1, 0, 0, 1, 1, 6, 1, 6, 134, 1, 5, 130, 134, 135, 0, 7, 0, 5, 11, 1, 6, 11, 134, 135, 136, 0, 4, 5, 12]
def cert5_95 : List (Raw64.Move × Ticket) := [
  (⟨9,8,0,0,0⟩,⟨436,[6, 0, 3, 8, 4, 5, 2, 7, 1, 9, 10],[1, 8, 6, 2, 4, 5, 0, 7, 3, 9, 10]⟩),
  (⟨9,1,0,0,0⟩,⟨234,[9, 4, 5, 8, 10, 6, 7, 2, 3, 1, 0],[10, 9, 7, 8, 1, 2, 5, 6, 3, 0, 4]⟩),
  (⟨9,0,0,0,1⟩,⟨227,[2, 11, 0, 6, 7, 10, 1, 3, 8, 4, 5, 9],[2, 6, 0, 7, 9, 10, 3, 4, 8, 11, 5, 1]⟩)]
def path5_95 : List (Audit64.Path (Codec64.parse key5_95).rows) := []
theorem audit5_95 : Quick64.row (Codec64.parse key5_95).rows (cert5_95.map Prod.fst) path5_95 = true := by decide
theorem pass5_95 : test key5_95 keys6 cert5_95 = true := by decide +kernel
theorem row5_95 : ready key5_95 keys6 := bundle _ _ cert5_95 path5_95 audit5_95 pass5_95
def key5_75 : Key := [0, 1, 1, 1, 132, 1, 4, 132, 133, 0, 4, 7, 0, 4, 6, 9, 0, 1, 11, 132, 133, 134, 0, 5, 8, 12, 1, 11, 132, 133, 134, 138, 1, 11, 132, 133, 134, 138, 140]
def cert5_75 : List (Raw64.Move × Ticket) := [
  (⟨4,2,0,0,0⟩,⟨241,[0, 2, 3, 4, 10, 11, 5, 6, 7, 9, 1, 8],[0, 10, 1, 2, 3, 6, 7, 8, 11, 9, 4, 5]⟩),
  (⟨4,0,0,0,1⟩,⟨277,[7, 8, 12, 5, 6, 1, 10, 11, 2, 3, 9, 4, 0],[12, 5, 8, 9, 11, 3, 4, 0, 1, 10, 6, 7, 2]⟩)]
def path5_75 : List (Audit64.Path (Codec64.parse key5_75).rows) := []
theorem audit5_75 : Quick64.row (Codec64.parse key5_75).rows (cert5_75.map Prod.fst) path5_75 = true := by decide
theorem pass5_75 : test key5_75 keys6 cert5_75 = true := by decide +kernel
theorem row5_75 : ready key5_75 keys6 := bundle _ _ cert5_75 path5_75 audit5_75 pass5_75
def key5_147 : Key := [1, 1, 130, 0, 4, 5, 1, 0, 0, 0, 9, 1, 8, 9, 130, 131, 1, 8, 10, 130, 131, 137, 0, 6, 7, 8, 1, 9, 130, 131, 137, 138, 1, 10, 130, 131, 137, 138, 140]
def cert5_147 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨295,[12, 5, 2, 9, 6, 4, 0, 1, 8, 7, 11, 10, 3],[6, 7, 2, 12, 5, 1, 4, 9, 8, 3, 11, 10, 0]⟩)]
def path5_147 : List (Audit64.Path (Codec64.parse key5_147).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit5_147 : Quick64.row (Codec64.parse key5_147).rows (cert5_147.map Prod.fst) path5_147 = true := by decide
theorem pass5_147 : test key5_147 keys6 cert5_147 = true := by decide +kernel
theorem row5_147 : ready key5_147 keys6 := bundle _ _ cert5_147 path5_147 audit5_147 pass5_147
end Joined64
