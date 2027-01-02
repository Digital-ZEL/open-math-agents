import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_30 : Key := [0, 0, 4, 0, 1, 4, 0, 4, 1, 6, 1, 6, 135, 1, 8, 1, 8, 1, 5, 135, 136, 1, 135, 136, 139, 0, 5, 6, 14]
def cert5_30 : List (Raw64.Move × Ticket) := [
  (⟨7,768,104,0,0⟩,⟨267,[1, 9, 2, 0, 11, 5, 6, 10, 4, 8, 7, 3],[3, 0, 2, 11, 8, 5, 6, 10, 9, 1, 7, 4]⟩),
  (⟨7,1280,104,0,0⟩,⟨110,[2, 0, 3, 9, 10, 7, 11, 5, 6, 8, 1, 4],[1, 10, 0, 2, 11, 7, 8, 5, 9, 3, 4, 6]⟩),
  (⟨7,1536,104,0,0⟩,⟨94,[2, 7, 10, 1, 11, 5, 6, 8, 4, 9, 0, 3],[10, 3, 0, 11, 8, 5, 6, 1, 7, 9, 2, 4]⟩),
  (⟨3,1056,0,0,0⟩,⟨292,[9, 3, 4, 1, 5, 6, 7, 8, 2, 10, 0, 11],[10, 3, 8, 1, 2, 4, 5, 6, 7, 0, 9, 11]⟩),
  (⟨3,1088,0,0,0⟩,⟨292,[9, 3, 4, 1, 6, 5, 7, 8, 2, 10, 0, 11],[10, 3, 8, 1, 2, 5, 4, 6, 7, 0, 9, 11]⟩),
  (⟨8,1536,232,0,0⟩,⟨321,[3, 8, 4, 9, 2, 1, 11, 5, 6, 0, 10, 7],[9, 5, 4, 0, 2, 7, 8, 11, 1, 3, 10, 6]⟩),
  (⟨7,256,104,0,1⟩,⟨191,[11, 3, 7, 0, 1, 4, 9, 10, 2, 12, 5, 6, 8],[3, 4, 8, 1, 5, 10, 11, 2, 12, 6, 7, 0, 9]⟩),
  (⟨7,512,104,0,1⟩,⟨411,[12, 3, 10, 1, 9, 8, 5, 6, 0, 7, 4, 2, 11],[8, 3, 11, 1, 10, 6, 7, 9, 5, 4, 2, 12, 0]⟩),
  (⟨7,1024,104,0,1⟩,⟨196,[1, 3, 7, 5, 6, 0, 10, 4, 8, 11, 12, 9, 2],[5, 0, 12, 1, 7, 3, 4, 2, 8, 11, 6, 9, 10]⟩),
  (⟨6,256,40,0,1⟩,⟨8,[0, 6, 11, 7, 1, 10, 2, 9, 4, 8, 12, 3, 5],[0, 4, 6, 11, 8, 12, 1, 3, 9, 7, 5, 2, 10]⟩),
  (⟨6,128,40,0,1⟩,⟨8,[0, 6, 11, 8, 1, 10, 2, 9, 4, 7, 12, 3, 5],[0, 4, 6, 11, 8, 12, 1, 9, 3, 7, 5, 2, 10]⟩),
  (⟨5,256,8,0,1⟩,⟨88,[0, 11, 3, 10, 5, 1, 9, 6, 8, 4, 2, 7, 12],[0, 5, 10, 2, 9, 4, 7, 11, 8, 6, 3, 1, 12]⟩),
  (⟨5,128,8,0,1⟩,⟨88,[0, 11, 3, 10, 5, 1, 9, 6, 7, 4, 2, 8, 12],[0, 5, 10, 2, 9, 4, 7, 8, 11, 6, 3, 1, 12]⟩),
  (⟨3,1024,0,0,1⟩,⟨437,[5, 6, 12, 2, 1, 4, 10, 3, 7, 8, 0, 11, 9],[10, 4, 3, 7, 5, 0, 1, 8, 9, 12, 6, 11, 2]⟩),
  (⟨3,32,0,0,1⟩,⟨216,[11, 7, 8, 1, 2, 5, 12, 3, 6, 10, 0, 9, 4],[10, 3, 4, 7, 12, 5, 8, 1, 2, 11, 9, 0, 6]⟩),
  (⟨3,64,0,0,1⟩,⟨216,[11, 7, 8, 1, 2, 6, 12, 3, 5, 10, 0, 9, 4],[10, 3, 4, 7, 12, 8, 5, 1, 2, 11, 9, 0, 6]⟩),
  (⟨12,1792,2024,1,0⟩,⟨261,[1, 8, 3, 5, 6, 10, 12, 4, 2, 0, 11, 9, 7],[9, 0, 8, 2, 7, 3, 4, 12, 1, 11, 5, 10, 6]⟩),
  (⟨12,1664,2024,1,0⟩,⟨261,[1, 7, 3, 5, 6, 10, 12, 4, 2, 0, 11, 9, 8],[9, 0, 8, 2, 7, 3, 4, 1, 12, 11, 5, 10, 6]⟩),
  (⟨12,1600,2024,1,0⟩,⟨291,[1, 9, 5, 0, 11, 3, 6, 10, 12, 2, 4, 7, 8],[3, 0, 9, 5, 10, 2, 6, 11, 12, 1, 7, 4, 8]⟩),
  (⟨12,1568,2024,1,0⟩,⟨291,[1, 9, 6, 0, 11, 3, 5, 10, 12, 2, 4, 7, 8],[3, 0, 9, 5, 10, 6, 2, 11, 12, 1, 7, 4, 8]⟩),
  (⟨12,1544,2024,1,0⟩,⟨86,[2, 4, 5, 6, 7, 8, 9, 3, 10, 1, 12, 0, 11],[11, 9, 0, 7, 1, 2, 3, 4, 5, 6, 8, 12, 10]⟩),
  (⟨12,1288,2024,1,0⟩,⟨358,[3, 0, 4, 1, 5, 6, 9, 11, 7, 2, 12, 8, 10],[1, 3, 9, 0, 2, 4, 5, 8, 11, 6, 12, 7, 10]⟩),
  (⟨12,776,2024,1,0⟩,⟨291,[1, 9, 7, 11, 0, 10, 8, 3, 12, 4, 2, 5, 6],[4, 0, 10, 7, 9, 11, 12, 2, 6, 1, 5, 3, 8]⟩),
  (⟨12,1160,2024,1,0⟩,⟨358,[3, 0, 4, 1, 5, 6, 9, 11, 8, 2, 12, 7, 10],[1, 3, 9, 0, 2, 4, 5, 11, 8, 6, 12, 7, 10]⟩),
  (⟨12,648,2024,1,0⟩,⟨291,[1, 9, 8, 11, 0, 10, 7, 3, 12, 4, 2, 5, 6],[4, 0, 10, 7, 9, 11, 12, 6, 2, 1, 5, 3, 8]⟩),
  (⟨12,1096,2024,1,0⟩,⟨358,[10, 11, 2, 1, 7, 8, 9, 0, 5, 4, 12, 6, 3],[7, 3, 2, 12, 9, 8, 11, 4, 5, 6, 0, 1, 10]⟩),
  (⟨12,584,2024,1,0⟩,⟨261,[1, 6, 10, 7, 8, 3, 12, 2, 4, 11, 0, 9, 5],[10, 0, 7, 5, 8, 12, 1, 3, 4, 11, 2, 9, 6]⟩),
  (⟨12,1064,2024,1,0⟩,⟨358,[10, 11, 2, 1, 7, 8, 9, 0, 6, 4, 12, 5, 3],[7, 3, 2, 12, 9, 11, 8, 4, 5, 6, 0, 1, 10]⟩),
  (⟨12,552,2024,1,0⟩,⟨261,[1, 5, 10, 7, 8, 3, 12, 2, 4, 11, 0, 9, 6],[10, 0, 7, 5, 8, 1, 12, 3, 4, 11, 2, 9, 6]⟩),
  (⟨8,512,232,0,1⟩,⟨285,[2, 5, 6, 9, 12, 10, 1, 8, 7, 4, 0, 3, 11],[10, 6, 0, 11, 9, 1, 2, 8, 7, 3, 5, 12, 4]⟩),
  (⟨8,1024,232,0,1⟩,⟨197,[8, 7, 2, 9, 3, 1, 0, 12, 11, 5, 6, 10, 4],[6, 5, 2, 4, 12, 9, 10, 1, 0, 3, 11, 8, 7]⟩)]
