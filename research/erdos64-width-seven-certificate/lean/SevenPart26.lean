import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_73 : Key := [0, 0, 1, 1, 132, 1, 5, 1, 4, 1, 132, 133, 1, 0, 5, 7, 0, 4, 6, 0, 4, 5, 11, 0, 10, 12, 13]
def cert6_73 : List (Raw64.Move × Ticket) := [
  (⟨3,160,4,0,0⟩,⟨914,[2, 6, 1, 7, 8, 3, 4, 10, 0, 9, 5, 11],[8, 2, 0, 5, 6, 10, 1, 3, 4, 9, 7, 11]⟩),
  (⟨2,144,0,0,0⟩,⟨796,[7, 6, 9, 4, 0, 2, 5, 1, 10, 8, 11, 3],[4, 7, 5, 11, 3, 6, 1, 0, 9, 2, 8, 10]⟩),
  (⟨6,128,60,0,1⟩,⟨191,[8, 9, 4, 5, 12, 0, 1, 7, 10, 2, 3, 6, 11],[5, 6, 9, 10, 2, 3, 11, 7, 0, 1, 8, 12, 4]⟩),
  (⟨5,64,28,0,1⟩,⟨574,[10, 7, 12, 9, 11, 0, 4, 6, 5, 3, 8, 2, 1],[5, 12, 11, 9, 6, 8, 7, 1, 10, 3, 0, 4, 2]⟩),
  (⟨4,32,12,0,1⟩,⟨555,[8, 7, 2, 6, 3, 4, 9, 10, 0, 1, 11, 5, 12],[8, 9, 2, 4, 5, 11, 3, 1, 0, 6, 7, 10, 12]⟩),
  (⟨4,64,12,0,1⟩,⟨588,[8, 3, 5, 11, 10, 2, 4, 12, 0, 9, 7, 1, 6],[8, 11, 5, 1, 6, 2, 12, 10, 0, 9, 4, 3, 7]⟩),
  (⟨3,32,4,0,1⟩,⟨453,[11, 4, 9, 2, 6, 1, 3, 0, 7, 5, 10, 12, 8],[7, 5, 3, 6, 1, 9, 4, 8, 12, 2, 10, 0, 11]⟩),
  (⟨3,128,4,0,1⟩,⟨633,[2, 3, 10, 5, 8, 7, 11, 0, 12, 9, 4, 1, 6],[7, 11, 0, 1, 10, 3, 12, 5, 4, 9, 2, 6, 8]⟩),
  (⟨2,16,0,0,1⟩,⟨784,[4, 12, 10, 1, 9, 6, 3, 2, 0, 8, 11, 7, 5],[8, 3, 7, 6, 0, 12, 5, 11, 9, 4, 2, 10, 1]⟩),
  (⟨2,128,0,0,1⟩,⟨804,[5, 4, 11, 6, 3, 12, 8, 7, 2, 0, 10, 1, 9],[9, 11, 8, 4, 1, 0, 3, 7, 6, 12, 10, 2, 5]⟩),
  (⟨7,0,252,0,2⟩,⟨26,[8, 9, 7, 6, 4, 5, 12, 13, 10, 2, 3, 11, 0, 1],[12, 13, 9, 10, 4, 5, 3, 2, 0, 1, 8, 11, 6, 7]⟩),
  (⟨6,0,252,0,2⟩,⟨26,[0, 1, 6, 7, 2, 3, 12, 13, 11, 4, 5, 10, 8, 9],[0, 1, 4, 5, 9, 10, 2, 3, 12, 13, 11, 8, 6, 7]⟩),
  (⟨5,0,252,0,2⟩,⟨21,[1, 11, 5, 3, 2, 7, 12, 13, 0, 4, 6, 8, 9, 10],[8, 0, 4, 3, 9, 2, 10, 5, 11, 12, 13, 1, 6, 7]⟩),
  (⟨4,0,252,0,2⟩,⟨21,[0, 11, 4, 2, 3, 7, 12, 13, 1, 5, 6, 9, 8, 10],[0, 8, 3, 4, 2, 9, 10, 5, 12, 11, 13, 1, 6, 7]⟩),
  (⟨3,0,252,0,2⟩,⟨21,[9, 10, 3, 5, 4, 6, 12, 13, 8, 2, 7, 0, 1, 11],[11, 12, 9, 2, 4, 3, 5, 10, 8, 0, 1, 13, 6, 7]⟩),
  (⟨2,0,252,0,2⟩,⟨21,[8, 10, 2, 4, 5, 6, 12, 13, 9, 3, 7, 1, 0, 11],[12, 11, 2, 9, 3, 4, 5, 10, 0, 8, 1, 13, 6, 7]⟩),
  (⟨12,192,252,1,1⟩,⟨881,[13, 2, 3, 4, 5, 6, 7, 12, 10, 11, 0, 1, 8, 9],[10, 11, 1, 2, 3, 4, 5, 6, 12, 13, 8, 9, 7, 0]⟩),
  (⟨12,160,252,1,1⟩,⟨664,[13, 0, 10, 12, 5, 7, 2, 4, 1, 9, 3, 6, 8, 11],[1, 8, 6, 10, 7, 4, 11, 5, 12, 9, 2, 13, 3, 0]⟩),
  (⟨12,144,252,1,1⟩,⟨664,[13, 1, 10, 12, 4, 7, 3, 5, 0, 8, 2, 6, 9, 11],[8, 1, 10, 6, 4, 7, 11, 5, 9, 12, 2, 13, 3, 0]⟩),
  (⟨12,72,252,1,1⟩,⟨661,[13, 8, 11, 12, 3, 6, 2, 4, 1, 9, 5, 7, 0, 10],[12, 8, 6, 4, 7, 10, 5, 11, 1, 9, 13, 2, 3, 0]⟩),
  (⟨12,40,252,1,1⟩,⟨875,[13, 2, 4, 6, 7, 3, 5, 12, 0, 8, 1, 9, 10, 11],[8, 10, 1, 5, 2, 6, 3, 4, 9, 11, 12, 13, 7, 0]⟩),
  (⟨12,24,252,1,1⟩,⟨669,[13, 1, 8, 12, 3, 4, 6, 7, 10, 11, 2, 5, 0, 9],[12, 1, 10, 4, 5, 11, 6, 7, 2, 13, 8, 9, 3, 0]⟩),
  (⟨12,68,252,1,1⟩,⟨661,[13, 9, 11, 12, 2, 6, 3, 5, 0, 8, 4, 7, 1, 10],[8, 12, 4, 6, 10, 7, 5, 11, 9, 1, 13, 2, 3, 0]⟩),
  (⟨12,36,252,1,1⟩,⟨669,[13, 0, 9, 12, 2, 5, 6, 7, 10, 11, 3, 4, 1, 8],[1, 12, 4, 10, 11, 5, 6, 7, 13, 2, 8, 9, 3, 0]⟩),
  (⟨12,20,252,1,1⟩,⟨875,[13, 3, 5, 6, 7, 2, 4, 12, 1, 9, 0, 8, 10, 11],[10, 8, 5, 1, 6, 2, 3, 4, 11, 9, 12, 13, 7, 0]⟩)]
