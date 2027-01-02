import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_238 : Key := [0, 1, 1, 131, 0, 4, 1, 1, 1, 131, 132, 1, 131, 132, 136, 0, 5, 7, 0, 6, 7, 12, 0, 4, 8, 9, 0, 4, 10, 11]
def cert6_238 : List (Raw64.Move × Ticket) := [
  (⟨4,96,6,0,0⟩,⟨3,[11, 10, 8, 9, 1, 2, 5, 4, 6, 0, 7, 3],[9, 4, 5, 11, 7, 6, 8, 10, 2, 3, 1, 0]⟩),
  (⟨4,160,6,0,0⟩,⟨3,[11, 10, 8, 9, 1, 2, 5, 4, 7, 0, 6, 3],[9, 4, 5, 11, 7, 6, 10, 8, 2, 3, 1, 0]⟩),
  (⟨5,64,22,0,1⟩,⟨489,[3, 12, 7, 0, 6, 10, 11, 5, 4, 8, 9, 1, 2],[3, 11, 12, 0, 8, 7, 4, 2, 9, 10, 5, 6, 1]⟩),
  (⟨5,128,22,0,1⟩,⟨489,[3, 12, 6, 0, 7, 10, 11, 5, 4, 8, 9, 1, 2],[3, 11, 12, 0, 8, 7, 2, 4, 9, 10, 5, 6, 1]⟩),
  (⟨4,32,6,0,1⟩,⟨383,[8, 9, 1, 2, 10, 4, 6, 7, 0, 5, 11, 3, 12],[8, 2, 3, 11, 5, 9, 6, 7, 0, 1, 4, 10, 12]⟩),
  (⟨4,64,6,0,1⟩,⟨805,[6, 12, 3, 1, 2, 5, 8, 9, 4, 10, 7, 11, 0],[12, 3, 4, 2, 8, 5, 0, 10, 6, 7, 9, 11, 1]⟩),
  (⟨4,128,6,0,1⟩,⟨805,[7, 12, 3, 1, 2, 5, 8, 9, 4, 10, 6, 11, 0],[12, 3, 4, 2, 8, 5, 10, 0, 6, 7, 9, 11, 1]⟩),
  (⟨2,16,2,0,1⟩,⟨158,[10, 3, 12, 6, 7, 8, 4, 11, 9, 1, 5, 2, 0],[12, 9, 11, 1, 6, 10, 3, 4, 5, 8, 0, 7, 2]⟩),
  (⟨2,32,2,0,1⟩,⟨158,[10, 3, 12, 6, 7, 8, 5, 11, 9, 1, 4, 2, 0],[12, 9, 11, 1, 10, 6, 3, 4, 5, 8, 0, 7, 2]⟩),
  (⟨1,16,0,0,1⟩,⟨484,[0, 4, 2, 11, 9, 8, 10, 3, 1, 6, 7, 5, 12],[0, 8, 2, 7, 1, 11, 9, 10, 5, 4, 6, 3, 12]⟩),
  (⟨1,32,0,0,1⟩,⟨484,[0, 5, 2, 11, 9, 8, 10, 3, 1, 6, 7, 4, 12],[0, 8, 2, 7, 11, 1, 9, 10, 5, 4, 6, 3, 12]⟩),
  (⟨7,0,246,0,2⟩,⟨168,[7, 0, 4, 5, 8, 9, 11, 3, 12, 13, 6, 1, 2, 10],[1, 11, 12, 7, 2, 3, 10, 0, 4, 5, 13, 6, 8, 9]⟩),
  (⟨6,0,246,0,2⟩,⟨168,[6, 0, 4, 5, 8, 9, 11, 3, 12, 13, 7, 1, 2, 10],[1, 11, 12, 7, 2, 3, 0, 10, 4, 5, 13, 6, 8, 9]⟩),
  (⟨5,0,246,0,2⟩,⟨168,[5, 0, 6, 7, 8, 9, 10, 3, 12, 13, 4, 1, 2, 11],[1, 11, 12, 7, 10, 0, 2, 3, 4, 5, 6, 13, 8, 9]⟩),
  (⟨4,0,246,0,2⟩,⟨168,[4, 0, 6, 7, 8, 9, 10, 3, 12, 13, 5, 1, 2, 11],[1, 11, 12, 7, 0, 10, 2, 3, 4, 5, 6, 13, 8, 9]⟩),
  (⟨2,0,246,0,2⟩,⟨475,[9, 12, 13, 0, 10, 11, 1, 2, 4, 5, 6, 7, 3, 8],[3, 6, 7, 12, 8, 9, 10, 11, 13, 0, 4, 5, 1, 2]⟩),
  (⟨1,0,246,0,2⟩,⟨475,[8, 12, 13, 0, 10, 11, 2, 1, 4, 5, 6, 7, 3, 9],[3, 7, 6, 12, 8, 9, 10, 11, 0, 13, 4, 5, 1, 2]⟩),
  (⟨12,160,246,1,1⟩,⟨948,[5, 7, 4, 6, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 2, 0, 3, 1, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,96,246,1,1⟩,⟨948,[5, 6, 4, 7, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 2, 0, 1, 3, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,144,246,1,1⟩,⟨948,[4, 7, 5, 6, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 0, 2, 3, 1, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,80,246,1,1⟩,⟨948,[4, 6, 5, 7, 3, 0, 8, 9, 13, 10, 11, 1, 2, 12],[5, 11, 12, 4, 0, 2, 1, 3, 6, 7, 9, 10, 13, 8]⟩),
  (⟨12,6,246,1,1⟩,⟨269,[8, 9, 12, 4, 5, 6, 7, 13, 1, 2, 0, 10, 11, 3],[10, 8, 9, 13, 3, 4, 5, 6, 0, 1, 11, 12, 2, 7]⟩)]
def path6_238 : List (Audit64.Path (Codec64.parse key6_238).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_238 : Quick64.row (Codec64.parse key6_238).rows (cert6_238.map Prod.fst) path6_238 = true := by decide
theorem pass6_238 : test key6_238 keys7 cert6_238 = true := by decide +kernel
theorem row6_238 : ready key6_238 keys7 := bundle _ _ cert6_238 path6_238 audit6_238 pass6_238
def key6_90 : Key := [0, 0, 1, 4, 1, 5, 132, 0, 4, 0, 5, 8, 1, 9, 132, 133, 1, 8, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_90 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[2, 10, 7, 8, 1, 6, 5, 12, 4, 0, 11, 9, 3],[9, 4, 0, 12, 8, 6, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[2, 11, 7, 8, 1, 6, 5, 12, 4, 0, 10, 9, 3],[9, 4, 0, 12, 8, 6, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 4, 7, 10, 8, 3, 5, 2, 9, 11, 0, 1, 6],[10, 11, 7, 5, 1, 6, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 4, 7, 11, 8, 3, 5, 2, 9, 10, 0, 1, 6],[10, 11, 7, 5, 1, 6, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨172,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨172,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨44,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 2, 4, 10, 11, 1, 7, 6, 0, 3],[12, 9, 5, 13, 6, 4, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 3, 5, 10, 11, 0, 6, 7, 1, 2],[9, 12, 13, 5, 4, 6, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 4, 5, 3, 1, 2, 6, 7],[6, 10, 11, 9, 7, 8, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 5, 4, 2, 0, 3, 7, 6],[10, 6, 9, 11, 8, 7, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 1, 0, 6, 8, 5, 13, 3, 7, 9, 4, 10],[4, 3, 2, 9, 12, 7, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 1, 0, 6, 8, 5, 13, 3, 7, 9, 4, 11],[4, 3, 2, 9, 12, 7, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,136,3276,1,1⟩,⟨535,[0, 6, 7, 2, 5, 12, 3, 8, 10, 11, 13, 1, 4, 9],[0, 11, 3, 6, 12, 4, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 0, 1, 7, 8, 4, 13, 2, 6, 9, 5, 10],[3, 4, 9, 2, 7, 12, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 0, 1, 7, 8, 4, 13, 2, 6, 9, 5, 11],[3, 4, 9, 2, 7, 12, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,68,3276,1,1⟩,⟨535,[1, 7, 6, 3, 4, 12, 2, 8, 10, 11, 13, 0, 5, 9],[11, 0, 6, 3, 4, 12, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨837,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨364,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨364,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_90 : List (Audit64.Path (Codec64.parse key6_90).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_90 : Quick64.row (Codec64.parse key6_90).rows (cert6_90.map Prod.fst) path6_90 = true := by decide
theorem pass6_90 : test key6_90 keys7 cert6_90 = true := by decide +kernel
theorem row6_90 : ready key6_90 keys7 := bundle _ _ cert6_90 path6_90 audit6_90 pass6_90
def key6_248 : Key := [0, 1, 1, 131, 1, 0, 4, 1, 131, 0, 7, 9, 0, 4, 8, 9, 0, 6, 10, 1, 8, 131, 0, 4, 5, 12]
def cert6_248 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨558,[10, 1, 7, 6, 11, 5, 2, 4, 3, 9, 0, 8],[10, 1, 6, 8, 7, 5, 3, 2, 11, 9, 0, 4]⟩)]
def path6_248 : List (Audit64.Path (Codec64.parse key6_248).rows) := [⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_248 : Quick64.row (Codec64.parse key6_248).rows (cert6_248.map Prod.fst) path6_248 = true := by decide
theorem pass6_248 : test key6_248 keys7 cert6_248 = true := by decide +kernel
theorem row6_248 : ready key6_248 keys7 := bundle _ _ cert6_248 path6_248 audit6_248 pass6_248
def key6_78 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 8, 136, 137, 1, 9, 136, 137, 138, 0, 8, 11, 0, 9, 10, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_78 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨136,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨136,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨908,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_78 : List (Audit64.Path (Codec64.parse key6_78).rows) := []
theorem audit6_78 : Quick64.row (Codec64.parse key6_78).rows (cert6_78.map Prod.fst) path6_78 = true := by decide
theorem pass6_78 : test key6_78 keys7 cert6_78 = true := by decide +kernel
theorem row6_78 : ready key6_78 keys7 := bundle _ _ cert6_78 path6_78 audit6_78 pass6_78
def key6_295 : Key := [1, 0, 0, 0, 6, 0, 5, 0, 7, 1, 6, 1, 6, 136, 1, 8, 9, 136, 137, 0, 4, 5, 9, 1, 8, 136, 137, 138, 1, 5, 136, 137, 138, 140, 1, 7]
def cert6_295 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨890,[6, 7, 8, 9, 0, 13, 1, 4, 2, 12, 3, 5, 10, 11],[4, 6, 8, 10, 7, 11, 0, 1, 2, 3, 12, 13, 9, 5]⟩)]
def path6_295 : List (Audit64.Path (Codec64.parse key6_295).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_295 : Quick64.row (Codec64.parse key6_295).rows (cert6_295.map Prod.fst) path6_295 = true := by decide
theorem pass6_295 : test key6_295 keys7 cert6_295 = true := by decide +kernel
theorem row6_295 : ready key6_295 keys7 := bundle _ _ cert6_295 path6_295 audit6_295 pass6_295
def key6_96 : Key := [0, 0, 1, 5, 0, 0, 7, 1, 0, 5, 7, 8, 0, 4, 5, 9, 1, 4, 8, 132, 1, 4, 7, 132, 138]
def cert6_96 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨406,[7, 10, 3, 8, 5, 2, 0, 6, 1, 9, 4],[6, 8, 5, 2, 10, 4, 7, 0, 3, 9, 1]⟩)]
def path6_96 : List (Audit64.Path (Codec64.parse key6_96).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_96 : Quick64.row (Codec64.parse key6_96).rows (cert6_96.map Prod.fst) path6_96 = true := by decide
theorem pass6_96 : test key6_96 keys7 cert6_96 = true := by decide +kernel
theorem row6_96 : ready key6_96 keys7 := bundle _ _ cert6_96 path6_96 audit6_96 pass6_96
def key6_348 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 1, 130, 132, 133, 134, 0, 9, 0, 8, 10, 0, 4, 10, 11, 1, 5, 132, 133, 0, 5, 6, 7, 0, 5, 8, 9]
def cert6_348 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨18,[8, 1, 4, 2, 3, 5, 9, 0, 7, 10, 11, 12, 6],[7, 1, 3, 4, 2, 5, 12, 8, 0, 6, 9, 10, 11]⟩)]
def path6_348 : List (Audit64.Path (Codec64.parse key6_348).rows) := [⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_348 : Quick64.row (Codec64.parse key6_348).rows (cert6_348.map Prod.fst) path6_348 = true := by decide
theorem pass6_348 : test key6_348 keys7 cert6_348 = true := by decide +kernel
theorem row6_348 : ready key6_348 keys7 := bundle _ _ cert6_348 path6_348 audit6_348 pass6_348
def key6_321 : Key := [1, 0, 0, 5, 1, 5, 130, 0, 0, 7, 0, 8, 9, 1, 8, 130, 133, 1, 8, 130, 133, 137, 0, 4, 6, 9, 1, 5, 10, 130, 133, 137, 138, 1, 6, 130, 133, 137, 138, 140]
def cert6_321 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨124,[5, 2, 10, 6, 0, 7, 8, 1, 3, 9, 4, 11, 12],[4, 7, 1, 8, 10, 0, 3, 5, 6, 9, 2, 11, 12]⟩)]
def path6_321 : List (Audit64.Path (Codec64.parse key6_321).rows) := []
theorem audit6_321 : Quick64.row (Codec64.parse key6_321).rows (cert6_321.map Prod.fst) path6_321 = true := by decide
theorem pass6_321 : test key6_321 keys7 cert6_321 = true := by decide +kernel
theorem row6_321 : ready key6_321 keys7 := bundle _ _ cert6_321 path6_321 audit6_321 pass6_321
end Joined64
