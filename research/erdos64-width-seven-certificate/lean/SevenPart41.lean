import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_395 : Key := [1, 1, 1, 0, 1, 130, 0, 7, 0, 4, 7, 1, 130, 134, 1, 130, 134, 137, 0, 9, 11, 12, 0, 7, 8, 9, 0, 5, 6, 10]
def cert6_395 : List (Raw64.Move × Ticket) := [
  (⟨2,16,3,0,1⟩,⟨570,[6, 0, 9, 1, 10, 7, 8, 5, 12, 2, 4, 11, 3],[1, 3, 9, 12, 10, 7, 0, 5, 6, 2, 4, 11, 8]⟩),
  (⟨1,4,1,0,1⟩,⟨0,[1, 6, 10, 9, 0, 12, 11, 2, 5, 7, 8, 4, 3],[4, 0, 7, 12, 11, 8, 1, 9, 10, 3, 2, 6, 5]⟩),
  (⟨1,16,1,0,1⟩,⟨159,[11, 3, 12, 7, 8, 9, 0, 5, 2, 1, 6, 10, 4],[6, 9, 8, 1, 12, 7, 10, 3, 4, 5, 11, 0, 2]⟩),
  (⟨7,0,407,0,2⟩,⟨163,[11, 10, 0, 1, 2, 4, 6, 9, 12, 13, 3, 5, 7, 8],[2, 3, 4, 10, 5, 11, 6, 12, 13, 7, 1, 0, 8, 9]⟩),
  (⟨4,0,407,0,2⟩,⟨432,[4, 0, 5, 1, 2, 7, 8, 6, 10, 3, 12, 13, 9, 11],[1, 3, 4, 9, 0, 2, 7, 5, 6, 12, 8, 13, 10, 11]⟩),
  (⟨2,0,407,0,2⟩,⟨882,[7, 8, 6, 10, 2, 4, 3, 5, 9, 0, 1, 11, 12, 13],[9, 10, 4, 6, 5, 7, 2, 0, 1, 8, 3, 11, 12, 13]⟩),
  (⟨1,0,407,0,2⟩,⟨882,[7, 8, 6, 10, 1, 4, 3, 5, 9, 0, 2, 11, 12, 13],[9, 4, 10, 6, 5, 7, 2, 0, 1, 8, 3, 11, 12, 13]⟩),
  (⟨0,0,407,0,2⟩,⟨213,[11, 3, 1, 2, 10, 7, 8, 12, 13, 4, 0, 6, 5, 9],[10, 2, 3, 1, 9, 12, 11, 5, 6, 13, 4, 0, 7, 8]⟩),
  (⟨12,272,407,1,1⟩,⟨700,[4, 11, 13, 10, 7, 5, 1, 2, 0, 12, 8, 6, 3, 9],[8, 6, 7, 12, 0, 5, 11, 4, 10, 13, 3, 1, 9, 2]⟩),
  (⟨12,144,407,1,1⟩,⟨700,[4, 11, 13, 10, 8, 5, 1, 2, 0, 12, 7, 6, 3, 9],[8, 6, 7, 12, 0, 5, 11, 10, 4, 13, 3, 1, 9, 2]⟩),
  (⟨12,17,407,1,1⟩,⟨932,[7, 8, 13, 4, 5, 1, 2, 9, 0, 10, 3, 6, 12, 11],[8, 5, 6, 10, 3, 4, 11, 0, 1, 7, 9, 13, 12, 2]⟩),
  (⟨12,5,407,1,1⟩,⟨220,[5, 12, 0, 9, 6, 7, 8, 3, 2, 11, 13, 10, 1, 4],[2, 12, 8, 7, 13, 0, 4, 5, 6, 3, 11, 9, 1, 10]⟩),
  (⟨12,3,407,1,1⟩,⟨220,[5, 12, 0, 9, 6, 7, 8, 3, 1, 11, 13, 10, 2, 4],[2, 8, 12, 7, 13, 0, 4, 5, 6, 3, 11, 9, 1, 10]⟩),
  (⟨8,0,407,0,2⟩,⟨163,[11, 10, 0, 1, 2, 4, 6, 9, 12, 13, 3, 5, 8, 7],[2, 3, 4, 10, 5, 11, 6, 13, 12, 7, 1, 0, 8, 9]⟩)]
