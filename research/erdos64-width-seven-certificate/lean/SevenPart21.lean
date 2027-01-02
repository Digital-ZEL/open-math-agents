import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_410 : Key := [1, 1, 1, 131, 0, 0, 4, 7, 0, 0, 5, 6, 7, 1, 1, 1, 9, 131, 132, 0, 8, 9, 12, 0, 7, 9, 11]
def cert6_410 : List (Raw64.Move × Ticket) := [
  (⟨7,256,7,0,1⟩,⟨518,[3, 1, 2, 10, 9, 0, 5, 11, 8, 6, 12, 4, 7],[5, 1, 2, 0, 11, 6, 9, 12, 8, 4, 3, 7, 10]⟩),
  (⟨2,256,3,0,1⟩,⟨554,[3, 7, 0, 1, 9, 4, 5, 11, 6, 8, 10, 2, 12],[2, 3, 11, 0, 5, 6, 8, 1, 9, 4, 10, 7, 12]⟩),
  (⟨1,256,1,0,1⟩,⟨628,[8, 4, 6, 0, 10, 5, 3, 2, 1, 11, 7, 12, 9],[3, 8, 7, 6, 1, 5, 2, 10, 0, 12, 4, 9, 11]⟩),
  (⟨0,512,0,0,1⟩,⟨274,[11, 5, 0, 9, 10, 1, 2, 3, 4, 8, 7, 6, 12],[2, 5, 6, 7, 8, 1, 11, 10, 9, 3, 4, 0, 12]⟩),
  (⟨0,128,0,0,1⟩,⟨646,[7, 5, 11, 8, 0, 4, 10, 6, 9, 12, 3, 1, 2],[4, 11, 12, 10, 5, 1, 7, 0, 3, 8, 6, 2, 9]⟩),
  (⟨12,133,903,1,0⟩,⟨176,[4, 11, 8, 9, 6, 2, 5, 10, 0, 7, 1, 12, 3],[8, 10, 5, 12, 0, 6, 4, 9, 2, 3, 7, 1, 11]⟩),
  (⟨12,131,903,1,0⟩,⟨176,[4, 11, 8, 9, 6, 1, 5, 10, 0, 7, 2, 12, 3],[8, 5, 10, 12, 0, 6, 4, 9, 2, 3, 7, 1, 11]⟩),
  (⟨7,0,903,0,2⟩,⟨793,[12, 13, 3, 6, 1, 2, 4, 10, 5, 7, 11, 0, 9, 8],[11, 4, 5, 2, 6, 8, 3, 9, 13, 12, 7, 10, 0, 1]⟩),
  (⟨2,0,903,0,2⟩,⟨368,[5, 10, 0, 7, 12, 13, 2, 1, 3, 4, 11, 6, 8, 9],[2, 7, 6, 8, 9, 0, 11, 3, 12, 13, 1, 10, 4, 5]⟩),
  (⟨1,0,903,0,2⟩,⟨368,[5, 10, 0, 7, 12, 13, 1, 2, 3, 4, 11, 6, 8, 9],[2, 6, 7, 8, 9, 0, 11, 3, 12, 13, 1, 10, 4, 5]⟩),
  (⟨0,0,903,0,2⟩,⟨793,[12, 13, 3, 6, 1, 2, 11, 5, 10, 0, 4, 7, 8, 9],[9, 4, 5, 2, 10, 7, 3, 11, 12, 13, 8, 6, 0, 1]⟩),
  (⟨12,384,903,1,1⟩,⟨535,[4, 9, 8, 0, 5, 12, 7, 6, 1, 2, 13, 11, 10, 3],[3, 8, 9, 13, 0, 4, 7, 6, 2, 1, 12, 11, 5, 10]⟩),
  (⟨12,132,903,1,1⟩,⟨770,[2, 12, 0, 11, 4, 9, 6, 5, 13, 7, 8, 3, 10, 1],[2, 13, 0, 11, 4, 7, 6, 9, 10, 5, 12, 3, 1, 8]⟩),
  (⟨12,130,903,1,1⟩,⟨770,[1, 12, 0, 11, 4, 9, 6, 5, 13, 7, 8, 3, 10, 2],[2, 0, 13, 11, 4, 7, 6, 9, 10, 5, 12, 3, 1, 8]⟩),
  (⟨12,513,903,1,1⟩,⟨535,[11, 8, 9, 7, 10, 12, 0, 6, 1, 2, 13, 4, 5, 3],[6, 8, 9, 13, 11, 12, 7, 3, 1, 2, 4, 0, 5, 10]⟩),
  (⟨12,129,903,1,1⟩,⟨841,[13, 1, 2, 4, 11, 5, 10, 3, 6, 8, 9, 12, 0, 7],[12, 1, 2, 7, 3, 5, 8, 13, 9, 10, 6, 4, 11, 0]⟩),
  (⟨12,5,903,1,1⟩,⟨770,[2, 12, 7, 4, 11, 8, 6, 10, 13, 0, 9, 3, 5, 1],[9, 13, 0, 11, 3, 12, 6, 2, 5, 10, 7, 4, 1, 8]⟩),
  (⟨12,3,903,1,1⟩,⟨770,[1, 12, 7, 4, 11, 8, 6, 10, 13, 0, 9, 3, 5, 2],[9, 0, 13, 11, 3, 12, 6, 2, 5, 10, 7, 4, 1, 8]⟩),
  (⟨9,0,903,0,2⟩,⟨335,[6, 3, 12, 13, 10, 7, 5, 1, 2, 4, 9, 8, 11, 0],[13, 7, 8, 1, 9, 6, 0, 5, 11, 10, 4, 12, 2, 3]⟩),
  (⟨8,0,903,0,2⟩,⟨335,[6, 3, 12, 13, 5, 0, 10, 1, 2, 11, 8, 9, 4, 7],[5, 7, 8, 1, 12, 4, 0, 13, 10, 11, 6, 9, 2, 3]⟩)]
