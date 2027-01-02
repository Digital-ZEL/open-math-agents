import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_279 : Key := [0, 1, 4, 1, 0, 4, 0, 4, 1, 1, 1, 0, 7, 9, 10, 0, 7, 11, 0, 6, 8, 13, 1, 8, 132, 135, 136]
def cert6_279 : List (Raw64.Move × Ticket) := [
  (⟨7,2048,102,0,1⟩,⟨708,[1, 8, 12, 3, 11, 2, 9, 4, 7, 10, 0, 5, 6],[10, 0, 5, 3, 7, 11, 12, 8, 1, 6, 9, 4, 2]⟩),
  (⟨5,64,6,0,1⟩,⟨128,[4, 3, 12, 8, 11, 10, 2, 9, 0, 7, 5, 6, 1],[8, 12, 6, 1, 0, 10, 11, 9, 3, 7, 5, 4, 2]⟩),
  (⟨2,32,2,0,1⟩,⟨788,[7, 5, 3, 2, 0, 11, 8, 9, 12, 1, 10, 4, 6],[4, 9, 3, 2, 11, 1, 12, 0, 6, 7, 10, 5, 8]⟩),
  (⟨2,64,2,0,1⟩,⟨788,[7, 6, 3, 2, 0, 11, 8, 9, 12, 1, 10, 4, 5],[4, 9, 3, 2, 11, 12, 1, 0, 6, 7, 10, 5, 8]⟩),
  (⟨1,4,0,0,1⟩,⟨63,[0, 8, 3, 2, 12, 4, 7, 10, 1, 9, 5, 6, 11],[0, 8, 3, 2, 5, 10, 11, 6, 1, 9, 7, 12, 4]⟩),
  (⟨1,128,0,0,1⟩,⟨39,[9, 0, 10, 8, 12, 4, 5, 6, 11, 7, 2, 3, 1],[1, 12, 10, 11, 5, 6, 7, 9, 3, 0, 2, 8, 4]⟩),
  (⟨12,194,2278,1,0⟩,⟨172,[0, 9, 2, 11, 8, 6, 4, 10, 1, 7, 5, 12, 3],[0, 8, 2, 12, 6, 10, 5, 9, 4, 1, 7, 3, 11]⟩),
  (⟨12,162,2278,1,0⟩,⟨172,[0, 9, 2, 11, 8, 5, 4, 10, 1, 7, 6, 12, 3],[0, 8, 2, 12, 6, 5, 10, 9, 4, 1, 7, 3, 11]⟩),
  (⟨7,0,2278,0,2⟩,⟨793,[12, 13, 3, 8, 5, 6, 0, 4, 10, 7, 9, 1, 2, 11],[6, 11, 12, 2, 7, 4, 5, 9, 3, 10, 8, 13, 0, 1]⟩),
  (⟨6,0,2278,0,2⟩,⟨364,[4, 10, 1, 7, 12, 13, 6, 5, 3, 0, 9, 8, 2, 11],[9, 2, 12, 8, 0, 7, 6, 3, 11, 10, 1, 13, 4, 5]⟩),
  (⟨5,0,2278,0,2⟩,⟨364,[4, 10, 1, 7, 12, 13, 5, 6, 3, 0, 9, 8, 2, 11],[9, 2, 12, 8, 0, 6, 7, 3, 11, 10, 1, 13, 4, 5]⟩),
  (⟨2,0,2278,0,2⟩,⟨335,[8, 3, 12, 13, 4, 7, 10, 5, 6, 0, 2, 11, 9, 1],[9, 13, 10, 1, 4, 7, 8, 5, 0, 12, 6, 11, 2, 3]⟩),
  (⟨1,0,2278,0,2⟩,⟨793,[12, 13, 3, 8, 5, 6, 9, 10, 4, 1, 0, 7, 11, 2],[10, 9, 13, 2, 8, 4, 5, 11, 3, 6, 7, 12, 0, 1]⟩),
  (⟨12,2176,2278,1,1⟩,⟨535,[0, 2, 11, 1, 10, 12, 7, 8, 5, 6, 13, 9, 4, 3],[0, 3, 1, 13, 12, 8, 9, 6, 7, 11, 4, 2, 5, 10]⟩),
  (⟨12,192,2278,1,1⟩,⟨770,[6, 12, 1, 9, 0, 2, 8, 10, 13, 7, 11, 3, 4, 5],[4, 2, 5, 11, 12, 13, 0, 9, 6, 3, 7, 10, 1, 8]⟩),
  (⟨12,160,2278,1,1⟩,⟨770,[5, 12, 1, 9, 0, 2, 8, 10, 13, 7, 11, 3, 4, 6],[4, 2, 5, 11, 12, 0, 13, 9, 6, 3, 7, 10, 1, 8]⟩),
  (⟨12,130,2278,1,1⟩,⟨837,[13, 5, 6, 0, 9, 4, 10, 3, 8, 2, 11, 12, 1, 7],[3, 12, 9, 7, 5, 1, 2, 13, 8, 4, 6, 10, 11, 0]⟩),
  (⟨12,66,2278,1,1⟩,⟨770,[6, 12, 7, 0, 9, 11, 8, 4, 13, 1, 2, 3, 10, 5],[3, 9, 10, 11, 7, 13, 0, 2, 6, 4, 12, 5, 1, 8]⟩),
  (⟨12,34,2278,1,1⟩,⟨770,[5, 12, 7, 0, 9, 11, 8, 4, 13, 1, 2, 3, 10, 6],[3, 9, 10, 11, 7, 0, 13, 2, 6, 4, 12, 5, 1, 8]⟩),
  (⟨12,6,2278,1,1⟩,⟨535,[9, 11, 2, 7, 4, 12, 1, 8, 5, 6, 13, 0, 10, 3],[11, 6, 2, 13, 4, 8, 9, 3, 7, 0, 12, 1, 5, 10]⟩),
  (⟨11,0,2278,0,2⟩,⟨335,[8, 3, 12, 13, 10, 1, 4, 5, 6, 9, 11, 2, 0, 7],[12, 5, 11, 1, 6, 7, 8, 13, 0, 9, 4, 10, 2, 3]⟩)]
