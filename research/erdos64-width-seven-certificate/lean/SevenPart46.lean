import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_239 : Key := [0, 1, 1, 131, 0, 4, 1, 1, 1, 131, 132, 1, 131, 132, 136, 0, 6, 7, 0, 5, 7, 12, 0, 4, 8, 9, 0, 4, 10, 11]
def cert6_239 : List (Raw64.Move × Ticket) := [
  (⟨4,96,6,0,0⟩,⟨5,[11, 10, 8, 9, 1, 2, 5, 4, 6, 0, 7, 3],[9, 4, 5, 11, 7, 6, 8, 10, 2, 3, 1, 0]⟩),
  (⟨4,160,6,0,0⟩,⟨5,[11, 10, 8, 9, 1, 2, 5, 4, 7, 0, 6, 3],[9, 4, 5, 11, 7, 6, 10, 8, 2, 3, 1, 0]⟩),
  (⟨5,64,22,0,1⟩,⟨490,[3, 12, 7, 0, 6, 10, 11, 5, 4, 8, 9, 1, 2],[3, 11, 12, 0, 8, 7, 4, 2, 9, 10, 5, 6, 1]⟩),
  (⟨5,128,22,0,1⟩,⟨490,[3, 12, 6, 0, 7, 10, 11, 5, 4, 8, 9, 1, 2],[3, 11, 12, 0, 8, 7, 2, 4, 9, 10, 5, 6, 1]⟩),
  (⟨4,32,6,0,1⟩,⟨394,[8, 9, 1, 2, 10, 4, 6, 7, 0, 5, 11, 3, 12],[8, 2, 3, 11, 5, 9, 6, 7, 0, 1, 4, 10, 12]⟩),
  (⟨4,64,6,0,1⟩,⟨806,[6, 12, 3, 1, 2, 5, 8, 9, 4, 10, 7, 11, 0],[12, 3, 4, 2, 8, 5, 0, 10, 6, 7, 9, 11, 1]⟩),
  (⟨4,128,6,0,1⟩,⟨806,[7, 12, 3, 1, 2, 5, 8, 9, 4, 10, 6, 11, 0],[12, 3, 4, 2, 8, 5, 10, 0, 6, 7, 9, 11, 1]⟩),
  (⟨2,16,2,0,1⟩,⟨158,[10, 3, 12, 6, 7, 9, 4, 11, 8, 1, 5, 2, 0],[12, 9, 11, 1, 6, 10, 3, 4, 8, 5, 0, 7, 2]⟩),
  (⟨2,32,2,0,1⟩,⟨158,[10, 3, 12, 6, 7, 9, 5, 11, 8, 1, 4, 2, 0],[12, 9, 11, 1, 10, 6, 3, 4, 8, 5, 0, 7, 2]⟩),
  (⟨1,16,0,0,1⟩,⟨484,[0, 4, 2, 11, 8, 9, 10, 3, 1, 6, 7, 5, 12],[0, 8, 2, 7, 1, 11, 9, 10, 4, 5, 6, 3, 12]⟩),
  (⟨1,32,0,0,1⟩,⟨484,[0, 5, 2, 11, 8, 9, 10, 3, 1, 6, 7, 4, 12],[0, 8, 2, 7, 11, 1, 9, 10, 4, 5, 6, 3, 12]⟩),
  (⟨7,0,246,0,2⟩,⟨169,[7, 0, 4, 5, 8, 9, 11, 3, 12, 13, 6, 1, 2, 10],[1, 11, 12, 7, 2, 3, 10, 0, 4, 5, 13, 6, 8, 9]⟩),
  (⟨6,0,246,0,2⟩,⟨169,[6, 0, 4, 5, 8, 9, 11, 3, 12, 13, 7, 1, 2, 10],[1, 11, 12, 7, 2, 3, 0, 10, 4, 5, 13, 6, 8, 9]⟩),
  (⟨5,0,246,0,2⟩,⟨169,[5, 0, 6, 7, 8, 9, 10, 3, 12, 13, 4, 1, 2, 11],[1, 11, 12, 7, 10, 0, 2, 3, 4, 5, 6, 13, 8, 9]⟩),
  (⟨4,0,246,0,2⟩,⟨169,[4, 0, 6, 7, 8, 9, 10, 3, 12, 13, 5, 1, 2, 11],[1, 11, 12, 7, 0, 10, 2, 3, 4, 5, 6, 13, 8, 9]⟩),
  (⟨2,0,246,0,2⟩,⟨475,[8, 12, 13, 0, 10, 11, 1, 2, 4, 5, 6, 7, 3, 9],[3, 6, 7, 12, 8, 9, 10, 11, 0, 13, 4, 5, 1, 2]⟩),
  (⟨1,0,246,0,2⟩,⟨475,[9, 12, 13, 0, 10, 11, 2, 1, 4, 5, 6, 7, 3, 8],[3, 7, 6, 12, 8, 9, 10, 11, 13, 0, 4, 5, 1, 2]⟩),
  (⟨12,160,246,1,1⟩,⟨949,[5, 7, 4, 6, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 2, 0, 3, 1, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,96,246,1,1⟩,⟨949,[5, 6, 4, 7, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 2, 0, 1, 3, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,144,246,1,1⟩,⟨949,[4, 7, 5, 6, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 0, 2, 3, 1, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,80,246,1,1⟩,⟨949,[4, 6, 5, 7, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 0, 2, 1, 3, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,6,246,1,1⟩,⟨271,[8, 9, 12, 4, 5, 6, 7, 13, 1, 2, 0, 10, 11, 3],[10, 8, 9, 13, 3, 4, 5, 6, 0, 1, 11, 12, 2, 7]⟩)]
def path6_239 : List (Audit64.Path (Codec64.parse key6_239).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_239 : Quick64.row (Codec64.parse key6_239).rows (cert6_239.map Prod.fst) path6_239 = true := by decide
theorem pass6_239 : test key6_239 keys7 cert6_239 = true := by decide +kernel
theorem row6_239 : ready key6_239 keys7 := bundle _ _ cert6_239 path6_239 audit6_239 pass6_239
def key6_91 : Key := [0, 0, 1, 4, 1, 5, 132, 0, 5, 0, 4, 8, 1, 8, 132, 133, 1, 9, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_91 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[2, 10, 7, 8, 1, 6, 4, 12, 5, 0, 11, 9, 3],[9, 4, 0, 12, 6, 8, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[2, 11, 7, 8, 1, 6, 4, 12, 5, 0, 10, 9, 3],[9, 4, 0, 12, 6, 8, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 5, 7, 10, 8, 3, 4, 2, 9, 11, 0, 1, 6],[10, 11, 7, 5, 6, 1, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 5, 7, 11, 8, 3, 4, 2, 9, 10, 0, 1, 6],[10, 11, 7, 5, 6, 1, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨174,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨174,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨85,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 2, 5, 10, 11, 1, 7, 6, 0, 3],[12, 9, 5, 13, 4, 6, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 3, 4, 10, 11, 0, 6, 7, 1, 2],[9, 12, 13, 5, 6, 4, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 5, 4, 3, 1, 2, 6, 7],[6, 10, 11, 9, 8, 7, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 4, 5, 2, 0, 3, 7, 6],[10, 6, 9, 11, 7, 8, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 1, 0, 6, 8, 4, 13, 3, 7, 9, 5, 10],[4, 3, 2, 9, 7, 12, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 1, 0, 6, 8, 4, 13, 3, 7, 9, 5, 11],[4, 3, 2, 9, 7, 12, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,136,3276,1,1⟩,⟨535,[0, 6, 7, 2, 4, 12, 3, 8, 10, 11, 13, 1, 5, 9],[0, 11, 3, 6, 4, 12, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 0, 1, 7, 8, 5, 13, 2, 6, 9, 4, 10],[3, 4, 9, 2, 12, 7, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 0, 1, 7, 8, 5, 13, 2, 6, 9, 4, 11],[3, 4, 9, 2, 12, 7, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,68,3276,1,1⟩,⟨535,[1, 7, 6, 3, 5, 12, 2, 8, 10, 11, 13, 0, 4, 9],[11, 0, 6, 3, 12, 4, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨839,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨367,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨367,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_91 : List (Audit64.Path (Codec64.parse key6_91).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_91 : Quick64.row (Codec64.parse key6_91).rows (cert6_91.map Prod.fst) path6_91 = true := by decide
theorem pass6_91 : test key6_91 keys7 cert6_91 = true := by decide +kernel
theorem row6_91 : ready key6_91 keys7 := bundle _ _ cert6_91 path6_91 audit6_91 pass6_91
def key6_255 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 4, 131, 132, 0, 0, 5, 6, 1, 9, 131, 132, 1, 9, 1, 131, 132, 133, 134, 137, 0, 10, 13, 0, 4, 9, 14, 0, 4, 7, 11]
def cert6_255 : List (Raw64.Move × Ticket) := [
  (⟨7,256,0,0,0⟩,⟨203,[7, 0, 3, 1, 2, 9, 5, 11, 12, 4, 6, 10, 8],[1, 3, 4, 2, 9, 6, 10, 0, 12, 5, 11, 7, 8]⟩),
  (⟨7,8,0,0,0⟩,⟨499,[7, 9, 8, 4, 1, 2, 11, 5, 10, 0, 6, 12, 3],[9, 4, 5, 12, 3, 7, 10, 0, 2, 1, 8, 6, 11]⟩),
  (⟨7,0,0,0,1⟩,⟨193,[10, 0, 3, 1, 2, 5, 8, 7, 13, 9, 6, 12, 4, 11],[1, 3, 4, 2, 12, 5, 10, 7, 6, 9, 0, 13, 11, 8]⟩)]
def path6_255 : List (Audit64.Path (Codec64.parse key6_255).rows) := [⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_255 : Quick64.row (Codec64.parse key6_255).rows (cert6_255.map Prod.fst) path6_255 = true := by decide
theorem pass6_255 : test key6_255 keys7 cert6_255 = true := by decide +kernel
theorem row6_255 : ready key6_255 keys7 := bundle _ _ cert6_255 path6_255 audit6_255 pass6_255
def key6_79 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 8, 136, 137, 1, 9, 136, 137, 138, 0, 9, 10, 0, 8, 11, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_79 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨138,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨138,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨905,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_79 : List (Audit64.Path (Codec64.parse key6_79).rows) := []
theorem audit6_79 : Quick64.row (Codec64.parse key6_79).rows (cert6_79.map Prod.fst) path6_79 = true := by decide
theorem pass6_79 : test key6_79 keys7 cert6_79 = true := by decide +kernel
theorem row6_79 : ready key6_79 keys7 := bundle _ _ cert6_79 path6_79 audit6_79 pass6_79
def key6_298 : Key := [1, 0, 0, 1, 6, 0, 5, 0, 4, 6, 1, 133, 0, 8, 1, 5, 133, 136, 1, 5, 133, 136, 138, 0, 8, 10, 11, 1, 6, 133, 1, 9, 11, 133, 136, 138, 139]
def cert6_298 : List (Raw64.Move × Ticket) := [
  (⟨12,1,0,0,0⟩,⟨54,[4, 5, 1, 6, 8, 9, 11, 10, 2, 12, 0, 7, 3],[10, 2, 8, 12, 0, 1, 3, 11, 4, 5, 7, 6, 9]⟩),
  (⟨12,0,0,0,1⟩,⟨428,[1, 3, 5, 6, 7, 0, 4, 13, 12, 2, 10, 8, 9, 11],[5, 0, 9, 1, 6, 2, 3, 4, 11, 12, 10, 13, 8, 7]⟩)]
def path6_298 : List (Audit64.Path (Codec64.parse key6_298).rows) := [⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_298 : Quick64.row (Codec64.parse key6_298).rows (cert6_298.map Prod.fst) path6_298 = true := by decide
theorem pass6_298 : test key6_298 keys7 cert6_298 = true := by decide +kernel
theorem row6_298 : ready key6_298 keys7 := bundle _ _ cert6_298 path6_298 audit6_298 pass6_298
def key6_100 : Key := [0, 0, 1, 5, 1, 1, 133, 0, 7, 8, 1, 133, 134, 1, 133, 134, 136, 0, 4, 11, 1, 4, 133, 134, 136, 137, 1, 5, 133, 134, 136, 137, 139, 0, 4, 9, 10, 0, 5, 12, 14]
def cert6_100 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨802,[2, 13, 8, 7, 9, 0, 5, 6, 12, 1, 10, 3, 4, 11],[5, 9, 0, 11, 12, 6, 7, 3, 2, 4, 10, 13, 8, 1]⟩)]
def path6_100 : List (Audit64.Path (Codec64.parse key6_100).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_100 : Quick64.row (Codec64.parse key6_100).rows (cert6_100.map Prod.fst) path6_100 = true := by decide
theorem pass6_100 : test key6_100 keys7 cert6_100 = true := by decide +kernel
theorem row6_100 : ready key6_100 keys7 := bundle _ _ cert6_100 path6_100 audit6_100 pass6_100
def key6_352 : Key := [1, 0, 4, 0, 0, 5, 6, 0, 6, 7, 1, 8, 130, 1, 5, 130, 135, 0, 4, 1, 1, 130, 135, 136, 138, 0, 11, 12, 13, 1, 6, 11, 130, 135, 136, 139]
def cert6_352 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨536,[7, 9, 5, 6, 3, 11, 2, 1, 8, 0, 10, 12, 4],[9, 7, 6, 4, 12, 2, 3, 0, 8, 1, 10, 5, 11]⟩)]
def path6_352 : List (Audit64.Path (Codec64.parse key6_352).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_352 : Quick64.row (Codec64.parse key6_352).rows (cert6_352.map Prod.fst) path6_352 = true := by decide
theorem pass6_352 : test key6_352 keys7 cert6_352 = true := by decide +kernel
theorem row6_352 : ready key6_352 keys7 := bundle _ _ cert6_352 path6_352 audit6_352 pass6_352
def key6_325 : Key := [1, 0, 0, 5, 1, 130, 0, 5, 6, 1, 5, 130, 133, 1, 6, 130, 133, 135, 0, 9, 10, 0, 7, 11, 0, 4, 8, 12]
def cert6_325 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨894,[3, 6, 4, 7, 0, 10, 1, 9, 5, 2, 8],[4, 6, 9, 0, 2, 8, 1, 3, 10, 7, 5]⟩)]
def path6_325 : List (Audit64.Path (Codec64.parse key6_325).rows) := []
theorem audit6_325 : Quick64.row (Codec64.parse key6_325).rows (cert6_325.map Prod.fst) path6_325 = true := by decide
theorem pass6_325 : test key6_325 keys7 cert6_325 = true := by decide +kernel
theorem row6_325 : ready key6_325 keys7 := bundle _ _ cert6_325 path6_325 audit6_325 pass6_325
end Joined64