def path6_410 : List (Audit64.Path (Codec64.parse key6_410).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_410 : Quick64.row (Codec64.parse key6_410).rows (cert6_410.map Prod.fst) path6_410 = true := by decide
theorem pass6_410 : test key6_410 keys7 cert6_410 = true := by decide +kernel
theorem row6_410 : ready key6_410 keys7 := bundle _ _ cert6_410 path6_410 audit6_410 pass6_410
def key6_3 : Key := [0, 0, 0, 0, 4, 6, 1, 6, 0, 4, 5, 1, 4, 134, 1, 7, 136, 1, 5, 0, 5, 6, 9]
def cert6_3 : List (Raw64.Move × Ticket) := [
  (⟨7,256,80,0,1⟩,⟨778,[8, 10, 3, 5, 9, 1, 0, 2, 7, 4, 6],[6, 5, 7, 2, 9, 3, 10, 8, 0, 4, 1]⟩),
  (⟨7,0,464,0,2⟩,⟨186,[1, 3, 4, 6, 7, 10, 11, 5, 9, 0, 2, 8],[9, 0, 10, 1, 2, 7, 3, 4, 11, 8, 5, 6]⟩),
  (⟨6,0,464,0,2⟩,⟨583,[6, 10, 11, 7, 4, 9, 1, 3, 5, 2, 0, 8],[10, 6, 9, 7, 4, 8, 0, 3, 11, 5, 1, 2]⟩),
  (⟨4,0,464,0,2⟩,⟨583,[4, 10, 11, 7, 6, 5, 1, 3, 9, 0, 2, 8],[9, 6, 10, 7, 0, 5, 4, 3, 11, 8, 1, 2]⟩),
  (⟨8,0,464,0,2⟩,⟨70,[0, 2, 3, 4, 6, 5, 9, 8, 10, 11, 1, 7],[0, 10, 1, 2, 3, 5, 4, 11, 7, 6, 8, 9]⟩),
  (⟨10,256,464,1,2⟩,⟨280,[3, 0, 2, 10, 1, 5, 9, 7, 11, 12, 8, 4, 6],[1, 4, 2, 0, 11, 5, 12, 7, 10, 6, 3, 8, 9]⟩),
  (⟨10,128,464,1,2⟩,⟨340,[5, 9, 11, 12, 10, 8, 7, 1, 3, 4, 6, 0, 2],[11, 7, 12, 8, 9, 0, 10, 6, 5, 1, 4, 2, 3]⟩),
  (⟨10,64,464,1,2⟩,⟨543,[9, 6, 7, 8, 0, 10, 2, 5, 3, 11, 12, 4, 1],[4, 12, 6, 8, 11, 7, 1, 2, 3, 0, 5, 9, 10]⟩),
  (⟨10,16,464,1,2⟩,⟨543,[5, 4, 7, 8, 2, 10, 0, 9, 3, 11, 12, 6, 1],[6, 12, 4, 8, 1, 0, 11, 2, 3, 7, 5, 9, 10]⟩),
  (⟨10,0,464,1,3⟩,⟨653,[8, 5, 9, 3, 4, 6, 0, 2, 11, 12, 13, 7, 10, 1],[6, 13, 7, 3, 4, 1, 5, 11, 0, 2, 12, 8, 9, 10]⟩)]
def path6_3 : List (Audit64.Path (Codec64.parse key6_3).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_3 : Quick64.row (Codec64.parse key6_3).rows (cert6_3.map Prod.fst) path6_3 = true := by decide
theorem pass6_3 : test key6_3 keys7 cert6_3 = true := by decide +kernel
theorem row6_3 : ready key6_3 keys7 := bundle _ _ cert6_3 path6_3 audit6_3 pass6_3
def key6_195 : Key := [0, 1, 0, 1, 6, 1, 4, 0, 7, 1, 9, 0, 4, 6, 1, 133, 136, 1, 133, 136, 138, 0, 4, 5, 9, 0, 11, 12, 13, 1, 6]
def cert6_195 : List (Raw64.Move × Ticket) := [
  (⟨3,4096,0,0,0⟩,⟨350,[2, 7, 6, 1, 8, 9, 12, 0, 10, 3, 11, 5, 4],[7, 3, 0, 9, 12, 11, 2, 1, 4, 5, 8, 10, 6]⟩),
  (⟨3,16,0,0,0⟩,⟨4,[10, 11, 2, 3, 4, 1, 7, 12, 0, 5, 6, 8, 9],[8, 5, 2, 3, 4, 9, 10, 6, 11, 12, 0, 1, 7]⟩),
  (⟨3,64,0,0,0⟩,⟨189,[3, 10, 8, 9, 12, 2, 4, 0, 11, 7, 6, 1, 5],[7, 11, 5, 0, 6, 12, 10, 9, 2, 3, 1, 8, 4]⟩),
  (⟨3,0,0,0,1⟩,⟨14,[0, 2, 5, 1, 13, 11, 8, 9, 3, 10, 6, 7, 4, 12],[0, 3, 1, 8, 12, 2, 10, 11, 6, 7, 9, 5, 13, 4]⟩)]
def path6_195 : List (Audit64.Path (Codec64.parse key6_195).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit6_195 : Quick64.row (Codec64.parse key6_195).rows (cert6_195.map Prod.fst) path6_195 = true := by decide
theorem pass6_195 : test key6_195 keys7 cert6_195 = true := by decide +kernel
theorem row6_195 : ready key6_195 keys7 := bundle _ _ cert6_195 path6_195 audit6_195 pass6_195
def key6_396 : Key := [1, 1, 1, 0, 6, 0, 5, 0, 7, 8, 0, 4, 8, 9, 0, 4, 0, 7, 11, 1, 11, 1, 12, 132]
def cert6_396 : List (Raw64.Move × Ticket) := [
  (⟨0,4,0,0,0⟩,⟨627,[1, 0, 5, 2, 9, 8, 3, 4, 10, 6, 7],[1, 0, 3, 6, 7, 2, 9, 10, 5, 4, 8]⟩),
  (⟨0,0,0,0,1⟩,⟨921,[10, 2, 8, 6, 5, 11, 1, 0, 9, 7, 4, 3],[7, 6, 1, 11, 10, 4, 3, 9, 2, 8, 0, 5]⟩)]
def path6_396 : List (Audit64.Path (Codec64.parse key6_396).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_396 : Quick64.row (Codec64.parse key6_396).rows (cert6_396.map Prod.fst) path6_396 = true := by decide
theorem pass6_396 : test key6_396 keys7 cert6_396 = true := by decide +kernel
theorem row6_396 : ready key6_396 keys7 := bundle _ _ cert6_396 path6_396 audit6_396 pass6_396
def key6_128 : Key := [0, 0, 4, 0, 1, 5, 1, 6, 0, 4, 0, 4, 9, 0, 6, 1, 11, 1, 11, 1, 5, 6, 133, 1, 9, 133, 140, 1, 10, 133, 140, 141]
def cert6_128 : List (Raw64.Move × Ticket) := [
  (⟨10,16,0,0,0⟩,⟨430,[10, 3, 0, 11, 12, 5, 6, 8, 9, 1, 7, 2, 4],[2, 9, 11, 1, 12, 5, 6, 10, 7, 8, 0, 3, 4]⟩),
  (⟨10,0,0,0,1⟩,⟨687,[4, 1, 0, 8, 9, 13, 10, 7, 5, 6, 3, 2, 11, 12],[2, 1, 11, 10, 0, 8, 9, 7, 3, 4, 6, 12, 13, 5]⟩)]
def path6_128 : List (Audit64.Path (Codec64.parse key6_128).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_128 : Quick64.row (Codec64.parse key6_128).rows (cert6_128.map Prod.fst) path6_128 = true := by decide
theorem pass6_128 : test key6_128 keys7 cert6_128 = true := by decide +kernel
theorem row6_128 : ready key6_128 keys7 := bundle _ _ cert6_128 path6_128 audit6_128 pass6_128
def key6_359 : Key := [1, 0, 4, 0, 5, 1, 0, 6, 7, 0, 8, 0, 4, 9, 1, 130, 133, 1, 9, 133, 137, 1, 5, 0, 6, 10, 11]
def cert6_359 : List (Raw64.Move × Ticket) := [
  (⟨0,512,0,0,0⟩,⟨252,[0, 1, 4, 5, 10, 9, 2, 6, 3, 8, 7],[0, 1, 6, 8, 2, 3, 7, 10, 9, 5, 4]⟩),
  (⟨0,0,0,0,1⟩,⟨344,[4, 5, 9, 11, 7, 10, 3, 8, 0, 1, 2, 6],[8, 9, 10, 6, 0, 1, 11, 4, 7, 2, 5, 3]⟩)]
def path6_359 : List (Audit64.Path (Codec64.parse key6_359).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_359 : Quick64.row (Codec64.parse key6_359).rows (cert6_359.map Prod.fst) path6_359 = true := by decide
theorem pass6_359 : test key6_359 keys7 cert6_359 = true := by decide +kernel
theorem row6_359 : ready key6_359 keys7 := bundle _ _ cert6_359 path6_359 audit6_359 pass6_359
def key6_139 : Key := [0, 0, 4, 0, 4, 0, 0, 6, 7, 0, 5, 7, 8, 1, 5, 1, 6, 1, 4, 7]
def cert6_139 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨34,[1, 2, 8, 6, 7, 9, 3, 4, 5, 0],[9, 0, 1, 6, 7, 8, 3, 4, 2, 5]⟩)]
def path6_139 : List (Audit64.Path (Codec64.parse key6_139).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_139 : Quick64.row (Codec64.parse key6_139).rows (cert6_139.map Prod.fst) path6_139 = true := by decide
theorem pass6_139 : test key6_139 keys7 cert6_139 = true := by decide +kernel
theorem row6_139 : ready key6_139 keys7 := bundle _ _ cert6_139 path6_139 audit6_139 pass6_139
def key6_372 : Key := [1, 1, 0, 0, 6, 0, 1, 7, 0, 8, 1, 8, 130, 131, 1, 10, 130, 131, 137, 0, 6, 10, 1, 7, 8, 130, 131, 137, 138, 1, 13, 138, 0, 4, 5, 6]
def cert6_372 : List (Raw64.Move × Ticket) := [
  (⟨10,2048,0,0,0⟩,⟨416,[10, 7, 6, 9, 8, 5, 0, 1, 2, 4, 3, 11, 12],[6, 7, 8, 10, 9, 5, 2, 1, 4, 3, 0, 11, 12]⟩),
  (⟨10,32,0,0,0⟩,⟨425,[6, 11, 10, 5, 7, 2, 12, 3, 0, 1, 9, 8, 4],[8, 9, 5, 7, 12, 3, 0, 4, 11, 10, 2, 1, 6]⟩),
  (⟨10,0,0,0,1⟩,⟨388,[2, 3, 5, 6, 7, 9, 4, 8, 10, 0, 1, 12, 11, 13],[9, 10, 0, 1, 6, 2, 3, 4, 7, 5, 8, 12, 11, 13]⟩)]
def path6_372 : List (Audit64.Path (Codec64.parse key6_372).rows) := []
theorem audit6_372 : Quick64.row (Codec64.parse key6_372).rows (cert6_372.map Prod.fst) path6_372 = true := by decide
theorem pass6_372 : test key6_372 keys7 cert6_372 = true := by decide +kernel
theorem row6_372 : ready key6_372 keys7 := bundle _ _ cert6_372 path6_372 audit6_372 pass6_372
def key6_175 : Key := [0, 0, 4, 1, 1, 132, 1, 0, 5, 8, 0, 9, 0, 4, 5, 1, 4, 132, 133, 1, 10, 132, 133, 138, 1, 10, 11, 132, 133, 138, 139, 0, 6, 7, 13]
def cert6_175 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨810,[4, 8, 5, 7, 10, 9, 0, 2, 3, 6, 11, 1, 12],[6, 11, 7, 8, 0, 2, 9, 3, 1, 5, 4, 10, 12]⟩)]
def path6_175 : List (Audit64.Path (Codec64.parse key6_175).rows) := [⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_175 : Quick64.row (Codec64.parse key6_175).rows (cert6_175.map Prod.fst) path6_175 = true := by decide
theorem pass6_175 : test key6_175 keys7 cert6_175 = true := by decide +kernel
theorem row6_175 : ready key6_175 keys7 := bundle _ _ cert6_175 path6_175 audit6_175 pass6_175
def key6_429 : Key := [1, 1, 130, 0, 4, 0, 5, 6, 0, 1, 130, 131, 1, 130, 131, 135, 0, 4, 5, 8, 1, 8, 130, 131, 135, 136, 0, 9, 10, 0, 6, 7, 13, 1, 8, 138]
def cert6_429 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨126,[4, 9, 12, 10, 0, 5, 6, 2, 8, 1, 11, 3, 7],[4, 9, 7, 11, 0, 5, 6, 12, 8, 1, 3, 10, 2]⟩)]
def path6_429 : List (Audit64.Path (Codec64.parse key6_429).rows) := [⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_429 : Quick64.row (Codec64.parse key6_429).rows (cert6_429.map Prod.fst) path6_429 = true := by decide
theorem pass6_429 : test key6_429 keys7 cert6_429 = true := by decide +kernel
theorem row6_429 : ready key6_429 keys7 := bundle _ _ cert6_429 path6_429 audit6_429 pass6_429
end Joined64