def path5_30 : List (Audit64.Path (Codec64.parse key5_30).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_30 : Quick64.row (Codec64.parse key5_30).rows (cert5_30.map Prod.fst) path5_30 = true := by decide
theorem pass5_30 : test key5_30 keys6 cert5_30 = true := by decide +kernel
theorem row5_30 : ready key5_30 keys6 := bundle _ _ cert5_30 path5_30 audit5_30 pass5_30
def key5_55 : Key := [0, 1, 0, 0, 6, 1, 4, 1, 4, 134, 0, 4, 5, 0, 6, 7, 10, 1, 7, 1, 6]
def cert5_55 : List (Raw64.Move × Ticket) := [
  (⟨5,768,18,0,0⟩,⟨265,[6, 1, 5, 2, 3, 4, 7, 8, 9, 0],[9, 1, 3, 4, 5, 2, 0, 6, 7, 8]⟩),
  (⟨4,768,2,0,0⟩,⟨183,[6, 0, 1, 2, 3, 7, 5, 4, 8, 9],[1, 2, 3, 4, 7, 6, 0, 5, 8, 9]⟩),
  (⟨1,768,0,0,0⟩,⟨112,[2, 3, 1, 0, 8, 9, 6, 4, 5, 7],[3, 2, 0, 1, 7, 8, 6, 9, 4, 5]⟩),
  (⟨5,256,18,0,1⟩,⟨186,[0, 5, 10, 4, 2, 7, 8, 1, 6, 9, 3],[0, 7, 4, 10, 3, 1, 8, 5, 6, 9, 2]⟩),
  (⟨5,512,18,0,1⟩,⟨186,[0, 5, 10, 4, 3, 7, 9, 1, 6, 8, 2],[0, 7, 10, 4, 3, 1, 8, 5, 9, 6, 2]⟩),
  (⟨4,256,2,0,1⟩,⟨248,[7, 1, 5, 10, 2, 8, 4, 3, 0, 9, 6],[8, 1, 4, 7, 6, 2, 10, 0, 5, 9, 3]⟩),
  (⟨4,512,2,0,1⟩,⟨248,[7, 1, 5, 10, 3, 9, 4, 2, 0, 8, 6],[8, 1, 7, 4, 6, 2, 10, 0, 9, 5, 3]⟩),
  (⟨1,256,0,0,1⟩,⟨61,[3, 0, 10, 6, 1, 8, 7, 4, 5, 9, 2],[1, 4, 10, 0, 7, 8, 3, 6, 5, 9, 2]⟩),
  (⟨1,512,0,0,1⟩,⟨61,[2, 0, 10, 6, 1, 9, 7, 4, 5, 8, 3],[1, 4, 0, 10, 7, 8, 3, 6, 9, 5, 2]⟩),
  (⟨10,770,818,1,0⟩,⟨308,[1, 7, 10, 8, 9, 6, 0, 2, 3, 4, 5],[6, 0, 7, 8, 9, 10, 5, 1, 3, 4, 2]⟩),
  (⟨5,0,818,0,2⟩,⟨254,[0, 8, 9, 1, 7, 2, 3, 5, 6, 4, 10, 11],[0, 3, 5, 6, 9, 7, 8, 4, 1, 2, 10, 11]⟩),
  (⟨4,0,818,0,2⟩,⟨254,[0, 8, 9, 1, 7, 2, 3, 4, 6, 5, 10, 11],[0, 3, 5, 6, 7, 9, 8, 4, 1, 2, 10, 11]⟩),
  (⟨1,0,818,0,2⟩,⟨239,[6, 8, 9, 7, 10, 11, 4, 5, 2, 3, 1, 0],[11, 10, 8, 9, 6, 7, 0, 3, 1, 2, 4, 5]⟩),
  (⟨10,768,818,1,1⟩,⟨314,[11, 2, 3, 0, 1, 7, 8, 9, 10, 4, 5, 6],[3, 4, 1, 2, 9, 10, 11, 5, 6, 7, 8, 0]⟩),
  (⟨10,514,818,1,1⟩,⟨10,[0, 10, 7, 9, 6, 8, 3, 2, 4, 5, 11, 1],[0, 11, 7, 6, 8, 9, 4, 2, 5, 3, 1, 10]⟩),
  (⟨10,258,818,1,1⟩,⟨10,[0, 10, 7, 8, 6, 9, 2, 3, 4, 5, 11, 1],[0, 11, 6, 7, 8, 9, 4, 2, 3, 5, 1, 10]⟩),
  (⟨10,34,818,1,1⟩,⟨344,[1, 0, 8, 9, 4, 11, 10, 7, 5, 2, 3, 6],[1, 0, 9, 10, 4, 8, 11, 7, 2, 3, 6, 5]⟩),
  (⟨10,18,818,1,1⟩,⟨344,[1, 0, 8, 9, 5, 11, 10, 7, 4, 2, 3, 6],[1, 0, 9, 10, 8, 4, 11, 7, 2, 3, 6, 5]⟩),
  (⟨9,0,818,0,2⟩,⟨163,[9, 2, 7, 8, 6, 10, 11, 3, 1, 4, 5, 0],[11, 8, 1, 7, 9, 10, 4, 2, 3, 0, 5, 6]⟩),
  (⟨8,0,818,0,2⟩,⟨163,[8, 3, 7, 9, 6, 10, 11, 2, 1, 4, 5, 0],[11, 8, 7, 1, 9, 10, 4, 2, 0, 3, 5, 6]⟩),
  (⟨10,512,818,1,2⟩,⟨439,[4, 5, 11, 12, 2, 10, 6, 8, 0, 9, 3, 7, 1],[8, 12, 4, 10, 0, 1, 6, 11, 7, 9, 5, 2, 3]⟩),
  (⟨10,256,818,1,2⟩,⟨439,[4, 5, 11, 12, 3, 10, 6, 9, 0, 8, 2, 7, 1],[8, 12, 10, 4, 0, 1, 6, 11, 9, 7, 5, 2, 3]⟩),
  (⟨10,32,818,1,2⟩,⟨458,[8, 9, 5, 1, 7, 2, 3, 11, 12, 10, 0, 6, 4],[10, 3, 5, 6, 12, 2, 11, 4, 0, 1, 9, 7, 8]⟩),
  (⟨10,16,818,1,2⟩,⟨458,[8, 9, 4, 1, 7, 2, 3, 11, 12, 10, 0, 6, 5],[10, 3, 5, 6, 2, 12, 11, 4, 0, 1, 9, 7, 8]⟩),
  (⟨10,2,818,1,2⟩,⟨441,[4, 5, 11, 12, 7, 6, 1, 0, 2, 3, 10, 8, 9],[7, 6, 8, 9, 0, 1, 5, 4, 11, 12, 10, 2, 3]⟩)]
def path5_55 : List (Audit64.Path (Codec64.parse key5_55).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_55 : Quick64.row (Codec64.parse key5_55).rows (cert5_55.map Prod.fst) path5_55 = true := by decide
theorem pass5_55 : test key5_55 keys6 cert5_55 = true := by decide +kernel
theorem row5_55 : ready key5_55 keys6 := bundle _ _ cert5_55 path5_55 audit5_55 pass5_55
def key5_89 : Key := [0, 1, 4, 1, 1, 132, 0, 6, 7, 1, 1, 0, 8, 0, 4, 9, 10, 0, 4, 5, 11, 1, 11, 132, 133, 135, 136]
def cert5_89 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,0⟩,⟨24,[9, 8, 7, 5, 6, 2, 4, 1, 3, 0, 10],[9, 7, 5, 8, 6, 3, 4, 2, 1, 0, 10]⟩),
  (⟨1,8,0,0,0⟩,⟨24,[9, 8, 7, 5, 6, 3, 4, 1, 2, 0, 10],[9, 7, 8, 5, 6, 3, 4, 2, 1, 0, 10]⟩),
  (⟨1,0,0,0,1⟩,⟨63,[7, 1, 5, 6, 0, 9, 10, 11, 2, 3, 8, 4],[4, 1, 8, 9, 11, 2, 3, 0, 10, 5, 6, 7]⟩)]
