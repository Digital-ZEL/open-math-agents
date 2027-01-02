import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_76 : Key := [0, 0, 1, 4, 1, 1, 133, 0, 5, 0, 4, 0, 4, 9, 10, 1, 9, 0, 5, 7, 8, 1, 5, 133, 134, 1, 10, 133, 134, 140]
def cert6_76 : List (Raw64.Move × Ticket) := [
  (⟨2,1280,0,0,0⟩,⟨756,[11, 6, 0, 8, 7, 9, 3, 4, 5, 1, 10, 2],[2, 9, 11, 6, 7, 8, 1, 4, 3, 5, 10, 0]⟩),
  (⟨4,256,12,0,1⟩,⟨112,[5, 0, 12, 9, 10, 3, 11, 6, 8, 2, 7, 1, 4],[1, 11, 9, 5, 12, 0, 7, 10, 8, 3, 4, 6, 2]⟩),
  (⟨3,256,4,0,1⟩,⟨245,[5, 7, 9, 6, 1, 8, 0, 10, 11, 2, 4, 12, 3],[6, 4, 9, 12, 10, 0, 3, 1, 5, 2, 7, 8, 11]⟩),
  (⟨2,256,0,0,1⟩,⟨746,[10, 0, 3, 4, 11, 8, 6, 12, 1, 7, 5, 2, 9],[1, 8, 11, 2, 3, 10, 6, 9, 5, 12, 0, 4, 7]⟩),
  (⟨2,1024,0,0,1⟩,⟨946,[3, 4, 11, 6, 0, 8, 2, 1, 12, 9, 10, 5, 7],[4, 7, 6, 0, 1, 11, 3, 12, 5, 9, 10, 2, 8]⟩),
  (⟨12,1296,3356,1,0⟩,⟨676,[10, 7, 0, 6, 12, 2, 11, 8, 4, 9, 3, 1, 5],[2, 11, 5, 10, 8, 12, 3, 1, 7, 9, 0, 6, 4]⟩),
  (⟨12,1288,3356,1,0⟩,⟨676,[10, 7, 0, 6, 12, 2, 11, 8, 3, 9, 4, 1, 5],[2, 11, 5, 8, 10, 12, 3, 1, 7, 9, 0, 6, 4]⟩),
  (⟨12,2308,3356,1,0⟩,⟨562,[12, 8, 9, 5, 1, 0, 6, 10, 3, 4, 7, 2, 11],[5, 4, 11, 8, 9, 3, 6, 10, 1, 2, 7, 12, 0]⟩),
  (⟨8,2048,28,0,1⟩,⟨635,[2, 6, 8, 3, 4, 0, 5, 1, 12, 10, 7, 11, 9],[5, 7, 0, 3, 4, 6, 1, 10, 2, 12, 9, 11, 8]⟩),
  (⟨4,0,3356,0,2⟩,⟨328,[0, 6, 10, 7, 2, 11, 1, 3, 5, 12, 13, 9, 8, 4],[0, 6, 4, 7, 13, 8, 1, 3, 12, 11, 2, 5, 9, 10]⟩),
  (⟨3,0,3356,0,2⟩,⟨328,[0, 6, 10, 7, 2, 11, 1, 4, 5, 12, 13, 9, 8, 3],[0, 6, 4, 13, 7, 8, 1, 3, 12, 11, 2, 5, 9, 10]⟩),
  (⟨2,0,3356,0,2⟩,⟨745,[8, 6, 10, 3, 4, 1, 2, 5, 11, 7, 0, 9, 12, 13],[10, 5, 6, 3, 4, 7, 1, 9, 0, 11, 2, 8, 12, 13]⟩),
  (⟨12,2304,3356,1,1⟩,⟨497,[0, 8, 13, 2, 10, 12, 5, 11, 9, 7, 6, 1, 3, 4],[0, 11, 3, 12, 13, 6, 10, 9, 1, 8, 4, 7, 5, 2]⟩),
  (⟨12,1280,3356,1,1⟩,⟨215,[1, 12, 10, 0, 6, 8, 5, 13, 3, 4, 9, 2, 11, 7],[3, 0, 11, 8, 9, 6, 4, 13, 5, 10, 2, 12, 1, 7]⟩),
  (⟨12,1040,3356,1,1⟩,⟨743,[3, 7, 2, 11, 8, 5, 0, 6, 13, 9, 12, 4, 10, 1],[6, 13, 2, 0, 11, 5, 7, 1, 4, 9, 12, 3, 10, 8]⟩),
  (⟨12,272,3356,1,1⟩,⟨545,[12, 2, 11, 10, 4, 0, 6, 5, 8, 13, 3, 7, 9, 1],[5, 13, 1, 10, 4, 7, 6, 11, 8, 12, 3, 2, 0, 9]⟩),
  (⟨12,1032,3356,1,1⟩,⟨743,[4, 7, 2, 11, 8, 5, 0, 6, 13, 9, 12, 3, 10, 1],[6, 13, 2, 11, 0, 5, 7, 1, 4, 9, 12, 3, 10, 8]⟩),
  (⟨12,264,3356,1,1⟩,⟨545,[12, 2, 11, 10, 3, 0, 6, 5, 8, 13, 4, 7, 9, 1],[5, 13, 1, 4, 10, 7, 6, 11, 8, 12, 3, 2, 0, 9]⟩),
  (⟨12,2052,3356,1,1⟩,⟨196,[1, 7, 3, 4, 8, 5, 13, 0, 6, 10, 12, 2, 11, 9],[7, 0, 11, 2, 3, 5, 8, 1, 4, 13, 9, 12, 10, 6]⟩),
  (⟨12,260,3356,1,1⟩,⟨497,[6, 8, 13, 11, 10, 12, 5, 2, 9, 7, 0, 1, 3, 4],[10, 11, 7, 12, 13, 6, 0, 9, 1, 8, 4, 3, 5, 2]⟩),
  (⟨11,0,3356,0,2⟩,⟨745,[8, 0, 10, 3, 4, 1, 11, 5, 2, 7, 6, 9, 12, 13],[1, 5, 8, 3, 4, 7, 10, 9, 0, 11, 2, 6, 12, 13]⟩),
  (⟨10,0,3356,0,2⟩,⟨261,[1, 5, 0, 6, 2, 11, 3, 4, 9, 10, 12, 13, 7, 8],[2, 0, 4, 6, 7, 1, 3, 12, 13, 8, 9, 5, 10, 11]⟩),
  (⟨8,0,3356,0,2⟩,⟨386,[0, 6, 2, 11, 3, 4, 10, 9, 5, 1, 7, 12, 13, 8],[0, 9, 2, 4, 5, 8, 1, 10, 13, 7, 6, 3, 11, 12]⟩)]
