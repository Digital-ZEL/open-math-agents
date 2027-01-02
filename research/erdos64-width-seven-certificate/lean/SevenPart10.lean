import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_394 : Key := [1, 1, 1, 0, 1, 7, 0, 4, 1, 132, 134, 1, 136, 0, 9, 10, 0, 6, 7, 12, 0, 5, 9, 0, 7, 11, 14]
def cert6_394 : List (Raw64.Move × Ticket) := [
  (⟨1,20,1,0,0⟩,⟨429,[9, 6, 11, 4, 3, 8, 1, 10, 7, 0, 2, 5],[9, 6, 10, 4, 3, 11, 1, 8, 5, 0, 7, 2]⟩),
  (⟨1,68,1,0,0⟩,⟨410,[3, 7, 5, 10, 11, 6, 4, 8, 2, 9, 1, 0],[11, 10, 8, 0, 6, 2, 5, 1, 7, 9, 3, 4]⟩),
  (⟨0,20,0,0,0⟩,⟨812,[7, 1, 11, 2, 5, 4, 6, 0, 10, 8, 3, 9],[7, 1, 3, 10, 5, 4, 6, 0, 9, 11, 8, 2]⟩),
  (⟨0,144,0,0,0⟩,⟨209,[3, 8, 4, 2, 0, 9, 6, 10, 7, 1, 5, 11],[4, 9, 3, 0, 2, 10, 6, 8, 1, 5, 7, 11]⟩),
  (⟨2,128,3,0,1⟩,⟨724,[12, 3, 4, 7, 0, 6, 10, 11, 5, 9, 2, 8, 1],[4, 12, 10, 1, 2, 8, 5, 3, 11, 9, 6, 7, 0]⟩),
  (⟨1,4,1,0,1⟩,⟨854,[12, 0, 7, 4, 6, 10, 1, 2, 9, 3, 8, 5, 11],[1, 6, 7, 9, 3, 11, 4, 2, 10, 8, 5, 12, 0]⟩),
  (⟨1,16,1,0,1⟩,⟨400,[1, 7, 9, 5, 12, 2, 3, 10, 0, 4, 6, 11, 8],[8, 0, 5, 6, 9, 3, 10, 1, 12, 2, 7, 11, 4]⟩),
  (⟨1,64,1,0,1⟩,⟨690,[6, 5, 10, 4, 11, 2, 9, 3, 0, 1, 7, 12, 8],[8, 9, 5, 7, 3, 1, 0, 10, 12, 6, 2, 4, 11]⟩),
  (⟨0,4,0,0,1⟩,⟨101,[11, 0, 5, 1, 8, 7, 6, 10, 12, 2, 3, 4, 9],[1, 3, 9, 10, 11, 2, 6, 5, 4, 12, 7, 0, 8]⟩),
  (⟨0,16,0,0,1⟩,⟨591,[2, 3, 10, 0, 5, 1, 6, 7, 12, 8, 11, 9, 4],[3, 5, 0, 1, 12, 4, 6, 7, 9, 11, 2, 10, 8]⟩),
  (⟨0,128,0,0,1⟩,⟨705,[1, 3, 6, 11, 0, 2, 9, 10, 8, 7, 5, 12, 4],[4, 0, 5, 1, 12, 10, 2, 9, 8, 6, 7, 3, 11]⟩),
  (⟨7,0,215,0,2⟩,⟨22,[5, 9, 7, 6, 1, 4, 12, 13, 11, 0, 2, 8, 3, 10],[9, 4, 10, 12, 5, 0, 3, 2, 11, 1, 13, 8, 6, 7]⟩),
  (⟨6,0,215,0,2⟩,⟨25,[3, 10, 6, 7, 0, 2, 12, 13, 8, 1, 4, 11, 5, 9],[4, 9, 5, 0, 10, 12, 2, 3, 8, 13, 1, 11, 6, 7]⟩),
  (⟨4,0,215,0,2⟩,⟨23,[8, 10, 4, 0, 2, 7, 12, 13, 3, 1, 6, 5, 9, 11],[3, 9, 4, 8, 2, 11, 10, 5, 0, 12, 1, 13, 6, 7]⟩),
  (⟨2,0,215,0,2⟩,⟨21,[5, 11, 2, 1, 4, 6, 12, 13, 9, 0, 7, 10, 3, 8],[9, 3, 2, 12, 4, 0, 5, 10, 13, 8, 11, 1, 6, 7]⟩),
  (⟨1,0,215,0,2⟩,⟨21,[3, 8, 1, 2, 0, 7, 12, 13, 10, 4, 6, 9, 5, 11],[4, 2, 3, 0, 9, 12, 10, 5, 1, 11, 8, 13, 6, 7]⟩),
  (⟨0,0,215,0,2⟩,⟨20,[9, 11, 0, 4, 1, 6, 12, 13, 5, 2, 7, 3, 8, 10],[2, 4, 9, 11, 3, 8, 5, 10, 12, 0, 13, 1, 6, 7]⟩),
  (⟨12,192,215,1,1⟩,⟨869,[13, 0, 1, 2, 4, 6, 7, 12, 8, 11, 3, 5, 9, 10],[1, 2, 3, 10, 4, 11, 5, 6, 8, 12, 13, 9, 7, 0]⟩),
  (⟨12,144,215,1,1⟩,⟨661,[13, 3, 11, 12, 4, 7, 1, 2, 9, 10, 0, 6, 5, 8],[10, 6, 7, 1, 4, 12, 11, 5, 13, 8, 9, 2, 3, 0]⟩),
  (⟨12,68,215,1,1⟩,⟨673,[13, 8, 9, 12, 2, 6, 0, 4, 3, 5, 1, 7, 10, 11],[6, 10, 4, 8, 7, 9, 5, 11, 1, 2, 12, 13, 3, 0]⟩),
  (⟨12,20,215,1,1⟩,⟨670,[13, 3, 9, 12, 2, 4, 6, 7, 8, 11, 0, 1, 5, 10],[10, 11, 4, 1, 5, 12, 6, 7, 8, 2, 13, 9, 3, 0]⟩),
  (⟨12,130,215,1,1⟩,⟨666,[13, 10, 11, 12, 1, 7, 0, 4, 3, 5, 2, 6, 8, 9],[6, 4, 10, 8, 7, 9, 11, 5, 12, 13, 1, 2, 3, 0]⟩),
  (⟨12,6,215,1,1⟩,⟨874,[13, 0, 4, 6, 7, 1, 2, 12, 9, 10, 3, 5, 8, 11],[1, 5, 6, 10, 2, 11, 3, 4, 12, 8, 9, 13, 7, 0]⟩),
  (⟨12,65,215,1,1⟩,⟨664,[13, 5, 8, 12, 0, 6, 1, 2, 9, 10, 4, 7, 3, 11],[4, 6, 7, 12, 10, 1, 5, 11, 2, 8, 9, 13, 3, 0]⟩),
  (⟨12,17,215,1,1⟩,⟨878,[13, 1, 2, 6, 7, 0, 4, 12, 3, 5, 8, 9, 10, 11],[5, 1, 2, 8, 6, 9, 3, 4, 10, 11, 12, 13, 7, 0]⟩),
  (⟨12,3,215,1,1⟩,⟨658,[13, 5, 10, 12, 0, 1, 6, 7, 8, 11, 2, 4, 3, 9],[4, 5, 10, 12, 11, 1, 6, 7, 8, 13, 2, 9, 3, 0]⟩)]
