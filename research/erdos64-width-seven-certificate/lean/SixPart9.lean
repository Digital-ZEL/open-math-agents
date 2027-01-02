import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_117 : Key := [1, 0, 4, 1, 1, 1, 1, 0, 5, 0, 8, 9, 0, 6, 11, 1, 10, 130, 134, 135, 1, 10, 130, 134, 135, 139, 0, 5, 7, 12]
def cert5_117 : List (Raw64.Move × Ticket) := [
  (⟨0,20,0,0,0⟩,⟨362,[2, 8, 5, 0, 1, 11, 7, 4, 3, 6, 9, 10],[3, 4, 0, 8, 7, 2, 9, 6, 1, 10, 11, 5]⟩),
  (⟨0,36,0,0,0⟩,⟨362,[2, 8, 4, 0, 1, 11, 7, 5, 3, 6, 9, 10],[3, 4, 0, 8, 2, 7, 9, 6, 1, 10, 11, 5]⟩),
  (⟨4,32,13,0,1⟩,⟨100,[11, 4, 12, 9, 10, 6, 0, 2, 8, 3, 5, 1, 7],[6, 11, 7, 9, 1, 10, 5, 12, 8, 3, 4, 0, 2]⟩),
  (⟨3,512,5,0,1⟩,⟨427,[10, 0, 6, 7, 12, 11, 4, 5, 8, 2, 1, 9, 3],[1, 10, 9, 12, 6, 7, 2, 3, 8, 11, 0, 5, 4]⟩),
  (⟨3,1024,5,0,1⟩,⟨427,[9, 0, 6, 7, 12, 11, 4, 5, 8, 2, 1, 10, 3],[1, 10, 9, 12, 6, 7, 2, 3, 8, 0, 11, 5, 4]⟩),
  (⟨3,16,5,0,1⟩,⟨263,[8, 5, 0, 4, 3, 1, 7, 9, 10, 12, 6, 11, 2],[2, 5, 12, 4, 3, 1, 10, 6, 0, 7, 8, 11, 9]⟩),
  (⟨3,32,5,0,1⟩,⟨263,[8, 4, 0, 5, 3, 1, 7, 9, 10, 12, 6, 11, 2],[2, 5, 12, 4, 1, 3, 10, 6, 0, 7, 8, 11, 9]⟩),
  (⟨2,512,1,0,1⟩,⟨372,[4, 5, 8, 2, 6, 12, 1, 10, 0, 11, 9, 3, 7],[8, 6, 3, 11, 0, 1, 4, 12, 2, 10, 7, 9, 5]⟩),
  (⟨2,1024,1,0,1⟩,⟨372,[4, 5, 8, 2, 6, 12, 1, 9, 0, 11, 10, 3, 7],[8, 6, 3, 11, 0, 1, 4, 12, 2, 7, 10, 9, 5]⟩),
  (⟨0,4,0,0,1⟩,⟨412,[2, 9, 10, 6, 7, 3, 11, 12, 8, 0, 1, 4, 5],[9, 10, 0, 5, 11, 12, 3, 4, 8, 1, 2, 6, 7]⟩),
  (⟨0,16,0,0,1⟩,⟨195,[11, 2, 0, 4, 3, 7, 5, 1, 9, 10, 8, 6, 12],[2, 7, 1, 4, 3, 6, 11, 5, 10, 8, 9, 0, 12]⟩),
  (⟨0,32,0,0,1⟩,⟨195,[11, 2, 0, 5, 3, 7, 4, 1, 9, 10, 8, 6, 12],[2, 7, 1, 4, 6, 3, 11, 5, 10, 8, 9, 0, 12]⟩),
  (⟨12,1036,1597,1,0⟩,⟨261,[11, 10, 0, 4, 5, 2, 12, 6, 7, 1, 8, 3, 9],[2, 9, 5, 11, 3, 4, 7, 8, 10, 12, 1, 0, 6]⟩),
  (⟨12,524,1597,1,0⟩,⟨261,[11, 9, 0, 4, 5, 2, 12, 6, 7, 1, 8, 3, 10],[2, 9, 5, 11, 3, 4, 7, 8, 10, 1, 12, 0, 6]⟩),
  (⟨12,44,1597,1,0⟩,⟨291,[11, 3, 4, 1, 8, 0, 5, 2, 12, 7, 6, 9, 10],[5, 3, 7, 1, 2, 6, 10, 9, 4, 11, 12, 0, 8]⟩),
  (⟨12,28,1597,1,0⟩,⟨291,[11, 3, 5, 1, 8, 0, 4, 2, 12, 7, 6, 9, 10],[5, 3, 7, 1, 6, 2, 10, 9, 4, 11, 12, 0, 8]⟩),
  (⟨12,1033,1597,1,0⟩,⟨291,[11, 3, 9, 8, 1, 2, 10, 0, 12, 6, 7, 4, 5],[7, 4, 5, 1, 11, 12, 9, 10, 3, 2, 6, 0, 8]⟩),
  (⟨12,521,1597,1,0⟩,⟨291,[11, 3, 10, 8, 1, 2, 9, 0, 12, 6, 7, 4, 5],[7, 4, 5, 1, 11, 12, 9, 10, 3, 6, 2, 0, 8]⟩),
  (⟨12,41,1597,1,0⟩,⟨261,[11, 5, 2, 9, 10, 0, 12, 7, 6, 8, 1, 3, 4],[5, 10, 2, 11, 12, 1, 8, 7, 9, 3, 4, 0, 6]⟩),
  (⟨12,25,1597,1,0⟩,⟨261,[11, 4, 2, 9, 10, 0, 12, 7, 6, 8, 1, 3, 5],[5, 10, 2, 11, 1, 12, 8, 7, 9, 3, 4, 0, 6]⟩),
  (⟨12,1029,1597,1,0⟩,⟨358,[0, 1, 6, 11, 4, 5, 3, 8, 9, 7, 12, 10, 2],[0, 1, 12, 6, 4, 5, 2, 9, 7, 8, 11, 3, 10]⟩),
  (⟨12,517,1597,1,0⟩,⟨358,[0, 1, 6, 11, 4, 5, 3, 8, 10, 7, 12, 9, 2],[0, 1, 12, 6, 4, 5, 2, 9, 7, 11, 8, 3, 10]⟩),
  (⟨12,37,1597,1,0⟩,⟨358,[2, 8, 7, 11, 9, 10, 3, 1, 4, 6, 12, 5, 0],[12, 7, 0, 6, 8, 11, 9, 2, 1, 4, 5, 3, 10]⟩),
  (⟨12,21,1597,1,0⟩,⟨358,[2, 8, 7, 11, 9, 10, 3, 1, 5, 6, 12, 4, 0],[12, 7, 0, 6, 11, 8, 9, 2, 1, 4, 5, 3, 10]⟩),
  (⟨12,13,1597,1,0⟩,⟨108,[6, 7, 4, 5, 9, 10, 3, 0, 2, 11, 12, 1, 8],[7, 11, 8, 6, 2, 3, 0, 1, 12, 4, 5, 9, 10]⟩)]
