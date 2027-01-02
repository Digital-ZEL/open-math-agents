import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_72 : Key := [0, 0, 1, 1, 132, 1, 5, 1, 4, 1, 132, 133, 1, 0, 4, 7, 0, 5, 6, 0, 4, 5, 11, 0, 10, 12, 13]
def cert6_72 : List (Raw64.Move × Ticket) := [
  (⟨3,144,4,0,0⟩,⟨914,[2, 6, 0, 7, 8, 3, 5, 10, 1, 9, 4, 11],[2, 8, 0, 5, 10, 6, 1, 3, 4, 9, 7, 11]⟩),
  (⟨2,160,0,0,0⟩,⟨796,[7, 6, 9, 5, 1, 2, 4, 0, 10, 8, 11, 3],[7, 4, 5, 11, 6, 3, 1, 0, 9, 2, 8, 10]⟩),
  (⟨6,128,60,0,1⟩,⟨188,[8, 9, 4, 5, 12, 0, 1, 7, 10, 2, 3, 6, 11],[5, 6, 9, 10, 2, 3, 11, 7, 0, 1, 8, 12, 4]⟩),
  (⟨5,64,28,0,1⟩,⟨574,[10, 7, 12, 8, 11, 0, 4, 6, 5, 2, 9, 3, 1],[5, 12, 9, 11, 6, 8, 7, 1, 3, 10, 0, 4, 2]⟩),
  (⟨4,32,12,0,1⟩,⟨555,[9, 7, 3, 6, 2, 4, 8, 10, 0, 1, 11, 5, 12],[8, 9, 4, 2, 5, 11, 3, 1, 6, 0, 7, 10, 12]⟩),
  (⟨4,64,12,0,1⟩,⟨588,[9, 2, 5, 11, 10, 3, 4, 12, 0, 8, 7, 1, 6],[8, 11, 1, 5, 6, 2, 12, 10, 9, 0, 4, 3, 7]⟩),
  (⟨3,16,4,0,1⟩,⟨453,[11, 5, 9, 2, 6, 0, 3, 1, 7, 4, 10, 12, 8],[5, 7, 3, 6, 9, 1, 4, 8, 12, 2, 10, 0, 11]⟩),
  (⟨3,128,4,0,1⟩,⟨633,[2, 3, 10, 4, 8, 7, 11, 1, 12, 9, 5, 0, 6],[11, 7, 0, 1, 3, 10, 12, 5, 4, 9, 2, 6, 8]⟩),
  (⟨2,32,0,0,1⟩,⟨784,[5, 12, 10, 0, 9, 6, 3, 2, 1, 8, 11, 7, 4],[3, 8, 7, 6, 12, 0, 5, 11, 9, 4, 2, 10, 1]⟩),
  (⟨2,128,0,0,1⟩,⟨804,[4, 5, 11, 6, 3, 12, 8, 7, 2, 1, 10, 0, 9],[11, 9, 8, 4, 0, 1, 3, 7, 6, 12, 10, 2, 5]⟩),
  (⟨7,0,252,0,2⟩,⟨24,[8, 9, 7, 6, 4, 5, 12, 13, 10, 2, 3, 11, 0, 1],[12, 13, 9, 10, 4, 5, 3, 2, 0, 1, 8, 11, 6, 7]⟩),
  (⟨6,0,252,0,2⟩,⟨24,[0, 1, 6, 7, 2, 3, 12, 13, 11, 4, 5, 10, 8, 9],[0, 1, 4, 5, 9, 10, 2, 3, 12, 13, 11, 8, 6, 7]⟩),
  (⟨5,0,252,0,2⟩,⟨21,[1, 11, 5, 2, 3, 7, 12, 13, 0, 4, 6, 9, 8, 10],[8, 0, 3, 4, 9, 2, 10, 5, 12, 11, 13, 1, 6, 7]⟩),
  (⟨4,0,252,0,2⟩,⟨21,[0, 11, 4, 3, 2, 7, 12, 13, 1, 5, 6, 8, 9, 10],[0, 8, 4, 3, 2, 9, 10, 5, 11, 12, 13, 1, 6, 7]⟩),
  (⟨3,0,252,0,2⟩,⟨21,[9, 10, 3, 4, 5, 6, 12, 13, 8, 2, 7, 1, 0, 11],[12, 11, 9, 2, 3, 4, 5, 10, 8, 0, 1, 13, 6, 7]⟩),
  (⟨2,0,252,0,2⟩,⟨21,[8, 10, 2, 5, 4, 6, 12, 13, 9, 3, 7, 0, 1, 11],[11, 12, 2, 9, 4, 3, 5, 10, 0, 8, 1, 13, 6, 7]⟩),
  (⟨12,192,252,1,1⟩,⟨880,[13, 2, 3, 4, 5, 6, 7, 12, 10, 11, 0, 1, 8, 9],[10, 11, 1, 2, 3, 4, 5, 6, 12, 13, 8, 9, 7, 0]⟩),
  (⟨12,160,252,1,1⟩,⟨664,[13, 0, 10, 12, 5, 7, 3, 4, 1, 8, 2, 6, 9, 11],[1, 8, 10, 6, 7, 4, 11, 5, 9, 12, 2, 13, 3, 0]⟩),
  (⟨12,144,252,1,1⟩,⟨664,[13, 1, 10, 12, 4, 7, 2, 5, 0, 9, 3, 6, 8, 11],[8, 1, 6, 10, 4, 7, 11, 5, 12, 9, 2, 13, 3, 0]⟩),
  (⟨12,72,252,1,1⟩,⟨661,[13, 8, 11, 12, 3, 6, 2, 5, 0, 9, 4, 7, 1, 10],[8, 12, 6, 4, 10, 7, 5, 11, 1, 9, 13, 2, 3, 0]⟩),
  (⟨12,40,252,1,1⟩,⟨669,[13, 0, 8, 12, 3, 5, 6, 7, 10, 11, 2, 4, 1, 9],[1, 12, 10, 4, 11, 5, 6, 7, 2, 13, 8, 9, 3, 0]⟩),
  (⟨12,24,252,1,1⟩,⟨875,[13, 2, 5, 6, 7, 3, 4, 12, 1, 8, 0, 9, 10, 11],[10, 8, 1, 5, 6, 2, 3, 4, 9, 11, 12, 13, 7, 0]⟩),
  (⟨12,68,252,1,1⟩,⟨661,[13, 9, 11, 12, 2, 6, 3, 4, 1, 8, 5, 7, 0, 10],[12, 8, 4, 6, 7, 10, 5, 11, 9, 1, 13, 2, 3, 0]⟩),
  (⟨12,36,252,1,1⟩,⟨875,[13, 3, 4, 6, 7, 2, 5, 12, 0, 9, 1, 8, 10, 11],[8, 10, 5, 1, 2, 6, 3, 4, 11, 9, 12, 13, 7, 0]⟩),
  (⟨12,20,252,1,1⟩,⟨669,[13, 1, 9, 12, 2, 4, 6, 7, 10, 11, 3, 5, 0, 8],[12, 1, 4, 10, 5, 11, 6, 7, 13, 2, 8, 9, 3, 0]⟩)]
