import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_224 : Key := [0, 1, 1, 1, 1, 4, 0, 7, 0, 4, 1, 10, 131, 134, 0, 6, 9, 0, 10, 12, 0, 4, 5, 9, 1, 13, 131, 137]
def cert6_224 : List (Raw64.Move × Ticket) := [
  (⟨3,2176,6,0,0⟩,⟨230,[5, 0, 4, 7, 11, 2, 3, 8, 10, 9, 1, 6],[1, 10, 5, 6, 2, 0, 11, 3, 7, 9, 8, 4]⟩),
  (⟨3,144,6,0,0⟩,⟨230,[5, 9, 11, 7, 4, 1, 3, 10, 8, 0, 2, 6],[9, 5, 10, 6, 4, 0, 11, 3, 8, 1, 7, 2]⟩),
  (⟨2,144,2,0,0⟩,⟨38,[5, 2, 10, 9, 0, 4, 11, 3, 7, 6, 1, 8],[4, 10, 1, 7, 5, 0, 9, 8, 11, 3, 2, 6]⟩),
  (⟨4,2048,14,0,1⟩,⟨427,[9, 3, 10, 1, 5, 4, 2, 12, 7, 11, 8, 0, 6],[11, 3, 6, 1, 5, 4, 12, 8, 10, 0, 2, 9, 7]⟩),
  (⟨3,2048,6,0,1⟩,⟨40,[10, 3, 0, 5, 11, 1, 6, 7, 4, 8, 9, 12, 2],[2, 5, 12, 1, 8, 3, 6, 7, 9, 10, 0, 4, 11]⟩),
  (⟨3,16,6,0,1⟩,⟨40,[8, 3, 9, 5, 4, 2, 6, 7, 11, 10, 0, 12, 1],[10, 12, 5, 1, 4, 3, 6, 7, 0, 2, 9, 8, 11]⟩),
  (⟨3,128,6,0,1⟩,⟨834,[4, 11, 7, 5, 3, 1, 2, 12, 8, 10, 0, 9, 6],[10, 5, 6, 4, 0, 3, 12, 2, 8, 11, 9, 1, 7]⟩),
  (⟨2,16,2,0,1⟩,⟨360,[9, 6, 4, 1, 2, 12, 0, 5, 10, 7, 3, 11, 8],[6, 3, 4, 10, 2, 7, 1, 9, 12, 0, 8, 11, 5]⟩),
  (⟨2,128,2,0,1⟩,⟨509,[0, 11, 4, 7, 12, 8, 3, 9, 1, 2, 10, 5, 6],[0, 8, 9, 6, 2, 11, 12, 3, 5, 7, 10, 1, 4]⟩),
  (⟨1,4,0,0,1⟩,⟨407,[1, 11, 5, 9, 3, 7, 6, 4, 8, 0, 12, 10, 2],[9, 0, 12, 4, 7, 2, 6, 5, 8, 3, 11, 1, 10]⟩),
  (⟨7,0,2206,0,2⟩,⟨25,[8, 10, 7, 3, 4, 11, 12, 13, 6, 1, 2, 5, 0, 9],[12, 9, 10, 3, 4, 11, 8, 2, 0, 13, 1, 5, 6, 7]⟩),
  (⟨4,0,2206,0,2⟩,⟨22,[5, 9, 4, 2, 1, 7, 12, 13, 0, 3, 11, 8, 6, 10],[8, 4, 3, 9, 2, 0, 12, 5, 11, 1, 13, 10, 6, 7]⟩),
  (⟨3,0,2206,0,2⟩,⟨22,[0, 9, 3, 7, 1, 2, 12, 13, 5, 4, 11, 6, 8, 10],[0, 4, 5, 2, 9, 8, 11, 3, 12, 1, 13, 10, 6, 7]⟩),
  (⟨2,0,2206,0,2⟩,⟨25,[6, 10, 2, 4, 3, 11, 12, 13, 8, 1, 7, 0, 5, 9],[11, 9, 2, 4, 3, 12, 0, 10, 8, 13, 1, 5, 6, 7]⟩),
  (⟨1,0,2206,0,2⟩,⟨24,[6, 8, 1, 11, 3, 4, 12, 13, 10, 2, 7, 9, 0, 5],[12, 2, 9, 4, 5, 13, 0, 10, 1, 11, 8, 3, 6, 7]⟩),
  (⟨12,2176,2206,1,1⟩,⟨662,[13, 6, 9, 12, 7, 11, 2, 4, 0, 8, 1, 3, 5, 10],[8, 10, 6, 11, 7, 12, 1, 4, 9, 2, 13, 5, 3, 0]⟩),
  (⟨12,144,2206,1,1⟩,⟨666,[13, 0, 6, 12, 4, 7, 1, 11, 9, 10, 2, 3, 5, 8],[1, 6, 10, 11, 4, 12, 2, 5, 13, 8, 9, 7, 3, 0]⟩),
  (⟨12,136,2206,1,1⟩,⟨866,[13, 1, 2, 4, 11, 3, 7, 12, 5, 6, 0, 8, 9, 10],[10, 1, 2, 5, 3, 8, 9, 6, 11, 12, 13, 4, 7, 0]⟩),
  (⟨12,2052,2206,1,1⟩,⟨658,[13, 8, 9, 12, 2, 11, 3, 7, 5, 6, 1, 4, 0, 10],[12, 10, 4, 6, 11, 8, 9, 7, 1, 2, 13, 5, 3, 0]⟩),
  (⟨12,20,2206,1,1⟩,⟨876,[13, 1, 3, 7, 11, 2, 4, 12, 0, 8, 5, 6, 9, 10],[8, 1, 5, 2, 6, 10, 11, 3, 9, 12, 13, 4, 7, 0]⟩),
  (⟨12,12,2206,1,1⟩,⟨673,[13, 5, 8, 12, 2, 3, 1, 11, 9, 10, 4, 7, 0, 6],[12, 6, 4, 5, 10, 1, 13, 11, 2, 8, 9, 7, 3, 0]⟩),
  (⟨12,2050,2206,1,1⟩,⟨879,[13, 2, 3, 4, 7, 1, 11, 12, 9, 10, 0, 5, 6, 8],[10, 5, 1, 2, 3, 11, 12, 4, 13, 8, 9, 6, 7, 0]⟩),
  (⟨12,18,2206,1,1⟩,⟨670,[13, 0, 10, 12, 1, 4, 3, 7, 5, 6, 2, 11, 8, 9],[1, 4, 10, 6, 5, 8, 9, 7, 12, 13, 2, 11, 3, 0]⟩),
  (⟨12,10,2206,1,1⟩,⟨672,[13, 5, 10, 12, 1, 3, 2, 4, 0, 8, 7, 11, 6, 9],[8, 4, 6, 5, 7, 1, 12, 10, 9, 13, 2, 11, 3, 0]⟩),
  (⟨11,0,2206,0,2⟩,⟨24,[0, 5, 11, 1, 2, 7, 12, 13, 9, 3, 4, 10, 6, 8],[0, 3, 4, 9, 10, 1, 12, 5, 13, 8, 11, 2, 6, 7]⟩)]
