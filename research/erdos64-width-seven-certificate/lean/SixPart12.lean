import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_158 : Key := [1, 1, 130, 1, 130, 0, 4, 0, 7, 0, 5, 6, 1, 1, 8, 130, 1, 8, 130, 137, 1, 0, 7, 13, 0, 9, 10, 14]
def cert5_158 : List (Raw64.Move × Ticket) := [
  (⟨2,768,3,0,0⟩,⟨444,[0, 7, 6, 2, 10, 4, 1, 9, 11, 3, 5, 8],[0, 6, 3, 9, 5, 10, 2, 1, 11, 7, 4, 8]⟩),
  (⟨2,640,3,0,0⟩,⟨444,[0, 8, 6, 2, 10, 4, 1, 9, 11, 3, 5, 7],[0, 6, 3, 9, 5, 10, 2, 11, 1, 7, 4, 8]⟩),
  (⟨1,768,1,0,0⟩,⟨445,[0, 9, 8, 3, 11, 1, 10, 4, 7, 6, 2, 5],[0, 5, 10, 3, 7, 11, 9, 8, 2, 1, 6, 4]⟩),
  (⟨1,516,1,0,0⟩,⟨107,[11, 4, 7, 8, 10, 5, 1, 3, 6, 0, 2, 9],[9, 6, 10, 7, 1, 5, 8, 2, 3, 11, 4, 0]⟩),
  (⟨1,640,1,0,0⟩,⟨445,[0, 9, 7, 3, 11, 1, 10, 4, 8, 6, 2, 5],[0, 5, 10, 3, 7, 11, 9, 2, 8, 1, 6, 4]⟩),
  (⟨7,512,71,0,1⟩,⟨204,[4, 12, 7, 5, 11, 0, 10, 8, 9, 1, 2, 3, 6],[5, 9, 10, 11, 0, 3, 12, 2, 7, 8, 6, 4, 1]⟩),
  (⟨6,256,7,0,1⟩,⟨333,[9, 11, 8, 1, 2, 0, 7, 12, 5, 10, 3, 6, 4],[5, 3, 4, 10, 12, 8, 11, 6, 2, 0, 9, 1, 7]⟩),
  (⟨6,128,7,0,1⟩,⟨333,[9, 11, 7, 1, 2, 0, 8, 12, 5, 10, 3, 6, 4],[5, 3, 4, 10, 12, 8, 11, 2, 6, 0, 9, 1, 7]⟩),
  (⟨2,256,3,0,1⟩,⟨200,[3, 12, 4, 8, 10, 9, 5, 6, 11, 2, 1, 7, 0],[12, 10, 9, 0, 2, 6, 7, 11, 3, 5, 4, 8, 1]⟩),
  (⟨2,512,3,0,1⟩,⟨339,[1, 2, 0, 3, 12, 10, 11, 4, 6, 7, 8, 5, 9],[2, 0, 1, 3, 7, 11, 8, 9, 10, 12, 5, 6, 4]⟩),
  (⟨2,128,3,0,1⟩,⟨200,[3, 12, 4, 7, 10, 9, 5, 6, 11, 2, 1, 8, 0],[12, 10, 9, 0, 2, 6, 7, 3, 11, 5, 4, 8, 1]⟩),
  (⟨1,256,1,0,1⟩,⟨361,[8, 1, 6, 4, 10, 2, 7, 11, 3, 5, 9, 0, 12],[11, 1, 5, 8, 3, 9, 2, 6, 0, 10, 4, 7, 12]⟩),
  (⟨1,512,1,0,1⟩,⟨366,[9, 1, 12, 6, 5, 3, 11, 10, 4, 7, 8, 2, 0],[12, 1, 11, 5, 8, 4, 3, 9, 10, 0, 7, 6, 2]⟩),
  (⟨1,4,1,0,1⟩,⟨424,[7, 8, 10, 0, 2, 5, 9, 4, 6, 11, 12, 3, 1],[3, 12, 4, 11, 7, 5, 8, 0, 1, 6, 2, 9, 10]⟩),
  (⟨1,128,1,0,1⟩,⟨361,[7, 1, 6, 4, 10, 2, 8, 11, 3, 5, 9, 0, 12],[11, 1, 5, 8, 3, 9, 2, 0, 6, 10, 4, 7, 12]⟩),
  (⟨0,64,0,0,1⟩,⟨398,[9, 12, 6, 1, 2, 10, 0, 5, 3, 4, 7, 8, 11],[6, 3, 4, 8, 9, 7, 2, 10, 11, 0, 5, 12, 1]⟩),
  (⟨12,832,967,1,0⟩,⟨261,[10, 8, 0, 1, 2, 6, 12, 4, 5, 3, 11, 9, 7],[2, 3, 4, 9, 7, 8, 5, 12, 1, 11, 0, 10, 6]⟩),
  (⟨12,704,967,1,0⟩,⟨261,[10, 7, 0, 1, 2, 6, 12, 4, 5, 3, 11, 9, 8],[2, 3, 4, 9, 7, 8, 5, 1, 12, 11, 0, 10, 6]⟩),
  (⟨12,580,967,1,0⟩,⟨291,[10, 9, 1, 3, 11, 0, 2, 6, 12, 5, 4, 7, 8],[5, 2, 6, 3, 10, 9, 7, 11, 12, 1, 0, 4, 8]⟩),
  (⟨12,578,967,1,0⟩,⟨291,[10, 9, 2, 3, 11, 0, 1, 6, 12, 5, 4, 7, 8],[5, 6, 2, 3, 10, 9, 7, 11, 12, 1, 0, 4, 8]⟩),
  (⟨12,769,967,1,0⟩,⟨291,[10, 9, 7, 11, 3, 6, 8, 0, 12, 4, 5, 1, 2],[7, 11, 12, 4, 9, 10, 5, 2, 6, 1, 0, 3, 8]⟩),
  (⟨12,641,967,1,0⟩,⟨291,[10, 9, 8, 11, 3, 6, 7, 0, 12, 4, 5, 1, 2],[7, 11, 12, 4, 9, 10, 5, 6, 2, 1, 0, 3, 8]⟩),
  (⟨12,577,967,1,0⟩,⟨108,[4, 5, 1, 2, 7, 8, 9, 0, 6, 10, 12, 3, 11],[7, 2, 3, 11, 0, 1, 8, 4, 5, 6, 9, 12, 10]⟩),
  (⟨12,321,967,1,0⟩,⟨358,[0, 3, 4, 10, 1, 2, 9, 11, 7, 5, 12, 8, 6],[0, 4, 5, 1, 2, 9, 12, 8, 11, 6, 3, 7, 10]⟩),
  (⟨12,193,967,1,0⟩,⟨358,[0, 3, 4, 10, 1, 2, 9, 11, 8, 5, 12, 7, 6],[0, 4, 5, 1, 2, 9, 12, 11, 8, 6, 3, 7, 10]⟩),
  (⟨12,517,967,1,0⟩,⟨261,[10, 2, 6, 7, 8, 0, 12, 5, 4, 11, 3, 9, 1],[5, 12, 1, 10, 8, 7, 2, 3, 4, 11, 0, 9, 6]⟩),
  (⟨12,69,967,1,0⟩,⟨358,[6, 11, 5, 10, 7, 8, 9, 3, 1, 4, 12, 2, 0],[12, 8, 11, 7, 9, 2, 0, 4, 5, 6, 3, 1, 10]⟩),
  (⟨12,515,967,1,0⟩,⟨261,[10, 1, 6, 7, 8, 0, 12, 5, 4, 11, 3, 9, 2],[5, 1, 12, 10, 8, 7, 2, 3, 4, 11, 0, 9, 6]⟩),
  (⟨12,67,967,1,0⟩,⟨358,[6, 11, 5, 10, 7, 8, 9, 3, 2, 4, 12, 1, 0],[12, 11, 8, 7, 9, 2, 0, 4, 5, 6, 3, 1, 10]⟩),
  (⟨8,512,199,0,1⟩,⟨285,[5, 1, 2, 9, 12, 6, 10, 8, 7, 4, 3, 0, 11],[11, 1, 2, 10, 9, 0, 5, 8, 7, 3, 6, 12, 4]⟩)]
