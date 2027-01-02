import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_393 : Key := [1, 1, 1, 0, 1, 1, 134, 1, 134, 135, 0, 4, 7, 0, 7, 11, 0, 10, 12, 0, 8, 9, 13, 0, 5, 6, 7]
def cert6_393 : List (Raw64.Move × Ticket) := [
  (⟨0,80,0,0,0⟩,⟨399,[11, 5, 0, 8, 7, 6, 4, 10, 1, 2, 9, 3],[2, 8, 9, 11, 6, 1, 5, 4, 3, 10, 7, 0]⟩),
  (⟨0,96,0,0,0⟩,⟨399,[11, 4, 0, 8, 7, 6, 5, 10, 1, 2, 9, 3],[2, 8, 9, 11, 1, 6, 5, 4, 3, 10, 7, 0]⟩),
  (⟨2,64,3,0,1⟩,⟨945,[1, 4, 5, 11, 12, 6, 0, 7, 3, 9, 8, 10, 2],[6, 0, 12, 8, 1, 2, 5, 7, 10, 9, 11, 3, 4]⟩),
  (⟨1,4,1,0,1⟩,⟨632,[6, 1, 7, 0, 9, 12, 3, 2, 4, 5, 11, 8, 10],[3, 1, 7, 6, 8, 9, 0, 2, 11, 4, 12, 10, 5]⟩),
  (⟨1,64,1,0,1⟩,⟨291,[8, 3, 9, 4, 5, 7, 10, 2, 0, 1, 12, 6, 11],[8, 9, 7, 1, 3, 4, 11, 5, 0, 2, 6, 12, 10]⟩),
  (⟨0,2,0,0,1⟩,⟨7,[8, 0, 11, 6, 3, 7, 10, 4, 5, 9, 2, 12, 1],[1, 12, 10, 4, 7, 8, 3, 5, 0, 9, 6, 2, 11]⟩),
  (⟨0,4,0,0,1⟩,⟨7,[8, 0, 11, 6, 3, 7, 10, 4, 5, 9, 1, 12, 2],[1, 10, 12, 4, 7, 8, 3, 5, 0, 9, 6, 2, 11]⟩),
  (⟨0,16,0,0,1⟩,⟨557,[0, 12, 11, 8, 7, 4, 1, 2, 9, 6, 5, 3, 10],[0, 6, 7, 11, 5, 10, 9, 4, 3, 8, 12, 2, 1]⟩),
  (⟨0,32,0,0,1⟩,⟨557,[0, 12, 11, 8, 7, 5, 1, 2, 9, 6, 4, 3, 10],[0, 6, 7, 11, 10, 5, 9, 4, 3, 8, 12, 2, 1]⟩),
  (⟨0,64,0,0,1⟩,⟨495,[10, 6, 1, 2, 9, 7, 11, 3, 4, 5, 0, 12, 8],[10, 2, 3, 7, 8, 9, 1, 5, 12, 4, 0, 6, 11]⟩),
  (⟨6,0,119,0,2⟩,⟨213,[10, 8, 4, 5, 7, 1, 2, 12, 13, 0, 6, 9, 3, 11],[9, 5, 6, 12, 2, 3, 10, 4, 1, 11, 0, 13, 7, 8]⟩),
  (⟨5,0,119,0,2⟩,⟨882,[1, 2, 9, 7, 5, 0, 8, 3, 11, 6, 4, 10, 12, 13],[5, 0, 1, 7, 10, 4, 9, 3, 6, 2, 11, 8, 12, 13]⟩),
  (⟨4,0,119,0,2⟩,⟨882,[1, 2, 9, 7, 4, 0, 8, 3, 11, 6, 5, 10, 12, 13],[5, 0, 1, 7, 4, 10, 9, 3, 6, 2, 11, 8, 12, 13]⟩),
  (⟨2,0,119,0,2⟩,⟨163,[10, 7, 6, 4, 5, 0, 9, 11, 12, 13, 8, 3, 2, 1],[5, 13, 12, 11, 3, 4, 2, 1, 10, 6, 0, 7, 8, 9]⟩),
  (⟨1,0,119,0,2⟩,⟨163,[10, 7, 6, 4, 5, 0, 9, 11, 12, 13, 8, 3, 1, 2],[5, 12, 13, 11, 3, 4, 2, 1, 10, 6, 0, 7, 8, 9]⟩),
  (⟨0,0,119,0,2⟩,⟨432,[0, 6, 3, 4, 5, 1, 2, 9, 7, 8, 12, 13, 11, 10],[0, 5, 6, 2, 3, 4, 1, 8, 9, 7, 13, 12, 10, 11]⟩),
  (⟨12,96,119,1,1⟩,⟨220,[3, 12, 6, 11, 9, 1, 2, 8, 5, 10, 13, 7, 4, 0],[13, 5, 6, 0, 12, 8, 2, 11, 7, 4, 9, 3, 1, 10]⟩),
  (⟨12,80,119,1,1⟩,⟨220,[3, 12, 6, 11, 9, 1, 2, 8, 4, 10, 13, 7, 5, 0],[13, 5, 6, 0, 8, 12, 2, 11, 7, 4, 9, 3, 1, 10]⟩),
  (⟨12,65,119,1,1⟩,⟨932,[1, 2, 13, 0, 3, 4, 5, 11, 6, 7, 8, 9, 12, 10],[3, 0, 1, 4, 5, 6, 8, 9, 10, 11, 13, 7, 12, 2]⟩),
  (⟨12,5,119,1,1⟩,⟨700,[0, 10, 13, 7, 1, 3, 4, 5, 6, 12, 2, 9, 8, 11],[0, 4, 10, 5, 6, 7, 8, 3, 12, 11, 1, 13, 9, 2]⟩),
  (⟨12,3,119,1,1⟩,⟨700,[0, 10, 13, 7, 2, 3, 4, 5, 6, 12, 1, 9, 8, 11],[0, 10, 4, 5, 6, 7, 8, 3, 12, 11, 1, 13, 9, 2]⟩)]