def path6_72 : List (Audit64.Path (Codec64.parse key6_72).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_72 : Quick64.row (Codec64.parse key6_72).rows (cert6_72.map Prod.fst) path6_72 = true := by decide
theorem pass6_72 : test key6_72 keys7 cert6_72 = true := by decide +kernel
theorem row6_72 : ready key6_72 keys7 := bundle _ _ cert6_72 path6_72 audit6_72 pass6_72
def key6_426 : Key := [1, 1, 130, 0, 4, 0, 0, 6, 0, 8, 0, 8, 9, 1, 7, 130, 131, 1, 7, 130, 131, 137, 1, 9, 1, 10, 0, 5, 6, 7]
def cert6_426 : List (Raw64.Move × Ticket) := [
  (⟨1,1536,1,0,0⟩,⟨166,[4, 1, 0, 9, 10, 5, 6, 3, 11, 2, 7, 8],[2, 1, 9, 7, 0, 5, 6, 10, 11, 3, 4, 8]⟩),
  (⟨0,1536,0,0,0⟩,⟨106,[0, 5, 6, 7, 8, 3, 1, 11, 2, 9, 10, 4],[0, 6, 8, 5, 11, 1, 2, 3, 4, 9, 10, 7]⟩),
  (⟨1,512,1,0,1⟩,⟨943,[7, 8, 0, 4, 9, 10, 3, 11, 1, 12, 2, 6, 5],[2, 8, 10, 6, 3, 12, 11, 0, 1, 4, 5, 7, 9]⟩),
  (⟨1,1024,1,0,1⟩,⟨943,[7, 8, 0, 4, 10, 9, 3, 11, 1, 12, 2, 5, 6],[2, 8, 10, 6, 3, 11, 12, 0, 1, 5, 4, 7, 9]⟩),
  (⟨0,512,0,0,1⟩,⟨564,[6, 10, 11, 3, 0, 2, 7, 8, 9, 12, 5, 4, 1],[4, 12, 5, 3, 11, 10, 0, 6, 7, 8, 1, 2, 9]⟩),
  (⟨0,1024,0,0,1⟩,⟨564,[5, 9, 11, 3, 0, 2, 7, 8, 10, 12, 6, 4, 1],[4, 12, 5, 3, 11, 0, 10, 6, 7, 1, 8, 2, 9]⟩),
  (⟨12,1537,1923,1,0⟩,⟨562,[12, 0, 3, 2, 11, 5, 6, 1, 7, 8, 4, 9, 10],[1, 7, 3, 2, 10, 5, 6, 8, 9, 11, 12, 4, 0]⟩),
  (⟨12,259,1923,1,0⟩,⟨676,[1, 4, 5, 6, 12, 9, 10, 0, 8, 3, 7, 11, 2],[7, 0, 12, 9, 1, 2, 3, 10, 8, 5, 6, 11, 4]⟩),
  (⟨12,131,1923,1,0⟩,⟨676,[1, 4, 5, 6, 12, 9, 10, 0, 7, 3, 8, 11, 2],[7, 0, 12, 9, 1, 2, 3, 8, 10, 5, 6, 11, 4]⟩),
  (⟨7,0,1923,0,2⟩,⟨328,[5, 6, 1, 4, 9, 10, 11, 8, 2, 12, 13, 3, 0, 7],[12, 2, 8, 11, 3, 0, 1, 13, 7, 4, 5, 6, 9, 10]⟩),
  (⟨1,0,1923,0,2⟩,⟨261,[11, 2, 5, 6, 9, 10, 7, 8, 3, 1, 12, 13, 4, 0],[13, 9, 1, 8, 12, 2, 3, 6, 7, 4, 5, 0, 10, 11]⟩),
  (⟨0,0,1923,0,2⟩,⟨386,[5, 6, 9, 10, 7, 8, 1, 3, 2, 11, 4, 12, 13, 0],[13, 6, 8, 7, 10, 0, 1, 4, 5, 2, 3, 9, 11, 12]⟩),
  (⟨12,1536,1923,1,1⟩,⟨196,[11, 4, 7, 8, 0, 2, 13, 5, 6, 1, 12, 9, 10, 3],[4, 9, 5, 13, 1, 7, 8, 2, 3, 11, 12, 0, 10, 6]⟩),
  (⟨12,258,1923,1,1⟩,⟨743,[7, 4, 9, 10, 0, 2, 5, 6, 13, 3, 12, 8, 1, 11],[4, 12, 5, 9, 1, 6, 7, 0, 11, 2, 3, 13, 10, 8]⟩),
  (⟨12,130,1923,1,1⟩,⟨743,[8, 4, 9, 10, 0, 2, 5, 6, 13, 3, 12, 7, 1, 11],[4, 12, 5, 9, 1, 6, 7, 11, 0, 2, 3, 13, 10, 8]⟩),
  (⟨12,1025,1923,1,1⟩,⟨497,[5, 0, 13, 9, 1, 12, 2, 10, 3, 4, 6, 11, 7, 8],[1, 4, 6, 8, 9, 0, 10, 12, 13, 3, 7, 11, 5, 2]⟩),
  (⟨12,513,1923,1,1⟩,⟨497,[6, 0, 13, 10, 1, 12, 2, 9, 3, 4, 5, 11, 7, 8],[1, 4, 6, 8, 9, 10, 0, 12, 13, 7, 3, 11, 5, 2]⟩),
  (⟨12,257,1923,1,1⟩,⟨545,[12, 9, 10, 1, 8, 5, 6, 2, 0, 13, 7, 4, 3, 11],[8, 3, 7, 12, 11, 5, 6, 10, 4, 1, 2, 13, 0, 9]⟩),
  (⟨12,129,1923,1,1⟩,⟨545,[12, 9, 10, 1, 7, 5, 6, 2, 0, 13, 8, 4, 3, 11],[8, 3, 7, 12, 11, 5, 6, 4, 10, 1, 2, 13, 0, 9]⟩),
  (⟨12,3,1923,1,1⟩,⟨215,[11, 12, 1, 5, 6, 0, 2, 13, 7, 8, 3, 9, 10, 4],[5, 2, 6, 10, 13, 3, 4, 8, 9, 11, 12, 0, 1, 7]⟩),
  (⟨10,0,1923,0,2⟩,⟨745,[0, 5, 1, 7, 8, 11, 10, 2, 9, 4, 6, 3, 12, 13],[0, 2, 7, 11, 9, 1, 10, 3, 4, 8, 6, 5, 12, 13]⟩),
  (⟨9,0,1923,0,2⟩,⟨745,[0, 6, 1, 7, 8, 11, 9, 2, 10, 4, 5, 3, 12, 13],[0, 2, 7, 11, 9, 10, 1, 3, 4, 6, 8, 5, 12, 13]⟩),
  (⟨8,0,1923,0,2⟩,⟨328,[5, 6, 1, 4, 9, 10, 11, 7, 2, 12, 13, 3, 0, 8],[12, 2, 8, 11, 3, 0, 1, 7, 13, 4, 5, 6, 9, 10]⟩)]
def path6_426 : List (Audit64.Path (Codec64.parse key6_426).rows) := [⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_426 : Quick64.row (Codec64.parse key6_426).rows (cert6_426.map Prod.fst) path6_426 = true := by decide
theorem pass6_426 : test key6_426 keys7 cert6_426 = true := by decide +kernel
theorem row6_426 : ready key6_426 keys7 := bundle _ _ cert6_426 path6_426 audit6_426 pass6_426
def key6_71 : Key := [0, 0, 1, 1, 132, 1, 4, 132, 133, 1, 132, 133, 0, 6, 7, 1, 5, 0, 4, 5, 0, 5, 9, 10, 0, 4, 9, 12]
def cert6_71 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨483,[0, 7, 11, 8, 10, 4, 2, 3, 6, 1, 5, 9],[0, 9, 6, 7, 5, 10, 8, 1, 3, 11, 4, 2]⟩)]
def path6_71 : List (Audit64.Path (Codec64.parse key6_71).rows) := [⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_71 : Quick64.row (Codec64.parse key6_71).rows (cert6_71.map Prod.fst) path6_71 = true := by decide
theorem pass6_71 : test key6_71 keys7 cert6_71 = true := by decide +kernel
theorem row6_71 : ready key6_71 keys7 := bundle _ _ cert6_71 path6_71 audit6_71 pass6_71
def key6_284 : Key := [0, 1, 4, 1, 4, 131, 1, 131, 132, 0, 0, 4, 0, 0, 7, 8, 10, 1, 10, 131, 132, 0, 8, 9, 12, 1, 9, 10, 131, 132, 1, 8, 131, 132, 133, 138, 140]
def cert6_284 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨417,[0, 3, 9, 4, 11, 10, 6, 5, 7, 12, 1, 2, 8],[0, 10, 11, 1, 3, 7, 6, 8, 12, 2, 5, 4, 9]⟩)]
def path6_284 : List (Audit64.Path (Codec64.parse key6_284).rows) := [⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_284 : Quick64.row (Codec64.parse key6_284).rows (cert6_284.map Prod.fst) path6_284 = true := by decide
theorem pass6_284 : test key6_284 keys7 cert6_284 = true := by decide +kernel
theorem row6_284 : ready key6_284 keys7 := bundle _ _ cert6_284 path6_284 audit6_284 pass6_284
def key6_94 : Key := [0, 0, 1, 5, 0, 0, 4, 6, 7, 1, 4, 132, 1, 4, 132, 135, 1, 135, 136, 0, 5, 11, 1, 5, 7, 132, 135, 136, 0, 7, 12, 1, 14, 132, 135, 136, 137, 139]
def cert6_94 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨165,[1, 10, 12, 11, 8, 4, 3, 7, 2, 9, 0, 5, 6],[10, 0, 8, 6, 5, 11, 12, 7, 4, 9, 1, 3, 2]⟩)]
def path6_94 : List (Audit64.Path (Codec64.parse key6_94).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_94 : Quick64.row (Codec64.parse key6_94).rows (cert6_94.map Prod.fst) path6_94 = true := by decide
theorem pass6_94 : test key6_94 keys7 cert6_94 = true := by decide +kernel
theorem row6_94 : ready key6_94 keys7 := bundle _ _ cert6_94 path6_94 audit6_94 pass6_94
def key6_344 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 5, 130, 132, 133, 1, 0, 4, 9, 0, 1, 5, 10, 130, 132, 133, 134, 0, 7, 11, 0, 6, 11, 13, 0, 4, 5, 11]
def cert6_344 : List (Raw64.Move × Ticket) := [
  (⟨0,32,0,0,0⟩,⟨549,[0, 8, 2, 3, 4, 7, 6, 5, 11, 9, 10, 1],[0, 11, 2, 3, 4, 7, 6, 5, 1, 9, 10, 8]⟩),
  (⟨0,0,0,0,1⟩,⟨613,[8, 0, 9, 10, 11, 1, 7, 6, 5, 4, 2, 3, 12],[1, 5, 10, 11, 9, 8, 7, 6, 0, 2, 3, 4, 12]⟩)]