def path6_224 : List (Audit64.Path (Codec64.parse key6_224).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_224 : Quick64.row (Codec64.parse key6_224).rows (cert6_224.map Prod.fst) path6_224 = true := by decide
theorem pass6_224 : test key6_224 keys7 cert6_224 = true := by decide +kernel
theorem row6_224 : ready key6_224 keys7 := bundle _ _ cert6_224 path6_224 audit6_224 pass6_224
def key6_217 : Key := [0, 1, 1, 0, 4, 0, 4, 7, 1, 0, 5, 7, 0, 6, 8, 0, 9, 10, 11, 1, 4, 135]
def cert6_217 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,1⟩,⟨206,[1, 8, 10, 7, 3, 2, 4, 6, 9, 5, 0],[10, 0, 5, 4, 6, 9, 7, 3, 1, 8, 2]⟩),
  (⟨5,0,550,0,2⟩,⟨184,[0, 8, 1, 2, 5, 10, 11, 3, 4, 6, 7, 9],[0, 2, 3, 7, 8, 4, 9, 10, 1, 11, 5, 6]⟩),
  (⟨2,0,550,0,2⟩,⟨583,[2, 10, 11, 5, 1, 3, 0, 8, 4, 6, 7, 9],[6, 4, 0, 5, 8, 3, 9, 10, 7, 11, 1, 2]⟩),
  (⟨1,0,550,0,2⟩,⟨583,[1, 10, 11, 5, 2, 4, 0, 8, 3, 7, 6, 9],[6, 0, 4, 8, 5, 3, 10, 9, 7, 11, 1, 2]⟩),
  (⟨9,0,550,0,2⟩,⟨67,[6, 7, 8, 1, 2, 3, 4, 9, 10, 11, 0, 5],[10, 3, 4, 5, 6, 11, 0, 1, 2, 7, 8, 9]⟩),
  (⟨10,512,550,1,2⟩,⟨279,[8, 6, 7, 10, 0, 3, 4, 5, 11, 12, 9, 1, 2],[4, 11, 12, 5, 6, 7, 1, 2, 0, 10, 3, 8, 9]⟩),
  (⟨10,32,550,1,2⟩,⟨339,[3, 4, 11, 12, 10, 9, 5, 0, 8, 1, 2, 6, 7],[7, 9, 10, 0, 1, 6, 11, 12, 8, 5, 4, 2, 3]⟩),
  (⟨10,4,550,1,2⟩,⟨543,[3, 2, 5, 9, 7, 10, 6, 4, 8, 11, 12, 1, 0],[12, 11, 1, 0, 7, 2, 6, 4, 8, 3, 5, 9, 10]⟩),
  (⟨10,2,550,1,2⟩,⟨543,[4, 1, 5, 9, 6, 10, 7, 3, 8, 11, 12, 2, 0],[12, 1, 11, 7, 0, 2, 4, 6, 8, 3, 5, 9, 10]⟩),
  (⟨10,0,550,1,3⟩,⟨652,[9, 3, 4, 8, 1, 2, 6, 7, 11, 12, 13, 5, 10, 0],[13, 4, 5, 1, 2, 11, 6, 7, 3, 0, 12, 8, 9, 10]⟩)]