def path6_393 : List (Audit64.Path (Codec64.parse key6_393).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_393 : Quick64.row (Codec64.parse key6_393).rows (cert6_393.map Prod.fst) path6_393 = true := by decide
theorem pass6_393 : test key6_393 keys7 cert6_393 = true := by decide +kernel
theorem row6_393 : ready key6_393 keys7 := bundle _ _ cert6_393 path6_393 audit6_393 pass6_393
def key6_331 : Key := [1, 0, 1, 0, 5, 1, 5, 0, 0, 4, 7, 0, 6, 8, 10, 1, 0, 5, 7, 12, 1, 9, 130, 1, 9, 130, 140, 1, 9, 130, 140, 141]
def cert6_331 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,0,0,0⟩,⟨443,[7, 8, 4, 6, 1, 9, 0, 11, 12, 3, 5, 10, 2],[6, 4, 12, 9, 2, 10, 3, 0, 1, 5, 11, 7, 8]⟩),
  (⟨4,2048,0,0,0⟩,⟨443,[7, 8, 4, 6, 1, 9, 0, 10, 12, 3, 5, 11, 2],[6, 4, 12, 9, 2, 10, 3, 0, 1, 5, 7, 11, 8]⟩),
  (⟨4,4096,0,0,0⟩,⟨443,[7, 8, 4, 6, 1, 9, 0, 10, 11, 3, 5, 12, 2],[6, 4, 12, 9, 2, 10, 3, 0, 1, 5, 7, 8, 11]⟩),
  (⟨4,4,0,0,0⟩,⟨262,[9, 3, 4, 7, 2, 10, 11, 12, 6, 1, 5, 0, 8],[11, 9, 4, 1, 2, 10, 8, 3, 12, 0, 5, 6, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨714,[13, 5, 2, 10, 11, 12, 1, 0, 6, 4, 8, 7, 9, 3],[7, 6, 2, 13, 9, 1, 8, 11, 10, 12, 3, 4, 5, 0]⟩)]
def path6_331 : List (Audit64.Path (Codec64.parse key6_331).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_331 : Quick64.row (Codec64.parse key6_331).rows (cert6_331.map Prod.fst) path6_331 = true := by decide
theorem pass6_331 : test key6_331 keys7 cert6_331 = true := by decide +kernel
theorem row6_331 : ready key6_331 keys7 := bundle _ _ cert6_331 path6_331 audit6_331 pass6_331
def key6_262 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 133, 1, 0, 4, 8, 1, 10, 133, 0, 9, 11, 0, 4, 5, 0, 7, 12, 1, 4, 131, 132, 133, 0, 6, 13, 14]
def cert6_262 : List (Raw64.Move × Ticket) := [
  (⟨7,4,0,0,0⟩,⟨832,[2, 4, 11, 3, 8, 10, 6, 1, 5, 0, 7, 9, 12],[9, 7, 0, 3, 1, 8, 6, 10, 4, 11, 5, 2, 12]⟩),
  (⟨7,2,0,0,0⟩,⟨697,[4, 0, 2, 7, 11, 6, 8, 1, 9, 5, 10, 3, 12],[1, 7, 2, 11, 0, 9, 5, 3, 6, 8, 10, 4, 12]⟩),
  (⟨7,0,0,0,1⟩,⟨600,[4, 12, 0, 10, 6, 7, 5, 9, 8, 13, 3, 11, 2, 1],[2, 13, 12, 10, 0, 6, 4, 5, 8, 7, 3, 11, 1, 9]⟩)]