def path6_76 : List (Audit64.Path (Codec64.parse key6_76).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_76 : Quick64.row (Codec64.parse key6_76).rows (cert6_76.map Prod.fst) path6_76 = true := by decide
theorem pass6_76 : test key6_76 keys7 cert6_76 = true := by decide +kernel
theorem row6_76 : ready key6_76 keys7 := bundle _ _ cert6_76 path6_76 audit6_76 pass6_76
def key6_242 : Key := [0, 1, 1, 131, 0, 4, 5, 6, 0, 0, 8, 1, 131, 132, 1, 131, 132, 136, 1, 9, 1, 8, 0, 4, 8, 10, 0, 4, 9, 11]
def cert6_242 : List (Raw64.Move × Ticket) := [
  (⟨7,512,70,0,1⟩,⟨518,[0, 1, 2, 4, 8, 6, 5, 11, 9, 3, 12, 10, 7],[0, 1, 2, 9, 3, 6, 5, 12, 4, 8, 11, 7, 10]⟩),
  (⟨6,256,6,0,1⟩,⟨748,[9, 4, 11, 6, 8, 12, 5, 7, 10, 1, 2, 0, 3],[11, 9, 10, 12, 1, 6, 3, 7, 4, 0, 8, 2, 5]⟩),
  (⟨2,256,2,0,1⟩,⟨595,[1, 0, 2, 5, 7, 12, 8, 3, 6, 4, 9, 11, 10],[1, 0, 2, 7, 9, 3, 8, 4, 6, 10, 12, 11, 5]⟩),
  (⟨2,512,2,0,1⟩,⟨595,[1, 0, 2, 4, 6, 12, 9, 3, 7, 5, 8, 10, 11],[1, 0, 2, 7, 3, 9, 4, 8, 10, 6, 11, 12, 5]⟩),
  (⟨1,256,0,0,1⟩,⟨684,[12, 0, 3, 7, 1, 6, 5, 9, 11, 10, 4, 8, 2],[1, 4, 12, 2, 10, 6, 5, 3, 11, 7, 9, 8, 0]⟩),
  (⟨1,512,0,0,1⟩,⟨684,[12, 0, 3, 6, 1, 7, 4, 8, 10, 11, 5, 9, 2],[1, 4, 12, 2, 6, 10, 3, 5, 7, 11, 8, 9, 0]⟩),
  (⟨12,196,966,1,0⟩,⟨172,[10, 11, 8, 9, 3, 2, 4, 5, 6, 7, 1, 12, 0],[12, 10, 5, 4, 6, 7, 8, 9, 2, 3, 0, 1, 11]⟩),
  (⟨12,194,966,1,0⟩,⟨172,[10, 11, 8, 9, 3, 1, 4, 5, 6, 7, 2, 12, 0],[12, 5, 10, 4, 6, 7, 8, 9, 2, 3, 0, 1, 11]⟩),
  (⟨7,0,966,0,2⟩,⟨793,[12, 13, 0, 3, 1, 2, 10, 4, 5, 7, 11, 6, 8, 9],[2, 4, 5, 3, 7, 8, 11, 9, 12, 13, 6, 10, 0, 1]⟩),
  (⟨6,0,966,0,2⟩,⟨793,[12, 13, 0, 3, 1, 2, 11, 5, 4, 6, 10, 7, 9, 8],[2, 4, 5, 3, 8, 7, 9, 11, 13, 12, 10, 6, 0, 1]⟩),
  (⟨2,0,966,0,2⟩,⟨364,[4, 5, 6, 7, 12, 13, 2, 1, 0, 10, 11, 3, 8, 9],[8, 7, 6, 11, 0, 1, 2, 3, 12, 13, 9, 10, 4, 5]⟩),
  (⟨1,0,966,0,2⟩,⟨364,[4, 5, 6, 7, 12, 13, 1, 2, 0, 10, 11, 3, 8, 9],[8, 6, 7, 11, 0, 1, 2, 3, 12, 13, 9, 10, 4, 5]⟩),
  (⟨12,640,966,1,1⟩,⟨535,[10, 8, 9, 6, 5, 12, 7, 3, 1, 2, 13, 11, 4, 0],[13, 8, 9, 7, 12, 4, 3, 6, 1, 2, 0, 11, 5, 10]⟩),
  (⟨12,320,966,1,1⟩,⟨535,[11, 9, 8, 7, 4, 12, 6, 3, 1, 2, 13, 10, 5, 0],[13, 8, 9, 7, 4, 12, 6, 3, 2, 1, 11, 0, 5, 10]⟩),
  (⟨12,192,966,1,1⟩,⟨837,[13, 1, 2, 10, 11, 4, 5, 0, 3, 8, 9, 12, 6, 7],[7, 1, 2, 8, 5, 6, 12, 13, 9, 10, 3, 4, 11, 0]⟩),
  (⟨12,132,966,1,1⟩,⟨770,[2, 12, 6, 11, 10, 8, 3, 5, 13, 7, 9, 0, 4, 1],[11, 13, 0, 6, 12, 7, 2, 9, 5, 10, 4, 3, 1, 8]⟩),
  (⟨12,68,966,1,1⟩,⟨770,[2, 12, 7, 10, 11, 9, 3, 4, 13, 6, 8, 0, 5, 1],[11, 13, 0, 6, 7, 12, 9, 2, 10, 5, 3, 4, 1, 8]⟩),
  (⟨12,130,966,1,1⟩,⟨770,[1, 12, 6, 11, 10, 8, 3, 5, 13, 7, 9, 0, 4, 2],[11, 0, 13, 6, 12, 7, 2, 9, 5, 10, 4, 3, 1, 8]⟩),
  (⟨12,66,966,1,1⟩,⟨770,[1, 12, 7, 10, 11, 9, 3, 4, 13, 6, 8, 0, 5, 2],[11, 0, 13, 6, 7, 12, 9, 2, 10, 5, 3, 4, 1, 8]⟩),
  (⟨9,0,966,0,2⟩,⟨335,[3, 0, 12, 13, 5, 6, 4, 1, 2, 11, 9, 8, 10, 7],[1, 7, 8, 0, 6, 4, 5, 13, 11, 10, 12, 9, 2, 3]⟩),
  (⟨8,0,966,0,2⟩,⟨335,[3, 0, 12, 13, 4, 7, 5, 1, 2, 10, 8, 9, 11, 6],[1, 7, 8, 0, 4, 6, 13, 5, 10, 11, 9, 12, 2, 3]⟩)]
def path6_242 : List (Audit64.Path (Codec64.parse key6_242).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_242 : Quick64.row (Codec64.parse key6_242).rows (cert6_242.map Prod.fst) path6_242 = true := by decide
theorem pass6_242 : test key6_242 keys7 cert6_242 = true := by decide +kernel
theorem row6_242 : ready key6_242 keys7 := bundle _ _ cert6_242 path6_242 audit6_242 pass6_242
def key6_27 : Key := [0, 0, 0, 4, 5, 0, 0, 5, 1, 8, 0, 7, 8, 1, 5, 7, 135, 1, 4, 135, 137, 1, 4, 135, 137, 138, 1, 6, 135, 138, 139, 1, 10, 135, 137, 138, 139, 140, 1, 7]
def cert6_27 : List (Raw64.Move × Ticket) := [
  (⟨7,4096,0,0,0⟩,⟨719,[10, 3, 12, 1, 5, 0, 11, 2, 4, 8, 9, 6, 7],[5, 3, 7, 1, 8, 4, 11, 12, 9, 10, 0, 6, 2]⟩),
  (⟨7,0,0,0,1⟩,⟨893,[11, 10, 3, 2, 12, 7, 0, 5, 8, 9, 1, 4, 13, 6],[6, 10, 3, 2, 11, 7, 13, 5, 8, 9, 1, 0, 4, 12]⟩)]
def path6_27 : List (Audit64.Path (Codec64.parse key6_27).rows) := [⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_27 : Quick64.row (Codec64.parse key6_27).rows (cert6_27.map Prod.fst) path6_27 = true := by decide
theorem pass6_27 : test key6_27 keys7 cert6_27 = true := by decide +kernel
theorem row6_27 : ready key6_27 keys7 := bundle _ _ cert6_27 path6_27 audit6_27 pass6_27
def key6_186 : Key := [0, 0, 4, 1, 5, 1, 4, 0, 0, 8, 1, 5, 133, 1, 133, 136, 0, 4, 9, 11, 1, 8, 133, 137, 0, 8, 9, 10]
def cert6_186 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨622,[9, 0, 5, 2, 10, 11, 1, 4, 7, 3, 6, 8],[1, 6, 3, 9, 7, 2, 10, 8, 11, 0, 4, 5]⟩)]
def path6_186 : List (Audit64.Path (Codec64.parse key6_186).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_186 : Quick64.row (Codec64.parse key6_186).rows (cert6_186.map Prod.fst) path6_186 = true := by decide
theorem pass6_186 : test key6_186 keys7 cert6_186 = true := by decide +kernel
theorem row6_186 : ready key6_186 keys7 := bundle _ _ cert6_186 path6_186 audit6_186 pass6_186
def key6_457 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 4, 8, 0, 5, 8, 9, 1, 1, 0, 6, 11, 12, 0, 6, 0, 7, 8, 14, 1, 14, 130, 131, 132, 133]
def cert6_457 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,0⟩,⟨716,[8, 4, 0, 1, 9, 12, 7, 10, 11, 2, 3, 5, 6],[2, 3, 9, 10, 1, 11, 12, 6, 0, 4, 7, 8, 5]⟩),
  (⟨2,128,0,0,0⟩,⟨716,[7, 4, 0, 1, 9, 12, 8, 10, 11, 2, 3, 5, 6],[2, 3, 9, 10, 1, 11, 12, 0, 6, 4, 7, 8, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨459,[4, 3, 11, 13, 2, 0, 1, 9, 7, 8, 10, 5, 6, 12],[5, 6, 4, 1, 0, 11, 12, 8, 9, 7, 10, 2, 13, 3]⟩)]