def path5_89 : List (Audit64.Path (Codec64.parse key5_89).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_89 : Quick64.row (Codec64.parse key5_89).rows (cert5_89.map Prod.fst) path5_89 = true := by decide
theorem pass5_89 : test key5_89 keys6 cert5_89 = true := by decide +kernel
theorem row5_89 : ready key5_89 keys6 := bundle _ _ cert5_89 path5_89 audit5_89 pass5_89
def key5_133 : Key := [1, 1, 1, 1, 130, 132, 0, 4, 5, 0, 0, 9, 1, 10, 133, 1, 9, 133, 0, 6, 7, 8, 0, 4, 9, 10]
def cert5_133 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨44,[0, 5, 6, 3, 1, 4, 10, 9, 2, 7, 8],[0, 4, 8, 3, 5, 1, 2, 9, 10, 7, 6]⟩),
  (⟨0,0,0,0,1⟩,⟨379,[11, 2, 0, 1, 9, 3, 5, 6, 4, 10, 7, 8],[2, 3, 1, 5, 8, 6, 7, 10, 11, 4, 9, 0]⟩)]
def path5_133 : List (Audit64.Path (Codec64.parse key5_133).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_133 : Quick64.row (Codec64.parse key5_133).rows (cert5_133.map Prod.fst) path5_133 = true := by decide
theorem pass5_133 : test key5_133 keys6 cert5_133 = true := by decide +kernel
theorem row5_133 : ready key5_133 keys6 := bundle _ _ cert5_133 path5_133 audit5_133 pass5_133
def key5_85 : Key := [0, 1, 4, 0, 1, 6, 131, 0, 4, 1, 4, 131, 1, 8, 131, 1, 8, 131, 0, 6, 10, 0, 6, 11, 12]
def cert5_85 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨304,[7, 2, 4, 5, 8, 6, 3, 9, 10, 1, 0],[10, 9, 1, 6, 2, 3, 5, 0, 4, 7, 8]⟩)]
def path5_85 : List (Audit64.Path (Codec64.parse key5_85).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_85 : Quick64.row (Codec64.parse key5_85).rows (cert5_85.map Prod.fst) path5_85 = true := by decide
theorem pass5_85 : test key5_85 keys6 cert5_85 = true := by decide +kernel
theorem row5_85 : ready key5_85 keys6 := bundle _ _ cert5_85 path5_85 audit5_85 pass5_85
def key5_6 : Key := [0, 0, 0, 5, 0, 5, 6, 1, 1, 6, 1, 5, 135, 1, 7, 135, 136, 1, 4, 135, 136, 137, 0, 4, 8, 1, 4, 13, 135, 136, 137]
def cert5_6 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨155,[1, 2, 3, 5, 6, 7, 4, 11, 8, 9, 10, 0],[11, 0, 1, 2, 6, 3, 4, 5, 8, 9, 10, 7]⟩)]
def path5_6 : List (Audit64.Path (Codec64.parse key5_6).rows) := [⟨⟨10,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_6 : Quick64.row (Codec64.parse key5_6).rows (cert5_6.map Prod.fst) path5_6 = true := by decide
theorem pass5_6 : test key5_6 keys6 cert5_6 = true := by decide +kernel
theorem row5_6 : ready key5_6 keys6 := bundle _ _ cert5_6 path5_6 audit5_6 pass5_6
def key5_126 : Key := [1, 1, 0, 4, 1, 130, 131, 0, 4, 6, 0, 7, 8, 1, 0, 6, 10, 0, 5, 9, 11]
def cert5_126 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨230,[7, 3, 6, 1, 8, 2, 5, 0, 4],[7, 3, 5, 1, 8, 6, 2, 0, 4]⟩),
  (⟨0,0,0,0,1⟩,⟨266,[5, 3, 7, 0, 9, 6, 2, 4, 1, 8],[3, 8, 6, 1, 7, 0, 5, 2, 9, 4]⟩)]
