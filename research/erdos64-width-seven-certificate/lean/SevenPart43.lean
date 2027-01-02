import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_370 : Key := [1, 1, 0, 0, 4, 6, 0, 5, 6, 1, 130, 131, 1, 130, 131, 135, 0, 6, 9, 10, 1, 1, 0, 8, 13, 0, 7, 12, 14]
def cert6_370 : List (Raw64.Move × Ticket) := [
  (⟨6,256,35,0,1⟩,⟨935,[0, 9, 8, 5, 7, 3, 11, 1, 4, 12, 6, 10, 2],[0, 7, 12, 5, 8, 3, 10, 4, 2, 1, 11, 6, 9]⟩),
  (⟨6,512,35,0,1⟩,⟨935,[1, 8, 9, 5, 7, 4, 10, 0, 3, 12, 6, 11, 2],[7, 0, 12, 8, 5, 3, 10, 4, 1, 2, 6, 11, 9]⟩),
  (⟨5,256,3,0,1⟩,⟨449,[10, 6, 11, 3, 2, 1, 8, 0, 12, 4, 9, 5, 7],[7, 5, 4, 3, 9, 11, 1, 12, 6, 10, 0, 2, 8]⟩),
  (⟨5,512,3,0,1⟩,⟨449,[11, 6, 10, 4, 2, 0, 9, 1, 12, 3, 8, 5, 7],[5, 7, 4, 9, 3, 11, 1, 12, 10, 6, 2, 0, 8]⟩),
  (⟨1,256,1,0,1⟩,⟨629,[12, 3, 10, 9, 2, 7, 0, 5, 6, 4, 8, 1, 11],[6, 11, 4, 1, 9, 7, 8, 5, 10, 3, 2, 12, 0]⟩),
  (⟨0,512,0,0,1⟩,⟨371,[0, 3, 5, 6, 1, 10, 7, 4, 11, 8, 2, 9, 12],[0, 4, 10, 1, 7, 2, 3, 6, 9, 11, 5, 8, 12]⟩),
  (⟨0,2,0,0,1⟩,⟨267,[2, 4, 0, 9, 1, 11, 12, 10, 5, 6, 7, 8, 3],[2, 4, 0, 12, 1, 8, 9, 10, 11, 3, 7, 5, 6]⟩),
  (⟨12,67,867,1,0⟩,⟨176,[3, 4, 8, 9, 7, 6, 10, 11, 0, 1, 5, 12, 2],[8, 9, 12, 0, 1, 10, 5, 4, 2, 3, 6, 7, 11]⟩),
  (⟨12,35,867,1,0⟩,⟨176,[3, 4, 8, 9, 7, 5, 10, 11, 0, 1, 6, 12, 2],[8, 9, 12, 0, 1, 5, 10, 4, 2, 3, 6, 7, 11]⟩),
  (⟨6,0,867,0,2⟩,⟨368,[10, 11, 0, 1, 12, 13, 6, 5, 2, 3, 4, 7, 8, 9],[2, 3, 8, 9, 10, 7, 6, 11, 12, 13, 0, 1, 4, 5]⟩),
  (⟨5,0,867,0,2⟩,⟨368,[10, 11, 0, 1, 12, 13, 5, 6, 2, 3, 4, 7, 8, 9],[2, 3, 8, 9, 10, 6, 7, 11, 12, 13, 0, 1, 4, 5]⟩),
  (⟨1,0,867,0,2⟩,⟨793,[12, 13, 2, 7, 5, 6, 3, 11, 10, 1, 4, 0, 9, 8],[11, 9, 2, 6, 10, 4, 5, 3, 13, 12, 8, 7, 0, 1]⟩),
  (⟨0,0,867,0,2⟩,⟨793,[12, 13, 2, 7, 5, 6, 4, 10, 11, 0, 3, 1, 8, 9],[9, 11, 2, 10, 6, 4, 5, 3, 12, 13, 7, 8, 0, 1]⟩),
  (⟨12,258,867,1,1⟩,⟨535,[3, 9, 8, 0, 10, 12, 1, 7, 5, 6, 13, 4, 11, 2],[3, 6, 13, 0, 11, 8, 9, 7, 2, 1, 4, 12, 5, 10]⟩),
  (⟨12,66,867,1,1⟩,⟨770,[6, 12, 0, 4, 3, 9, 7, 10, 13, 1, 8, 2, 11, 5],[2, 9, 11, 4, 3, 13, 0, 6, 10, 5, 7, 12, 1, 8]⟩),
  (⟨12,34,867,1,1⟩,⟨770,[5, 12, 0, 4, 3, 9, 7, 10, 13, 1, 8, 2, 11, 6],[2, 9, 11, 4, 3, 0, 13, 6, 10, 5, 7, 12, 1, 8]⟩),
  (⟨12,513,867,1,1⟩,⟨535,[4, 8, 9, 1, 11, 12, 0, 7, 5, 6, 13, 3, 10, 2],[6, 3, 13, 11, 0, 8, 9, 7, 1, 2, 12, 4, 5, 10]⟩),
  (⟨12,65,867,1,1⟩,⟨770,[6, 12, 1, 3, 4, 8, 7, 11, 13, 0, 9, 2, 10, 5],[9, 2, 11, 3, 4, 13, 0, 6, 5, 10, 12, 7, 1, 8]⟩),
  (⟨12,33,867,1,1⟩,⟨770,[5, 12, 1, 3, 4, 8, 7, 11, 13, 0, 9, 2, 10, 6],[9, 2, 11, 3, 4, 0, 13, 6, 5, 10, 12, 7, 1, 8]⟩),
  (⟨12,3,867,1,1⟩,⟨841,[13, 5, 6, 3, 4, 10, 11, 2, 7, 8, 9, 12, 0, 1],[12, 13, 7, 3, 4, 1, 2, 8, 9, 10, 5, 6, 11, 0]⟩),
  (⟨9,0,867,0,2⟩,⟨335,[7, 2, 12, 13, 11, 1, 10, 5, 6, 3, 9, 8, 4, 0],[13, 5, 1, 9, 12, 7, 8, 0, 11, 10, 6, 4, 2, 3]⟩),
  (⟨8,0,867,0,2⟩,⟨335,[7, 2, 12, 13, 10, 0, 11, 5, 6, 4, 8, 9, 3, 1],[5, 13, 1, 12, 9, 7, 8, 0, 10, 11, 4, 6, 2, 3]⟩)]
