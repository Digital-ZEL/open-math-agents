import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_243 : Key := [0, 1, 1, 131, 0, 5, 0, 6, 7, 0, 4, 7, 8, 1, 4, 131, 132, 1, 0, 4, 11, 0, 12, 1, 13, 1, 13]
def cert6_243 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,6,0,1⟩,⟨529,[5, 1, 2, 12, 6, 7, 9, 3, 4, 8, 0, 10, 11],[10, 1, 2, 7, 8, 0, 4, 5, 9, 6, 11, 12, 3]⟩),
  (⟨6,2048,6,0,1⟩,⟨529,[5, 1, 2, 12, 6, 7, 9, 3, 4, 8, 0, 11, 10],[10, 1, 2, 7, 8, 0, 4, 5, 9, 6, 12, 11, 3]⟩),
  (⟨2,128,2,0,1⟩,⟨12,[0, 9, 4, 7, 3, 1, 2, 12, 10, 11, 6, 8, 5],[0, 5, 6, 4, 2, 12, 10, 3, 11, 1, 8, 9, 7]⟩),
  (⟨1,128,0,0,1⟩,⟨349,[4, 3, 7, 12, 10, 11, 0, 5, 8, 2, 1, 6, 9],[6, 10, 9, 1, 0, 7, 11, 2, 8, 12, 4, 5, 3]⟩),
  (⟨12,2240,3270,1,0⟩,⟨676,[7, 5, 3, 4, 12, 1, 2, 6, 11, 9, 10, 8, 0],[12, 5, 6, 2, 3, 1, 7, 0, 11, 9, 10, 8, 4]⟩),
  (⟨12,1216,3270,1,0⟩,⟨676,[7, 5, 3, 4, 12, 1, 2, 6, 10, 9, 11, 8, 0],[12, 5, 6, 2, 3, 1, 7, 0, 11, 9, 8, 10, 4]⟩),
  (⟨12,70,3270,1,0⟩,⟨562,[12, 6, 9, 0, 8, 3, 4, 7, 10, 11, 5, 1, 2],[3, 11, 12, 5, 6, 10, 1, 7, 4, 2, 8, 9, 0]⟩),
  (⟨10,2048,198,0,1⟩,⟨129,[9, 5, 7, 0, 11, 8, 10, 1, 2, 3, 4, 12, 6],[3, 7, 8, 9, 10, 1, 12, 2, 5, 0, 6, 4, 11]⟩),
  (⟨7,0,3270,0,2⟩,⟨261,[8, 0, 3, 4, 1, 2, 10, 11, 9, 7, 12, 13, 5, 6],[1, 4, 5, 2, 3, 12, 13, 9, 0, 8, 6, 7, 10, 11]⟩),
  (⟨6,0,3270,0,2⟩,⟨386,[3, 4, 1, 2, 10, 11, 7, 9, 0, 8, 5, 12, 13, 6],[8, 2, 3, 0, 1, 10, 13, 6, 9, 7, 4, 5, 11, 12]⟩),
  (⟨2,0,3270,0,2⟩,⟨745,[6, 3, 7, 10, 11, 8, 2, 0, 1, 5, 4, 9, 12, 13],[7, 8, 6, 1, 10, 9, 0, 2, 5, 11, 3, 4, 12, 13]⟩),
  (⟨1,0,3270,0,2⟩,⟨745,[6, 4, 7, 10, 11, 8, 1, 0, 2, 5, 3, 9, 12, 13],[7, 6, 8, 10, 1, 9, 0, 2, 5, 11, 3, 4, 12, 13]⟩),
  (⟨12,2176,3270,1,1⟩,⟨743,[10, 5, 1, 2, 6, 0, 3, 4, 13, 9, 12, 11, 7, 8],[5, 2, 3, 6, 7, 1, 4, 12, 13, 9, 0, 11, 10, 8]⟩),
  (⟨12,1152,3270,1,1⟩,⟨743,[11, 5, 1, 2, 6, 0, 3, 4, 13, 9, 12, 10, 7, 8],[5, 2, 3, 6, 7, 1, 4, 12, 13, 9, 11, 0, 10, 8]⟩),
  (⟨12,2112,3270,1,1⟩,⟨545,[12, 1, 2, 7, 11, 3, 4, 0, 6, 13, 10, 5, 9, 8],[7, 1, 2, 5, 6, 11, 8, 3, 13, 12, 10, 4, 0, 9]⟩),
  (⟨12,1088,3270,1,1⟩,⟨545,[12, 1, 2, 7, 10, 3, 4, 0, 6, 13, 11, 5, 9, 8],[7, 1, 2, 5, 6, 11, 8, 3, 13, 12, 4, 10, 0, 9]⟩),
  (⟨12,192,3270,1,1⟩,⟨215,[8, 12, 7, 3, 4, 6, 0, 13, 10, 11, 9, 1, 2, 5],[6, 11, 12, 3, 4, 13, 5, 2, 0, 10, 8, 9, 1, 7]⟩),
  (⟨12,68,3270,1,1⟩,⟨497,[3, 6, 13, 1, 7, 12, 0, 2, 9, 5, 4, 8, 10, 11],[6, 3, 7, 0, 10, 9, 1, 4, 11, 8, 12, 13, 5, 2]⟩),
  (⟨12,66,3270,1,1⟩,⟨497,[4, 6, 13, 2, 7, 12, 0, 1, 9, 5, 3, 8, 10, 11],[6, 7, 3, 10, 0, 9, 1, 4, 11, 8, 12, 13, 5, 2]⟩),
  (⟨12,6,3270,1,1⟩,⟨196,[8, 5, 10, 11, 6, 0, 13, 3, 4, 7, 12, 1, 2, 9],[5, 11, 12, 7, 8, 1, 4, 9, 0, 13, 2, 3, 10, 6]⟩),
  (⟨11,0,3270,0,2⟩,⟨328,[3, 4, 7, 5, 1, 2, 8, 10, 0, 12, 13, 9, 6, 11],[8, 4, 5, 0, 1, 3, 12, 2, 6, 11, 7, 13, 9, 10]⟩),
  (⟨10,0,3270,0,2⟩,⟨328,[3, 4, 7, 5, 1, 2, 8, 11, 0, 12, 13, 9, 6, 10],[8, 4, 5, 0, 1, 3, 12, 2, 6, 11, 13, 7, 9, 10]⟩)]