def path6_394 : List (Audit64.Path (Codec64.parse key6_394).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_394 : Quick64.row (Codec64.parse key6_394).rows (cert6_394.map Prod.fst) path6_394 = true := by decide
theorem pass6_394 : test key6_394 keys7 cert6_394 = true := by decide +kernel
theorem row6_394 : ready key6_394 keys7 := bundle _ _ cert6_394 path6_394 audit6_394 pass6_394
def key6_221 : Key := [0, 1, 1, 0, 6, 1, 4, 0, 4, 1, 4, 1, 132, 0, 9, 1, 12, 132, 137, 1, 12, 132, 137, 139, 0, 5, 7, 8, 0, 7, 9, 11]
def cert6_221 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨15,[8, 4, 12, 2, 9, 10, 11, 6, 7, 0, 3, 5, 1],[9, 12, 3, 10, 1, 11, 7, 8, 0, 4, 5, 6, 2]⟩),
  (⟨4,1024,0,0,0⟩,⟨15,[8, 4, 12, 2, 10, 9, 11, 6, 7, 0, 3, 5, 1],[9, 12, 3, 10, 1, 11, 7, 8, 0, 5, 4, 6, 2]⟩),
  (⟨4,64,0,0,0⟩,⟨486,[12, 2, 6, 5, 8, 1, 11, 4, 3, 0, 9, 10, 7],[9, 5, 1, 8, 7, 3, 2, 12, 4, 10, 11, 6, 0]⟩),
  (⟨4,128,0,0,0⟩,⟨718,[1, 5, 9, 10, 0, 6, 12, 2, 7, 4, 8, 11, 3],[4, 0, 7, 12, 9, 1, 5, 8, 10, 2, 3, 11, 6]⟩),
  (⟨4,2,0,0,0⟩,⟨817,[1, 7, 12, 0, 9, 10, 4, 11, 2, 6, 5, 3, 8],[3, 0, 8, 11, 6, 10, 9, 1, 12, 4, 5, 7, 2]⟩),
  (⟨4,0,0,0,1⟩,⟨739,[2, 5, 7, 13, 4, 11, 8, 0, 1, 9, 10, 3, 6, 12],[7, 8, 0, 11, 4, 1, 12, 2, 6, 9, 10, 5, 13, 3]⟩)]