def path6_370 : List (Audit64.Path (Codec64.parse key6_370).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_370 : Quick64.row (Codec64.parse key6_370).rows (cert6_370.map Prod.fst) path6_370 = true := by decide
theorem pass6_370 : test key6_370 keys7 cert6_370 = true := by decide +kernel
theorem row6_370 : ready key6_370 keys7 := bundle _ _ cert6_370 path6_370 audit6_370 pass6_370
def key6_92 : Key := [0, 0, 1, 4, 1, 5, 132, 0, 5, 0, 4, 8, 1, 9, 132, 133, 1, 8, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_92 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[3, 10, 7, 8, 0, 6, 5, 12, 4, 1, 11, 9, 2],[4, 9, 12, 0, 8, 6, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[3, 11, 7, 8, 0, 6, 5, 12, 4, 1, 10, 9, 2],[4, 9, 12, 0, 8, 6, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 4, 7, 10, 8, 2, 5, 3, 9, 11, 1, 0, 6],[11, 10, 5, 7, 1, 6, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 4, 7, 11, 8, 2, 5, 3, 9, 10, 1, 0, 6],[11, 10, 5, 7, 1, 6, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨176,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨176,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨86,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 3, 4, 10, 11, 0, 7, 6, 1, 2],[9, 12, 13, 5, 6, 4, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 2, 5, 10, 11, 1, 6, 7, 0, 3],[12, 9, 5, 13, 4, 6, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 5, 4, 3, 1, 2, 7, 6],[6, 10, 11, 9, 8, 7, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 4, 5, 2, 0, 3, 6, 7],[10, 6, 9, 11, 7, 8, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 1, 0, 7, 8, 4, 13, 3, 6, 9, 5, 10],[4, 3, 2, 9, 7, 12, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 1, 0, 7, 8, 4, 13, 3, 6, 9, 5, 11],[4, 3, 2, 9, 7, 12, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,72,3276,1,1⟩,⟨535,[0, 7, 6, 2, 4, 12, 3, 8, 10, 11, 13, 1, 5, 9],[0, 11, 3, 6, 4, 12, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 0, 1, 6, 8, 5, 13, 2, 7, 9, 4, 10],[3, 4, 9, 2, 12, 7, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 0, 1, 6, 8, 5, 13, 2, 7, 9, 4, 11],[3, 4, 9, 2, 12, 7, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,132,3276,1,1⟩,⟨535,[1, 6, 7, 3, 5, 12, 2, 8, 10, 11, 13, 0, 4, 9],[11, 0, 6, 3, 12, 4, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨841,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨368,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨368,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_92 : List (Audit64.Path (Codec64.parse key6_92).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_92 : Quick64.row (Codec64.parse key6_92).rows (cert6_92.map Prod.fst) path6_92 = true := by decide
theorem pass6_92 : test key6_92 keys7 cert6_92 = true := by decide +kernel
theorem row6_92 : ready key6_92 keys7 := bundle _ _ cert6_92 path6_92 audit6_92 pass6_92
def key6_278 : Key := [0, 1, 4, 1, 0, 1, 1, 0, 6, 7, 9, 0, 7, 0, 4, 7, 8, 0, 4, 9, 11, 1, 11, 131, 135]
def cert6_278 : List (Raw64.Move × Ticket) := [
  (⟨5,4,0,0,0⟩,⟨239,[6, 5, 8, 7, 2, 4, 9, 10, 1, 0, 3],[9, 8, 4, 10, 5, 1, 0, 3, 2, 6, 7]⟩),
  (⟨5,0,0,0,1⟩,⟨69,[0, 7, 9, 10, 6, 1, 5, 3, 11, 4, 2, 8],[0, 5, 10, 7, 9, 6, 4, 1, 11, 2, 3, 8]⟩)]
def path6_278 : List (Audit64.Path (Codec64.parse key6_278).rows) := [⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_278 : Quick64.row (Codec64.parse key6_278).rows (cert6_278.map Prod.fst) path6_278 = true := by decide
theorem pass6_278 : test key6_278 keys7 cert6_278 = true := by decide +kernel
theorem row6_278 : ready key6_278 keys7 := bundle _ _ cert6_278 path6_278 audit6_278 pass6_278
def key6_82 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 9, 136, 137, 1, 8, 136, 137, 138, 0, 8, 11, 0, 9, 10, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_82 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨137,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨137,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨910,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_82 : List (Audit64.Path (Codec64.parse key6_82).rows) := []
theorem audit6_82 : Quick64.row (Codec64.parse key6_82).rows (cert6_82.map Prod.fst) path6_82 = true := by decide
theorem pass6_82 : test key6_82 keys7 cert6_82 = true := by decide +kernel
theorem row6_82 : ready key6_82 keys7 := bundle _ _ cert6_82 path6_82 audit6_82 pass6_82
def key6_316 : Key := [1, 0, 0, 5, 0, 4, 5, 0, 1, 6, 130, 1, 8, 130, 135, 1, 8, 130, 135, 136, 0, 5, 6, 8, 1, 1, 0, 4, 13, 14, 1, 7, 130, 135, 136, 137]
def cert6_316 : List (Raw64.Move × Ticket) := [
  (⟨0,512,0,0,0⟩,⟨698,[5, 0, 10, 8, 12, 2, 6, 7, 4, 9, 3, 1, 11],[1, 11, 5, 10, 8, 0, 6, 7, 3, 9, 2, 12, 4]⟩),
  (⟨0,1024,0,0,0⟩,⟨698,[5, 0, 9, 8, 12, 2, 6, 7, 4, 10, 3, 1, 11],[1, 11, 5, 10, 8, 0, 6, 7, 3, 2, 9, 12, 4]⟩),
  (⟨0,0,0,0,1⟩,⟨947,[6, 7, 12, 9, 10, 3, 1, 11, 4, 2, 5, 8, 0, 13],[12, 6, 9, 5, 8, 10, 0, 1, 11, 3, 4, 7, 2, 13]⟩)]
def path6_316 : List (Audit64.Path (Codec64.parse key6_316).rows) := []
theorem audit6_316 : Quick64.row (Codec64.parse key6_316).rows (cert6_316.map Prod.fst) path6_316 = true := by decide
theorem pass6_316 : test key6_316 keys7 cert6_316 = true := by decide +kernel
theorem row6_316 : ready key6_316 keys7 := bundle _ _ cert6_316 path6_316 audit6_316 pass6_316
def key6_131 : Key := [0, 0, 4, 0, 1, 6, 1, 4, 133, 1, 5, 133, 134, 0, 0, 4, 6, 0, 5, 6, 1, 10, 1, 10, 12, 133, 134, 135, 1, 10, 11, 133, 134, 135, 140]
def cert6_131 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 1, 9, 4, 0, 3, 10, 12, 2, 7, 5, 8, 11],[4, 1, 8, 5, 3, 10, 0, 9, 11, 2, 6, 12, 7]⟩)]
def path6_131 : List (Audit64.Path (Codec64.parse key6_131).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_131 : Quick64.row (Codec64.parse key6_131).rows (cert6_131.map Prod.fst) path6_131 = true := by decide
theorem pass6_131 : test key6_131 keys7 cert6_131 = true := by decide +kernel
theorem row6_131 : ready key6_131 keys7 := bundle _ _ cert6_131 path6_131 audit6_131 pass6_131
def key6_365 : Key := [1, 0, 4, 1, 1, 132, 1, 132, 133, 0, 5, 1, 9, 132, 133, 134, 1, 9, 132, 133, 134, 136, 0, 6, 7, 8, 0, 5, 0, 11, 13, 0, 10, 13, 14]
def cert6_365 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨310,[9, 11, 10, 7, 1, 6, 8, 2, 3, 4, 5, 0, 12],[11, 4, 7, 8, 9, 10, 5, 3, 6, 0, 2, 1, 12]⟩)]
def path6_365 : List (Audit64.Path (Codec64.parse key6_365).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_365 : Quick64.row (Codec64.parse key6_365).rows (cert6_365.map Prod.fst) path6_365 = true := by decide
theorem pass6_365 : test key6_365 keys7 cert6_365 = true := by decide +kernel
theorem row6_365 : ready key6_365 keys7 := bundle _ _ cert6_365 path6_365 audit6_365 pass6_365
def key6_345 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 0, 5, 8, 0, 4, 6, 7, 1, 130, 132, 133, 134, 0, 4, 9, 11, 1, 130, 132, 133, 134, 137, 1, 130, 132, 133, 134, 137, 139, 0, 5, 6, 13, 0, 5, 7, 14]
def cert6_345 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨282,[1, 11, 12, 0, 8, 6, 9, 10, 5, 2, 3, 13, 7, 4],[3, 0, 9, 10, 13, 8, 5, 12, 4, 6, 7, 1, 2, 11]⟩)]
def path6_345 : List (Audit64.Path (Codec64.parse key6_345).rows) := []
theorem audit6_345 : Quick64.row (Codec64.parse key6_345).rows (cert6_345.map Prod.fst) path6_345 = true := by decide
theorem pass6_345 : test key6_345 keys7 cert6_345 = true := by decide +kernel
theorem row6_345 : ready key6_345 keys7 := bundle _ _ cert6_345 path6_345 audit6_345 pass6_345
end Joined64