def path5_158 : List (Audit64.Path (Codec64.parse key5_158).rows) := [⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_158 : Quick64.row (Codec64.parse key5_158).rows (cert5_158.map Prod.fst) path5_158 = true := by decide
theorem pass5_158 : test key5_158 keys6 cert5_158 = true := by decide +kernel
theorem row5_158 : ready key5_158 keys6 := bundle _ _ cert5_158 path5_158 audit5_158 pass5_158
def key5_34 : Key := [0, 0, 4, 0, 4, 5, 0, 4, 0, 5, 1, 6, 1, 8, 1, 8, 136, 1, 7, 136, 137, 1, 7, 136, 137, 138]
def cert5_34 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,1⟩,⟨271,[5, 10, 4, 8, 6, 7, 0, 9, 1, 3, 2],[6, 8, 10, 9, 2, 0, 4, 5, 3, 7, 1]⟩),
  (⟨5,512,0,0,1⟩,⟨271,[5, 10, 4, 9, 6, 7, 0, 8, 1, 3, 2],[6, 8, 10, 9, 2, 0, 4, 5, 7, 3, 1]⟩),
  (⟨5,64,0,0,1⟩,⟨271,[5, 10, 3, 6, 8, 9, 1, 7, 0, 4, 2],[8, 6, 10, 2, 9, 0, 3, 7, 4, 5, 1]⟩),
  (⟨5,128,0,0,1⟩,⟨271,[5, 10, 3, 7, 8, 9, 1, 6, 0, 4, 2],[8, 6, 10, 2, 9, 0, 7, 3, 4, 5, 1]⟩),
  (⟨7,0,992,0,2⟩,⟨395,[6, 10, 11, 1, 5, 0, 4, 8, 9, 3, 2, 7],[5, 3, 10, 9, 6, 4, 0, 11, 7, 8, 1, 2]⟩),
  (⟨6,0,992,0,2⟩,⟨395,[7, 10, 11, 1, 5, 0, 4, 8, 9, 3, 2, 6],[5, 3, 10, 9, 6, 4, 11, 0, 7, 8, 1, 2]⟩),
  (⟨5,0,992,0,2⟩,⟨257,[2, 6, 7, 8, 9, 0, 1, 3, 4, 5, 10, 11],[5, 6, 0, 7, 8, 9, 1, 2, 3, 4, 10, 11]⟩),
  (⟨10,544,992,1,1⟩,⟨47,[10, 2, 0, 9, 5, 4, 1, 6, 7, 8, 11, 3],[2, 6, 1, 11, 5, 4, 7, 8, 9, 3, 0, 10]⟩),
  (⟨10,288,992,1,1⟩,⟨47,[10, 2, 0, 8, 5, 4, 1, 6, 7, 9, 11, 3],[2, 6, 1, 11, 5, 4, 7, 8, 3, 9, 0, 10]⟩),
  (⟨10,160,992,1,1⟩,⟨47,[10, 2, 1, 7, 5, 3, 0, 8, 9, 6, 11, 4],[6, 2, 1, 5, 11, 4, 9, 3, 7, 8, 0, 10]⟩),
  (⟨10,96,992,1,1⟩,⟨47,[10, 2, 1, 6, 5, 3, 0, 8, 9, 7, 11, 4],[6, 2, 1, 5, 11, 4, 3, 9, 7, 8, 0, 10]⟩),
  (⟨9,0,992,0,2⟩,⟨395,[8, 10, 11, 0, 5, 1, 3, 6, 7, 4, 2, 9],[3, 5, 10, 6, 9, 4, 7, 8, 0, 11, 1, 2]⟩),
  (⟨8,0,992,0,2⟩,⟨395,[9, 10, 11, 0, 5, 1, 3, 6, 7, 4, 2, 8],[3, 5, 10, 6, 9, 4, 7, 8, 11, 0, 1, 2]⟩),
  (⟨10,512,992,1,2⟩,⟨316,[9, 0, 2, 3, 4, 5, 6, 7, 1, 11, 12, 10, 8],[1, 8, 2, 3, 4, 5, 6, 7, 12, 0, 11, 9, 10]⟩),
  (⟨10,256,992,1,2⟩,⟨316,[8, 0, 2, 3, 4, 5, 6, 7, 1, 11, 12, 10, 9],[1, 8, 2, 3, 4, 5, 6, 7, 0, 12, 11, 9, 10]⟩),
  (⟨10,128,992,1,2⟩,⟨316,[7, 1, 2, 4, 3, 5, 8, 9, 0, 11, 12, 10, 6],[8, 1, 2, 4, 3, 5, 12, 0, 6, 7, 11, 9, 10]⟩),
  (⟨10,64,992,1,2⟩,⟨316,[6, 1, 2, 4, 3, 5, 8, 9, 0, 11, 12, 10, 7],[8, 1, 2, 4, 3, 5, 0, 12, 6, 7, 11, 9, 10]⟩),
  (⟨10,32,992,1,2⟩,⟨149,[2, 0, 1, 10, 5, 6, 7, 8, 9, 11, 12, 3, 4],[1, 2, 0, 11, 12, 4, 5, 6, 7, 8, 3, 9, 10]⟩)]