def path6_279 : List (Audit64.Path (Codec64.parse key6_279).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_279 : Quick64.row (Codec64.parse key6_279).rows (cert6_279.map Prod.fst) path6_279 = true := by decide
theorem pass6_279 : test key6_279 keys7 cert6_279 = true := by decide +kernel
theorem row6_279 : ready key6_279 keys7 := bundle _ _ cert6_279 path6_279 audit6_279 pass6_279
def key6_70 : Key := [0, 0, 1, 1, 132, 0, 1, 4, 5, 1, 5, 1, 1, 8, 132, 133, 1, 8, 132, 133, 138, 0, 4, 11, 0, 4, 6, 7, 0, 5, 8, 14]
def cert6_70 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨734,[9, 11, 2, 3, 0, 10, 12, 1, 7, 4, 8, 6, 5],[4, 7, 2, 3, 9, 12, 11, 8, 10, 0, 5, 1, 6]⟩),
  (⟨5,512,0,0,0⟩,⟨734,[8, 11, 2, 3, 0, 10, 12, 1, 7, 4, 9, 6, 5],[4, 7, 2, 3, 9, 12, 11, 8, 0, 10, 5, 1, 6]⟩),
  (⟨5,64,0,0,0⟩,⟨82,[0, 12, 1, 5, 7, 10, 4, 11, 6, 2, 3, 8, 9],[0, 2, 9, 10, 6, 3, 8, 4, 11, 12, 5, 7, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨599,[7, 0, 12, 10, 6, 13, 1, 5, 4, 11, 2, 3, 8, 9],[1, 6, 10, 11, 8, 7, 4, 0, 12, 13, 3, 9, 2, 5]⟩)]
