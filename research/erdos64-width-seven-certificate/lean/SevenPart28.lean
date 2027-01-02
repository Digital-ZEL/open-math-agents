import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_246 : Key := [0, 1, 1, 131, 0, 6, 0, 5, 7, 0, 4, 7, 8, 1, 4, 131, 132, 1, 0, 4, 11, 0, 12, 1, 13, 1, 13]
def cert6_246 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,6,0,1⟩,⟨530,[5, 1, 2, 12, 6, 7, 9, 3, 4, 8, 0, 10, 11],[10, 1, 2, 7, 8, 0, 4, 5, 9, 6, 11, 12, 3]⟩),
  (⟨6,2048,6,0,1⟩,⟨530,[5, 1, 2, 12, 6, 7, 9, 3, 4, 8, 0, 11, 10],[10, 1, 2, 7, 8, 0, 4, 5, 9, 6, 12, 11, 3]⟩),
  (⟨2,128,2,0,1⟩,⟨12,[0, 9, 3, 7, 4, 1, 2, 12, 10, 11, 6, 8, 5],[0, 5, 6, 2, 4, 12, 10, 3, 11, 1, 8, 9, 7]⟩),
  (⟨1,128,0,0,1⟩,⟨349,[3, 4, 7, 12, 10, 11, 0, 5, 8, 2, 1, 6, 9],[6, 10, 9, 0, 1, 7, 11, 2, 8, 12, 4, 5, 3]⟩),
  (⟨12,2240,3270,1,0⟩,⟨677,[7, 5, 3, 4, 12, 1, 2, 6, 11, 9, 10, 8, 0],[12, 5, 6, 2, 3, 1, 7, 0, 11, 9, 10, 8, 4]⟩),
  (⟨12,1216,3270,1,0⟩,⟨677,[7, 5, 3, 4, 12, 1, 2, 6, 10, 9, 11, 8, 0],[12, 5, 6, 2, 3, 1, 7, 0, 11, 9, 8, 10, 4]⟩),
  (⟨12,70,3270,1,0⟩,⟨563,[12, 6, 9, 0, 8, 3, 4, 7, 10, 11, 5, 1, 2],[3, 11, 12, 5, 6, 10, 1, 7, 4, 2, 8, 9, 0]⟩),
  (⟨10,2048,198,0,1⟩,⟨130,[9, 5, 7, 0, 11, 8, 10, 1, 2, 3, 4, 12, 6],[3, 7, 8, 9, 10, 1, 12, 2, 5, 0, 6, 4, 11]⟩),
  (⟨7,0,3270,0,2⟩,⟨266,[8, 0, 3, 4, 1, 2, 10, 11, 9, 7, 12, 13, 5, 6],[1, 4, 5, 2, 3, 12, 13, 9, 0, 8, 6, 7, 10, 11]⟩),
  (⟨6,0,3270,0,2⟩,⟨396,[3, 4, 1, 2, 10, 11, 7, 9, 0, 8, 5, 12, 13, 6],[8, 2, 3, 0, 1, 10, 13, 6, 9, 7, 4, 5, 11, 12]⟩),
  (⟨2,0,3270,0,2⟩,⟨745,[6, 4, 7, 10, 11, 8, 2, 0, 1, 5, 3, 9, 12, 13],[7, 8, 6, 10, 1, 9, 0, 2, 5, 11, 3, 4, 12, 13]⟩),
  (⟨1,0,3270,0,2⟩,⟨745,[6, 3, 7, 10, 11, 8, 1, 0, 2, 5, 4, 9, 12, 13],[7, 6, 8, 1, 10, 9, 0, 2, 5, 11, 3, 4, 12, 13]⟩),
  (⟨12,2176,3270,1,1⟩,⟨744,[10, 5, 1, 2, 6, 0, 3, 4, 13, 9, 12, 11, 7, 8],[5, 2, 3, 6, 7, 1, 4, 12, 13, 9, 0, 11, 10, 8]⟩),
  (⟨12,1152,3270,1,1⟩,⟨744,[11, 5, 1, 2, 6, 0, 3, 4, 13, 9, 12, 10, 7, 8],[5, 2, 3, 6, 7, 1, 4, 12, 13, 9, 11, 0, 10, 8]⟩),
  (⟨12,2112,3270,1,1⟩,⟨546,[12, 1, 2, 7, 11, 3, 4, 0, 6, 13, 10, 5, 9, 8],[7, 1, 2, 5, 6, 11, 8, 3, 13, 12, 10, 4, 0, 9]⟩),
  (⟨12,1088,3270,1,1⟩,⟨546,[12, 1, 2, 7, 10, 3, 4, 0, 6, 13, 11, 5, 9, 8],[7, 1, 2, 5, 6, 11, 8, 3, 13, 12, 4, 10, 0, 9]⟩),
  (⟨12,192,3270,1,1⟩,⟨216,[8, 12, 7, 3, 4, 6, 0, 13, 10, 11, 9, 1, 2, 5],[6, 11, 12, 3, 4, 13, 5, 2, 0, 10, 8, 9, 1, 7]⟩),
  (⟨12,68,3270,1,1⟩,⟨497,[4, 6, 13, 1, 7, 12, 0, 2, 9, 5, 3, 8, 10, 11],[6, 3, 7, 10, 0, 9, 1, 4, 11, 8, 12, 13, 5, 2]⟩),
  (⟨12,66,3270,1,1⟩,⟨497,[3, 6, 13, 2, 7, 12, 0, 1, 9, 5, 4, 8, 10, 11],[6, 7, 3, 0, 10, 9, 1, 4, 11, 8, 12, 13, 5, 2]⟩),
  (⟨12,6,3270,1,1⟩,⟨197,[8, 5, 10, 11, 6, 0, 13, 3, 4, 7, 12, 1, 2, 9],[5, 11, 12, 7, 8, 1, 4, 9, 0, 13, 2, 3, 10, 6]⟩),
  (⟨11,0,3270,0,2⟩,⟨329,[3, 4, 7, 5, 1, 2, 8, 10, 0, 12, 13, 9, 6, 11],[8, 4, 5, 0, 1, 3, 12, 2, 6, 11, 7, 13, 9, 10]⟩),
  (⟨10,0,3270,0,2⟩,⟨329,[3, 4, 7, 5, 1, 2, 8, 11, 0, 12, 13, 9, 6, 10],[8, 4, 5, 0, 1, 3, 12, 2, 6, 11, 13, 7, 9, 10]⟩)]