def path5_34 : List (Audit64.Path (Codec64.parse key5_34).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_34 : Quick64.row (Codec64.parse key5_34).rows (cert5_34.map Prod.fst) path5_34 = true := by decide
theorem pass5_34 : test key5_34 keys6 cert5_34 = true := by decide +kernel
theorem row5_34 : ready key5_34 keys6 := bundle _ _ cert5_34 path5_34 audit5_34 pass5_34
def key5_25 : Key := [0, 0, 1, 5, 1, 4, 0, 4, 5, 1, 5, 0, 8, 1, 10, 133, 1, 10, 133, 137, 1, 0, 4, 9, 13]
def cert5_25 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨328,[3, 4, 9, 0, 2, 8, 5, 7, 6, 1, 10],[3, 9, 4, 0, 1, 6, 8, 7, 5, 2, 10]⟩),
  (⟨5,512,0,0,0⟩,⟨403,[9, 2, 7, 8, 10, 1, 3, 6, 5, 0, 4],[9, 5, 1, 6, 10, 8, 7, 2, 3, 0, 4]⟩),
  (⟨5,128,0,0,0⟩,⟨328,[3, 4, 9, 0, 2, 7, 5, 8, 6, 1, 10],[3, 9, 4, 0, 1, 6, 8, 5, 7, 2, 10]⟩),
  (⟨5,4,0,0,0⟩,⟨225,[6, 9, 3, 7, 8, 0, 10, 5, 1, 2, 4],[5, 8, 9, 2, 10, 7, 0, 3, 4, 1, 6]⟩),
  (⟨5,0,0,0,1⟩,⟨251,[1, 7, 8, 2, 11, 4, 9, 5, 10, 0, 3, 6],[9, 0, 3, 10, 5, 7, 11, 1, 2, 6, 8, 4]⟩)]