def path6_221 : List (Audit64.Path (Codec64.parse key6_221).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_221 : Quick64.row (Codec64.parse key6_221).rows (cert6_221.map Prod.fst) path6_221 = true := by decide
theorem pass6_221 : test key6_221 keys7 cert6_221 = true := by decide +kernel
theorem row6_221 : ready key6_221 keys7 := bundle _ _ cert6_221 path6_221 audit6_221 pass6_221
def key6_249 : Key := [0, 1, 1, 131, 1, 0, 7, 1, 131, 132, 1, 131, 132, 135, 0, 7, 8, 1, 4, 11, 131, 132, 135, 136, 0, 4, 8, 0, 4, 9, 10, 0, 5, 6, 13]
def cert6_249 : List (Raw64.Move × Ticket) := [
  (⟨3,32,0,0,0⟩,⟨733,[6, 11, 1, 2, 3, 9, 5, 8, 0, 7, 4, 10],[8, 2, 3, 4, 10, 6, 0, 9, 7, 5, 11, 1]⟩),
  (⟨3,64,0,0,0⟩,⟨733,[5, 11, 1, 2, 3, 9, 6, 8, 0, 7, 4, 10],[8, 2, 3, 4, 10, 0, 6, 9, 7, 5, 11, 1]⟩),
  (⟨3,0,0,0,1⟩,⟨590,[7, 8, 1, 2, 0, 4, 9, 12, 10, 3, 5, 6, 11],[4, 2, 3, 9, 5, 10, 11, 0, 1, 6, 8, 12, 7]⟩)]
def path6_249 : List (Audit64.Path (Codec64.parse key6_249).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_249 : Quick64.row (Codec64.parse key6_249).rows (cert6_249.map Prod.fst) path6_249 = true := by decide
theorem pass6_249 : test key6_249 keys7 cert6_249 = true := by decide +kernel
theorem row6_249 : ready key6_249 keys7 := bundle _ _ cert6_249 path6_249 audit6_249 pass6_249
def key6_44 : Key := [0, 0, 0, 5, 1, 1, 4, 0, 4, 8, 0, 4, 5, 6, 0, 7, 9, 1, 11, 133, 1, 6, 133, 1, 5, 133]
def cert6_44 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨445,[5, 9, 7, 0, 8, 10, 1, 6, 4, 2, 3],[3, 6, 9, 10, 8, 0, 7, 2, 4, 1, 5]⟩),
  (⟨4,1024,0,0,0⟩,⟨445,[5, 10, 7, 0, 8, 9, 2, 6, 4, 1, 3],[3, 9, 6, 10, 8, 0, 7, 2, 4, 5, 1]⟩),
  (⟨4,0,0,0,1⟩,⟨474,[6, 11, 8, 5, 7, 9, 10, 3, 4, 1, 2, 0],[11, 9, 10, 7, 8, 3, 0, 4, 2, 5, 6, 1]⟩)]