def path6_246 : List (Audit64.Path (Codec64.parse key6_246).rows) := [⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_246 : Quick64.row (Codec64.parse key6_246).rows (cert6_246.map Prod.fst) path6_246 = true := by decide
theorem pass6_246 : test key6_246 keys7 cert6_246 = true := by decide +kernel
theorem row6_246 : ready key6_246 keys7 := bundle _ _ cert6_246 path6_246 audit6_246 pass6_246
def key6_55 : Key := [0, 0, 1, 0, 4, 0, 5, 7, 1, 0, 6, 7, 8, 1, 4, 1, 5, 0, 4, 5, 9]
def cert6_55 : List (Raw64.Move × Ticket) := [
  (⟨7,256,36,0,1⟩,⟨917,[5, 2, 3, 8, 6, 9, 4, 7, 10, 0, 1],[9, 10, 1, 2, 6, 0, 4, 7, 3, 5, 8]⟩),
  (⟨2,32,0,0,1⟩,⟨64,[0, 1, 9, 10, 7, 8, 3, 4, 6, 5, 2],[0, 1, 10, 6, 7, 9, 8, 4, 5, 2, 3]⟩),
  (⟨7,0,420,0,2⟩,⟨583,[7, 10, 11, 5, 8, 4, 6, 9, 3, 1, 0, 2],[10, 9, 11, 8, 5, 3, 6, 0, 4, 7, 1, 2]⟩),
  (⟨5,0,420,0,2⟩,⟨184,[6, 9, 7, 8, 5, 10, 11, 3, 4, 0, 1, 2],[9, 10, 11, 7, 8, 4, 0, 2, 3, 1, 5, 6]⟩),
  (⟨2,0,420,0,2⟩,⟨67,[0, 1, 9, 7, 8, 3, 4, 2, 10, 11, 6, 5],[0, 1, 7, 5, 6, 11, 10, 3, 4, 2, 8, 9]⟩),
  (⟨8,0,420,0,2⟩,⟨583,[8, 10, 11, 5, 7, 3, 6, 9, 4, 0, 1, 2],[9, 10, 11, 5, 8, 3, 6, 4, 0, 7, 1, 2]⟩),
  (⟨10,256,420,1,2⟩,⟨543,[3, 8, 5, 2, 1, 10, 0, 4, 9, 11, 12, 7, 6],[6, 4, 3, 0, 7, 2, 12, 11, 1, 8, 5, 9, 10]⟩),
  (⟨10,128,420,1,2⟩,⟨543,[4, 7, 5, 2, 0, 10, 1, 3, 9, 11, 12, 8, 6],[4, 6, 3, 7, 0, 2, 12, 1, 11, 8, 5, 9, 10]⟩),
  (⟨10,32,420,1,2⟩,⟨339,[3, 4, 11, 12, 10, 2, 5, 6, 9, 7, 8, 0, 1],[11, 12, 5, 0, 1, 6, 7, 9, 10, 8, 4, 2, 3]⟩),
  (⟨10,4,420,1,2⟩,⟨279,[9, 0, 1, 10, 6, 3, 4, 5, 11, 12, 2, 7, 8],[1, 2, 10, 5, 6, 7, 4, 11, 12, 0, 3, 8, 9]⟩),
  (⟨10,0,420,1,3⟩,⟨652,[2, 3, 4, 9, 7, 8, 0, 1, 11, 12, 13, 5, 10, 6],[6, 7, 0, 1, 2, 11, 13, 4, 5, 3, 12, 8, 9, 10]⟩)]
def path6_55 : List (Audit64.Path (Codec64.parse key6_55).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_55 : Quick64.row (Codec64.parse key6_55).rows (cert6_55.map Prod.fst) path6_55 = true := by decide
theorem pass6_55 : test key6_55 keys7 cert6_55 = true := by decide +kernel
theorem row6_55 : ready key6_55 keys7 := bundle _ _ cert6_55 path6_55 audit6_55 pass6_55
def key6_272 : Key := [0, 1, 4, 0, 4, 1, 0, 4, 5, 7, 0, 0, 9, 0, 9, 10, 1, 6, 131, 1, 6, 131, 138, 1, 9, 138, 139, 1, 10, 138, 139, 140, 1, 11, 138, 139, 140, 141]
def cert6_272 : List (Raw64.Move × Ticket) := [
  (⟨1,1024,0,0,0⟩,⟨284,[0, 2, 4, 1, 10, 6, 7, 8, 9, 11, 12, 5, 3],[0, 3, 1, 12, 2, 11, 5, 6, 7, 8, 4, 9, 10]⟩),
  (⟨1,2048,0,0,0⟩,⟨284,[0, 2, 4, 1, 11, 5, 7, 8, 9, 10, 12, 6, 3],[0, 3, 1, 12, 2, 5, 11, 6, 7, 8, 9, 4, 10]⟩),
  (⟨1,4096,0,0,0⟩,⟨284,[0, 2, 4, 1, 12, 5, 6, 8, 9, 10, 11, 7, 3],[0, 3, 1, 12, 2, 5, 6, 11, 7, 8, 9, 10, 4]⟩),
  (⟨1,0,0,0,1⟩,⟨302,[5, 6, 7, 3, 13, 8, 9, 1, 4, 0, 10, 11, 12, 2],[9, 7, 13, 3, 8, 0, 1, 2, 5, 6, 10, 11, 12, 4]⟩)]
def path6_272 : List (Audit64.Path (Codec64.parse key6_272).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_272 : Quick64.row (Codec64.parse key6_272).rows (cert6_272.map Prod.fst) path6_272 = true := by decide
theorem pass6_272 : test key6_272 keys7 cert6_272 = true := by decide +kernel
theorem row6_272 : ready key6_272 keys7 := bundle _ _ cert6_272 path6_272 audit6_272 pass6_272
def key6_442 : Key := [1, 1, 130, 1, 1, 1, 0, 4, 0, 5, 9, 0, 6, 10, 0, 6, 9, 0, 7, 11, 0, 8, 12, 13]
def cert6_442 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨565,[2, 11, 5, 6, 9, 10, 7, 8, 0, 1, 3, 4],[8, 9, 0, 10, 11, 2, 3, 6, 7, 4, 5, 1]⟩)]
def path6_442 : List (Audit64.Path (Codec64.parse key6_442).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_442 : Quick64.row (Codec64.parse key6_442).rows (cert6_442.map Prod.fst) path6_442 = true := by decide
theorem pass6_442 : test key6_442 keys7 cert6_442 = true := by decide +kernel
theorem row6_442 : ready key6_442 keys7 := bundle _ _ cert6_442 path6_442 audit6_442 pass6_442
def key6_201 : Key := [0, 1, 0, 4, 1, 6, 1, 1, 0, 6, 0, 4, 1, 10, 11, 131, 0, 4, 5, 11, 0, 8, 9, 10]
def cert6_201 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨146,[2, 8, 4, 5, 9, 1, 6, 0, 7, 3, 11, 10],[7, 5, 0, 9, 2, 3, 6, 8, 1, 4, 11, 10]⟩)]
def path6_201 : List (Audit64.Path (Codec64.parse key6_201).rows) := [⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_201 : Quick64.row (Codec64.parse key6_201).rows (cert6_201.map Prod.fst) path6_201 = true := by decide
theorem pass6_201 : test key6_201 keys7 cert6_201 = true := by decide +kernel
theorem row6_201 : ready key6_201 keys7 := bundle _ _ cert6_201 path6_201 audit6_201 pass6_201
def key6_17 : Key := [0, 0, 0, 4, 0, 4, 6, 1, 7, 1, 6, 1, 5, 134, 135, 1, 136, 0, 5, 8, 9, 0, 4, 5, 11]
def cert6_17 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨609,[6, 0, 4, 3, 5, 2, 8, 10, 7, 1, 9],[1, 9, 5, 3, 2, 4, 0, 8, 6, 10, 7]⟩)]
def path6_17 : List (Audit64.Path (Codec64.parse key6_17).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_17 : Quick64.row (Codec64.parse key6_17).rows (cert6_17.map Prod.fst) path6_17 = true := by decide
theorem pass6_17 : test key6_17 keys7 cert6_17 = true := by decide +kernel
theorem row6_17 : ready key6_17 keys7 := bundle _ _ cert6_17 path6_17 audit6_17 pass6_17
def key6_177 : Key := [0, 0, 4, 1, 1, 132, 1, 0, 7, 0, 6, 9, 1, 4, 132, 133, 1, 5, 132, 133, 0, 5, 8, 12, 0, 4, 9, 10]
def cert6_177 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨343,[10, 0, 4, 11, 8, 9, 2, 3, 7, 5, 6, 1],[1, 11, 6, 7, 2, 9, 10, 8, 4, 5, 0, 3]⟩)]
def path6_177 : List (Audit64.Path (Codec64.parse key6_177).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_177 : Quick64.row (Codec64.parse key6_177).rows (cert6_177.map Prod.fst) path6_177 = true := by decide
theorem pass6_177 : test key6_177 keys7 cert6_177 = true := by decide +kernel
theorem row6_177 : ready key6_177 keys7 := bundle _ _ cert6_177 path6_177 audit6_177 pass6_177
def key6_441 : Key := [1, 1, 130, 1, 1, 0, 0, 8, 1, 9, 130, 131, 0, 4, 5, 9, 0, 8, 0, 8, 12, 0, 6, 7, 10, 1, 13, 130, 131, 136, 1, 12, 130, 131, 136, 141]
def cert6_441 : List (Raw64.Move × Ticket) := [
  (⟨6,8,0,0,0⟩,⟨851,[3, 11, 12, 8, 9, 4, 5, 6, 0, 1, 7, 10, 2],[8, 9, 12, 0, 5, 6, 7, 10, 3, 4, 11, 1, 2]⟩),
  (⟨6,4,0,0,0⟩,⟨851,[2, 11, 12, 8, 9, 4, 5, 6, 0, 1, 7, 10, 3],[8, 9, 0, 12, 5, 6, 7, 10, 3, 4, 11, 1, 2]⟩),
  (⟨6,0,0,0,1⟩,⟨356,[5, 4, 11, 12, 7, 8, 9, 2, 3, 6, 13, 10, 0, 1],[12, 13, 7, 8, 1, 0, 9, 4, 5, 6, 11, 2, 3, 10]⟩)]
def path6_441 : List (Audit64.Path (Codec64.parse key6_441).rows) := []
theorem audit6_441 : Quick64.row (Codec64.parse key6_441).rows (cert6_441.map Prod.fst) path6_441 = true := by decide
theorem pass6_441 : test key6_441 keys7 cert6_441 = true := by decide +kernel
theorem row6_441 : ready key6_441 keys7 := bundle _ _ cert6_441 path6_441 audit6_441 pass6_441
def key6_309 : Key := [1, 0, 0, 4, 5, 1, 130, 0, 1, 6, 8, 130, 133, 1, 130, 133, 135, 1, 130, 133, 135, 136, 1, 8, 133, 0, 5, 10, 0, 5, 11, 13, 0, 7, 8, 12]
def cert6_309 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨720,[8, 5, 12, 0, 11, 6, 7, 4, 9, 10, 3, 1, 2],[3, 11, 12, 10, 7, 1, 5, 6, 0, 8, 9, 4, 2]⟩)]
def path6_309 : List (Audit64.Path (Codec64.parse key6_309).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_309 : Quick64.row (Codec64.parse key6_309).rows (cert6_309.map Prod.fst) path6_309 = true := by decide
theorem pass6_309 : test key6_309 keys7 cert6_309 = true := by decide +kernel
theorem row6_309 : ready key6_309 keys7 := bundle _ _ cert6_309 path6_309 audit6_309 pass6_309
def key6_179 : Key := [0, 0, 4, 1, 1, 132, 1, 4, 132, 133, 1, 5, 132, 133, 134, 0, 4, 5, 0, 6, 0, 7, 11, 1, 11, 132, 133, 134, 135, 1, 12, 132, 133, 134, 135, 139, 0, 6, 7, 10]
def cert6_179 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨648,[10, 0, 1, 7, 8, 9, 3, 2, 4, 5, 12, 11, 6],[1, 2, 7, 6, 8, 9, 12, 3, 4, 5, 0, 11, 10]⟩)]
def path6_179 : List (Audit64.Path (Codec64.parse key6_179).rows) := []
theorem audit6_179 : Quick64.row (Codec64.parse key6_179).rows (cert6_179.map Prod.fst) path6_179 = true := by decide
theorem pass6_179 : test key6_179 keys7 cert6_179 = true := by decide +kernel
theorem row6_179 : ready key6_179 keys7 := bundle _ _ cert6_179 path6_179 audit6_179 pass6_179
end Joined64