def path5_25 : List (Audit64.Path (Codec64.parse key5_25).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit5_25 : Quick64.row (Codec64.parse key5_25).rows (cert5_25.map Prod.fst) path5_25 = true := by decide
theorem pass5_25 : test key5_25 keys6 cert5_25 = true := by decide +kernel
theorem row5_25 : ready key5_25 keys6 := bundle _ _ cert5_25 path5_25 audit5_25 pass5_25
def key5_1 : Key := [0, 0, 0, 1, 5, 1, 5, 133, 1, 6, 1, 4, 0, 4, 5, 1, 6, 11, 133, 134, 0, 4, 6, 9]
def cert5_1 : List (Raw64.Move × Ticket) := [
  (⟨5,16,0,0,0⟩,⟨354,[3, 1, 0, 4, 8, 7, 6, 2, 9, 5],[2, 1, 7, 0, 3, 9, 6, 5, 4, 8]⟩),
  (⟨5,8,0,0,0⟩,⟨354,[4, 1, 0, 3, 8, 7, 6, 2, 9, 5],[2, 1, 7, 3, 0, 9, 6, 5, 4, 8]⟩),
  (⟨5,0,0,0,1⟩,⟨388,[6, 10, 5, 3, 4, 7, 8, 2, 1, 0, 9],[9, 8, 7, 3, 4, 2, 0, 5, 6, 10, 1]⟩)]
def path5_1 : List (Audit64.Path (Codec64.parse key5_1).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_1 : Quick64.row (Codec64.parse key5_1).rows (cert5_1.map Prod.fst) path5_1 = true := by decide
theorem pass5_1 : test key5_1 keys6 cert5_1 = true := by decide +kernel
theorem row5_1 : ready key5_1 keys6 := bundle _ _ cert5_1 path5_1 audit5_1 pass5_1
def key5_153 : Key := [1, 1, 130, 1, 1, 0, 6, 7, 1, 0, 6, 0, 7, 10, 0, 9, 10, 11, 0, 4, 5, 8]
def cert5_153 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨208,[2, 3, 4, 10, 8, 0, 1, 5, 7, 6, 9],[5, 6, 0, 1, 2, 7, 9, 8, 4, 10, 3]⟩)]
def path5_153 : List (Audit64.Path (Codec64.parse key5_153).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_153 : Quick64.row (Codec64.parse key5_153).rows (cert5_153.map Prod.fst) path5_153 = true := by decide
theorem pass5_153 : test key5_153 keys6 cert5_153 = true := by decide +kernel
theorem row5_153 : ready key5_153 keys6 := bundle _ _ cert5_153 path5_153 audit5_153 pass5_153
def key5_106 : Key := [1, 0, 1, 0, 0, 4, 5, 7, 1, 7, 0, 6, 7, 0, 5, 6, 10, 1, 5, 130, 135]
def cert5_106 : List (Raw64.Move × Ticket) := [
  (⟨2,1,0,0,0⟩,⟨60,[4, 2, 8, 6, 7, 0, 1, 3, 5],[5, 6, 1, 7, 0, 8, 3, 4, 2]⟩),
  (⟨2,0,0,0,1⟩,⟨3,[1, 2, 3, 4, 5, 7, 8, 0, 9, 6],[7, 0, 1, 2, 3, 4, 9, 5, 6, 8]⟩)]
def path5_106 : List (Audit64.Path (Codec64.parse key5_106).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_106 : Quick64.row (Codec64.parse key5_106).rows (cert5_106.map Prod.fst) path5_106 = true := by decide
theorem pass5_106 : test key5_106 keys6 cert5_106 = true := by decide +kernel
theorem row5_106 : ready key5_106 keys6 := bundle _ _ cert5_106 path5_106 audit5_106 pass5_106
def key5_60 : Key := [0, 1, 0, 4, 1, 0, 5, 6, 1, 6, 0, 7, 9, 0, 7, 8, 10, 1, 4, 131, 133, 135, 1, 4, 131, 133, 135, 138]
def cert5_60 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨165,[3, 6, 1, 0, 2, 7, 8, 9, 4, 10, 5],[3, 2, 4, 0, 8, 10, 1, 5, 6, 7, 9]⟩)]
def path5_60 : List (Audit64.Path (Codec64.parse key5_60).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_60 : Quick64.row (Codec64.parse key5_60).rows (cert5_60.map Prod.fst) path5_60 = true := by decide
theorem pass5_60 : test key5_60 keys6 cert5_60 = true := by decide +kernel
theorem row5_60 : ready key5_60 keys6 := bundle _ _ cert5_60 path5_60 audit5_60 pass5_60
def key5_51 : Key := [0, 0, 4, 1, 5, 1, 4, 132, 1, 0, 6, 7, 8, 0, 5, 0, 4, 1, 10, 132, 133, 1, 11, 132, 133, 138, 1, 11, 132, 133, 138, 139, 1, 10, 132, 133, 138, 139, 140]
def cert5_51 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨249,[0, 8, 11, 4, 2, 9, 10, 5, 3, 1, 7, 6],[0, 9, 4, 8, 3, 7, 11, 10, 1, 5, 6, 2]⟩),
  (⟨2,0,0,0,1⟩,⟨247,[6, 9, 10, 4, 0, 3, 1, 7, 12, 5, 8, 11, 2],[4, 6, 12, 5, 3, 9, 0, 7, 10, 1, 2, 11, 8]⟩)]