def path6_70 : List (Audit64.Path (Codec64.parse key6_70).rows) := [⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_70 : Quick64.row (Codec64.parse key6_70).rows (cert6_70.map Prod.fst) path6_70 = true := by decide
theorem pass6_70 : test key6_70 keys7 cert6_70 = true := by decide +kernel
theorem row6_70 : ready key6_70 keys7 := bundle _ _ cert6_70 path6_70 audit6_70 pass6_70
def key6_154 : Key := [0, 0, 4, 0, 4, 5, 1, 5, 1, 4, 133, 1, 1, 133, 134, 1, 133, 134, 136, 1, 0, 6, 10, 11, 0, 9, 0, 9, 12, 14, 1, 14, 133, 134, 135, 136, 137]
def cert6_154 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨791,[7, 8, 0, 1, 11, 10, 12, 2, 9, 5, 6, 3, 4],[2, 3, 7, 11, 12, 9, 10, 0, 1, 8, 5, 4, 6]⟩),
  (⟨5,128,0,0,0⟩,⟨791,[6, 8, 0, 1, 11, 10, 12, 2, 9, 5, 7, 3, 4],[2, 3, 7, 11, 12, 9, 0, 10, 1, 8, 5, 4, 6]⟩),
  (⟨5,16,0,0,0⟩,⟨212,[9, 10, 6, 7, 0, 12, 8, 3, 5, 1, 11, 4, 2],[4, 9, 12, 7, 11, 8, 2, 3, 6, 0, 1, 10, 5]⟩),
  (⟨5,8,0,0,0⟩,⟨212,[9, 10, 6, 7, 1, 12, 8, 4, 5, 0, 11, 3, 2],[9, 4, 12, 11, 7, 8, 2, 3, 6, 0, 1, 10, 5]⟩),
  (⟨5,0,0,0,1⟩,⟨553,[2, 12, 3, 4, 6, 7, 5, 11, 9, 0, 1, 8, 13, 10],[9, 10, 0, 2, 3, 6, 4, 5, 11, 8, 13, 7, 1, 12]⟩)]
def path6_154 : List (Audit64.Path (Codec64.parse key6_154).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_154 : Quick64.row (Codec64.parse key6_154).rows (cert6_154.map Prod.fst) path6_154 = true := by decide
theorem pass6_154 : test key6_154 keys7 cert6_154 = true := by decide +kernel
theorem row6_154 : ready key6_154 keys7 := bundle _ _ cert6_154 path6_154 audit6_154 pass6_154
def key6_36 : Key := [0, 0, 0, 5, 0, 4, 0, 4, 1, 5, 1, 6, 135, 0, 5, 6, 8, 1, 4, 8, 1, 7, 135, 136, 1, 7, 135, 136, 139]
def cert6_36 : List (Raw64.Move × Ticket) := [
  (⟨8,64,0,0,0⟩,⟨651,[5, 4, 8, 3, 9, 10, 1, 2, 6, 0, 7],[9, 6, 7, 3, 1, 0, 8, 10, 2, 4, 5]⟩),
  (⟨8,32,0,0,0⟩,⟨651,[6, 4, 8, 3, 9, 10, 2, 1, 5, 0, 7],[9, 7, 6, 3, 1, 8, 0, 10, 2, 4, 5]⟩),
  (⟨8,0,0,0,1⟩,⟨318,[7, 4, 8, 9, 10, 0, 3, 1, 2, 11, 5, 6],[5, 7, 8, 6, 1, 10, 11, 0, 2, 3, 4, 9]⟩)]
def path6_36 : List (Audit64.Path (Codec64.parse key6_36).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_36 : Quick64.row (Codec64.parse key6_36).rows (cert6_36.map Prod.fst) path6_36 = true := by decide
theorem pass6_36 : test key6_36 keys7 cert6_36 = true := by decide +kernel
theorem row6_36 : ready key6_36 keys7 := bundle _ _ cert6_36 path6_36 audit6_36 pass6_36
def key6_219 : Key := [0, 1, 1, 0, 4, 1, 7, 0, 4, 0, 4, 9, 0, 7, 8, 0, 5, 6, 11, 1, 9, 1, 10, 139]
def cert6_219 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨592,[10, 5, 8, 3, 4, 6, 1, 2, 9, 0, 7],[9, 6, 7, 3, 4, 1, 5, 10, 2, 8, 0]⟩),
  (⟨4,1024,0,0,0⟩,⟨592,[9, 6, 8, 3, 4, 5, 1, 2, 10, 0, 7],[9, 6, 7, 3, 4, 5, 1, 10, 2, 0, 8]⟩),
  (⟨4,0,0,0,1⟩,⟨331,[7, 8, 11, 4, 9, 10, 3, 0, 1, 2, 5, 6],[7, 8, 9, 6, 3, 10, 11, 0, 1, 4, 5, 2]⟩)]