def path6_262 : List (Audit64.Path (Codec64.parse key6_262).rows) := [⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_262 : Quick64.row (Codec64.parse key6_262).rows (cert6_262.map Prod.fst) path6_262 = true := by decide
theorem pass6_262 : test key6_262 keys7 cert6_262 = true := by decide +kernel
theorem row6_262 : ready key6_262 keys7 := bundle _ _ cert6_262 path6_262 audit6_262 pass6_262
def key6_61 : Key := [0, 0, 1, 0, 5, 0, 6, 7, 1, 4, 8, 0, 4, 7, 1, 5, 1, 5, 137, 1, 0, 4, 10, 13]
def cert6_61 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨121,[3, 10, 2, 6, 9, 7, 1, 8, 5, 4, 0],[10, 6, 2, 0, 9, 8, 3, 5, 7, 4, 1]⟩),
  (⟨5,128,0,0,0⟩,⟨121,[3, 10, 2, 6, 9, 8, 1, 7, 5, 4, 0],[10, 6, 2, 0, 9, 8, 3, 7, 5, 4, 1]⟩),
  (⟨5,4,0,0,0⟩,⟨127,[0, 1, 2, 3, 4, 5, 10, 6, 9, 7, 8],[0, 1, 2, 3, 4, 5, 7, 9, 10, 8, 6]⟩),
  (⟨5,0,0,0,1⟩,⟨712,[11, 0, 2, 7, 8, 3, 1, 9, 5, 4, 6, 10],[1, 6, 2, 5, 9, 8, 10, 3, 4, 7, 11, 0]⟩)]
def path6_61 : List (Audit64.Path (Codec64.parse key6_61).rows) := [⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_61 : Quick64.row (Codec64.parse key6_61).rows (cert6_61.map Prod.fst) path6_61 = true := by decide
theorem pass6_61 : test key6_61 keys7 cert6_61 = true := by decide +kernel
theorem row6_61 : ready key6_61 keys7 := bundle _ _ cert6_61 path6_61 audit6_61 pass6_61
def key6_303 : Key := [1, 0, 0, 4, 0, 5, 0, 6, 1, 5, 1, 1, 8, 130, 0, 5, 8, 9, 1, 7, 130, 136, 137, 0, 6, 7, 10]
def cert6_303 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨91,[10, 8, 4, 1, 6, 0, 9, 7, 2, 5, 3],[5, 3, 8, 10, 2, 9, 4, 7, 1, 6, 0]⟩),
  (⟨5,1,0,0,0⟩,⟨737,[7, 10, 0, 4, 5, 9, 2, 8, 3, 1, 6],[2, 9, 6, 8, 3, 4, 10, 0, 7, 5, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨691,[0, 10, 3, 7, 6, 4, 2, 11, 1, 8, 5, 9],[0, 8, 6, 2, 5, 10, 4, 3, 9, 11, 1, 7]⟩)]
def path6_303 : List (Audit64.Path (Codec64.parse key6_303).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_303 : Quick64.row (Codec64.parse key6_303).rows (cert6_303.map Prod.fst) path6_303 = true := by decide
theorem pass6_303 : test key6_303 keys7 cert6_303 = true := by decide +kernel
theorem row6_303 : ready key6_303 keys7 := bundle _ _ cert6_303 path6_303 audit6_303 pass6_303
def key6_29 : Key := [0, 0, 0, 4, 5, 0, 4, 1, 5, 1, 7, 0, 5, 7, 1, 6, 0, 4, 8, 1, 10, 134, 135, 137, 1, 12]
def cert6_29 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,0,0,0⟩,⟨626,[7, 8, 1, 10, 0, 6, 3, 2, 9, 4, 5],[4, 2, 7, 6, 9, 10, 5, 0, 1, 8, 3]⟩),
  (⟨4,0,0,0,1⟩,⟨681,[5, 2, 0, 8, 4, 11, 7, 10, 3, 1, 6, 9],[2, 9, 1, 8, 4, 0, 10, 6, 3, 11, 7, 5]⟩)]