def path6_395 : List (Audit64.Path (Codec64.parse key6_395).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_395 : Quick64.row (Codec64.parse key6_395).rows (cert6_395.map Prod.fst) path6_395 = true := by decide
theorem pass6_395 : test key6_395 keys7 cert6_395 = true := by decide +kernel
theorem row6_395 : ready key6_395 keys7 := bundle _ _ cert6_395 path6_395 audit6_395 pass6_395
def key6_155 : Key := [0, 0, 4, 0, 4, 5, 1, 5, 1, 4, 133, 1, 6, 133, 134, 1, 1, 1, 133, 134, 135, 0, 10, 0, 11, 13, 0, 12, 13, 14]
def cert6_155 : List (Raw64.Move × Ticket) := [
  (⟨5,192,24,0,0⟩,⟨257,[9, 10, 2, 0, 1, 8, 6, 7, 5, 11, 3, 4],[3, 4, 2, 10, 11, 8, 6, 7, 5, 0, 1, 9]⟩),
  (⟨4,192,8,0,0⟩,⟨179,[11, 0, 5, 3, 4, 9, 10, 2, 8, 1, 6, 7],[1, 9, 7, 3, 4, 2, 10, 11, 8, 5, 6, 0]⟩),
  (⟨3,192,0,0,0⟩,⟨182,[3, 11, 4, 5, 9, 10, 6, 7, 8, 0, 2, 1],[9, 11, 10, 0, 2, 3, 6, 7, 8, 4, 5, 1]⟩),
  (⟨5,64,24,0,1⟩,⟨352,[0, 1, 6, 3, 4, 2, 12, 5, 9, 7, 8, 10, 11],[0, 1, 5, 3, 4, 7, 2, 9, 10, 8, 11, 12, 6]⟩),
  (⟨5,128,24,0,1⟩,⟨352,[0, 1, 7, 3, 4, 2, 12, 5, 10, 6, 8, 9, 11],[0, 1, 5, 3, 4, 7, 9, 2, 10, 11, 8, 12, 6]⟩),
  (⟨4,64,8,0,1⟩,⟨795,[6, 12, 1, 7, 0, 9, 5, 10, 4, 11, 2, 3, 8],[4, 2, 10, 11, 8, 6, 0, 3, 12, 5, 7, 9, 1]⟩),
  (⟨4,128,8,0,1⟩,⟨795,[7, 12, 1, 6, 0, 10, 5, 9, 4, 11, 2, 3, 8],[4, 2, 10, 11, 8, 6, 3, 0, 12, 7, 5, 9, 1]⟩),
  (⟨3,64,0,0,1⟩,⟨656,[12, 0, 2, 3, 8, 7, 10, 1, 4, 5, 11, 6, 9],[1, 7, 2, 3, 8, 9, 11, 5, 4, 12, 6, 10, 0]⟩),
  (⟨3,128,0,0,1⟩,⟨656,[12, 0, 2, 3, 8, 6, 9, 1, 4, 5, 11, 7, 10],[1, 7, 2, 3, 8, 9, 5, 11, 4, 6, 12, 10, 0]⟩),
  (⟨12,448,504,1,0⟩,⟨93,[12, 0, 1, 2, 9, 10, 11, 3, 4, 5, 6, 7, 8],[1, 2, 3, 7, 8, 9, 10, 11, 12, 4, 5, 6, 0]⟩),
  (⟨12,416,504,1,0⟩,⟨768,[5, 12, 7, 8, 6, 3, 4, 0, 1, 9, 10, 11, 2],[7, 8, 12, 5, 6, 0, 4, 2, 3, 9, 10, 11, 1]⟩),
  (⟨12,352,504,1,0⟩,⟨768,[5, 12, 6, 8, 7, 3, 4, 0, 1, 10, 9, 11, 2],[7, 8, 12, 5, 6, 0, 2, 4, 3, 10, 9, 11, 1]⟩),
  (⟨12,224,504,1,0⟩,⟨768,[5, 12, 6, 7, 8, 3, 4, 0, 1, 11, 9, 10, 2],[7, 8, 12, 5, 6, 0, 2, 3, 4, 10, 11, 9, 1]⟩),
  (⟨12,400,504,1,0⟩,⟨766,[4, 12, 7, 8, 6, 3, 5, 1, 2, 9, 10, 11, 0],[12, 7, 8, 5, 0, 6, 4, 2, 3, 9, 10, 11, 1]⟩),
  (⟨12,336,504,1,0⟩,⟨766,[4, 12, 6, 8, 7, 3, 5, 1, 2, 10, 9, 11, 0],[12, 7, 8, 5, 0, 6, 2, 4, 3, 10, 9, 11, 1]⟩),
  (⟨12,208,504,1,0⟩,⟨766,[4, 12, 6, 7, 8, 3, 5, 1, 2, 11, 9, 10, 0],[12, 7, 8, 5, 0, 6, 2, 3, 4, 10, 11, 9, 1]⟩),
  (⟨12,304,504,1,0⟩,⟨766,[8, 12, 4, 5, 3, 6, 7, 9, 10, 1, 0, 2, 11],[10, 9, 11, 4, 2, 3, 5, 6, 0, 7, 8, 12, 1]⟩),
  (⟨12,176,504,1,0⟩,⟨766,[7, 12, 4, 5, 3, 6, 8, 9, 11, 1, 0, 2, 10],[10, 9, 11, 4, 2, 3, 5, 0, 6, 7, 12, 8, 1]⟩),
  (⟨12,112,504,1,0⟩,⟨766,[6, 12, 4, 5, 3, 7, 8, 10, 11, 1, 0, 2, 9],[10, 9, 11, 4, 2, 3, 0, 5, 6, 12, 7, 8, 1]⟩),
  (⟨12,392,504,1,0⟩,⟨766,[3, 12, 7, 8, 6, 4, 5, 0, 2, 9, 10, 11, 1],[7, 12, 8, 0, 5, 6, 4, 2, 3, 9, 10, 11, 1]⟩),
  (⟨12,328,504,1,0⟩,⟨766,[3, 12, 6, 8, 7, 4, 5, 0, 2, 10, 9, 11, 1],[7, 12, 8, 0, 5, 6, 2, 4, 3, 10, 9, 11, 1]⟩),
  (⟨12,200,504,1,0⟩,⟨766,[3, 12, 6, 7, 8, 4, 5, 0, 2, 11, 9, 10, 1],[7, 12, 8, 0, 5, 6, 2, 3, 4, 10, 11, 9, 1]⟩),
  (⟨12,296,504,1,0⟩,⟨766,[8, 12, 3, 5, 4, 6, 7, 9, 10, 0, 1, 2, 11],[9, 10, 11, 2, 4, 3, 5, 6, 0, 7, 8, 12, 1]⟩),
  (⟨12,168,504,1,0⟩,⟨766,[7, 12, 3, 5, 4, 6, 8, 9, 11, 0, 1, 2, 10],[9, 10, 11, 2, 4, 3, 5, 0, 6, 7, 12, 8, 1]⟩),
  (⟨12,104,504,1,0⟩,⟨766,[6, 12, 3, 5, 4, 7, 8, 10, 11, 0, 1, 2, 9],[9, 10, 11, 2, 4, 3, 0, 5, 6, 12, 7, 8, 1]⟩),
  (⟨12,280,504,1,0⟩,⟨767,[8, 12, 3, 4, 5, 6, 7, 9, 10, 2, 0, 1, 11],[10, 11, 9, 2, 3, 4, 5, 6, 0, 7, 8, 12, 1]⟩),
  (⟨12,152,504,1,0⟩,⟨767,[7, 12, 3, 4, 5, 6, 8, 9, 11, 2, 0, 1, 10],[10, 11, 9, 2, 3, 4, 5, 0, 6, 7, 12, 8, 1]⟩),
  (⟨12,88,504,1,0⟩,⟨767,[6, 12, 3, 4, 5, 7, 8, 10, 11, 2, 0, 1, 9],[10, 11, 9, 2, 3, 4, 0, 5, 6, 12, 7, 8, 1]⟩),
  (⟨12,56,504,1,0⟩,⟨92,[12, 9, 10, 11, 0, 1, 2, 6, 7, 8, 3, 4, 5],[4, 5, 6, 10, 11, 12, 7, 8, 9, 1, 2, 3, 0]⟩),
  (⟨7,0,504,0,2⟩,⟨374,[9, 11, 3, 4, 5, 10, 12, 13, 7, 0, 1, 2, 6, 8],[9, 10, 11, 2, 3, 4, 12, 8, 13, 0, 5, 1, 6, 7]⟩),
  (⟨6,0,504,0,2⟩,⟨374,[10, 11, 3, 4, 5, 9, 12, 13, 6, 0, 1, 2, 7, 8],[9, 10, 11, 2, 3, 4, 8, 12, 13, 5, 0, 1, 6, 7]⟩),
  (⟨5,0,504,0,2⟩,⟨373,[0, 1, 6, 7, 8, 2, 12, 13, 5, 9, 10, 11, 3, 4],[0, 1, 5, 12, 13, 8, 2, 3, 4, 9, 10, 11, 6, 7]⟩),
  (⟨4,0,504,0,2⟩,⟨372,[1, 2, 6, 7, 8, 0, 12, 13, 4, 9, 10, 11, 3, 5],[5, 0, 1, 12, 8, 13, 2, 3, 4, 9, 10, 11, 6, 7]⟩),
  (⟨3,0,504,0,2⟩,⟨372,[0, 2, 6, 7, 8, 1, 12, 13, 3, 9, 10, 11, 4, 5],[0, 5, 1, 8, 12, 13, 2, 3, 4, 9, 10, 11, 6, 7]⟩),
  (⟨12,384,504,1,1⟩,⟨307,[9, 10, 11, 6, 13, 0, 1, 2, 12, 7, 8, 3, 4, 5],[5, 6, 7, 11, 12, 13, 3, 9, 10, 0, 1, 2, 8, 4]⟩),
  (⟨12,320,504,1,1⟩,⟨307,[10, 9, 11, 7, 13, 0, 1, 2, 12, 6, 8, 3, 4, 5],[5, 6, 7, 11, 12, 13, 9, 3, 10, 1, 0, 2, 8, 4]⟩),
  (⟨12,192,504,1,1⟩,⟨307,[11, 9, 10, 8, 13, 0, 1, 2, 12, 6, 7, 3, 4, 5],[5, 6, 7, 11, 12, 13, 9, 10, 3, 1, 2, 0, 8, 4]⟩),
  (⟨12,288,504,1,1⟩,⟨862,[13, 3, 4, 6, 7, 5, 8, 12, 2, 11, 0, 1, 9, 10],[10, 11, 8, 1, 2, 5, 3, 4, 6, 12, 13, 9, 7, 0]⟩),
  (⟨12,160,504,1,1⟩,⟨862,[13, 3, 4, 6, 8, 5, 7, 12, 2, 10, 0, 1, 9, 11],[10, 11, 8, 1, 2, 5, 3, 6, 4, 12, 9, 13, 7, 0]⟩),
  (⟨12,96,504,1,1⟩,⟨862,[13, 3, 4, 7, 8, 5, 6, 12, 2, 9, 0, 1, 10, 11],[10, 11, 8, 1, 2, 5, 6, 3, 4, 9, 12, 13, 7, 0]⟩),
  (⟨12,272,504,1,1⟩,⟨858,[13, 3, 5, 6, 7, 4, 8, 12, 0, 11, 1, 2, 9, 10],[8, 10, 11, 1, 5, 2, 3, 4, 6, 12, 13, 9, 7, 0]⟩),
  (⟨12,144,504,1,1⟩,⟨858,[13, 3, 5, 6, 8, 4, 7, 12, 0, 10, 1, 2, 9, 11],[8, 10, 11, 1, 5, 2, 3, 6, 4, 12, 9, 13, 7, 0]⟩),
  (⟨12,80,504,1,1⟩,⟨858,[13, 3, 5, 7, 8, 4, 6, 12, 0, 9, 1, 2, 10, 11],[8, 10, 11, 1, 5, 2, 6, 3, 4, 9, 12, 13, 7, 0]⟩),
  (⟨12,48,504,1,1⟩,⟨306,[1, 0, 2, 3, 13, 9, 10, 11, 12, 4, 5, 6, 7, 8],[1, 0, 2, 3, 9, 10, 11, 12, 13, 5, 6, 7, 8, 4]⟩),
  (⟨12,264,504,1,1⟩,⟨858,[13, 4, 5, 6, 7, 3, 8, 12, 1, 11, 0, 2, 9, 10],[10, 8, 11, 5, 1, 2, 3, 4, 6, 12, 13, 9, 7, 0]⟩),
  (⟨12,136,504,1,1⟩,⟨858,[13, 4, 5, 6, 8, 3, 7, 12, 1, 10, 0, 2, 9, 11],[10, 8, 11, 5, 1, 2, 3, 6, 4, 12, 9, 13, 7, 0]⟩),
  (⟨12,72,504,1,1⟩,⟨858,[13, 4, 5, 7, 8, 3, 6, 12, 1, 9, 0, 2, 10, 11],[10, 8, 11, 5, 1, 2, 6, 3, 4, 9, 12, 13, 7, 0]⟩),
  (⟨12,40,504,1,1⟩,⟨306,[0, 1, 2, 4, 13, 9, 10, 11, 12, 3, 5, 6, 7, 8],[0, 1, 2, 9, 3, 10, 11, 12, 13, 5, 6, 7, 8, 4]⟩),
  (⟨12,24,504,1,1⟩,⟨308,[2, 0, 1, 5, 13, 9, 10, 11, 12, 3, 4, 6, 7, 8],[1, 2, 0, 9, 10, 3, 11, 12, 13, 5, 6, 7, 8, 4]⟩),
  (⟨8,0,504,0,2⟩,⟨374,[9, 10, 3, 4, 5, 11, 12, 13, 8, 0, 1, 2, 6, 7],[9, 10, 11, 2, 3, 4, 12, 13, 8, 0, 1, 5, 6, 7]⟩)]
def path6_155 : List (Audit64.Path (Codec64.parse key6_155).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_155 : Quick64.row (Codec64.parse key6_155).rows (cert6_155.map Prod.fst) path6_155 = true := by decide
theorem pass6_155 : test key6_155 keys7 cert6_155 = true := by decide +kernel
theorem row6_155 : ready key6_155 keys7 := bundle _ _ cert6_155 path6_155 audit6_155 pass6_155
def key6_437 : Key := [1, 1, 130, 1, 0, 4, 5, 0, 0, 1, 130, 131, 0, 6, 10, 1, 9, 1, 9, 0, 8, 9, 11, 0, 7, 8, 10, 1, 8, 130, 131, 136]
def cert6_437 : List (Raw64.Move × Ticket) := [
  (⟨6,256,0,0,0⟩,⟨120,[4, 3, 9, 11, 7, 0, 1, 6, 8, 12, 10, 5, 2],[5, 6, 12, 1, 0, 11, 7, 4, 8, 2, 10, 3, 9]⟩),
  (⟨6,512,0,0,0⟩,⟨120,[4, 3, 8, 11, 7, 0, 1, 6, 9, 12, 10, 5, 2],[5, 6, 12, 1, 0, 11, 7, 4, 2, 8, 10, 3, 9]⟩),
  (⟨6,4,0,0,0⟩,⟨211,[5, 7, 8, 9, 10, 4, 6, 3, 12, 2, 11, 0, 1],[11, 12, 9, 7, 5, 0, 6, 1, 2, 3, 4, 10, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨526,[4, 0, 1, 3, 2, 8, 9, 11, 5, 13, 12, 6, 7, 10],[1, 2, 4, 3, 0, 8, 11, 12, 5, 6, 13, 7, 10, 9]⟩)]
def path6_437 : List (Audit64.Path (Codec64.parse key6_437).rows) := []
theorem audit6_437 : Quick64.row (Codec64.parse key6_437).rows (cert6_437.map Prod.fst) path6_437 = true := by decide
theorem pass6_437 : test key6_437 keys7 cert6_437 = true := by decide +kernel
theorem row6_437 : ready key6_437 keys7 := bundle _ _ cert6_437 path6_437 audit6_437 pass6_437
def key6_204 : Key := [0, 1, 0, 4, 5, 0, 0, 7, 1, 0, 8, 1, 4, 135, 1, 6, 10, 135, 1, 7, 135, 137, 138, 1, 7, 135, 137, 138, 139, 0, 4, 9, 10, 1, 8, 135, 137, 138, 139, 140]
def cert6_204 : List (Raw64.Move × Ticket) := [
  (⟨8,2,0,0,0⟩,⟨719,[12, 2, 1, 6, 5, 3, 7, 4, 11, 9, 10, 0, 8],[11, 2, 1, 5, 7, 4, 3, 6, 12, 9, 10, 8, 0]⟩),
  (⟨8,0,0,0,1⟩,⟨893,[7, 12, 2, 4, 1, 8, 3, 5, 9, 10, 6, 11, 13, 0],[13, 4, 2, 6, 3, 7, 10, 0, 5, 8, 9, 11, 1, 12]⟩)]
def path6_204 : List (Audit64.Path (Codec64.parse key6_204).rows) := [⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_204 : Quick64.row (Codec64.parse key6_204).rows (cert6_204.map Prod.fst) path6_204 = true := by decide
theorem pass6_204 : test key6_204 keys7 cert6_204 = true := by decide +kernel
theorem row6_204 : ready key6_204 keys7 := bundle _ _ cert6_204 path6_204 audit6_204 pass6_204
def key6_10 : Key := [0, 0, 0, 1, 5, 0, 4, 6, 1, 133, 0, 6, 9, 0, 6, 7, 10, 1, 4, 133, 135, 1, 4, 133, 135, 138, 1, 5, 1, 5, 8, 133, 135, 138, 139]
def cert6_10 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨693,[10, 0, 12, 7, 1, 3, 8, 9, 6, 11, 2, 4, 5],[1, 4, 10, 5, 11, 12, 8, 3, 6, 7, 0, 9, 2]⟩)]
def path6_10 : List (Audit64.Path (Codec64.parse key6_10).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_10 : Quick64.row (Codec64.parse key6_10).rows (cert6_10.map Prod.fst) path6_10 = true := by decide
theorem pass6_10 : test key6_10 keys7 cert6_10 = true := by decide +kernel
theorem row6_10 : ready key6_10 keys7 := bundle _ _ cert6_10 path6_10 audit6_10 pass6_10
def key6_215 : Key := [0, 1, 0, 5, 1, 131, 1, 131, 133, 0, 4, 6, 0, 4, 7, 8, 1, 133, 134, 0, 5, 6, 11, 0, 4, 9, 11]
def cert6_215 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨204,[1, 5, 10, 6, 0, 2, 8, 9, 3, 4, 7],[4, 0, 5, 8, 9, 1, 3, 10, 6, 7, 2]⟩)]
def path6_215 : List (Audit64.Path (Codec64.parse key6_215).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_215 : Quick64.row (Codec64.parse key6_215).rows (cert6_215.map Prod.fst) path6_215 = true := by decide
theorem pass6_215 : test key6_215 keys7 cert6_215 = true := by decide +kernel
theorem row6_215 : ready key6_215 keys7 := bundle _ _ cert6_215 path6_215 audit6_215 pass6_215
def key6_443 : Key := [1, 1, 130, 1, 1, 130, 131, 0, 7, 0, 7, 1, 9, 130, 131, 133, 0, 8, 0, 6, 9, 11, 0, 8, 11, 0, 4, 5, 13]
def cert6_443 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨789,[2, 11, 4, 7, 5, 6, 3, 8, 10, 9, 0, 1],[10, 11, 0, 6, 2, 4, 5, 3, 7, 9, 8, 1]⟩)]
def path6_443 : List (Audit64.Path (Codec64.parse key6_443).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_443 : Quick64.row (Codec64.parse key6_443).rows (cert6_443.map Prod.fst) path6_443 = true := by decide
theorem pass6_443 : test key6_443 keys7 cert6_443 = true := by decide +kernel
theorem row6_443 : ready key6_443 keys7 := bundle _ _ cert6_443 path6_443 audit6_443 pass6_443
end Joined64