def path6_219 : List (Audit64.Path (Codec64.parse key6_219).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_219 : Quick64.row (Codec64.parse key6_219).rows (cert6_219.map Prod.fst) path6_219 = true := by decide
theorem pass6_219 : test key6_219 keys7 cert6_219 = true := by decide +kernel
theorem row6_219 : ready key6_219 keys7 := bundle _ _ cert6_219 path6_219 audit6_219 pass6_219
def key6_401 : Key := [1, 1, 1, 1, 1, 133, 0, 0, 9, 0, 7, 8, 0, 9, 10, 11, 0, 4, 6, 9, 0, 4, 5, 10]
def cert6_401 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨630,[2, 8, 10, 1, 0, 9, 6, 5, 7, 3, 4],[4, 3, 0, 9, 10, 7, 6, 8, 1, 5, 2]⟩),
  (⟨0,4,0,0,0⟩,⟨630,[1, 8, 9, 2, 0, 10, 5, 6, 7, 3, 4],[4, 0, 3, 9, 10, 6, 7, 8, 1, 2, 5]⟩),
  (⟨0,8,0,0,0⟩,⟨104,[7, 5, 6, 1, 2, 3, 0, 8, 9, 10, 4],[6, 3, 4, 5, 10, 1, 2, 0, 7, 8, 9]⟩),
  (⟨0,16,0,0,0⟩,⟨104,[7, 5, 6, 1, 2, 4, 0, 8, 9, 10, 3],[6, 3, 4, 10, 5, 1, 2, 0, 7, 8, 9]⟩),
  (⟨0,0,0,0,1⟩,⟨288,[5, 6, 9, 10, 1, 2, 3, 4, 8, 11, 0, 7],[10, 4, 5, 6, 7, 0, 1, 11, 8, 2, 3, 9]⟩)]
def path6_401 : List (Audit64.Path (Codec64.parse key6_401).rows) := []
theorem audit6_401 : Quick64.row (Codec64.parse key6_401).rows (cert6_401.map Prod.fst) path6_401 = true := by decide
theorem pass6_401 : test key6_401 keys7 cert6_401 = true := by decide +kernel
theorem row6_401 : ready key6_401 keys7 := bundle _ _ cert6_401 path6_401 audit6_401 pass6_401
def key6_160 : Key := [0, 0, 4, 0, 5, 0, 4, 5, 1, 7, 1, 6, 1, 4, 0, 10, 1, 134, 135, 136, 1, 11, 0, 6, 11, 12]
def cert6_160 : List (Raw64.Move × Ticket) := [
  (⟨6,32,0,0,0⟩,⟨638,[9, 0, 7, 2, 3, 5, 10, 6, 1, 8, 4],[1, 8, 3, 4, 10, 5, 7, 2, 9, 0, 6]⟩),
  (⟨6,0,0,0,1⟩,⟨58,[3, 7, 0, 9, 5, 8, 10, 11, 1, 6, 2, 4],[2, 8, 10, 0, 11, 4, 9, 1, 5, 3, 6, 7]⟩)]