def path6_243 : List (Audit64.Path (Codec64.parse key6_243).rows) := [⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_243 : Quick64.row (Codec64.parse key6_243).rows (cert6_243.map Prod.fst) path6_243 = true := by decide
theorem pass6_243 : test key6_243 keys7 cert6_243 = true := by decide +kernel
theorem row6_243 : ready key6_243 keys7 := bundle _ _ cert6_243 path6_243 audit6_243 pass6_243
def key6_152 : Key := [0, 0, 4, 0, 4, 5, 0, 4, 0, 1, 8, 1, 8, 135, 1, 6, 0, 5, 8, 1, 7, 135, 136, 1, 7, 135, 136, 1, 12, 135, 136, 139, 140]
def cert6_152 : List (Raw64.Move × Ticket) := [
  (⟨7,512,96,0,1⟩,⟨152,[4, 1, 12, 9, 10, 5, 6, 0, 3, 7, 11, 2, 8],[7, 1, 11, 8, 0, 5, 6, 9, 12, 3, 4, 10, 2]⟩),
  (⟨7,1024,96,0,1⟩,⟨152,[4, 1, 12, 10, 9, 5, 6, 0, 3, 7, 11, 2, 8],[7, 1, 11, 8, 0, 5, 6, 9, 12, 4, 3, 10, 2]⟩),
  (⟨7,2048,96,0,1⟩,⟨641,[11, 0, 8, 7, 4, 3, 1, 5, 6, 12, 9, 10, 2],[1, 6, 12, 5, 4, 7, 8, 3, 2, 10, 11, 0, 9]⟩),
  (⟨6,128,32,0,1⟩,⟨738,[5, 6, 11, 8, 1, 2, 7, 4, 9, 10, 12, 3, 0],[12, 4, 5, 11, 7, 0, 1, 6, 3, 8, 9, 2, 10]⟩),
  (⟨5,128,0,0,1⟩,⟨779,[12, 6, 0, 8, 11, 1, 7, 4, 2, 9, 10, 5, 3],[2, 5, 8, 12, 7, 11, 1, 6, 3, 9, 10, 4, 0]⟩),
  (⟨9,1024,224,0,1⟩,⟨952,[10, 7, 5, 6, 11, 3, 2, 12, 4, 9, 1, 0, 8],[11, 10, 6, 5, 8, 2, 3, 1, 12, 9, 0, 4, 7]⟩),
  (⟨7,0,3808,0,2⟩,⟨432,[7, 11, 0, 5, 6, 9, 10, 8, 2, 1, 12, 13, 3, 4],[2, 9, 8, 12, 13, 3, 4, 0, 7, 5, 6, 1, 10, 11]⟩),
  (⟨6,0,3808,0,2⟩,⟨882,[9, 10, 8, 2, 6, 7, 1, 0, 3, 11, 5, 4, 12, 13],[7, 6, 3, 8, 11, 10, 4, 5, 2, 0, 1, 9, 12, 13]⟩),
  (⟨5,0,3808,0,2⟩,⟨882,[9, 10, 8, 2, 5, 7, 1, 0, 3, 11, 6, 4, 12, 13],[7, 6, 3, 8, 11, 4, 10, 5, 2, 0, 1, 9, 12, 13]⟩),
  (⟨12,2176,3808,1,1⟩,⟨932,[9, 10, 13, 7, 0, 5, 6, 3, 11, 2, 1, 8, 12, 4],[4, 10, 9, 7, 13, 5, 6, 3, 11, 0, 1, 8, 12, 2]⟩),
  (⟨12,1152,3808,1,1⟩,⟨700,[7, 4, 13, 2, 9, 0, 5, 6, 11, 12, 10, 8, 1, 3],[5, 12, 3, 13, 1, 6, 7, 0, 11, 4, 10, 8, 9, 2]⟩),
  (⟨12,640,3808,1,1⟩,⟨700,[7, 4, 13, 2, 10, 0, 5, 6, 11, 12, 9, 8, 1, 3],[5, 12, 3, 13, 1, 6, 7, 0, 11, 10, 4, 8, 9, 2]⟩),
  (⟨12,2112,3808,1,1⟩,⟨220,[0, 12, 11, 3, 8, 9, 10, 1, 6, 4, 13, 2, 5, 7],[0, 7, 11, 3, 9, 12, 8, 13, 4, 5, 6, 2, 1, 10]⟩),
  (⟨12,2080,3808,1,1⟩,⟨220,[0, 12, 11, 3, 8, 9, 10, 1, 5, 4, 13, 2, 6, 7],[0, 7, 11, 3, 9, 8, 12, 13, 4, 5, 6, 2, 1, 10]⟩),
  (⟨11,0,3808,0,2⟩,⟨213,[4, 1, 5, 6, 2, 9, 10, 12, 13, 7, 11, 8, 0, 3],[12, 1, 4, 13, 0, 2, 3, 9, 11, 5, 6, 10, 7, 8]⟩),
  (⟨10,0,3808,0,2⟩,⟨163,[4, 2, 11, 5, 6, 7, 8, 3, 12, 13, 1, 0, 10, 9],[11, 10, 1, 7, 0, 3, 4, 5, 6, 13, 12, 2, 8, 9]⟩),
  (⟨9,0,3808,0,2⟩,⟨163,[4, 2, 11, 5, 6, 7, 8, 3, 12, 13, 1, 0, 9, 10],[11, 10, 1, 7, 0, 3, 4, 5, 6, 12, 13, 2, 8, 9]⟩)]
def path6_152 : List (Audit64.Path (Codec64.parse key6_152).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_152 : Quick64.row (Codec64.parse key6_152).rows (cert6_152.map Prod.fst) path6_152 = true := by decide
theorem pass6_152 : test key6_152 keys7 cert6_152 = true := by decide +kernel
theorem row6_152 : ready key6_152 keys7 := bundle _ _ cert6_152 path6_152 audit6_152 pass6_152
def key6_375 : Key := [1, 1, 0, 1, 6, 130, 0, 1, 130, 0, 5, 7, 8, 0, 6, 0, 6, 8, 9, 1, 11, 130, 0, 4, 8, 11]
def cert6_375 : List (Raw64.Move × Ticket) := [
  (⟨3,2,0,0,0⟩,⟨626,[5, 3, 4, 1, 2, 10, 7, 8, 0, 6, 9],[8, 3, 4, 1, 2, 0, 9, 6, 7, 10, 5]⟩),
  (⟨3,0,0,0,1⟩,⟨681,[9, 8, 2, 3, 6, 1, 5, 11, 7, 4, 10, 0],[11, 5, 2, 3, 9, 6, 4, 8, 1, 0, 10, 7]⟩)]
def path6_375 : List (Audit64.Path (Codec64.parse key6_375).rows) := [⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_375 : Quick64.row (Codec64.parse key6_375).rows (cert6_375.map Prod.fst) path6_375 = true := by decide
theorem pass6_375 : test key6_375 keys7 cert6_375 = true := by decide +kernel
theorem row6_375 : ready key6_375 keys7 := bundle _ _ cert6_375 path6_375 audit6_375 pass6_375
def key6_148 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 4, 7, 1, 134, 1, 134, 135, 1, 134, 135, 136, 1, 134, 135, 136, 137, 1, 7, 1, 7, 0, 5, 9, 10, 0, 6, 11, 12]
def cert6_148 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨263,[1, 2, 3, 4, 9, 10, 11, 12, 5, 6, 7, 8, 0],[12, 0, 1, 2, 3, 8, 9, 10, 11, 4, 5, 6, 7]⟩),
  (⟨4,1024,0,0,0⟩,⟨263,[1, 2, 3, 4, 10, 9, 11, 12, 5, 6, 7, 8, 0],[12, 0, 1, 2, 3, 8, 9, 10, 11, 5, 4, 6, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨411,[3, 13, 1, 2, 11, 12, 5, 6, 7, 8, 4, 9, 10, 0],[13, 2, 3, 0, 10, 6, 7, 8, 9, 11, 12, 4, 5, 1]⟩)]
def path6_148 : List (Audit64.Path (Codec64.parse key6_148).rows) := []
theorem audit6_148 : Quick64.row (Codec64.parse key6_148).rows (cert6_148.map Prod.fst) path6_148 = true := by decide
theorem pass6_148 : test key6_148 keys7 cert6_148 = true := by decide +kernel
theorem row6_148 : ready key6_148 keys7 := bundle _ _ cert6_148 path6_148 audit6_148 pass6_148
def key6_380 : Key := [1, 1, 0, 4, 1, 1, 130, 133, 1, 130, 133, 134, 0, 8, 9, 0, 6, 0, 4, 5, 0, 10, 11, 12, 0, 6, 7, 11]
def cert6_380 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨454,[8, 3, 0, 4, 5, 1, 9, 10, 2, 6, 7],[2, 5, 8, 1, 3, 4, 9, 10, 0, 6, 7]⟩),
  (⟨0,0,0,0,1⟩,⟨504,[10, 11, 3, 7, 6, 9, 1, 4, 5, 2, 0, 8],[10, 6, 9, 2, 7, 8, 4, 3, 11, 5, 0, 1]⟩)]