def path6_217 : List (Audit64.Path (Codec64.parse key6_217).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_217 : Quick64.row (Codec64.parse key6_217).rows (cert6_217.map Prod.fst) path6_217 = true := by decide
theorem pass6_217 : test key6_217 keys7 cert6_217 = true := by decide +kernel
theorem row6_217 : ready key6_217 keys7 := bundle _ _ cert6_217 path6_217 audit6_217 pass6_217
def key6_269 : Key := [0, 1, 4, 0, 0, 4, 1, 0, 4, 5, 6, 1, 7, 1, 134, 136, 0, 6, 7, 1, 12, 0, 6, 8, 11]
def cert6_269 : List (Raw64.Move × Ticket) := [
  (⟨1,512,0,0,0⟩,⟨883,[7, 4, 2, 0, 5, 3, 1, 6, 8, 9, 10],[3, 6, 2, 5, 1, 4, 7, 0, 8, 9, 10]⟩),
  (⟨1,0,0,0,1⟩,⟨758,[9, 8, 2, 11, 6, 5, 7, 4, 3, 0, 1, 10],[9, 10, 2, 8, 7, 5, 4, 6, 1, 0, 11, 3]⟩)]
def path6_269 : List (Audit64.Path (Codec64.parse key6_269).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_269 : Quick64.row (Codec64.parse key6_269).rows (cert6_269.map Prod.fst) path6_269 = true := by decide
theorem pass6_269 : test key6_269 keys7 cert6_269 = true := by decide +kernel
theorem row6_269 : ready key6_269 keys7 := bundle _ _ cert6_269 path6_269 audit6_269 pass6_269
def key6_438 : Key := [1, 1, 130, 1, 0, 6, 1, 131, 1, 131, 134, 0, 4, 7, 0, 8, 9, 0, 10, 11, 0, 5, 12, 0, 6, 7, 13]
def cert6_438 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨218,[9, 6, 0, 7, 2, 10, 4, 3, 8, 5, 1],[2, 10, 4, 7, 6, 9, 1, 3, 8, 0, 5]⟩),
  (⟨2,32,0,0,0⟩,⟨218,[9, 6, 0, 7, 2, 10, 5, 3, 8, 4, 1],[2, 10, 4, 7, 9, 6, 1, 3, 8, 0, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨164,[9, 2, 0, 1, 11, 10, 4, 5, 6, 7, 8, 3],[2, 3, 1, 11, 6, 7, 8, 9, 10, 0, 5, 4]⟩)]
def path6_438 : List (Audit64.Path (Codec64.parse key6_438).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit6_438 : Quick64.row (Codec64.parse key6_438).rows (cert6_438.map Prod.fst) path6_438 = true := by decide
theorem pass6_438 : test key6_438 keys7 cert6_438 = true := by decide +kernel
theorem row6_438 : ready key6_438 keys7 := bundle _ _ cert6_438 path6_438 audit6_438 pass6_438
def key6_200 : Key := [0, 1, 0, 4, 1, 6, 0, 4, 1, 8, 0, 1, 0, 8, 10, 11, 0, 5, 7, 10, 1, 10, 133, 135, 137, 1, 6, 133, 140, 1, 4, 133, 135, 137, 140, 141]
def cert6_200 : List (Raw64.Move × Ticket) := [
  (⟨3,32,0,0,0⟩,⟨52,[0, 6, 4, 11, 8, 9, 12, 3, 1, 5, 7, 2, 10],[0, 8, 11, 7, 2, 9, 1, 10, 4, 5, 12, 3, 6]⟩),
  (⟨3,128,0,0,0⟩,⟨814,[11, 1, 2, 7, 3, 10, 8, 12, 6, 4, 9, 5, 0],[12, 1, 2, 4, 9, 11, 8, 3, 6, 10, 5, 0, 7]⟩),
  (⟨3,0,0,0,1⟩,⟨322,[6, 9, 3, 1, 10, 5, 8, 12, 0, 13, 7, 2, 4, 11],[8, 3, 11, 2, 12, 5, 0, 10, 6, 1, 4, 13, 7, 9]⟩)]
def path6_200 : List (Audit64.Path (Codec64.parse key6_200).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit6_200 : Quick64.row (Codec64.parse key6_200).rows (cert6_200.map Prod.fst) path6_200 = true := by decide
theorem pass6_200 : test key6_200 keys7 cert6_200 = true := by decide +kernel
theorem row6_200 : ready key6_200 keys7 := bundle _ _ cert6_200 path6_200 audit6_200 pass6_200
def key6_16 : Key := [0, 0, 0, 4, 0, 4, 6, 1, 6, 1, 7, 1, 5, 134, 135, 1, 136, 0, 5, 8, 9, 0, 4, 5, 11]
def cert6_16 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨609,[6, 0, 4, 2, 5, 3, 8, 10, 7, 1, 9],[1, 9, 3, 5, 2, 4, 0, 8, 6, 10, 7]⟩)]
def path6_16 : List (Audit64.Path (Codec64.parse key6_16).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_16 : Quick64.row (Codec64.parse key6_16).rows (cert6_16.map Prod.fst) path6_16 = true := by decide
theorem pass6_16 : test key6_16 keys7 cert6_16 = true := by decide +kernel
theorem row6_16 : ready key6_16 keys7 := bundle _ _ cert6_16 path6_16 audit6_16 pass6_16
def key6_172 : Key := [0, 0, 4, 1, 1, 5, 0, 0, 4, 8, 1, 8, 133, 1, 5, 133, 136, 1, 0, 8, 11, 12, 0, 4, 6, 9]
def cert6_172 : List (Raw64.Move × Ticket) := [
  (⟨7,4,0,0,0⟩,⟨421,[9, 6, 5, 2, 10, 3, 8, 7, 4, 0, 1],[9, 10, 3, 5, 8, 2, 1, 7, 6, 0, 4]⟩),
  (⟨7,0,0,0,1⟩,⟨330,[0, 5, 2, 10, 7, 9, 1, 4, 8, 11, 3, 6],[0, 6, 2, 10, 7, 1, 11, 4, 8, 5, 3, 9]⟩)]
def path6_172 : List (Audit64.Path (Codec64.parse key6_172).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_172 : Quick64.row (Codec64.parse key6_172).rows (cert6_172.map Prod.fst) path6_172 = true := by decide
theorem pass6_172 : test key6_172 keys7 cert6_172 = true := by decide +kernel
theorem row6_172 : ready key6_172 keys7 := bundle _ _ cert6_172 path6_172 audit6_172 pass6_172
def key6_439 : Key := [1, 1, 130, 1, 1, 0, 0, 6, 7, 0, 1, 130, 131, 0, 4, 5, 10, 1, 8, 9, 130, 131, 137, 0, 8, 11, 0, 8, 10, 14, 1, 10, 130, 131, 137, 139]
def cert6_439 : List (Raw64.Move × Ticket) := [
  (⟨9,8,0,0,0⟩,⟨53,[11, 8, 4, 2, 7, 5, 12, 10, 0, 1, 3, 6, 9],[8, 9, 3, 10, 2, 5, 11, 4, 1, 12, 7, 0, 6]⟩),
  (⟨9,4,0,0,0⟩,⟨53,[11, 8, 4, 3, 7, 5, 12, 10, 0, 1, 2, 6, 9],[8, 9, 10, 3, 2, 5, 11, 4, 1, 12, 7, 0, 6]⟩),
  (⟨9,0,0,0,1⟩,⟨105,[5, 11, 6, 0, 1, 4, 8, 2, 3, 12, 7, 9, 10, 13],[3, 4, 7, 8, 5, 0, 2, 10, 6, 11, 12, 1, 9, 13]⟩)]
def path6_439 : List (Audit64.Path (Codec64.parse key6_439).rows) := []
theorem audit6_439 : Quick64.row (Codec64.parse key6_439).rows (cert6_439.map Prod.fst) path6_439 = true := by decide
theorem pass6_439 : test key6_439 keys7 cert6_439 = true := by decide +kernel
theorem row6_439 : ready key6_439 keys7 := bundle _ _ cert6_439 path6_439 audit6_439 pass6_439
def key6_287 : Key := [0, 1, 4, 1, 4, 131, 1, 131, 132, 1, 131, 132, 133, 0, 0, 4, 1, 10, 0, 5, 9, 0, 6, 9, 12, 1, 9, 131, 132, 133, 134, 0, 7, 8, 10]
def cert6_287 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨810,[12, 10, 1, 9, 2, 6, 5, 3, 4, 0, 11, 8, 7],[9, 2, 4, 7, 8, 6, 5, 12, 11, 3, 1, 10, 0]⟩)]
def path6_287 : List (Audit64.Path (Codec64.parse key6_287).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_287 : Quick64.row (Codec64.parse key6_287).rows (cert6_287.map Prod.fst) path6_287 = true := by decide
theorem pass6_287 : test key6_287 keys7 cert6_287 = true := by decide +kernel
theorem row6_287 : ready key6_287 keys7 := bundle _ _ cert6_287 path6_287 audit6_287 pass6_287
def key6_109 : Key := [0, 0, 1, 5, 1, 5, 132, 1, 4, 132, 133, 1, 4, 132, 133, 134, 1, 132, 133, 134, 135, 1, 132, 133, 134, 135, 136, 1, 132, 133, 134, 135, 136, 137, 0, 10, 0, 10, 11, 12, 0, 5, 12, 13, 0, 4, 11, 13]
def cert6_109 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨31,[6, 11, 12, 13, 0, 1, 2, 3, 4, 5, 10, 7, 8, 9],[4, 5, 6, 7, 8, 9, 0, 11, 12, 13, 10, 1, 2, 3]⟩)]
def path6_109 : List (Audit64.Path (Codec64.parse key6_109).rows) := []
theorem audit6_109 : Quick64.row (Codec64.parse key6_109).rows (cert6_109.map Prod.fst) path6_109 = true := by decide
theorem pass6_109 : test key6_109 keys7 cert6_109 = true := by decide +kernel
theorem row6_109 : ready key6_109 keys7 := bundle _ _ cert6_109 path6_109 audit6_109 pass6_109
end Joined64