def path6_160 : List (Audit64.Path (Codec64.parse key6_160).rows) := [⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_160 : Quick64.row (Codec64.parse key6_160).rows (cert6_160.map Prod.fst) path6_160 = true := by decide
theorem pass6_160 : test key6_160 keys7 cert6_160 = true := by decide +kernel
theorem row6_160 : ready key6_160 keys7 := bundle _ _ cert6_160 path6_160 audit6_160 pass6_160
def key6_383 : Key := [1, 1, 0, 4, 5, 0, 0, 6, 7, 0, 5, 0, 4, 9, 1, 7, 0, 7, 9, 10, 1, 8, 137]
def cert6_383 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨413,[2, 10, 5, 6, 8, 9, 4, 7, 3, 0, 1],[9, 10, 0, 8, 6, 2, 3, 7, 4, 5, 1]⟩)]
def path6_383 : List (Audit64.Path (Codec64.parse key6_383).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_383 : Quick64.row (Codec64.parse key6_383).rows (cert6_383.map Prod.fst) path6_383 = true := by decide
theorem pass6_383 : test key6_383 keys7 cert6_383 = true := by decide +kernel
theorem row6_383 : ready key6_383 keys7 := bundle _ _ cert6_383 path6_383 audit6_383 pass6_383
def key6_165 : Key := [0, 0, 4, 1, 0, 0, 7, 0, 4, 5, 1, 7, 132, 1, 7, 132, 136, 0, 6, 8, 9, 1, 4, 1, 5, 8, 136, 137]
def cert6_165 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨387,[5, 8, 2, 3, 4, 10, 6, 7, 9, 1, 11, 0],[11, 9, 2, 3, 4, 0, 6, 7, 1, 8, 5, 10]⟩)]
def path6_165 : List (Audit64.Path (Codec64.parse key6_165).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_165 : Quick64.row (Codec64.parse key6_165).rows (cert6_165.map Prod.fst) path6_165 = true := by decide
theorem pass6_165 : test key6_165 keys7 cert6_165 = true := by decide +kernel
theorem row6_165 : ready key6_165 keys7 := bundle _ _ cert6_165 path6_165 audit6_165 pass6_165
def key6_406 : Key := [1, 1, 1, 130, 0, 0, 1, 1, 8, 130, 132, 1, 8, 130, 132, 136, 1, 7, 130, 132, 136, 137, 0, 8, 0, 4, 9, 13, 0, 5, 7, 13, 0, 4, 6, 7]
def cert6_406 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨918,[6, 7, 3, 2, 12, 10, 9, 0, 5, 11, 8, 1, 4],[7, 11, 3, 2, 12, 8, 0, 1, 10, 6, 5, 9, 4]⟩),
  (⟨0,32,0,0,0⟩,⟨572,[10, 5, 9, 3, 8, 4, 11, 1, 6, 7, 12, 2, 0],[12, 7, 11, 3, 5, 1, 8, 9, 4, 2, 0, 6, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨84,[4, 3, 11, 9, 2, 1, 13, 0, 8, 12, 6, 7, 10, 5],[7, 5, 4, 1, 0, 13, 10, 11, 8, 3, 12, 2, 9, 6]⟩)]
def path6_406 : List (Audit64.Path (Codec64.parse key6_406).rows) := []
theorem audit6_406 : Quick64.row (Codec64.parse key6_406).rows (cert6_406.map Prod.fst) path6_406 = true := by decide
theorem pass6_406 : test key6_406 keys7 cert6_406 = true := by decide +kernel
theorem row6_406 : ready key6_406 keys7 := bundle _ _ cert6_406 path6_406 audit6_406 pass6_406
def key6_267 : Key := [0, 1, 4, 0, 0, 4, 0, 4, 6, 1, 6, 131, 1, 6, 131, 135, 1, 8, 131, 135, 136, 0, 7, 1, 12, 135, 136, 0, 5, 12, 13, 1, 7, 131, 135, 136, 137, 139]
def cert6_267 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨61,[1, 8, 10, 3, 12, 0, 2, 5, 6, 7, 11, 4, 9],[5, 0, 6, 3, 11, 7, 8, 9, 1, 12, 2, 10, 4]⟩)]
def path6_267 : List (Audit64.Path (Codec64.parse key6_267).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_267 : Quick64.row (Codec64.parse key6_267).rows (cert6_267.map Prod.fst) path6_267 = true := by decide
theorem pass6_267 : test key6_267 keys7 cert6_267 = true := by decide +kernel
theorem row6_267 : ready key6_267 keys7 := bundle _ _ cert6_267 path6_267 audit6_267 pass6_267
def key6_85 : Key := [0, 0, 1, 4, 1, 4, 132, 1, 5, 132, 133, 1, 5, 132, 133, 134, 1, 132, 133, 134, 135, 1, 132, 133, 134, 135, 136, 1, 132, 133, 134, 135, 136, 137, 0, 10, 0, 10, 11, 12, 0, 4, 11, 13, 0, 5, 12, 13]
def cert6_85 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨27,[6, 11, 12, 13, 0, 1, 2, 3, 4, 5, 10, 7, 8, 9],[4, 5, 6, 7, 8, 9, 0, 11, 12, 13, 10, 1, 2, 3]⟩)]
def path6_85 : List (Audit64.Path (Codec64.parse key6_85).rows) := []
theorem audit6_85 : Quick64.row (Codec64.parse key6_85).rows (cert6_85.map Prod.fst) path6_85 = true := by decide
theorem pass6_85 : test key6_85 keys7 cert6_85 = true := by decide +kernel
theorem row6_85 : ready key6_85 keys7 := bundle _ _ cert6_85 path6_85 audit6_85 pass6_85
end Joined64