def path5_126 : List (Audit64.Path (Codec64.parse key5_126).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_126 : Quick64.row (Codec64.parse key5_126).rows (cert5_126.map Prod.fst) path5_126 = true := by decide
theorem pass5_126 : test key5_126 keys6 cert5_126 = true := by decide +kernel
theorem row5_126 : ready key5_126 keys6 := bundle _ _ cert5_126 path5_126 audit5_126 pass5_126
def key5_96 : Key := [1, 0, 0, 1, 5, 1, 6, 133, 0, 1, 5, 133, 134, 1, 6, 133, 134, 136, 1, 9, 133, 134, 136, 137, 1, 9, 133, 134, 136, 137, 138, 0, 4, 10, 11, 0, 5, 6, 9]
def cert5_96 : List (Raw64.Move × Ticket) := [
  (⟨6,1,0,0,0⟩,⟨423,[8, 9, 11, 7, 4, 5, 1, 10, 3, 2, 0, 6],[10, 6, 9, 8, 4, 5, 11, 3, 0, 1, 7, 2]⟩),
  (⟨6,0,0,0,1⟩,⟨237,[11, 7, 3, 5, 2, 12, 0, 10, 1, 6, 8, 9, 4],[6, 8, 4, 2, 12, 3, 9, 1, 10, 11, 7, 0, 5]⟩)]
def path5_96 : List (Audit64.Path (Codec64.parse key5_96).rows) := []
theorem audit5_96 : Quick64.row (Codec64.parse key5_96).rows (cert5_96.map Prod.fst) path5_96 = true := by decide
theorem pass5_96 : test key5_96 keys6 cert5_96 = true := by decide +kernel
theorem row5_96 : ready key5_96 keys6 := bundle _ _ cert5_96 path5_96 audit5_96 pass5_96
def key5_151 : Key := [1, 1, 130, 0, 5, 0, 4, 0, 7, 0, 6, 8, 1, 9, 130, 131, 1, 8, 130, 131, 136, 0, 4, 5, 1, 12, 1, 6, 130, 131, 136, 137, 1, 7, 130, 131, 136, 137, 140]
def cert5_151 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨52,[8, 3, 12, 5, 11, 0, 2, 6, 10, 9, 7, 1, 4],[5, 11, 6, 1, 12, 3, 7, 10, 0, 9, 8, 4, 2]⟩)]
def path5_151 : List (Audit64.Path (Codec64.parse key5_151).rows) := [⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_151 : Quick64.row (Codec64.parse key5_151).rows (cert5_151.map Prod.fst) path5_151 = true := by decide
theorem pass5_151 : test key5_151 keys6 cert5_151 = true := by decide +kernel
theorem row5_151 : ready key5_151 keys6 := bundle _ _ cert5_151 path5_151 audit5_151 pass5_151
end Joined64