def path6_457 : List (Audit64.Path (Codec64.parse key6_457).rows) := []
theorem audit6_457 : Quick64.row (Codec64.parse key6_457).rows (cert6_457.map Prod.fst) path6_457 = true := by decide
theorem pass6_457 : test key6_457 keys7 cert6_457 = true := by decide +kernel
theorem row6_457 : ready key6_457 keys7 := bundle _ _ cert6_457 path6_457 audit6_457 pass6_457
def key6_341 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 0, 4, 5, 0, 7, 0, 6, 10, 0, 9, 10, 11, 0, 5, 8, 1, 5, 13, 130, 132, 133]
def cert6_341 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨338,[8, 5, 4, 11, 9, 10, 2, 3, 0, 6, 7, 1],[8, 11, 6, 7, 2, 1, 9, 10, 0, 4, 5, 3]⟩)]
def path6_341 : List (Audit64.Path (Codec64.parse key6_341).rows) := [⟨⟨10,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_341 : Quick64.row (Codec64.parse key6_341).rows (cert6_341.map Prod.fst) path6_341 = true := by decide
theorem pass6_341 : test key6_341 keys7 cert6_341 = true := by decide +kernel
theorem row6_341 : ready key6_341 keys7 := bundle _ _ cert6_341 path6_341 audit6_341 pass6_341
def key6_291 : Key := [0, 1, 4, 1, 131, 0, 4, 0, 4, 1, 7, 131, 132, 1, 131, 132, 135, 1, 8, 131, 132, 135, 136, 0, 5, 10, 11, 0, 6, 8, 10, 0, 7, 1, 14, 131, 132, 135, 136, 137, 1, 14, 131, 132, 135, 136, 137, 141]
def cert6_291 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨808,[13, 7, 3, 11, 12, 2, 9, 1, 8, 6, 10, 0, 5, 4],[11, 7, 5, 2, 13, 12, 9, 1, 8, 6, 10, 3, 4, 0]⟩)]
def path6_291 : List (Audit64.Path (Codec64.parse key6_291).rows) := []
theorem audit6_291 : Quick64.row (Codec64.parse key6_291).rows (cert6_291.map Prod.fst) path6_291 = true := by decide
theorem pass6_291 : test key6_291 keys7 cert6_291 = true := by decide +kernel
theorem row6_291 : ready key6_291 keys7 := bundle _ _ cert6_291 path6_291 audit6_291 pass6_291
end Joined64