def path5_117 : List (Audit64.Path (Codec64.parse key5_117).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_117 : Quick64.row (Codec64.parse key5_117).rows (cert5_117.map Prod.fst) path5_117 = true := by decide
theorem pass5_117 : test key5_117 keys6 cert5_117 = true := by decide +kernel
theorem row5_117 : ready key5_117 keys6 := bundle _ _ cert5_117 path5_117 audit5_117 pass5_117
def key5_67 : Key := [0, 1, 1, 0, 1, 0, 4, 6, 7, 0, 4, 5, 0, 7, 8, 10, 1, 4, 132, 1, 7, 138]
def cert5_67 : List (Raw64.Move × Ticket) := [
  (⟨4,256,6,0,1⟩,⟨46,[5, 7, 6, 8, 9, 0, 2, 1, 3, 10, 4],[5, 7, 6, 8, 10, 0, 2, 1, 3, 4, 9]⟩),
  (⟨2,16,2,0,1⟩,⟨311,[1, 0, 6, 4, 8, 5, 3, 10, 2, 9, 7],[1, 0, 8, 6, 3, 5, 2, 10, 4, 9, 7]⟩),
  (⟨1,512,0,0,1⟩,⟨97,[3, 0, 8, 6, 5, 10, 4, 9, 7, 2, 1],[1, 10, 9, 0, 6, 4, 3, 8, 2, 7, 5]⟩),
  (⟨1,4,0,0,1⟩,⟨278,[3, 9, 10, 6, 4, 2, 1, 0, 7, 5, 8],[7, 6, 5, 0, 4, 9, 3, 8, 10, 1, 2]⟩),
  (⟨4,0,790,0,2⟩,⟨105,[3, 6, 1, 9, 0, 5, 2, 8, 4, 7, 10, 11],[4, 2, 6, 0, 8, 5, 1, 9, 7, 3, 10, 11]⟩),
  (⟨2,0,790,0,2⟩,⟨89,[0, 3, 8, 9, 6, 7, 1, 4, 2, 5, 10, 11],[0, 6, 8, 1, 7, 9, 4, 5, 2, 3, 10, 11]⟩),
  (⟨1,0,790,0,2⟩,⟨105,[0, 7, 4, 8, 3, 5, 2, 9, 1, 6, 10, 11],[0, 8, 6, 4, 2, 5, 9, 1, 3, 7, 10, 11]⟩),
  (⟨10,768,790,1,1⟩,⟨130,[6, 7, 5, 2, 1, 4, 10, 0, 3, 11, 8, 9],[7, 4, 3, 8, 5, 2, 0, 1, 10, 11, 6, 9]⟩),
  (⟨10,272,790,1,1⟩,⟨137,[3, 5, 6, 1, 2, 9, 10, 0, 7, 11, 4, 8],[7, 3, 4, 0, 10, 1, 2, 8, 11, 5, 6, 9]⟩),
  (⟨10,20,790,1,1⟩,⟨134,[0, 6, 3, 9, 1, 8, 10, 5, 7, 11, 2, 4],[0, 4, 10, 2, 11, 7, 1, 8, 5, 3, 6, 9]⟩),
  (⟨10,514,790,1,1⟩,⟨137,[0, 5, 7, 4, 2, 8, 10, 3, 6, 11, 1, 9],[0, 10, 4, 7, 3, 1, 8, 2, 5, 11, 6, 9]⟩),
  (⟨10,6,790,1,1⟩,⟨135,[3, 7, 0, 8, 4, 9, 10, 5, 6, 11, 1, 2],[2, 10, 11, 0, 4, 7, 8, 1, 3, 5, 6, 9]⟩),
  (⟨9,0,790,0,2⟩,⟨90,[5, 7, 2, 4, 0, 6, 1, 8, 9, 3, 10, 11],[4, 6, 2, 9, 3, 0, 5, 1, 7, 8, 10, 11]⟩),
  (⟨8,0,790,0,2⟩,⟨103,[5, 6, 1, 2, 3, 7, 4, 9, 8, 0, 10, 11],[9, 2, 3, 4, 6, 0, 1, 5, 8, 7, 10, 11]⟩),
  (⟨10,512,790,1,2⟩,⟨78,[10, 3, 11, 12, 5, 7, 1, 8, 2, 4, 0, 6, 9],[10, 6, 8, 1, 9, 4, 11, 5, 7, 12, 0, 2, 3]⟩),
  (⟨10,256,790,1,2⟩,⟨82,[10, 0, 11, 12, 5, 6, 4, 9, 1, 2, 3, 7, 8],[1, 8, 9, 10, 6, 4, 5, 11, 12, 7, 0, 2, 3]⟩),
  (⟨10,16,790,1,2⟩,⟨84,[10, 7, 11, 12, 3, 6, 2, 8, 1, 9, 0, 5, 4],[10, 8, 6, 4, 12, 11, 5, 1, 7, 9, 0, 2, 3]⟩),
  (⟨10,4,790,1,2⟩,⟨77,[10, 5, 11, 12, 0, 3, 1, 4, 8, 9, 6, 7, 2],[4, 6, 12, 5, 7, 1, 10, 11, 8, 9, 0, 2, 3]⟩),
  (⟨10,2,790,1,2⟩,⟨84,[10, 6, 11, 12, 0, 7, 2, 9, 4, 8, 3, 5, 1],[4, 12, 6, 10, 8, 11, 1, 5, 9, 7, 0, 2, 3]⟩)]
def path5_67 : List (Audit64.Path (Codec64.parse key5_67).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_67 : Quick64.row (Codec64.parse key5_67).rows (cert5_67.map Prod.fst) path5_67 = true := by decide
theorem pass5_67 : test key5_67 keys6 cert5_67 = true := by decide +kernel
theorem row5_67 : ready key5_67 keys6 := bundle _ _ cert5_67 path5_67 audit5_67 pass5_67
def key5_57 : Key := [0, 1, 0, 1, 6, 0, 1, 6, 1, 4, 131, 1, 4, 131, 136, 1, 8, 131, 136, 137, 0, 4, 5, 8, 0, 6, 8, 9]
def cert5_57 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨367,[8, 4, 6, 3, 7, 9, 10, 1, 0, 5, 2],[8, 7, 10, 3, 1, 9, 2, 4, 0, 5, 6]⟩),
  (⟨5,128,0,0,0⟩,⟨367,[8, 4, 7, 3, 6, 9, 10, 1, 0, 5, 2],[8, 7, 10, 3, 1, 9, 4, 2, 0, 5, 6]⟩),
  (⟨5,2,0,0,0⟩,⟨414,[6, 7, 10, 9, 0, 3, 2, 5, 1, 8, 4],[4, 8, 6, 5, 10, 7, 0, 1, 9, 3, 2]⟩),
  (⟨5,0,0,0,1⟩,⟨426,[8, 1, 4, 0, 10, 2, 5, 6, 7, 3, 11, 9],[3, 1, 5, 9, 2, 6, 7, 8, 0, 11, 4, 10]⟩)]