def path5_51 : List (Audit64.Path (Codec64.parse key5_51).rows) := []
theorem audit5_51 : Quick64.row (Codec64.parse key5_51).rows (cert5_51.map Prod.fst) path5_51 = true := by decide
theorem pass5_51 : test key5_51 keys6 cert5_51 = true := by decide +kernel
theorem row5_51 : ready key5_51 keys6 := bundle _ _ cert5_51 path5_51 audit5_51 pass5_51
def key5_114 : Key := [1, 0, 4, 0, 5, 0, 6, 0, 1, 8, 130, 1, 8, 130, 135, 1, 7, 130, 135, 136, 1, 5, 6, 0, 4, 7, 8]
def cert5_114 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨403,[8, 10, 5, 6, 2, 0, 7, 4, 1, 3, 9],[5, 8, 4, 9, 7, 2, 3, 6, 0, 10, 1]⟩)]
def path5_114 : List (Audit64.Path (Codec64.parse key5_114).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_114 : Quick64.row (Codec64.parse key5_114).rows (cert5_114.map Prod.fst) path5_114 = true := by decide
theorem pass5_114 : test key5_114 keys6 cert5_114 = true := by decide +kernel
theorem row5_114 : ready key5_114 keys6 := bundle _ _ cert5_114 path5_114 audit5_114 pass5_114
def key5_166 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 4, 5, 0, 7, 0, 6, 9, 0, 8, 10, 1, 11, 130, 131, 132, 133, 1, 0, 9, 12, 13]
def cert5_166 : List (Raw64.Move × Ticket) := [
  (⟨8,512,0,0,0⟩,⟨202,[7, 3, 4, 2, 9, 6, 10, 0, 1, 5, 8],[7, 8, 3, 1, 2, 9, 5, 0, 10, 4, 6]⟩),
  (⟨8,0,0,0,1⟩,⟨98,[8, 6, 2, 9, 10, 7, 11, 0, 1, 5, 3, 4],[7, 8, 2, 10, 11, 9, 1, 5, 0, 3, 4, 6]⟩)]
def path5_166 : List (Audit64.Path (Codec64.parse key5_166).rows) := []
theorem audit5_166 : Quick64.row (Codec64.parse key5_166).rows (cert5_166.map Prod.fst) path5_166 = true := by decide
theorem pass5_166 : test key5_166 keys6 cert5_166 = true := by decide +kernel
theorem row5_166 : ready key5_166 keys6 := bundle _ _ cert5_166 path5_166 audit5_166 pass5_166
end Joined64