def path6_380 : List (Audit64.Path (Codec64.parse key6_380).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_380 : Quick64.row (Codec64.parse key6_380).rows (cert6_380.map Prod.fst) path6_380 = true := by decide
theorem pass6_380 : test key6_380 keys7 cert6_380 = true := by decide +kernel
theorem row6_380 : ready key6_380 keys7 := bundle _ _ cert6_380 path6_380 audit6_380 pass6_380
def key6_194 : Key := [0, 1, 0, 1, 4, 0, 5, 0, 6, 8, 0, 4, 0, 8, 9, 10, 1, 6, 131, 1, 6, 131, 138, 1, 4, 10, 131, 138, 139]
def cert6_194 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨295,[0, 10, 6, 4, 8, 9, 3, 11, 2, 5, 7, 1],[0, 11, 8, 6, 3, 9, 2, 10, 4, 5, 1, 7]⟩)]
def path6_194 : List (Audit64.Path (Codec64.parse key6_194).rows) := [⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_194 : Quick64.row (Codec64.parse key6_194).rows (cert6_194.map Prod.fst) path6_194 = true := by decide
theorem pass6_194 : test key6_194 keys7 cert6_194 = true := by decide +kernel
theorem row6_194 : ready key6_194 keys7 := bundle _ _ cert6_194 path6_194 audit6_194 pass6_194
def key6_433 : Key := [1, 1, 130, 0, 5, 0, 4, 6, 0, 1, 130, 131, 1, 130, 131, 135, 0, 4, 5, 8, 1, 8, 130, 131, 135, 136, 0, 9, 10, 0, 6, 7, 13, 1, 8, 138]
def cert6_433 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨126,[4, 9, 12, 10, 0, 5, 6, 3, 8, 1, 11, 2, 7],[4, 9, 11, 7, 0, 5, 6, 12, 8, 1, 3, 10, 2]⟩)]
def path6_433 : List (Audit64.Path (Codec64.parse key6_433).rows) := [⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_433 : Quick64.row (Codec64.parse key6_433).rows (cert6_433.map Prod.fst) path6_433 = true := by decide
theorem pass6_433 : test key6_433 keys7 cert6_433 = true := by decide +kernel
theorem row6_433 : ready key6_433 keys7 := bundle _ _ cert6_433 path6_433 audit6_433 pass6_433
end Joined64