def path5_57 : List (Audit64.Path (Codec64.parse key5_57).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_57 : Quick64.row (Codec64.parse key5_57).rows (cert5_57.map Prod.fst) path5_57 = true := by decide
theorem pass5_57 : test key5_57 keys6 cert5_57 = true := by decide +kernel
theorem row5_57 : ready key5_57 keys6 := bundle _ _ cert5_57 path5_57 audit5_57 pass5_57
def key5_112 : Key := [1, 0, 4, 0, 4, 5, 0, 1, 7, 1, 0, 7, 0, 5, 9, 10, 1, 6, 7, 134, 1, 10, 134, 138]
def cert5_112 : List (Raw64.Move × Ticket) := [
  (⟨0,512,0,0,0⟩,⟨354,[4, 3, 7, 8, 9, 6, 5, 0, 1, 2],[7, 8, 9, 1, 0, 6, 5, 2, 3, 4]⟩),
  (⟨0,16,0,0,0⟩,⟨317,[5, 1, 0, 2, 4, 8, 3, 7, 9, 6],[2, 1, 3, 6, 4, 0, 9, 7, 5, 8]⟩),
  (⟨0,0,0,0,1⟩,⟨350,[10, 0, 7, 2, 3, 9, 1, 5, 6, 4, 8],[1, 6, 3, 4, 9, 7, 8, 2, 10, 5, 0]⟩)]
def path5_112 : List (Audit64.Path (Codec64.parse key5_112).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_112 : Quick64.row (Codec64.parse key5_112).rows (cert5_112.map Prod.fst) path5_112 = true := by decide
theorem pass5_112 : test key5_112 keys6 cert5_112 = true := by decide +kernel
theorem row5_112 : ready key5_112 keys6 := bundle _ _ cert5_112 path5_112 audit5_112 pass5_112
def key5_62 : Key := [0, 1, 0, 4, 5, 1, 1, 0, 7, 0, 8, 9, 1, 4, 131, 133, 134, 1, 4, 131, 133, 134, 137, 1, 6, 0, 5, 9, 10]
def cert5_62 : List (Raw64.Move × Ticket) := [
  (⟨1,512,0,0,0⟩,⟨222,[0, 9, 3, 4, 1, 10, 2, 5, 6, 7, 8],[0, 4, 6, 2, 3, 7, 8, 9, 10, 1, 5]⟩),
  (⟨1,0,0,0,1⟩,⟨166,[5, 6, 9, 10, 11, 2, 3, 4, 0, 7, 8, 1],[8, 11, 5, 6, 7, 0, 1, 9, 10, 2, 3, 4]⟩)]
def path5_62 : List (Audit64.Path (Codec64.parse key5_62).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_62 : Quick64.row (Codec64.parse key5_62).rows (cert5_62.map Prod.fst) path5_62 = true := by decide
theorem pass5_62 : test key5_62 keys6 cert5_62 = true := by decide +kernel
theorem row5_62 : ready key5_62 keys6 := bundle _ _ cert5_62 path5_62 audit5_62 pass5_62
def key5_142 : Key := [1, 1, 130, 0, 1, 130, 0, 4, 5, 0, 6, 8, 0, 9, 1, 6, 0, 7, 10, 1, 10, 1, 6, 12, 130, 133]
def cert5_142 : List (Raw64.Move × Ticket) := [
  (⟨10,128,0,0,0⟩,⟨269,[10, 7, 5, 8, 1, 2, 3, 0, 6, 9, 4],[7, 4, 5, 6, 10, 2, 8, 1, 3, 9, 0]⟩),
  (⟨10,2,0,0,0⟩,⟨408,[1, 3, 0, 9, 6, 4, 8, 10, 7, 5, 2],[2, 0, 10, 1, 5, 9, 4, 8, 6, 3, 7]⟩),
  (⟨10,0,0,0,1⟩,⟨371,[3, 1, 10, 8, 7, 11, 5, 6, 0, 9, 4, 2],[8, 1, 11, 0, 10, 6, 7, 4, 3, 9, 2, 5]⟩)]
def path5_142 : List (Audit64.Path (Codec64.parse key5_142).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_142 : Quick64.row (Codec64.parse key5_142).rows (cert5_142.map Prod.fst) path5_142 = true := by decide
theorem pass5_142 : test key5_142 keys6 cert5_142 = true := by decide +kernel
theorem row5_142 : ready key5_142 keys6 := bundle _ _ cert5_142 path5_142 audit5_142 pass5_142
def key5_139 : Key := [1, 1, 130, 0, 0, 4, 5, 0, 7, 1, 130, 131, 0, 6, 1, 6, 1, 10, 0, 8, 9, 10, 1, 6, 8, 130, 131, 135]
def cert5_139 : List (Raw64.Move × Ticket) := [
  (⟨10,128,0,0,0⟩,⟨225,[3, 8, 5, 0, 1, 9, 6, 2, 10, 7, 4],[3, 4, 7, 0, 10, 2, 6, 9, 1, 5, 8]⟩),
  (⟨10,0,0,0,1⟩,⟨251,[10, 0, 1, 11, 7, 4, 8, 2, 6, 9, 5, 3],[1, 2, 7, 11, 5, 10, 8, 4, 6, 9, 0, 3]⟩)]
def path5_139 : List (Audit64.Path (Codec64.parse key5_139).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_139 : Quick64.row (Codec64.parse key5_139).rows (cert5_139.map Prod.fst) path5_139 = true := by decide
theorem pass5_139 : test key5_139 keys6 cert5_139 = true := by decide +kernel
theorem row5_139 : ready key5_139 keys6 := bundle _ _ cert5_139 path5_139 audit5_139 pass5_139
def key5_108 : Key := [1, 0, 1, 130, 0, 4, 5, 0, 5, 0, 5, 7, 1, 9, 130, 132, 0, 6, 8, 10, 1, 8]
def cert5_108 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨217,[3, 8, 9, 1, 5, 2, 4, 6, 7, 0],[9, 3, 5, 0, 6, 4, 7, 8, 1, 2]⟩)]
def path5_108 : List (Audit64.Path (Codec64.parse key5_108).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_108 : Quick64.row (Codec64.parse key5_108).rows (cert5_108.map Prod.fst) path5_108 = true := by decide
theorem pass5_108 : test key5_108 keys6 cert5_108 = true := by decide +kernel
theorem row5_108 : ready key5_108 keys6 := bundle _ _ cert5_108 path5_108 audit5_108 pass5_108
def key5_163 : Key := [1, 1, 130, 1, 130, 131, 0, 5, 0, 6, 7, 1, 1, 130, 131, 132, 1, 130, 131, 132, 136, 1, 130, 131, 132, 136, 137, 0, 4, 7, 8, 0, 5, 6, 9, 0, 10, 11, 12]
def cert5_163 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨184,[1, 3, 5, 2, 0, 10, 11, 6, 7, 8, 9, 4],[4, 0, 3, 1, 11, 2, 7, 8, 9, 10, 5, 6]⟩),
  (⟨1,0,0,0,1⟩,⟨180,[10, 1, 6, 7, 8, 5, 11, 0, 12, 9, 3, 2, 4],[7, 1, 11, 10, 12, 5, 2, 3, 4, 9, 0, 6, 8]⟩)]
def path5_163 : List (Audit64.Path (Codec64.parse key5_163).rows) := []
theorem audit5_163 : Quick64.row (Codec64.parse key5_163).rows (cert5_163.map Prod.fst) path5_163 = true := by decide
theorem pass5_163 : test key5_163 keys6 cert5_163 = true := by decide +kernel
theorem row5_163 : ready key5_163 keys6 := bundle _ _ cert5_163 path5_163 audit5_163 pass5_163
end Joined64