def path6_44 : List (Audit64.Path (Codec64.parse key6_44).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_44 : Quick64.row (Codec64.parse key6_44).rows (cert6_44.map Prod.fst) path6_44 = true := by decide
theorem pass6_44 : test key6_44 keys7 cert6_44 = true := by decide +kernel
theorem row6_44 : ready key6_44 keys7 := bundle _ _ cert6_44 path6_44 audit6_44 pass6_44
def key6_296 : Key := [1, 0, 0, 0, 6, 0, 6, 1, 5, 130, 0, 5, 7, 0, 4, 5, 10, 1, 8, 135, 1, 8, 135, 1, 6, 7]
def cert6_296 : List (Raw64.Move × Ticket) := [
  (⟨10,32,0,0,0⟩,⟨456,[6, 5, 1, 4, 2, 8, 9, 10, 0, 3, 7],[8, 2, 4, 9, 3, 1, 0, 10, 5, 6, 7]⟩),
  (⟨10,1,0,0,0⟩,⟨47,[10, 1, 3, 6, 5, 0, 4, 8, 9, 7, 2],[5, 1, 10, 2, 6, 4, 3, 9, 7, 8, 0]⟩),
  (⟨10,0,0,0,1⟩,⟨797,[8, 9, 10, 0, 2, 5, 7, 4, 6, 1, 11, 3],[3, 9, 4, 11, 7, 5, 8, 6, 0, 1, 2, 10]⟩)]
def path6_296 : List (Audit64.Path (Codec64.parse key6_296).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_296 : Quick64.row (Codec64.parse key6_296).rows (cert6_296.map Prod.fst) path6_296 = true := by decide
theorem pass6_296 : test key6_296 keys7 cert6_296 = true := by decide +kernel
theorem row6_296 : ready key6_296 keys7 := bundle _ _ cert6_296 path6_296 audit6_296 pass6_296
def key6_2 : Key := [0, 0, 0, 0, 4, 6, 0, 5, 6, 0, 4, 8, 1, 7, 1, 5, 1, 5, 137, 1, 4, 9, 1, 6, 137, 138, 139]
def cert6_2 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨435,[1, 6, 4, 9, 0, 3, 10, 7, 8, 2, 11, 5],[4, 0, 9, 5, 2, 11, 1, 7, 8, 3, 6, 10]⟩)]
def path6_2 : List (Audit64.Path (Codec64.parse key6_2).rows) := [⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_2 : Quick64.row (Codec64.parse key6_2).rows (cert6_2.map Prod.fst) path6_2 = true := by decide
theorem pass6_2 : test key6_2 keys7 cert6_2 = true := by decide +kernel
theorem row6_2 : ready key6_2 keys7 := bundle _ _ cert6_2 path6_2 audit6_2 pass6_2
def key6_216 : Key := [0, 1, 1, 0, 4, 0, 4, 1, 8, 1, 0, 9, 10, 1, 8, 135, 1, 4, 135, 138, 0, 7, 11, 1, 7, 135, 138, 139, 0, 5, 6, 14]
def cert6_216 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨496,[4, 1, 2, 6, 8, 7, 9, 12, 0, 3, 11, 10, 5],[8, 1, 2, 9, 0, 12, 3, 5, 4, 6, 11, 10, 7]⟩),
  (⟨5,4,0,0,0⟩,⟨833,[9, 1, 11, 8, 10, 2, 5, 3, 7, 0, 6, 4, 12],[9, 1, 5, 7, 11, 6, 10, 8, 3, 0, 4, 2, 12]⟩),
  (⟨5,2,0,0,0⟩,⟨833,[9, 2, 11, 8, 10, 1, 5, 3, 7, 0, 6, 4, 12],[9, 5, 1, 7, 11, 6, 10, 8, 3, 0, 4, 2, 12]⟩),
  (⟨5,0,0,0,1⟩,⟨149,[5, 10, 8, 6, 12, 0, 3, 1, 2, 9, 4, 7, 13, 11],[5, 7, 8, 6, 10, 0, 3, 11, 2, 9, 1, 13, 4, 12]⟩)]