def path6_29 : List (Audit64.Path (Codec64.parse key6_29).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_29 : Quick64.row (Codec64.parse key6_29).rows (cert6_29.map Prod.fst) path6_29 = true := by decide
theorem pass6_29 : test key6_29 keys7 cert6_29 = true := by decide +kernel
theorem row6_29 : ready key6_29 keys7 := bundle _ _ cert6_29 path6_29 audit6_29 pass6_29
def key6_275 : Key := [0, 1, 4, 1, 0, 0, 4, 6, 1, 1, 8, 0, 6, 7, 9, 1, 131, 132, 135, 0, 4, 7, 0, 7, 12, 13]
def cert6_275 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨32,[10, 0, 7, 8, 6, 11, 3, 9, 2, 4, 1, 5],[1, 10, 8, 6, 9, 11, 4, 2, 3, 7, 0, 5]⟩)]
def path6_275 : List (Audit64.Path (Codec64.parse key6_275).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_275 : Quick64.row (Codec64.parse key6_275).rows (cert6_275.map Prod.fst) path6_275 = true := by decide
theorem pass6_275 : test key6_275 keys7 cert6_275 = true := by decide +kernel
theorem row6_275 : ready key6_275 keys7 := bundle _ _ cert6_275 path6_275 audit6_275 pass6_275
def key6_81 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 9, 136, 137, 1, 8, 136, 137, 138, 0, 8, 10, 0, 9, 11, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_81 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨135,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨135,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨906,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_81 : List (Audit64.Path (Codec64.parse key6_81).rows) := []
theorem audit6_81 : Quick64.row (Codec64.parse key6_81).rows (cert6_81.map Prod.fst) path6_81 = true := by decide
theorem pass6_81 : test key6_81 keys7 cert6_81 = true := by decide +kernel
theorem row6_81 : ready key6_81 keys7 := bundle _ _ cert6_81 path6_81 audit6_81 pass6_81
def key6_315 : Key := [1, 0, 0, 5, 0, 1, 0, 5, 8, 1, 134, 0, 6, 7, 10, 1, 6, 134, 1, 5, 7, 134, 138, 0, 4, 7, 9]
def cert6_315 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨815,[6, 11, 7, 4, 3, 1, 2, 8, 5, 0, 10, 9],[9, 5, 6, 4, 3, 8, 0, 2, 7, 11, 10, 1]⟩)]
def path6_315 : List (Audit64.Path (Codec64.parse key6_315).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_315 : Quick64.row (Codec64.parse key6_315).rows (cert6_315.map Prod.fst) path6_315 = true := by decide
theorem pass6_315 : test key6_315 keys7 cert6_315 = true := by decide +kernel
theorem row6_315 : ready key6_315 keys7 := bundle _ _ cert6_315 path6_315 audit6_315 pass6_315
def key6_130 : Key := [0, 0, 4, 0, 1, 6, 1, 4, 133, 1, 5, 133, 134, 0, 0, 4, 6, 0, 5, 6, 1, 10, 1, 10, 11, 133, 134, 135, 1, 10, 12, 133, 134, 135, 140]
def cert6_130 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 0, 9, 5, 1, 3, 10, 12, 2, 8, 4, 7, 11],[1, 4, 8, 5, 10, 3, 0, 11, 9, 2, 6, 12, 7]⟩)]
def path6_130 : List (Audit64.Path (Codec64.parse key6_130).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_130 : Quick64.row (Codec64.parse key6_130).rows (cert6_130.map Prod.fst) path6_130 = true := by decide
theorem pass6_130 : test key6_130 keys7 cert6_130 = true := by decide +kernel
theorem row6_130 : ready key6_130 keys7 := bundle _ _ cert6_130 path6_130 audit6_130 pass6_130
def key6_364 : Key := [1, 0, 4, 1, 1, 132, 1, 132, 133, 0, 5, 1, 9, 132, 133, 134, 1, 9, 132, 133, 134, 136, 0, 6, 7, 8, 0, 5, 0, 10, 13, 0, 11, 13, 14]
def cert6_364 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨310,[9, 10, 11, 7, 1, 6, 8, 2, 3, 4, 5, 0, 12],[11, 4, 7, 8, 9, 10, 5, 3, 6, 0, 1, 2, 12]⟩)]
def path6_364 : List (Audit64.Path (Codec64.parse key6_364).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_364 : Quick64.row (Codec64.parse key6_364).rows (cert6_364.map Prod.fst) path6_364 = true := by decide
theorem pass6_364 : test key6_364 keys7 cert6_364 = true := by decide +kernel
theorem row6_364 : ready key6_364 keys7 := bundle _ _ cert6_364 path6_364 audit6_364 pass6_364
def key6_336 : Key := [1, 0, 1, 130, 0, 5, 0, 5, 7, 1, 130, 132, 1, 130, 132, 1, 8, 130, 132, 135, 136, 0, 4, 11, 0, 6, 7, 12, 0, 5, 9, 10]
def cert6_336 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨273,[7, 8, 1, 0, 2, 4, 10, 3, 9, 5, 6, 11],[3, 2, 4, 7, 5, 9, 10, 0, 1, 8, 6, 11]⟩)]
def path6_336 : List (Audit64.Path (Codec64.parse key6_336).rows) := []
theorem audit6_336 : Quick64.row (Codec64.parse key6_336).rows (cert6_336.map Prod.fst) path6_336 = true := by decide
theorem pass6_336 : test key6_336 keys7 cert6_336 = true := by decide +kernel
theorem row6_336 : ready key6_336 keys7 := bundle _ _ cert6_336 path6_336 audit6_336 pass6_336
end Joined64