def path6_73 : List (Audit64.Path (Codec64.parse key6_73).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_73 : Quick64.row (Codec64.parse key6_73).rows (cert6_73.map Prod.fst) path6_73 = true := by decide
theorem pass6_73 : test key6_73 keys7 cert6_73 = true := by decide +kernel
theorem row6_73 : ready key6_73 keys7 := bundle _ _ cert6_73 path6_73 audit6_73 pass6_73
def key6_392 : Key := [1, 1, 1, 0, 0, 6, 0, 7, 0, 8, 0, 7, 8, 9, 1, 10, 130, 131, 132, 1, 10, 130, 131, 132, 138, 0, 4, 5, 7, 1, 9]
def cert6_392 : List (Raw64.Move × Ticket) := [
  (⟨1,2052,1,0,0⟩,⟨56,[5, 1, 7, 2, 4, 8, 9, 0, 10, 11, 3, 6],[7, 1, 3, 10, 4, 0, 11, 2, 5, 6, 8, 9]⟩),
  (⟨0,2050,0,0,0⟩,⟨221,[7, 10, 1, 4, 6, 2, 5, 0, 3, 8, 9, 11],[7, 2, 5, 8, 3, 6, 4, 0, 9, 10, 1, 11]⟩),
  (⟨0,2052,0,0,0⟩,⟨601,[2, 7, 6, 3, 5, 4, 11, 10, 1, 8, 9, 0],[11, 8, 0, 3, 5, 4, 2, 1, 9, 10, 7, 6]⟩),
  (⟨2,2048,3,0,1⟩,⟨147,[4, 10, 11, 12, 7, 6, 0, 1, 8, 9, 2, 3, 5],[6, 7, 10, 11, 0, 12, 5, 4, 8, 9, 1, 2, 3]⟩),
  (⟨1,2048,1,0,1⟩,⟨924,[8, 9, 6, 11, 4, 7, 5, 12, 10, 1, 0, 2, 3],[10, 9, 11, 12, 4, 6, 2, 5, 0, 1, 8, 3, 7]⟩),
  (⟨1,4,1,0,1⟩,⟨780,[2, 12, 6, 5, 0, 7, 8, 9, 10, 4, 1, 3, 11],[4, 10, 0, 11, 9, 3, 2, 5, 6, 7, 8, 12, 1]⟩),
  (⟨0,2048,0,0,1⟩,⟨458,[3, 11, 5, 1, 4, 6, 12, 7, 0, 2, 8, 9, 10],[8, 3, 9, 0, 4, 2, 5, 7, 10, 11, 12, 1, 6]⟩),
  (⟨0,2,0,0,1⟩,⟨268,[0, 10, 7, 8, 9, 1, 3, 2, 4, 11, 12, 6, 5],[0, 5, 7, 6, 8, 12, 11, 2, 3, 4, 1, 9, 10]⟩),
  (⟨0,4,0,0,1⟩,⟨614,[12, 5, 4, 6, 7, 1, 0, 3, 11, 2, 10, 8, 9],[6, 5, 9, 7, 2, 1, 3, 4, 11, 12, 10, 8, 0]⟩),
  (⟨9,2048,263,0,1⟩,⟨570,[4, 2, 10, 8, 5, 0, 1, 3, 12, 9, 11, 6, 7],[5, 6, 1, 7, 0, 4, 11, 12, 3, 9, 2, 10, 8]⟩),
  (⟨8,2048,7,0,1⟩,⟨772,[9, 6, 0, 1, 8, 11, 3, 4, 7, 5, 10, 2, 12],[2, 3, 11, 6, 7, 9, 1, 8, 4, 0, 10, 5, 12]⟩),
  (⟨2,0,2823,0,2⟩,⟨213,[6, 7, 8, 9, 5, 0, 1, 12, 13, 11, 2, 4, 3, 10],[5, 6, 10, 12, 11, 4, 0, 1, 2, 3, 13, 9, 7, 8]⟩),
  (⟨1,0,2823,0,2⟩,⟨163,[6, 5, 2, 8, 9, 11, 4, 10, 12, 13, 7, 3, 1, 0],[13, 12, 2, 11, 6, 1, 0, 10, 3, 4, 7, 5, 8, 9]⟩),
  (⟨0,0,2823,0,2⟩,⟨163,[6, 5, 2, 8, 9, 11, 4, 10, 12, 13, 7, 3, 0, 1],[12, 13, 2, 11, 6, 1, 0, 10, 3, 4, 7, 5, 8, 9]⟩),
  (⟨12,2052,2823,1,1⟩,⟨932,[0, 1, 13, 11, 3, 8, 9, 10, 2, 5, 7, 4, 12, 6],[0, 1, 8, 4, 11, 9, 13, 10, 5, 6, 7, 3, 12, 2]⟩),
  (⟨12,516,2823,1,1⟩,⟨220,[3, 12, 2, 10, 4, 0, 1, 7, 9, 6, 13, 5, 8, 11],[5, 6, 2, 0, 4, 11, 9, 7, 12, 8, 3, 13, 1, 10]⟩),
  (⟨12,260,2823,1,1⟩,⟨220,[3, 12, 2, 10, 4, 0, 1, 7, 8, 6, 13, 5, 9, 11],[5, 6, 2, 0, 4, 11, 9, 7, 8, 12, 3, 13, 1, 10]⟩),
  (⟨12,2050,2823,1,1⟩,⟨700,[11, 6, 13, 5, 0, 3, 8, 9, 2, 12, 1, 4, 7, 10],[4, 10, 8, 5, 11, 3, 1, 12, 6, 7, 13, 0, 9, 2]⟩),
  (⟨12,2049,2823,1,1⟩,⟨700,[11, 6, 13, 5, 1, 3, 8, 9, 2, 12, 0, 4, 7, 10],[10, 4, 8, 5, 11, 3, 1, 12, 6, 7, 13, 0, 9, 2]⟩),
  (⟨11,0,2823,0,2⟩,⟨432,[11, 2, 3, 8, 9, 0, 1, 4, 5, 7, 12, 13, 10, 6],[5, 6, 1, 2, 7, 8, 13, 9, 3, 4, 12, 0, 10, 11]⟩),
  (⟨9,0,2823,0,2⟩,⟨882,[0, 1, 4, 5, 9, 11, 7, 3, 10, 2, 8, 6, 12, 13],[0, 1, 9, 7, 2, 3, 11, 6, 10, 4, 8, 5, 12, 13]⟩),
  (⟨8,0,2823,0,2⟩,⟨882,[0, 1, 4, 5, 8, 11, 7, 3, 10, 2, 9, 6, 12, 13],[0, 1, 9, 7, 2, 3, 11, 6, 4, 10, 8, 5, 12, 13]⟩)]
def path6_392 : List (Audit64.Path (Codec64.parse key6_392).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_392 : Quick64.row (Codec64.parse key6_392).rows (cert6_392.map Prod.fst) path6_392 = true := by decide
theorem pass6_392 : test key6_392 keys7 cert6_392 = true := by decide +kernel
theorem row6_392 : ready key6_392 keys7 := bundle _ _ cert6_392 path6_392 audit6_392 pass6_392
def key6_51 : Key := [0, 0, 1, 0, 0, 4, 7, 0, 4, 5, 1, 5, 1, 5, 8, 132, 1, 7, 132, 137, 1, 4, 132, 138, 0, 6, 7, 9]
def cert6_51 : List (Raw64.Move × Ticket) := [
  (⟨7,64,0,0,0⟩,⟨253,[1, 7, 3, 10, 0, 6, 4, 5, 2, 8, 9],[4, 0, 8, 2, 6, 7, 5, 1, 9, 10, 3]⟩),
  (⟨7,0,0,0,1⟩,⟨346,[3, 10, 6, 11, 9, 0, 2, 8, 1, 7, 4, 5],[5, 8, 6, 0, 10, 11, 2, 9, 7, 4, 1, 3]⟩)]
def path6_51 : List (Audit64.Path (Codec64.parse key6_51).rows) := [⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_51 : Quick64.row (Codec64.parse key6_51).rows (cert6_51.map Prod.fst) path6_51 = true := by decide
theorem pass6_51 : test key6_51 keys7 cert6_51 = true := by decide +kernel
theorem row6_51 : ready key6_51 keys7 := bundle _ _ cert6_51 path6_51 audit6_51 pass6_51
def key6_237 : Key := [0, 1, 1, 131, 0, 4, 0, 4, 5, 1, 1, 0, 5, 10, 0, 4, 6, 0, 9, 11, 12, 1, 7, 131, 132, 1, 7, 131, 132, 140, 1, 8, 131, 132, 140, 141]
def cert6_237 : List (Raw64.Move × Ticket) := [
  (⟨1,64,0,0,0⟩,⟨515,[1, 10, 11, 9, 6, 12, 2, 3, 0, 7, 5, 4, 8],[8, 0, 6, 7, 11, 10, 4, 9, 12, 3, 1, 2, 5]⟩),
  (⟨1,0,0,0,1⟩,⟨821,[6, 5, 13, 3, 1, 9, 4, 8, 2, 12, 7, 10, 11, 0],[13, 4, 8, 3, 6, 1, 0, 10, 7, 5, 11, 12, 9, 2]⟩)]
def path6_237 : List (Audit64.Path (Codec64.parse key6_237).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_237 : Quick64.row (Codec64.parse key6_237).rows (cert6_237.map Prod.fst) path6_237 = true := by decide
theorem pass6_237 : test key6_237 keys7 cert6_237 = true := by decide +kernel
theorem row6_237 : ready key6_237 keys7 := bundle _ _ cert6_237 path6_237 audit6_237 pass6_237
def key6_59 : Key := [0, 0, 1, 0, 4, 6, 0, 4, 7, 1, 132, 1, 132, 135, 0, 5, 6, 1, 8, 132, 135, 136, 1, 11, 1, 5, 132, 135, 136, 138, 1, 5, 132, 135, 136, 138, 140, 0, 4, 9, 10]
def cert6_59 : List (Raw64.Move × Ticket) := [
  (⟨2,512,0,0,0⟩,⟨522,[0, 5, 6, 3, 2, 10, 11, 7, 8, 12, 1, 9, 4],[0, 10, 4, 3, 12, 1, 2, 7, 8, 11, 5, 6, 9]⟩),
  (⟨2,0,0,0,1⟩,⟨225,[4, 12, 5, 6, 2, 1, 8, 0, 7, 9, 10, 11, 13, 3],[7, 5, 4, 13, 0, 2, 3, 8, 6, 9, 10, 11, 1, 12]⟩)]
def path6_59 : List (Audit64.Path (Codec64.parse key6_59).rows) := []
theorem audit6_59 : Quick64.row (Codec64.parse key6_59).rows (cert6_59.map Prod.fst) path6_59 = true := by decide
theorem pass6_59 : test key6_59 keys7 cert6_59 = true := by decide +kernel
theorem row6_59 : ready key6_59 keys7 := bundle _ _ cert6_59 path6_59 audit6_59 pass6_59
def key6_299 : Key := [1, 0, 0, 1, 6, 130, 0, 7, 1, 6, 130, 133, 0, 4, 1, 8, 0, 5, 6, 10, 1, 130, 133, 135, 0, 8, 10, 13, 1, 5, 130, 133, 135, 139, 1, 5, 130, 133, 135, 139, 141]
def cert6_299 : List (Raw64.Move × Ticket) := [
  (⟨3,128,0,0,0⟩,⟨680,[7, 8, 6, 10, 4, 3, 0, 5, 9, 11, 12, 2, 1],[6, 12, 11, 5, 4, 7, 2, 0, 1, 8, 3, 9, 10]⟩),
  (⟨3,0,0,0,1⟩,⟨634,[0, 4, 2, 9, 10, 13, 1, 5, 3, 6, 7, 8, 11, 12],[0, 6, 2, 8, 1, 7, 9, 10, 11, 3, 4, 12, 13, 5]⟩)]
def path6_299 : List (Audit64.Path (Codec64.parse key6_299).rows) := []
theorem audit6_299 : Quick64.row (Codec64.parse key6_299).rows (cert6_299.map Prod.fst) path6_299 = true := by decide
theorem pass6_299 : test key6_299 keys7 cert6_299 = true := by decide +kernel
theorem row6_299 : ready key6_299 keys7 := bundle _ _ cert6_299 path6_299 audit6_299 pass6_299
def key6_141 : Key := [0, 0, 4, 0, 4, 0, 4, 6, 1, 1, 134, 1, 7, 134, 135, 1, 6, 134, 135, 136, 1, 5, 134, 135, 136, 137, 1, 5, 134, 135, 136, 137, 138, 0, 10, 11, 0, 8, 9, 1, 14, 15, 134, 135, 136, 137, 138, 139]
def cert6_141 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨119,[3, 1, 12, 2, 11, 13, 10, 4, 5, 8, 9, 0, 7, 6],[11, 1, 3, 0, 7, 8, 13, 12, 9, 10, 6, 4, 2, 5]⟩)]
def path6_141 : List (Audit64.Path (Codec64.parse key6_141).rows) := []
theorem audit6_141 : Quick64.row (Codec64.parse key6_141).rows (cert6_141.map Prod.fst) path6_141 = true := by decide
theorem pass6_141 : test key6_141 keys7 cert6_141 = true := by decide +kernel
theorem row6_141 : ready key6_141 keys7 := bundle _ _ cert6_141 path6_141 audit6_141 pass6_141
end Joined64