def path6_344 : List (Audit64.Path (Codec64.parse key6_344).rows) := []
theorem audit6_344 : Quick64.row (Codec64.parse key6_344).rows (cert6_344.map Prod.fst) path6_344 = true := by decide
theorem pass6_344 : test key6_344 keys7 cert6_344 = true := by decide +kernel
theorem row6_344 : ready key6_344 keys7 := bundle _ _ cert6_344 path6_344 audit6_344 pass6_344
def key6_307 : Key := [1, 0, 0, 4, 1, 6, 130, 1, 6, 130, 133, 0, 4, 5, 0, 9, 0, 5, 7, 0, 5, 8, 11, 1, 10, 130, 133, 134, 1, 10, 130, 133, 134, 139]
def cert6_307 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨753,[11, 0, 2, 6, 5, 1, 7, 8, 3, 4, 9, 10],[1, 5, 2, 8, 9, 4, 3, 6, 7, 10, 11, 0]⟩)]
def path6_307 : List (Audit64.Path (Codec64.parse key6_307).rows) := []
theorem audit6_307 : Quick64.row (Codec64.parse key6_307).rows (cert6_307.map Prod.fst) path6_307 = true := by decide
theorem pass6_307 : test key6_307 keys7 cert6_307 = true := by decide +kernel
theorem row6_307 : ready key6_307 keys7 := bundle _ _ cert6_307 path6_307 audit6_307 pass6_307
end Joined64