def path6_216 : List (Audit64.Path (Codec64.parse key6_216).rows) := []
theorem audit6_216 : Quick64.row (Codec64.parse key6_216).rows (cert6_216.map Prod.fst) path6_216 = true := by decide
theorem pass6_216 : test key6_216 keys7 cert6_216 = true := by decide +kernel
theorem row6_216 : ready key6_216 keys7 := bundle _ _ cert6_216 path6_216 audit6_216 pass6_216
def key6_31 : Key := [0, 0, 0, 4, 5, 0, 5, 0, 5, 1, 6, 1, 8, 135, 1, 7, 136, 1, 0, 4, 8, 12, 1, 4, 7, 136, 137]
def cert6_31 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨696,[5, 9, 11, 3, 0, 10, 7, 4, 1, 6, 2, 8],[4, 8, 10, 3, 7, 0, 9, 6, 11, 1, 5, 2]⟩)]
def path6_31 : List (Audit64.Path (Codec64.parse key6_31).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_31 : Quick64.row (Codec64.parse key6_31).rows (cert6_31.map Prod.fst) path6_31 = true := by decide
theorem pass6_31 : test key6_31 keys7 cert6_31 = true := by decide +kernel
theorem row6_31 : ready key6_31 keys7 := bundle _ _ cert6_31 path6_31 audit6_31 pass6_31
def key6_209 : Key := [0, 1, 0, 5, 0, 4, 0, 7, 1, 8, 1, 7, 135, 0, 6, 8, 1, 4, 11, 135, 1, 135, 138, 0, 4, 6, 13]
def cert6_209 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨492,[3, 1, 9, 2, 8, 5, 11, 4, 7, 6, 0, 10],[10, 1, 3, 0, 7, 5, 9, 8, 4, 2, 11, 6]⟩)]
def path6_209 : List (Audit64.Path (Codec64.parse key6_209).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_209 : Quick64.row (Codec64.parse key6_209).rows (cert6_209.map Prod.fst) path6_209 = true := by decide
theorem pass6_209 : test key6_209 keys7 cert6_209 = true := by decide +kernel
theorem row6_209 : ready key6_209 keys7 := bundle _ _ cert6_209 path6_209 audit6_209 pass6_209
def key6_23 : Key := [0, 0, 0, 4, 1, 5, 1, 1, 6, 133, 0, 5, 6, 0, 8, 10, 1, 4, 133, 134, 135, 1, 4, 133, 134, 135, 138, 0, 7, 9, 11, 1, 5, 133, 135, 138, 139]
def cert6_23 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨587,[1, 11, 5, 3, 0, 4, 10, 8, 9, 7, 12, 6, 2],[4, 0, 12, 3, 5, 2, 11, 9, 7, 8, 6, 1, 10]⟩)]
def path6_23 : List (Audit64.Path (Codec64.parse key6_23).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_23 : Quick64.row (Codec64.parse key6_23).rows (cert6_23.map Prod.fst) path6_23 = true := by decide
theorem pass6_23 : test key6_23 keys7 cert6_23 = true := by decide +kernel
theorem row6_23 : ready key6_23 keys7 := bundle _ _ cert6_23 path6_23 audit6_23 pass6_23
def key6_232 : Key := [0, 1, 1, 131, 0, 0, 4, 1, 7, 1, 4, 7, 131, 132, 0, 4, 8, 1, 131, 132, 136, 0, 7, 11, 12, 0, 5, 6, 8]
def cert6_232 : List (Raw64.Move × Ticket) := [
  (⟨6,32,0,0,0⟩,⟨610,[8, 6, 4, 7, 9, 10, 1, 2, 3, 5, 0],[10, 6, 7, 8, 2, 9, 1, 3, 0, 4, 5]⟩),
  (⟨6,0,0,0,1⟩,⟨926,[1, 2, 10, 8, 9, 5, 0, 3, 6, 11, 4, 7],[6, 0, 1, 7, 10, 5, 8, 11, 3, 4, 2, 9]⟩)]
def path6_232 : List (Audit64.Path (Codec64.parse key6_232).rows) := []
theorem audit6_232 : Quick64.row (Codec64.parse key6_232).rows (cert6_232.map Prod.fst) path6_232 = true := by decide
theorem pass6_232 : test key6_232 keys7 cert6_232 = true := by decide +kernel
theorem row6_232 : ready key6_232 keys7 := bundle _ _ cert6_232 path6_232 audit6_232 pass6_232
def key6_12 : Key := [0, 0, 0, 1, 6, 1, 6, 133, 1, 6, 133, 134, 1, 5, 133, 134, 135, 1, 5, 133, 134, 135, 136, 0, 4, 9, 0, 4, 8, 0, 4, 5, 7, 1, 13, 133, 134, 135, 136, 137, 1, 12, 133, 134, 135, 136, 137, 141]
def cert6_12 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨232,[2, 3, 8, 9, 10, 4, 5, 13, 6, 7, 11, 12, 0, 1],[12, 13, 0, 1, 5, 6, 8, 9, 2, 3, 4, 10, 11, 7]⟩)]
def path6_12 : List (Audit64.Path (Codec64.parse key6_12).rows) := []
theorem audit6_12 : Quick64.row (Codec64.parse key6_12).rows (cert6_12.map Prod.fst) path6_12 = true := by decide
theorem pass6_12 : test key6_12 keys7 cert6_12 = true := by decide +kernel
theorem row6_12 : ready key6_12 keys7 := bundle _ _ cert6_12 path6_12 audit6_12 pass6_12
def key6_448 : Key := [1, 1, 130, 1, 130, 131, 0, 1, 130, 131, 132, 0, 5, 0, 4, 9, 1, 7, 130, 131, 132, 134, 1, 7, 130, 131, 132, 134, 137, 0, 4, 5, 0, 6, 7, 0, 8, 9, 10, 1, 13, 14, 130, 131, 132, 134, 137, 138]
def cert6_448 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨16,[9, 3, 6, 4, 12, 13, 0, 5, 1, 10, 11, 2, 7, 8],[6, 8, 11, 1, 3, 7, 2, 12, 13, 0, 9, 10, 4, 5]⟩)]
def path6_448 : List (Audit64.Path (Codec64.parse key6_448).rows) := []
theorem audit6_448 : Quick64.row (Codec64.parse key6_448).rows (cert6_448.map Prod.fst) path6_448 = true := by decide
theorem pass6_448 : test key6_448 keys7 cert6_448 = true := by decide +kernel
theorem row6_448 : ready key6_448 keys7 := bundle _ _ cert6_448 path6_448 audit6_448 pass6_448
end Joined64
